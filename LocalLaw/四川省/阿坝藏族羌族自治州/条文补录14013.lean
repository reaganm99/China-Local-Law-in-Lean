import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十一条（节选）　自治州、县（市）人民政府制定国土空间规划及有关专项规划，应当根据文物保护的需要，事先由自然资源等部门会同文物行政部门商定各级文物保护单位的保护措施，并纳入规划。
义务中的两项关联记录
-/
def check_af0ef165764b_11 : Rule :=
  ⟨"自治州、县（市）人民政府制定国土空间规划及有关专项规划，应当根据文物保护的需要，事先由自然资源等部门会同文物行政部门商定各级文物保护单位的保护措施，并纳入规划。", .duty, "根据文物保护的需要，事先由自然资源等部门会同文物行政部门商定各级文物保护单位的保护措施", "纳入规划"⟩
theorem rule_af0ef165764b_11 (e : Evidence)
    (hs : e.scope check_af0ef165764b_11.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_af0ef165764b_11 e = .both ↔
      e.recorded check_af0ef165764b_11.first = .yes ∧ e.recorded check_af0ef165764b_11.second = .yes :=
  complete_iff check_af0ef165764b_11 e hs hm
example : tests check_af0ef165764b_11 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十条（节选）　自治州、县（市）人民政府应当根据当地实际情况，明确相关管理措施，并向社会公布。
义务中的两项关联记录
-/
def check_16a9b8ecc40f_20 : Rule :=
  ⟨"自治州、县（市）人民政府应当根据当地实际情况，明确相关管理措施，并向社会公布。", .duty, "根据当地实际情况，明确相关管理措施", "向社会公布"⟩
theorem rule_16a9b8ecc40f_20 (e : Evidence)
    (hs : e.scope check_16a9b8ecc40f_20.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_16a9b8ecc40f_20 e = .both ↔
      e.recorded check_16a9b8ecc40f_20.first = .yes ∧ e.recorded check_16a9b8ecc40f_20.second = .yes :=
  complete_iff check_16a9b8ecc40f_20 e hs hm
example : tests check_16a9b8ecc40f_20 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
