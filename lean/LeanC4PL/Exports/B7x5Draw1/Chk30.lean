import LeanC4PL.Exports.B7x5Draw1.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x5Draw1
open Connect4 LeanC4PL

private theorem p30_chk_15 : checkDagTree 7 5 .nu rootTree p30_chunk_15 = true := by rfl

private theorem p30_chk_33 : checkDagTree 7 5 .nu rootTree p30_chunk_33 = true := by rfl

private theorem p30_chk_34 : checkDagTree 7 5 .nu rootTree p30_node_34 = true :=
  checkDagTree_split p30_chk_15 p30_chk_33

private theorem p30_chk_52 : checkDagTree 7 5 .nu rootTree p30_chunk_52 = true := by rfl

private theorem p30_chk_70 : checkDagTree 7 5 .nu rootTree p30_chunk_70 = true := by rfl

private theorem p30_chk_71 : checkDagTree 7 5 .nu rootTree p30_node_71 = true :=
  checkDagTree_split p30_chk_52 p30_chk_70

private theorem p30_chk_72 : checkDagTree 7 5 .nu rootTree p30_node_72 = true :=
  checkDagTree_split p30_chk_34 p30_chk_71

private theorem p30_chk_88 : checkDagTree 7 5 .nu rootTree p30_chunk_88 = true := by rfl

private theorem p30_chk_106 : checkDagTree 7 5 .nu rootTree p30_chunk_106 = true := by rfl

private theorem p30_chk_107 : checkDagTree 7 5 .nu rootTree p30_node_107 = true :=
  checkDagTree_split p30_chk_88 p30_chk_106

private theorem p30_chk_125 : checkDagTree 7 5 .nu rootTree p30_chunk_125 = true := by rfl

private theorem p30_chk_143 : checkDagTree 7 5 .nu rootTree p30_chunk_143 = true := by rfl

private theorem p30_chk_144 : checkDagTree 7 5 .nu rootTree p30_node_144 = true :=
  checkDagTree_split p30_chk_125 p30_chk_143

private theorem p30_chk_145 : checkDagTree 7 5 .nu rootTree p30_node_145 = true :=
  checkDagTree_split p30_chk_107 p30_chk_144

private theorem p30_chk_146 : checkDagTree 7 5 .nu rootTree p30_node_146 = true :=
  checkDagTree_split p30_chk_72 p30_chk_145

private theorem p30_chk_162 : checkDagTree 7 5 .nu rootTree p30_chunk_162 = true := by rfl

private theorem p30_chk_180 : checkDagTree 7 5 .nu rootTree p30_chunk_180 = true := by rfl

private theorem p30_chk_181 : checkDagTree 7 5 .nu rootTree p30_node_181 = true :=
  checkDagTree_split p30_chk_162 p30_chk_180

private theorem p30_chk_199 : checkDagTree 7 5 .nu rootTree p30_chunk_199 = true := by rfl

private theorem p30_chk_217 : checkDagTree 7 5 .nu rootTree p30_chunk_217 = true := by rfl

private theorem p30_chk_218 : checkDagTree 7 5 .nu rootTree p30_node_218 = true :=
  checkDagTree_split p30_chk_199 p30_chk_217

private theorem p30_chk_219 : checkDagTree 7 5 .nu rootTree p30_node_219 = true :=
  checkDagTree_split p30_chk_181 p30_chk_218

private theorem p30_chk_237 : checkDagTree 7 5 .nu rootTree p30_chunk_237 = true := by rfl

private theorem p30_chk_255 : checkDagTree 7 5 .nu rootTree p30_chunk_255 = true := by rfl

private theorem p30_chk_256 : checkDagTree 7 5 .nu rootTree p30_node_256 = true :=
  checkDagTree_split p30_chk_237 p30_chk_255

private theorem p30_chk_274 : checkDagTree 7 5 .nu rootTree p30_chunk_274 = true := by rfl

private theorem p30_chk_292 : checkDagTree 7 5 .nu rootTree p30_chunk_292 = true := by rfl

private theorem p30_chk_293 : checkDagTree 7 5 .nu rootTree p30_node_293 = true :=
  checkDagTree_split p30_chk_274 p30_chk_292

private theorem p30_chk_294 : checkDagTree 7 5 .nu rootTree p30_node_294 = true :=
  checkDagTree_split p30_chk_256 p30_chk_293

private theorem p30_chk_295 : checkDagTree 7 5 .nu rootTree p30_node_295 = true :=
  checkDagTree_split p30_chk_219 p30_chk_294

private theorem p30_chk_296 : checkDagTree 7 5 .nu rootTree p30_node_296 = true :=
  checkDagTree_split p30_chk_146 p30_chk_295

private theorem p30_chk_312 : checkDagTree 7 5 .nu rootTree p30_chunk_312 = true := by rfl

