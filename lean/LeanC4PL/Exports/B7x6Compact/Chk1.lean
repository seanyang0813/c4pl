import LeanC4PL.Exports.B7x6Compact.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x6Compact
open Connect4 LeanC4PL

private theorem p1_chk_9 : checkDagTree 7 6 .mu rootTree p1_chunk_9 = true := by rfl

private theorem p1_chk_21 : checkDagTree 7 6 .mu rootTree p1_chunk_21 = true := by rfl

private theorem p1_chk_22 : checkDagTree 7 6 .mu rootTree p1_node_22 = true :=
  checkDagTree_split p1_chk_9 p1_chk_21

private theorem p1_chk_34 : checkDagTree 7 6 .mu rootTree p1_chunk_34 = true := by rfl

private theorem p1_chk_46 : checkDagTree 7 6 .mu rootTree p1_chunk_46 = true := by rfl

private theorem p1_chk_47 : checkDagTree 7 6 .mu rootTree p1_node_47 = true :=
  checkDagTree_split p1_chk_34 p1_chk_46

private theorem p1_chk_48 : checkDagTree 7 6 .mu rootTree p1_node_48 = true :=
  checkDagTree_split p1_chk_22 p1_chk_47

private theorem p1_chk_60 : checkDagTree 7 6 .mu rootTree p1_chunk_60 = true := by rfl

private theorem p1_chk_72 : checkDagTree 7 6 .mu rootTree p1_chunk_72 = true := by rfl

private theorem p1_chk_73 : checkDagTree 7 6 .mu rootTree p1_node_73 = true :=
  checkDagTree_split p1_chk_60 p1_chk_72

private theorem p1_chk_85 : checkDagTree 7 6 .mu rootTree p1_chunk_85 = true := by rfl

private theorem p1_chk_97 : checkDagTree 7 6 .mu rootTree p1_chunk_97 = true := by rfl

private theorem p1_chk_98 : checkDagTree 7 6 .mu rootTree p1_node_98 = true :=
  checkDagTree_split p1_chk_85 p1_chk_97

private theorem p1_chk_99 : checkDagTree 7 6 .mu rootTree p1_node_99 = true :=
  checkDagTree_split p1_chk_73 p1_chk_98

private theorem p1_chk_100 : checkDagTree 7 6 .mu rootTree p1_node_100 = true :=
  checkDagTree_split p1_chk_48 p1_chk_99

private theorem p1_chk_110 : checkDagTree 7 6 .mu rootTree p1_chunk_110 = true := by rfl

private theorem p1_chk_122 : checkDagTree 7 6 .mu rootTree p1_chunk_122 = true := by rfl

private theorem p1_chk_123 : checkDagTree 7 6 .mu rootTree p1_node_123 = true :=
  checkDagTree_split p1_chk_110 p1_chk_122

private theorem p1_chk_135 : checkDagTree 7 6 .mu rootTree p1_chunk_135 = true := by rfl

private theorem p1_chk_147 : checkDagTree 7 6 .mu rootTree p1_chunk_147 = true := by rfl

private theorem p1_chk_148 : checkDagTree 7 6 .mu rootTree p1_node_148 = true :=
  checkDagTree_split p1_chk_135 p1_chk_147

private theorem p1_chk_149 : checkDagTree 7 6 .mu rootTree p1_node_149 = true :=
  checkDagTree_split p1_chk_123 p1_chk_148

private theorem p1_chk_161 : checkDagTree 7 6 .mu rootTree p1_chunk_161 = true := by rfl

private theorem p1_chk_173 : checkDagTree 7 6 .mu rootTree p1_chunk_173 = true := by rfl

private theorem p1_chk_174 : checkDagTree 7 6 .mu rootTree p1_node_174 = true :=
  checkDagTree_split p1_chk_161 p1_chk_173

private theorem p1_chk_186 : checkDagTree 7 6 .mu rootTree p1_chunk_186 = true := by rfl

private theorem p1_chk_198 : checkDagTree 7 6 .mu rootTree p1_chunk_198 = true := by rfl

private theorem p1_chk_199 : checkDagTree 7 6 .mu rootTree p1_node_199 = true :=
  checkDagTree_split p1_chk_186 p1_chk_198

private theorem p1_chk_200 : checkDagTree 7 6 .mu rootTree p1_node_200 = true :=
  checkDagTree_split p1_chk_174 p1_chk_199

private theorem p1_chk_201 : checkDagTree 7 6 .mu rootTree p1_node_201 = true :=
  checkDagTree_split p1_chk_149 p1_chk_200

private theorem p1_chk_202 : checkDagTree 7 6 .mu rootTree p1_node_202 = true :=
  checkDagTree_split p1_chk_100 p1_chk_201

