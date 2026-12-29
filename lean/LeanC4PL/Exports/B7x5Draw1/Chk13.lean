import LeanC4PL.Exports.B7x5Draw1.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private theorem p13_chk_15 : checkDagTree 7 5 .nu rootTree p13_chunk_15 = true := by rfl

private theorem p13_chk_33 : checkDagTree 7 5 .nu rootTree p13_chunk_33 = true := by rfl

private theorem p13_chk_34 : checkDagTree 7 5 .nu rootTree p13_node_34 = true :=
  checkDagTree_split p13_chk_15 p13_chk_33

private theorem p13_chk_52 : checkDagTree 7 5 .nu rootTree p13_chunk_52 = true := by rfl

private theorem p13_chk_70 : checkDagTree 7 5 .nu rootTree p13_chunk_70 = true := by rfl

private theorem p13_chk_71 : checkDagTree 7 5 .nu rootTree p13_node_71 = true :=
  checkDagTree_split p13_chk_52 p13_chk_70

private theorem p13_chk_72 : checkDagTree 7 5 .nu rootTree p13_node_72 = true :=
  checkDagTree_split p13_chk_34 p13_chk_71

private theorem p13_chk_90 : checkDagTree 7 5 .nu rootTree p13_chunk_90 = true := by rfl

private theorem p13_chk_108 : checkDagTree 7 5 .nu rootTree p13_chunk_108 = true := by rfl

private theorem p13_chk_109 : checkDagTree 7 5 .nu rootTree p13_node_109 = true :=
  checkDagTree_split p13_chk_90 p13_chk_108

private theorem p13_chk_127 : checkDagTree 7 5 .nu rootTree p13_chunk_127 = true := by rfl

private theorem p13_chk_145 : checkDagTree 7 5 .nu rootTree p13_chunk_145 = true := by rfl

private theorem p13_chk_146 : checkDagTree 7 5 .nu rootTree p13_node_146 = true :=
  checkDagTree_split p13_chk_127 p13_chk_145

private theorem p13_chk_147 : checkDagTree 7 5 .nu rootTree p13_node_147 = true :=
  checkDagTree_split p13_chk_109 p13_chk_146

private theorem p13_chk_148 : checkDagTree 7 5 .nu rootTree p13_node_148 = true :=
  checkDagTree_split p13_chk_72 p13_chk_147

private theorem p13_chk_164 : checkDagTree 7 5 .nu rootTree p13_chunk_164 = true := by rfl

private theorem p13_chk_182 : checkDagTree 7 5 .nu rootTree p13_chunk_182 = true := by rfl

private theorem p13_chk_183 : checkDagTree 7 5 .nu rootTree p13_node_183 = true :=
  checkDagTree_split p13_chk_164 p13_chk_182

private theorem p13_chk_201 : checkDagTree 7 5 .nu rootTree p13_chunk_201 = true := by rfl

private theorem p13_chk_219 : checkDagTree 7 5 .nu rootTree p13_chunk_219 = true := by rfl

private theorem p13_chk_220 : checkDagTree 7 5 .nu rootTree p13_node_220 = true :=
  checkDagTree_split p13_chk_201 p13_chk_219

private theorem p13_chk_221 : checkDagTree 7 5 .nu rootTree p13_node_221 = true :=
  checkDagTree_split p13_chk_183 p13_chk_220

private theorem p13_chk_239 : checkDagTree 7 5 .nu rootTree p13_chunk_239 = true := by rfl

private theorem p13_chk_257 : checkDagTree 7 5 .nu rootTree p13_chunk_257 = true := by rfl

private theorem p13_chk_258 : checkDagTree 7 5 .nu rootTree p13_node_258 = true :=
  checkDagTree_split p13_chk_239 p13_chk_257

private theorem p13_chk_276 : checkDagTree 7 5 .nu rootTree p13_chunk_276 = true := by rfl

private theorem p13_chk_294 : checkDagTree 7 5 .nu rootTree p13_chunk_294 = true := by rfl

private theorem p13_chk_295 : checkDagTree 7 5 .nu rootTree p13_node_295 = true :=
  checkDagTree_split p13_chk_276 p13_chk_294

private theorem p13_chk_296 : checkDagTree 7 5 .nu rootTree p13_node_296 = true :=
  checkDagTree_split p13_chk_258 p13_chk_295

private theorem p13_chk_297 : checkDagTree 7 5 .nu rootTree p13_node_297 = true :=
  checkDagTree_split p13_chk_221 p13_chk_296

private theorem p13_chk_298 : checkDagTree 7 5 .nu rootTree p13_node_298 = true :=
  checkDagTree_split p13_chk_148 p13_chk_297

private theorem p13_chk_314 : checkDagTree 7 5 .nu rootTree p13_chunk_314 = true := by rfl

