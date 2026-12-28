import LeanC4PL.Exports.B7x6Compact.Tree

set_option maxRecDepth 200000

namespace LeanC4PL.Exports.B7x6Compact
open Connect4 LeanC4PL

private theorem p6_chk_9 : checkDagTree 7 6 .mu rootTree p6_chunk_9 = true := by rfl

private theorem p6_chk_21 : checkDagTree 7 6 .mu rootTree p6_chunk_21 = true := by rfl

private theorem p6_chk_22 : checkDagTree 7 6 .mu rootTree p6_node_22 = true :=
  checkDagTree_split p6_chk_9 p6_chk_21

private theorem p6_chk_34 : checkDagTree 7 6 .mu rootTree p6_chunk_34 = true := by rfl

private theorem p6_chk_46 : checkDagTree 7 6 .mu rootTree p6_chunk_46 = true := by rfl

private theorem p6_chk_47 : checkDagTree 7 6 .mu rootTree p6_node_47 = true :=
  checkDagTree_split p6_chk_34 p6_chk_46

private theorem p6_chk_48 : checkDagTree 7 6 .mu rootTree p6_node_48 = true :=
  checkDagTree_split p6_chk_22 p6_chk_47

private theorem p6_chk_60 : checkDagTree 7 6 .mu rootTree p6_chunk_60 = true := by rfl

private theorem p6_chk_72 : checkDagTree 7 6 .mu rootTree p6_chunk_72 = true := by rfl

private theorem p6_chk_73 : checkDagTree 7 6 .mu rootTree p6_node_73 = true :=
  checkDagTree_split p6_chk_60 p6_chk_72

private theorem p6_chk_85 : checkDagTree 7 6 .mu rootTree p6_chunk_85 = true := by rfl

private theorem p6_chk_97 : checkDagTree 7 6 .mu rootTree p6_chunk_97 = true := by rfl

private theorem p6_chk_98 : checkDagTree 7 6 .mu rootTree p6_node_98 = true :=
  checkDagTree_split p6_chk_85 p6_chk_97

private theorem p6_chk_99 : checkDagTree 7 6 .mu rootTree p6_node_99 = true :=
  checkDagTree_split p6_chk_73 p6_chk_98

private theorem p6_chk_100 : checkDagTree 7 6 .mu rootTree p6_node_100 = true :=
  checkDagTree_split p6_chk_48 p6_chk_99

private theorem p6_chk_110 : checkDagTree 7 6 .mu rootTree p6_chunk_110 = true := by rfl

private theorem p6_chk_122 : checkDagTree 7 6 .mu rootTree p6_chunk_122 = true := by rfl

private theorem p6_chk_123 : checkDagTree 7 6 .mu rootTree p6_node_123 = true :=
  checkDagTree_split p6_chk_110 p6_chk_122

private theorem p6_chk_135 : checkDagTree 7 6 .mu rootTree p6_chunk_135 = true := by rfl

private theorem p6_chk_147 : checkDagTree 7 6 .mu rootTree p6_chunk_147 = true := by rfl

private theorem p6_chk_148 : checkDagTree 7 6 .mu rootTree p6_node_148 = true :=
  checkDagTree_split p6_chk_135 p6_chk_147

private theorem p6_chk_149 : checkDagTree 7 6 .mu rootTree p6_node_149 = true :=
  checkDagTree_split p6_chk_123 p6_chk_148

private theorem p6_chk_161 : checkDagTree 7 6 .mu rootTree p6_chunk_161 = true := by rfl

private theorem p6_chk_173 : checkDagTree 7 6 .mu rootTree p6_chunk_173 = true := by rfl

private theorem p6_chk_174 : checkDagTree 7 6 .mu rootTree p6_node_174 = true :=
  checkDagTree_split p6_chk_161 p6_chk_173

private theorem p6_chk_186 : checkDagTree 7 6 .mu rootTree p6_chunk_186 = true := by rfl

private theorem p6_chk_198 : checkDagTree 7 6 .mu rootTree p6_chunk_198 = true := by rfl

private theorem p6_chk_199 : checkDagTree 7 6 .mu rootTree p6_node_199 = true :=
  checkDagTree_split p6_chk_186 p6_chk_198

private theorem p6_chk_200 : checkDagTree 7 6 .mu rootTree p6_node_200 = true :=
  checkDagTree_split p6_chk_174 p6_chk_199

private theorem p6_chk_201 : checkDagTree 7 6 .mu rootTree p6_node_201 = true :=
  checkDagTree_split p6_chk_149 p6_chk_200

private theorem p6_chk_202 : checkDagTree 7 6 .mu rootTree p6_node_202 = true :=
  checkDagTree_split p6_chk_100 p6_chk_201

private theorem p6_chk_212 : checkDagTree 7 6 .mu rootTree p6_chunk_212 = true := by rfl