private theorem p1_chk_212 : checkDagTree 7 6 .mu rootTree p1_chunk_212 = true := by rfl

private theorem p1_chk_224 : checkDagTree 7 6 .mu rootTree p1_chunk_224 = true := by rfl

private theorem p1_chk_225 : checkDagTree 7 6 .mu rootTree p1_node_225 = true :=
  checkDagTree_split p1_chk_212 p1_chk_224

private theorem p1_chk_237 : checkDagTree 7 6 .mu rootTree p1_chunk_237 = true := by rfl

private theorem p1_chk_249 : checkDagTree 7 6 .mu rootTree p1_chunk_249 = true := by rfl

private theorem p1_chk_250 : checkDagTree 7 6 .mu rootTree p1_node_250 = true :=
  checkDagTree_split p1_chk_237 p1_chk_249

private theorem p1_chk_251 : checkDagTree 7 6 .mu rootTree p1_node_251 = true :=
  checkDagTree_split p1_chk_225 p1_chk_250

private theorem p1_chk_263 : checkDagTree 7 6 .mu rootTree p1_chunk_263 = true := by rfl

private theorem p1_chk_275 : checkDagTree 7 6 .mu rootTree p1_chunk_275 = true := by rfl

private theorem p1_chk_276 : checkDagTree 7 6 .mu rootTree p1_node_276 = true :=
  checkDagTree_split p1_chk_263 p1_chk_275

private theorem p1_chk_288 : checkDagTree 7 6 .mu rootTree p1_chunk_288 = true := by rfl

private theorem p1_chk_300 : checkDagTree 7 6 .mu rootTree p1_chunk_300 = true := by rfl

private theorem p1_chk_301 : checkDagTree 7 6 .mu rootTree p1_node_301 = true :=
  checkDagTree_split p1_chk_288 p1_chk_300

private theorem p1_chk_302 : checkDagTree 7 6 .mu rootTree p1_node_302 = true :=
  checkDagTree_split p1_chk_276 p1_chk_301

private theorem p1_chk_303 : checkDagTree 7 6 .mu rootTree p1_node_303 = true :=
  checkDagTree_split p1_chk_251 p1_chk_302

private theorem p1_chk_315 : checkDagTree 7 6 .mu rootTree p1_chunk_315 = true := by rfl

private theorem p1_chk_327 : checkDagTree 7 6 .mu rootTree p1_chunk_327 = true := by rfl

private theorem p1_chk_328 : checkDagTree 7 6 .mu rootTree p1_node_328 = true :=
  checkDagTree_split p1_chk_315 p1_chk_327

private theorem p1_chk_340 : checkDagTree 7 6 .mu rootTree p1_chunk_340 = true := by rfl

private theorem p1_chk_352 : checkDagTree 7 6 .mu rootTree p1_chunk_352 = true := by rfl

private theorem p1_chk_353 : checkDagTree 7 6 .mu rootTree p1_node_353 = true :=
  checkDagTree_split p1_chk_340 p1_chk_352

private theorem p1_chk_354 : checkDagTree 7 6 .mu rootTree p1_node_354 = true :=
  checkDagTree_split p1_chk_328 p1_chk_353

private theorem p1_chk_366 : checkDagTree 7 6 .mu rootTree p1_chunk_366 = true := by rfl

private theorem p1_chk_378 : checkDagTree 7 6 .mu rootTree p1_chunk_378 = true := by rfl

private theorem p1_chk_379 : checkDagTree 7 6 .mu rootTree p1_node_379 = true :=
  checkDagTree_split p1_chk_366 p1_chk_378

private theorem p1_chk_391 : checkDagTree 7 6 .mu rootTree p1_chunk_391 = true := by rfl

private theorem p1_chk_403 : checkDagTree 7 6 .mu rootTree p1_chunk_403 = true := by rfl

private theorem p1_chk_404 : checkDagTree 7 6 .mu rootTree p1_node_404 = true :=
  checkDagTree_split p1_chk_391 p1_chk_403

private theorem p1_chk_405 : checkDagTree 7 6 .mu rootTree p1_node_405 = true :=
  checkDagTree_split p1_chk_379 p1_chk_404

private theorem p1_chk_406 : checkDagTree 7 6 .mu rootTree p1_node_406 = true :=
  checkDagTree_split p1_chk_354 p1_chk_405

private theorem p1_chk_407 : checkDagTree 7 6 .mu rootTree p1_node_407 = true :=
  checkDagTree_split p1_chk_303 p1_chk_406

private theorem p1_chk_408 : checkDagTree 7 6 .mu rootTree p1_node_408 = true :=
  checkDagTree_split p1_chk_202 p1_chk_407

theorem chk_part_1 : checkDagTree 7 6 .mu rootTree part_1 = true :=
  p1_chk_408

end LeanC4PL.Exports.B7x6Compact