private theorem p13_chk_332 : checkDagTree 7 5 .nu rootTree p13_chunk_332 = true := by rfl

private theorem p13_chk_333 : checkDagTree 7 5 .nu rootTree p13_node_333 = true :=
  checkDagTree_split p13_chk_314 p13_chk_332

private theorem p13_chk_351 : checkDagTree 7 5 .nu rootTree p13_chunk_351 = true := by rfl

private theorem p13_chk_369 : checkDagTree 7 5 .nu rootTree p13_chunk_369 = true := by rfl

private theorem p13_chk_370 : checkDagTree 7 5 .nu rootTree p13_node_370 = true :=
  checkDagTree_split p13_chk_351 p13_chk_369

private theorem p13_chk_371 : checkDagTree 7 5 .nu rootTree p13_node_371 = true :=
  checkDagTree_split p13_chk_333 p13_chk_370

private theorem p13_chk_389 : checkDagTree 7 5 .nu rootTree p13_chunk_389 = true := by rfl

private theorem p13_chk_407 : checkDagTree 7 5 .nu rootTree p13_chunk_407 = true := by rfl

private theorem p13_chk_408 : checkDagTree 7 5 .nu rootTree p13_node_408 = true :=
  checkDagTree_split p13_chk_389 p13_chk_407

private theorem p13_chk_426 : checkDagTree 7 5 .nu rootTree p13_chunk_426 = true := by rfl

private theorem p13_chk_444 : checkDagTree 7 5 .nu rootTree p13_chunk_444 = true := by rfl

private theorem p13_chk_445 : checkDagTree 7 5 .nu rootTree p13_node_445 = true :=
  checkDagTree_split p13_chk_426 p13_chk_444

private theorem p13_chk_446 : checkDagTree 7 5 .nu rootTree p13_node_446 = true :=
  checkDagTree_split p13_chk_408 p13_chk_445

private theorem p13_chk_447 : checkDagTree 7 5 .nu rootTree p13_node_447 = true :=
  checkDagTree_split p13_chk_371 p13_chk_446

private theorem p13_chk_463 : checkDagTree 7 5 .nu rootTree p13_chunk_463 = true := by rfl

private theorem p13_chk_481 : checkDagTree 7 5 .nu rootTree p13_chunk_481 = true := by rfl

private theorem p13_chk_482 : checkDagTree 7 5 .nu rootTree p13_node_482 = true :=
  checkDagTree_split p13_chk_463 p13_chk_481

private theorem p13_chk_500 : checkDagTree 7 5 .nu rootTree p13_chunk_500 = true := by rfl

private theorem p13_chk_518 : checkDagTree 7 5 .nu rootTree p13_chunk_518 = true := by rfl

private theorem p13_chk_519 : checkDagTree 7 5 .nu rootTree p13_node_519 = true :=
  checkDagTree_split p13_chk_500 p13_chk_518

private theorem p13_chk_520 : checkDagTree 7 5 .nu rootTree p13_node_520 = true :=
  checkDagTree_split p13_chk_482 p13_chk_519

private theorem p13_chk_538 : checkDagTree 7 5 .nu rootTree p13_chunk_538 = true := by rfl

private theorem p13_chk_556 : checkDagTree 7 5 .nu rootTree p13_chunk_556 = true := by rfl

private theorem p13_chk_557 : checkDagTree 7 5 .nu rootTree p13_node_557 = true :=
  checkDagTree_split p13_chk_538 p13_chk_556

private theorem p13_chk_575 : checkDagTree 7 5 .nu rootTree p13_chunk_575 = true := by rfl

private theorem p13_chk_593 : checkDagTree 7 5 .nu rootTree p13_chunk_593 = true := by rfl

private theorem p13_chk_594 : checkDagTree 7 5 .nu rootTree p13_node_594 = true :=
  checkDagTree_split p13_chk_575 p13_chk_593

private theorem p13_chk_595 : checkDagTree 7 5 .nu rootTree p13_node_595 = true :=
  checkDagTree_split p13_chk_557 p13_chk_594

private theorem p13_chk_596 : checkDagTree 7 5 .nu rootTree p13_node_596 = true :=
  checkDagTree_split p13_chk_520 p13_chk_595

private theorem p13_chk_597 : checkDagTree 7 5 .nu rootTree p13_node_597 = true :=
  checkDagTree_split p13_chk_447 p13_chk_596

private theorem p13_chk_598 : checkDagTree 7 5 .nu rootTree p13_node_598 = true :=
  checkDagTree_split p13_chk_298 p13_chk_597

private theorem p13_chk_614 : checkDagTree 7 5 .nu rootTree p13_chunk_614 = true := by rfl

private theorem p13_chk_632 : checkDagTree 7 5 .nu rootTree p13_chunk_632 = true := by rfl