private theorem p30_chk_330 : checkDagTree 7 5 .nu rootTree p30_chunk_330 = true := by rfl

private theorem p30_chk_331 : checkDagTree 7 5 .nu rootTree p30_node_331 = true :=
  checkDagTree_split p30_chk_312 p30_chk_330

private theorem p30_chk_349 : checkDagTree 7 5 .nu rootTree p30_chunk_349 = true := by rfl

private theorem p30_chk_367 : checkDagTree 7 5 .nu rootTree p30_chunk_367 = true := by rfl

private theorem p30_chk_368 : checkDagTree 7 5 .nu rootTree p30_node_368 = true :=
  checkDagTree_split p30_chk_349 p30_chk_367

private theorem p30_chk_369 : checkDagTree 7 5 .nu rootTree p30_node_369 = true :=
  checkDagTree_split p30_chk_331 p30_chk_368

private theorem p30_chk_387 : checkDagTree 7 5 .nu rootTree p30_chunk_387 = true := by rfl

private theorem p30_chk_405 : checkDagTree 7 5 .nu rootTree p30_chunk_405 = true := by rfl

private theorem p30_chk_406 : checkDagTree 7 5 .nu rootTree p30_node_406 = true :=
  checkDagTree_split p30_chk_387 p30_chk_405

private theorem p30_chk_424 : checkDagTree 7 5 .nu rootTree p30_chunk_424 = true := by rfl

private theorem p30_chk_442 : checkDagTree 7 5 .nu rootTree p30_chunk_442 = true := by rfl

private theorem p30_chk_443 : checkDagTree 7 5 .nu rootTree p30_node_443 = true :=
  checkDagTree_split p30_chk_424 p30_chk_442

private theorem p30_chk_444 : checkDagTree 7 5 .nu rootTree p30_node_444 = true :=
  checkDagTree_split p30_chk_406 p30_chk_443

private theorem p30_chk_445 : checkDagTree 7 5 .nu rootTree p30_node_445 = true :=
  checkDagTree_split p30_chk_369 p30_chk_444

private theorem p30_chk_461 : checkDagTree 7 5 .nu rootTree p30_chunk_461 = true := by rfl

private theorem p30_chk_479 : checkDagTree 7 5 .nu rootTree p30_chunk_479 = true := by rfl

private theorem p30_chk_480 : checkDagTree 7 5 .nu rootTree p30_node_480 = true :=
  checkDagTree_split p30_chk_461 p30_chk_479

private theorem p30_chk_498 : checkDagTree 7 5 .nu rootTree p30_chunk_498 = true := by rfl

private theorem p30_chk_516 : checkDagTree 7 5 .nu rootTree p30_chunk_516 = true := by rfl

private theorem p30_chk_517 : checkDagTree 7 5 .nu rootTree p30_node_517 = true :=
  checkDagTree_split p30_chk_498 p30_chk_516

private theorem p30_chk_518 : checkDagTree 7 5 .nu rootTree p30_node_518 = true :=
  checkDagTree_split p30_chk_480 p30_chk_517

private theorem p30_chk_536 : checkDagTree 7 5 .nu rootTree p30_chunk_536 = true := by rfl

private theorem p30_chk_554 : checkDagTree 7 5 .nu rootTree p30_chunk_554 = true := by rfl

private theorem p30_chk_555 : checkDagTree 7 5 .nu rootTree p30_node_555 = true :=
  checkDagTree_split p30_chk_536 p30_chk_554

private theorem p30_chk_573 : checkDagTree 7 5 .nu rootTree p30_chunk_573 = true := by rfl

private theorem p30_chk_591 : checkDagTree 7 5 .nu rootTree p30_chunk_591 = true := by rfl

private theorem p30_chk_592 : checkDagTree 7 5 .nu rootTree p30_node_592 = true :=
  checkDagTree_split p30_chk_573 p30_chk_591

private theorem p30_chk_593 : checkDagTree 7 5 .nu rootTree p30_node_593 = true :=
  checkDagTree_split p30_chk_555 p30_chk_592

private theorem p30_chk_594 : checkDagTree 7 5 .nu rootTree p30_node_594 = true :=
  checkDagTree_split p30_chk_518 p30_chk_593

private theorem p30_chk_595 : checkDagTree 7 5 .nu rootTree p30_node_595 = true :=
  checkDagTree_split p30_chk_445 p30_chk_594

private theorem p30_chk_596 : checkDagTree 7 5 .nu rootTree p30_node_596 = true :=
  checkDagTree_split p30_chk_296 p30_chk_595

private theorem p30_chk_612 : checkDagTree 7 5 .nu rootTree p30_chunk_612 = true := by rfl

