import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第十八条（节选）　为了公共利益需要，市人民政府可以征收凤凰山公园内的建（构）筑物，并依法给予补偿。
选项中的两项关联记录
-/
def check_7f17e2c29315_18 : Rule :=
  ⟨"为了公共利益需要，市人民政府可以征收凤凰山公园内的建（构）筑物，并依法给予补偿。", .option, "征收凤凰山公园内的建（构）筑物", "依法给予补偿"⟩
theorem rule_7f17e2c29315_18 (e : Evidence)
    (hs : e.scope check_7f17e2c29315_18.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_7f17e2c29315_18 e = .optionTaken ↔
      e.recorded check_7f17e2c29315_18.first = .yes ∧ e.recorded check_7f17e2c29315_18.second = .yes :=
  complete_iff check_7f17e2c29315_18 e hs hm
example : tests check_7f17e2c29315_18 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