private theorem p13_chk_633 : checkDagTree 7 5 .nu rootTree p13_node_633 = true :=
  checkDagTree_split p13_chk_614 p13_chk_632

private theorem p13_chk_651 : checkDagTree 7 5 .nu rootTree p13_chunk_651 = true := by rfl

private theorem p13_chk_669 : checkDagTree 7 5 .nu rootTree p13_chunk_669 = true := by rfl

private theorem p13_chk_670 : checkDagTree 7 5 .nu rootTree p13_node_670 = true :=
  checkDagTree_split p13_chk_651 p13_chk_669

private theorem p13_chk_671 : checkDagTree 7 5 .nu rootTree p13_node_671 = true :=
  checkDagTree_split p13_chk_633 p13_chk_670

private theorem p13_chk_689 : checkDagTree 7 5 .nu rootTree p13_chunk_689 = true := by rfl

private theorem p13_chk_707 : checkDagTree 7 5 .nu rootTree p13_chunk_707 = true := by rfl

private theorem p13_chk_708 : checkDagTree 7 5 .nu rootTree p13_node_708 = true :=
  checkDagTree_split p13_chk_689 p13_chk_707

private theorem p13_chk_726 : checkDagTree 7 5 .nu rootTree p13_chunk_726 = true := by rfl

private theorem p13_chk_744 : checkDagTree 7 5 .nu rootTree p13_chunk_744 = true := by rfl

private theorem p13_chk_745 : checkDagTree 7 5 .nu rootTree p13_node_745 = true :=
  checkDagTree_split p13_chk_726 p13_chk_744

private theorem p13_chk_746 : checkDagTree 7 5 .nu rootTree p13_node_746 = true :=
  checkDagTree_split p13_chk_708 p13_chk_745

private theorem p13_chk_747 : checkDagTree 7 5 .nu rootTree p13_node_747 = true :=
  checkDagTree_split p13_chk_671 p13_chk_746

private theorem p13_chk_763 : checkDagTree 7 5 .nu rootTree p13_chunk_763 = true := by rfl

private theorem p13_chk_781 : checkDagTree 7 5 .nu rootTree p13_chunk_781 = true := by rfl

private theorem p13_chk_782 : checkDagTree 7 5 .nu rootTree p13_node_782 = true :=
  checkDagTree_split p13_chk_763 p13_chk_781

private theorem p13_chk_800 : checkDagTree 7 5 .nu rootTree p13_chunk_800 = true := by rfl

private theorem p13_chk_818 : checkDagTree 7 5 .nu rootTree p13_chunk_818 = true := by rfl

private theorem p13_chk_819 : checkDagTree 7 5 .nu rootTree p13_node_819 = true :=
  checkDagTree_split p13_chk_800 p13_chk_818

private theorem p13_chk_820 : checkDagTree 7 5 .nu rootTree p13_node_820 = true :=
  checkDagTree_split p13_chk_782 p13_chk_819

private theorem p13_chk_838 : checkDagTree 7 5 .nu rootTree p13_chunk_838 = true := by rfl

private theorem p13_chk_856 : checkDagTree 7 5 .nu rootTree p13_chunk_856 = true := by rfl

private theorem p13_chk_857 : checkDagTree 7 5 .nu rootTree p13_node_857 = true :=
  checkDagTree_split p13_chk_838 p13_chk_856

private theorem p13_chk_875 : checkDagTree 7 5 .nu rootTree p13_chunk_875 = true := by rfl

private theorem p13_chk_893 : checkDagTree 7 5 .nu rootTree p13_chunk_893 = true := by rfl

private theorem p13_chk_894 : checkDagTree 7 5 .nu rootTree p13_node_894 = true :=
  checkDagTree_split p13_chk_875 p13_chk_893

private theorem p13_chk_895 : checkDagTree 7 5 .nu rootTree p13_node_895 = true :=
  checkDagTree_split p13_chk_857 p13_chk_894

private theorem p13_chk_896 : checkDagTree 7 5 .nu rootTree p13_node_896 = true :=
  checkDagTree_split p13_chk_820 p13_chk_895

private theorem p13_chk_897 : checkDagTree 7 5 .nu rootTree p13_node_897 = true :=
  checkDagTree_split p13_chk_747 p13_chk_896

private theorem p13_chk_913 : checkDagTree 7 5 .nu rootTree p13_chunk_913 = true := by rfl

private theorem p13_chk_931 : checkDagTree 7 5 .nu rootTree p13_chunk_931 = true := by rfl

private theorem p13_chk_932 : checkDagTree 7 5 .nu rootTree p13_node_932 = true :=
  checkDagTree_split p13_chk_913 p13_chk_931