private theorem p30_chk_630 : checkDagTree 7 5 .nu rootTree p30_chunk_630 = true := by rfl

private theorem p30_chk_631 : checkDagTree 7 5 .nu rootTree p30_node_631 = true :=
  checkDagTree_split p30_chk_612 p30_chk_630

private theorem p30_chk_649 : checkDagTree 7 5 .nu rootTree p30_chunk_649 = true := by rfl

private theorem p30_chk_667 : checkDagTree 7 5 .nu rootTree p30_chunk_667 = true := by rfl

private theorem p30_chk_668 : checkDagTree 7 5 .nu rootTree p30_node_668 = true :=
  checkDagTree_split p30_chk_649 p30_chk_667

private theorem p30_chk_669 : checkDagTree 7 5 .nu rootTree p30_node_669 = true :=
  checkDagTree_split p30_chk_631 p30_chk_668

private theorem p30_chk_687 : checkDagTree 7 5 .nu rootTree p30_chunk_687 = true := by rfl

private theorem p30_chk_705 : checkDagTree 7 5 .nu rootTree p30_chunk_705 = true := by rfl

private theorem p30_chk_706 : checkDagTree 7 5 .nu rootTree p30_node_706 = true :=
  checkDagTree_split p30_chk_687 p30_chk_705

private theorem p30_chk_724 : checkDagTree 7 5 .nu rootTree p30_chunk_724 = true := by rfl

private theorem p30_chk_742 : checkDagTree 7 5 .nu rootTree p30_chunk_742 = true := by rfl

private theorem p30_chk_743 : checkDagTree 7 5 .nu rootTree p30_node_743 = true :=
  checkDagTree_split p30_chk_724 p30_chk_742

private theorem p30_chk_744 : checkDagTree 7 5 .nu rootTree p30_node_744 = true :=
  checkDagTree_split p30_chk_706 p30_chk_743

private theorem p30_chk_745 : checkDagTree 7 5 .nu rootTree p30_node_745 = true :=
  checkDagTree_split p30_chk_669 p30_chk_744

private theorem p30_chk_761 : checkDagTree 7 5 .nu rootTree p30_chunk_761 = true := by rfl

private theorem p30_chk_779 : checkDagTree 7 5 .nu rootTree p30_chunk_779 = true := by rfl

private theorem p30_chk_780 : checkDagTree 7 5 .nu rootTree p30_node_780 = true :=
  checkDagTree_split p30_chk_761 p30_chk_779

private theorem p30_chk_798 : checkDagTree 7 5 .nu rootTree p30_chunk_798 = true := by rfl

private theorem p30_chk_816 : checkDagTree 7 5 .nu rootTree p30_chunk_816 = true := by rfl

private theorem p30_chk_817 : checkDagTree 7 5 .nu rootTree p30_node_817 = true :=
  checkDagTree_split p30_chk_798 p30_chk_816

private theorem p30_chk_818 : checkDagTree 7 5 .nu rootTree p30_node_818 = true :=
  checkDagTree_split p30_chk_780 p30_chk_817

private theorem p30_chk_836 : checkDagTree 7 5 .nu rootTree p30_chunk_836 = true := by rfl

private theorem p30_chk_854 : checkDagTree 7 5 .nu rootTree p30_chunk_854 = true := by rfl

private theorem p30_chk_855 : checkDagTree 7 5 .nu rootTree p30_node_855 = true :=
  checkDagTree_split p30_chk_836 p30_chk_854

private theorem p30_chk_873 : checkDagTree 7 5 .nu rootTree p30_chunk_873 = true := by rfl

private theorem p30_chk_891 : checkDagTree 7 5 .nu rootTree p30_chunk_891 = true := by rfl

private theorem p30_chk_892 : checkDagTree 7 5 .nu rootTree p30_node_892 = true :=
  checkDagTree_split p30_chk_873 p30_chk_891

private theorem p30_chk_893 : checkDagTree 7 5 .nu rootTree p30_node_893 = true :=
  checkDagTree_split p30_chk_855 p30_chk_892

private theorem p30_chk_894 : checkDagTree 7 5 .nu rootTree p30_node_894 = true :=
  checkDagTree_split p30_chk_818 p30_chk_893

private theorem p30_chk_895 : checkDagTree 7 5 .nu rootTree p30_node_895 = true :=
  checkDagTree_split p30_chk_745 p30_chk_894

private theorem p30_chk_911 : checkDagTree 7 5 .nu rootTree p30_chunk_911 = true := by rfl

private theorem p30_chk_929 : checkDagTree 7 5 .nu rootTree p30_chunk_929 = true := by rfl

private theorem p30_chk_930 : checkDagTree 7 5 .nu rootTree p30_node_930 = true :=
  checkDagTree_split p30_chk_911 p30_chk_929