private theorem p6_chk_224 : checkDagTree 7 6 .mu rootTree p6_chunk_224 = true := by rfl

private theorem p6_chk_225 : checkDagTree 7 6 .mu rootTree p6_node_225 = true :=
  checkDagTree_split p6_chk_212 p6_chk_224

private theorem p6_chk_237 : checkDagTree 7 6 .mu rootTree p6_chunk_237 = true := by rfl

private theorem p6_chk_249 : checkDagTree 7 6 .mu rootTree p6_chunk_249 = true := by rfl

private theorem p6_chk_250 : checkDagTree 7 6 .mu rootTree p6_node_250 = true :=
  checkDagTree_split p6_chk_237 p6_chk_249

private theorem p6_chk_251 : checkDagTree 7 6 .mu rootTree p6_node_251 = true :=
  checkDagTree_split p6_chk_225 p6_chk_250

private theorem p6_chk_263 : checkDagTree 7 6 .mu rootTree p6_chunk_263 = true := by rfl

private theorem p6_chk_275 : checkDagTree 7 6 .mu rootTree p6_chunk_275 = true := by rfl

private theorem p6_chk_276 : checkDagTree 7 6 .mu rootTree p6_node_276 = true :=
  checkDagTree_split p6_chk_263 p6_chk_275

private theorem p6_chk_288 : checkDagTree 7 6 .mu rootTree p6_chunk_288 = true := by rfl

private theorem p6_chk_300 : checkDagTree 7 6 .mu rootTree p6_chunk_300 = true := by rfl

private theorem p6_chk_301 : checkDagTree 7 6 .mu rootTree p6_node_301 = true :=
  checkDagTree_split p6_chk_288 p6_chk_300

private theorem p6_chk_302 : checkDagTree 7 6 .mu rootTree p6_node_302 = true :=
  checkDagTree_split p6_chk_276 p6_chk_301

private theorem p6_chk_303 : checkDagTree 7 6 .mu rootTree p6_node_303 = true :=
  checkDagTree_split p6_chk_251 p6_chk_302

private theorem p6_chk_315 : checkDagTree 7 6 .mu rootTree p6_chunk_315 = true := by rfl

private theorem p6_chk_327 : checkDagTree 7 6 .mu rootTree p6_chunk_327 = true := by rfl

private theorem p6_chk_328 : checkDagTree 7 6 .mu rootTree p6_node_328 = true :=
  checkDagTree_split p6_chk_315 p6_chk_327

private theorem p6_chk_340 : checkDagTree 7 6 .mu rootTree p6_chunk_340 = true := by rfl

private theorem p6_chk_352 : checkDagTree 7 6 .mu rootTree p6_chunk_352 = true := by rfl

private theorem p6_chk_353 : checkDagTree 7 6 .mu rootTree p6_node_353 = true :=
  checkDagTree_split p6_chk_340 p6_chk_352

private theorem p6_chk_354 : checkDagTree 7 6 .mu rootTree p6_node_354 = true :=
  checkDagTree_split p6_chk_328 p6_chk_353

private theorem p6_chk_366 : checkDagTree 7 6 .mu rootTree p6_chunk_366 = true := by rfl

private theorem p6_chk_378 : checkDagTree 7 6 .mu rootTree p6_chunk_378 = true := by rfl

private theorem p6_chk_379 : checkDagTree 7 6 .mu rootTree p6_node_379 = true :=
  checkDagTree_split p6_chk_366 p6_chk_378

private theorem p6_chk_391 : checkDagTree 7 6 .mu rootTree p6_chunk_391 = true := by rfl

private theorem p6_chk_403 : checkDagTree 7 6 .mu rootTree p6_chunk_403 = true := by rfl

private theorem p6_chk_404 : checkDagTree 7 6 .mu rootTree p6_node_404 = true :=
  checkDagTree_split p6_chk_391 p6_chk_403

private theorem p6_chk_405 : checkDagTree 7 6 .mu rootTree p6_node_405 = true :=
  checkDagTree_split p6_chk_379 p6_chk_404

private theorem p6_chk_406 : checkDagTree 7 6 .mu rootTree p6_node_406 = true :=
  checkDagTree_split p6_chk_354 p6_chk_405

private theorem p6_chk_407 : checkDagTree 7 6 .mu rootTree p6_node_407 = true :=
  checkDagTree_split p6_chk_303 p6_chk_406

private theorem p6_chk_408 : checkDagTree 7 6 .mu rootTree p6_node_408 = true :=
  checkDagTree_split p6_chk_202 p6_chk_407

theorem chk_part_6 : checkDagTree 7 6 .mu rootTree part_6 = true :=
  p6_chk_408

end LeanC4PL.Exports.B7x6Compact