private theorem p13_chk_950 : checkDagTree 7 5 .nu rootTree p13_chunk_950 = true := by rfl

private theorem p13_chk_968 : checkDagTree 7 5 .nu rootTree p13_chunk_968 = true := by rfl

private theorem p13_chk_969 : checkDagTree 7 5 .nu rootTree p13_node_969 = true :=
  checkDagTree_split p13_chk_950 p13_chk_968

private theorem p13_chk_970 : checkDagTree 7 5 .nu rootTree p13_node_970 = true :=
  checkDagTree_split p13_chk_932 p13_chk_969

private theorem p13_chk_988 : checkDagTree 7 5 .nu rootTree p13_chunk_988 = true := by rfl

private theorem p13_chk_1006 : checkDagTree 7 5 .nu rootTree p13_chunk_1006 = true := by rfl

private theorem p13_chk_1007 : checkDagTree 7 5 .nu rootTree p13_node_1007 = true :=
  checkDagTree_split p13_chk_988 p13_chk_1006

private theorem p13_chk_1025 : checkDagTree 7 5 .nu rootTree p13_chunk_1025 = true := by rfl

private theorem p13_chk_1043 : checkDagTree 7 5 .nu rootTree p13_chunk_1043 = true := by rfl

private theorem p13_chk_1044 : checkDagTree 7 5 .nu rootTree p13_node_1044 = true :=
  checkDagTree_split p13_chk_1025 p13_chk_1043

private theorem p13_chk_1045 : checkDagTree 7 5 .nu rootTree p13_node_1045 = true :=
  checkDagTree_split p13_chk_1007 p13_chk_1044

private theorem p13_chk_1046 : checkDagTree 7 5 .nu rootTree p13_node_1046 = true :=
  checkDagTree_split p13_chk_970 p13_chk_1045

private theorem p13_chk_1062 : checkDagTree 7 5 .nu rootTree p13_chunk_1062 = true := by rfl

private theorem p13_chk_1080 : checkDagTree 7 5 .nu rootTree p13_chunk_1080 = true := by rfl

private theorem p13_chk_1081 : checkDagTree 7 5 .nu rootTree p13_node_1081 = true :=
  checkDagTree_split p13_chk_1062 p13_chk_1080

private theorem p13_chk_1099 : checkDagTree 7 5 .nu rootTree p13_chunk_1099 = true := by rfl

private theorem p13_chk_1117 : checkDagTree 7 5 .nu rootTree p13_chunk_1117 = true := by rfl

private theorem p13_chk_1118 : checkDagTree 7 5 .nu rootTree p13_node_1118 = true :=
  checkDagTree_split p13_chk_1099 p13_chk_1117

private theorem p13_chk_1119 : checkDagTree 7 5 .nu rootTree p13_node_1119 = true :=
  checkDagTree_split p13_chk_1081 p13_chk_1118

private theorem p13_chk_1137 : checkDagTree 7 5 .nu rootTree p13_chunk_1137 = true := by rfl

private theorem p13_chk_1155 : checkDagTree 7 5 .nu rootTree p13_chunk_1155 = true := by rfl

private theorem p13_chk_1156 : checkDagTree 7 5 .nu rootTree p13_node_1156 = true :=
  checkDagTree_split p13_chk_1137 p13_chk_1155

private theorem p13_chk_1174 : checkDagTree 7 5 .nu rootTree p13_chunk_1174 = true := by rfl

private theorem p13_chk_1192 : checkDagTree 7 5 .nu rootTree p13_chunk_1192 = true := by rfl

private theorem p13_chk_1193 : checkDagTree 7 5 .nu rootTree p13_node_1193 = true :=
  checkDagTree_split p13_chk_1174 p13_chk_1192

private theorem p13_chk_1194 : checkDagTree 7 5 .nu rootTree p13_node_1194 = true :=
  checkDagTree_split p13_chk_1156 p13_chk_1193

private theorem p13_chk_1195 : checkDagTree 7 5 .nu rootTree p13_node_1195 = true :=
  checkDagTree_split p13_chk_1119 p13_chk_1194

private theorem p13_chk_1196 : checkDagTree 7 5 .nu rootTree p13_node_1196 = true :=
  checkDagTree_split p13_chk_1046 p13_chk_1195

private theorem p13_chk_1197 : checkDagTree 7 5 .nu rootTree p13_node_1197 = true :=
  checkDagTree_split p13_chk_897 p13_chk_1196

private theorem p13_chk_1198 : checkDagTree 7 5 .nu rootTree p13_node_1198 = true :=
  checkDagTree_split p13_chk_598 p13_chk_1197

theorem chk_part_13 : checkDagTree 7 5 .nu rootTree part_13 = true :=
  p13_chk_1198

end LeanC4PL.Exports.B7x5Draw1