private theorem p30_chk_948 : checkDagTree 7 5 .nu rootTree p30_chunk_948 = true := by rfl

private theorem p30_chk_966 : checkDagTree 7 5 .nu rootTree p30_chunk_966 = true := by rfl

private theorem p30_chk_967 : checkDagTree 7 5 .nu rootTree p30_node_967 = true :=
  checkDagTree_split p30_chk_948 p30_chk_966

private theorem p30_chk_968 : checkDagTree 7 5 .nu rootTree p30_node_968 = true :=
  checkDagTree_split p30_chk_930 p30_chk_967

private theorem p30_chk_986 : checkDagTree 7 5 .nu rootTree p30_chunk_986 = true := by rfl

private theorem p30_chk_1004 : checkDagTree 7 5 .nu rootTree p30_chunk_1004 = true := by rfl

private theorem p30_chk_1005 : checkDagTree 7 5 .nu rootTree p30_node_1005 = true :=
  checkDagTree_split p30_chk_986 p30_chk_1004

private theorem p30_chk_1023 : checkDagTree 7 5 .nu rootTree p30_chunk_1023 = true := by rfl

private theorem p30_chk_1041 : checkDagTree 7 5 .nu rootTree p30_chunk_1041 = true := by rfl

private theorem p30_chk_1042 : checkDagTree 7 5 .nu rootTree p30_node_1042 = true :=
  checkDagTree_split p30_chk_1023 p30_chk_1041

private theorem p30_chk_1043 : checkDagTree 7 5 .nu rootTree p30_node_1043 = true :=
  checkDagTree_split p30_chk_1005 p30_chk_1042

private theorem p30_chk_1044 : checkDagTree 7 5 .nu rootTree p30_node_1044 = true :=
  checkDagTree_split p30_chk_968 p30_chk_1043

private theorem p30_chk_1060 : checkDagTree 7 5 .nu rootTree p30_chunk_1060 = true := by rfl

private theorem p30_chk_1078 : checkDagTree 7 5 .nu rootTree p30_chunk_1078 = true := by rfl

private theorem p30_chk_1079 : checkDagTree 7 5 .nu rootTree p30_node_1079 = true :=
  checkDagTree_split p30_chk_1060 p30_chk_1078

private theorem p30_chk_1097 : checkDagTree 7 5 .nu rootTree p30_chunk_1097 = true := by rfl

private theorem p30_chk_1115 : checkDagTree 7 5 .nu rootTree p30_chunk_1115 = true := by rfl

private theorem p30_chk_1116 : checkDagTree 7 5 .nu rootTree p30_node_1116 = true :=
  checkDagTree_split p30_chk_1097 p30_chk_1115

private theorem p30_chk_1117 : checkDagTree 7 5 .nu rootTree p30_node_1117 = true :=
  checkDagTree_split p30_chk_1079 p30_chk_1116

private theorem p30_chk_1135 : checkDagTree 7 5 .nu rootTree p30_chunk_1135 = true := by rfl

private theorem p30_chk_1153 : checkDagTree 7 5 .nu rootTree p30_chunk_1153 = true := by rfl

private theorem p30_chk_1154 : checkDagTree 7 5 .nu rootTree p30_node_1154 = true :=
  checkDagTree_split p30_chk_1135 p30_chk_1153

private theorem p30_chk_1172 : checkDagTree 7 5 .nu rootTree p30_chunk_1172 = true := by rfl

private theorem p30_chk_1190 : checkDagTree 7 5 .nu rootTree p30_chunk_1190 = true := by rfl

private theorem p30_chk_1191 : checkDagTree 7 5 .nu rootTree p30_node_1191 = true :=
  checkDagTree_split p30_chk_1172 p30_chk_1190

private theorem p30_chk_1192 : checkDagTree 7 5 .nu rootTree p30_node_1192 = true :=
  checkDagTree_split p30_chk_1154 p30_chk_1191

private theorem p30_chk_1193 : checkDagTree 7 5 .nu rootTree p30_node_1193 = true :=
  checkDagTree_split p30_chk_1117 p30_chk_1192

private theorem p30_chk_1194 : checkDagTree 7 5 .nu rootTree p30_node_1194 = true :=
  checkDagTree_split p30_chk_1044 p30_chk_1193

private theorem p30_chk_1195 : checkDagTree 7 5 .nu rootTree p30_node_1195 = true :=
  checkDagTree_split p30_chk_895 p30_chk_1194

private theorem p30_chk_1196 : checkDagTree 7 5 .nu rootTree p30_node_1196 = true :=
  checkDagTree_split p30_chk_596 p30_chk_1195

theorem chk_part_30 : checkDagTree 7 5 .nu rootTree part_30 = true :=
  p30_chk_1196

end LeanC4PL.Exports.B7x5Draw1
