<?php
header('Content-Type: application/json; charset=utf-8');
mysqli_report(MYSQLI_REPORT_OFF);
$conn=new mysqli("localhost","root","","ipt2");
if($conn->connect_error){http_response_code(500);echo json_encode(["error"=>"Database connection failed"],JSON_PRETTY_PRINT);exit;}
$conn->set_charset("utf8mb4");
$result=$conn->query("SELECT isbn,title,author,year,copies,available,subtitle,genres,floor,section FROM books");
if(!$result){http_response_code(500);echo json_encode(["error"=>"Unable to retrieve books"],JSON_PRETTY_PRINT);$conn->close();exit;}
$books=[];
while($r=$result->fetch_assoc()){$books[]=["isbn"=>$r["isbn"],"title"=>$r["title"],"author"=>$r["author"],"year"=>(int)$r["year"],"copies"=>(int)$r["copies"],"available"=>(bool)$r["available"],"subtitle"=>$r["subtitle"]!==""?$r["subtitle"]:null,"genres"=>array_values(array_filter(array_map('trim',explode(',',$r["genres"])))),"shelf"=>["floor"=>(int)$r["floor"],"section"=>$r["section"]]];}
echo json_encode(["count"=>count($books),"books"=>$books],JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE);$conn->close();
