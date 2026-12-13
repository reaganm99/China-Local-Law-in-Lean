import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第九条（节选）　沿海设区的市、县（市）海洋功能区划经批准后，由省海洋行政主管部门报国务院海洋行政主管部门备案。
备案报送路径与载明机关
-/
def check_67c069c82dd8_9 : Rule :=
  ⟨"沿海设区的市、县（市）海洋功能区划经批准后，由省海洋行政主管部门报", "国务院海洋行政主管部门", .department⟩
theorem rule_67c069c82dd8_9 (e : Evidence) :
    review check_67c069c82dd8_9 e = .matched ↔ confirmed check_67c069c82dd8_9 e :=
  matched_iff check_67c069c82dd8_9 e
example : tests check_67c069c82dd8_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第十四条（节选）　设区的市人民政府水行政主管部门依据省人民政府水行政主管部门下达的用水总量和用水效率控制指标，制定本行政区域内各县（市、区）用水总量和用水效率控制指标，并报省人民政府水行政主管部门备案。
备案报送路径与载明机关
-/
def check_353a25516855_14 : Rule :=
  ⟨"设区的市人民政府水行政主管部门依据省人民政府水行政主管部门下达的用水总量和用水效率控制指标，制定本行政区域内各县（市、区）用水总量和用水效率控制指标，并报", "省人民政府水行政主管部门", .department⟩
theorem rule_353a25516855_14 (e : Evidence) :
    review check_353a25516855_14 e = .matched ↔ confirmed check_353a25516855_14 e :=
  matched_iff check_353a25516855_14 e
example : tests check_353a25516855_14 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第二十一条（节选）　省人民政府有关行政部门和设区市、县（市、区）人民政府的处理结果，应当报稽察特派员办公室备案；
备案报送路径与载明机关
-/
def check_a0af615bae36_21 : Rule :=
  ⟨"省人民政府有关行政部门和设区市、县（市、区）人民政府的处理结果，应当报", "稽察特派员办公室", .office⟩
theorem rule_a0af615bae36_21 (e : Evidence) :
    review check_a0af615bae36_21 e = .matched ↔ confirmed check_a0af615bae36_21 e :=
  matched_iff check_a0af615bae36_21 e
example : tests check_a0af615bae36_21 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched] := by rfl

end LocalLaw.Supplement
