test "write_and_read" {
  let path = "1.txt"
  // write content to the file
  @fs.write_string_to_file(
    "1.txt",
    (
      #|target/
      #|.mooncakes/
      #|
    ),
  )
  // make sure the file has been create
  assert_true(@fs.path_exists(path))
  let byte = @fs.read_file_to_bytes(path)
  // verify file content
  inspect(
    byte,
    content=
    (
      #|b"target/\x0a.mooncakes/\x0a"
    )
    ,
  )
  @fs.remove_file(path)
  assert_false(@fs.path_exists(path))
  try {
    @fs.read_file_to_string(path) |> ignore
  } catch {
    _ as e => inspect(e, content="IOError(\"Failed to read file 1.txt: No such file or directory (os error 2)\")")
  }
  let bytes = Bytes::from_array([65, 97].map(fn(x) { x.to_byte() }))
  @fs.write_bytes_to_file(path, bytes)
  assert_true(@fs.path_exists(path))
  let content = @fs.read_file_to_string(path)
  inspect(content, content="Aa")
  @fs.remove_file(path)
  assert_false(@fs.path_exists(path))
  try {
    @fs.remove_file(path) |> ignore
  } catch {
    _ as e => inspect(e, content="IOError(\"Failed to remove file 1.txt: No such file or directory (os error 2)\")")
  }
}
