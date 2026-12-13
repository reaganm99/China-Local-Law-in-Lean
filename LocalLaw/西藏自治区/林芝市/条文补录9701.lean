import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第十四条（节选）　常务委员会举行会议七日前，常务委员会办事机构应当将举行会议的日期和建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员及有关部门，并在五日前提供有关会议材料。
应为事项正反记录核对
-/
def check_31051b4ec6b7_14 : Rule :=
  ⟨"常务委员会举行会议七日前，常务委员会办事机构", .duty, "将举行会议的日期和建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员及有关部门，并在五日前提供有关会议材料"⟩
theorem rule_31051b4ec6b7_14 (e : Evidence) :
    (review check_31051b4ec6b7_14 e = present check_31051b4ec6b7_14.mode ↔ eligible check_31051b4ec6b7_14 e ∧
      e.confirms check_31051b4ec6b7_14.conduct = .yes ∧ e.refutes check_31051b4ec6b7_14.conduct = .no) ∧
    (review check_31051b4ec6b7_14 e = absent check_31051b4ec6b7_14.mode ↔ eligible check_31051b4ec6b7_14 e ∧
      e.confirms check_31051b4ec6b7_14.conduct = .no ∧ e.refutes check_31051b4ec6b7_14.conduct = .yes) ∧
    (review check_31051b4ec6b7_14 e = .conflict ↔ eligible check_31051b4ec6b7_14 e ∧
      e.confirms check_31051b4ec6b7_14.conduct = .yes ∧ e.refutes check_31051b4ec6b7_14.conduct = .yes) :=
  outcomes check_31051b4ec6b7_14 e
example : tests check_31051b4ec6b7_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十条（节选）　各项工作报告应当在会议举行前印发代表。
应为事项正反记录核对
-/
def check_bbf407120c28_40 : Rule :=
  ⟨"各项工作报告", .duty, "在会议举行前印发代表"⟩
theorem rule_bbf407120c28_40 (e : Evidence) :
    (review check_bbf407120c28_40 e = present check_bbf407120c28_40.mode ↔ eligible check_bbf407120c28_40 e ∧
      e.confirms check_bbf407120c28_40.conduct = .yes ∧ e.refutes check_bbf407120c28_40.conduct = .no) ∧
    (review check_bbf407120c28_40 e = absent check_bbf407120c28_40.mode ↔ eligible check_bbf407120c28_40 e ∧
      e.confirms check_bbf407120c28_40.conduct = .no ∧ e.refutes check_bbf407120c28_40.conduct = .yes) ∧
    (review check_bbf407120c28_40 e = .conflict ↔ eligible check_bbf407120c28_40 e ∧
      e.confirms check_bbf407120c28_40.conduct = .yes ∧ e.refutes check_bbf407120c28_40.conduct = .yes) :=
  outcomes check_bbf407120c28_40 e
example : tests check_bbf407120c28_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第五十条（节选）　各代表团审议议案和有关报告的时候，有关机关应当派负责人到会听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_bbf407120c28_50 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关机关", .duty, "派负责人到会听取意见，回答代表提出的询问"⟩
theorem rule_bbf407120c28_50 (e : Evidence) :
    (review check_bbf407120c28_50 e = present check_bbf407120c28_50.mode ↔ eligible check_bbf407120c28_50 e ∧
      e.confirms check_bbf407120c28_50.conduct = .yes ∧ e.refutes check_bbf407120c28_50.conduct = .no) ∧
    (review check_bbf407120c28_50 e = absent check_bbf407120c28_50.mode ↔ eligible check_bbf407120c28_50 e ∧
      e.confirms check_bbf407120c28_50.conduct = .no ∧ e.refutes check_bbf407120c28_50.conduct = .yes) ∧
    (review check_bbf407120c28_50 e = .conflict ↔ eligible check_bbf407120c28_50 e ∧
      e.confirms check_bbf407120c28_50.conduct = .yes ∧ e.refutes check_bbf407120c28_50.conduct = .yes) :=
  outcomes check_bbf407120c28_50 e
example : tests check_bbf407120c28_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第三条（节选）　出租房安全管理应当以人为本，坚持安全第一、源头预防、部门协同、属地管理、综合治理、公众参与的原则。
应为事项正反记录核对
-/
def check_f4fe4f2bf951_3 : Rule :=
  ⟨"出租房安全管理", .duty, "以人为本，坚持安全第一、源头预防、部门协同、属地管理、综合治理、公众参与的原则"⟩
theorem rule_f4fe4f2bf951_3 (e : Evidence) :
    (review check_f4fe4f2bf951_3 e = present check_f4fe4f2bf951_3.mode ↔ eligible check_f4fe4f2bf951_3 e ∧
      e.confirms check_f4fe4f2bf951_3.conduct = .yes ∧ e.refutes check_f4fe4f2bf951_3.conduct = .no) ∧
    (review check_f4fe4f2bf951_3 e = absent check_f4fe4f2bf951_3.mode ↔ eligible check_f4fe4f2bf951_3 e ∧
      e.confirms check_f4fe4f2bf951_3.conduct = .no ∧ e.refutes check_f4fe4f2bf951_3.conduct = .yes) ∧
    (review check_f4fe4f2bf951_3 e = .conflict ↔ eligible check_f4fe4f2bf951_3 e ∧
      e.confirms check_f4fe4f2bf951_3.conduct = .yes ∧ e.refutes check_f4fe4f2bf951_3.conduct = .yes) :=
  outcomes check_f4fe4f2bf951_3 e
example : tests check_f4fe4f2bf951_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_50e926db5f3d_56 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_50e926db5f3d_56 (e : Evidence) :
    (review check_50e926db5f3d_56 e = present check_50e926db5f3d_56.mode ↔ eligible check_50e926db5f3d_56 e ∧
      e.confirms check_50e926db5f3d_56.conduct = .yes ∧ e.refutes check_50e926db5f3d_56.conduct = .no) ∧
    (review check_50e926db5f3d_56 e = absent check_50e926db5f3d_56.mode ↔ eligible check_50e926db5f3d_56 e ∧
      e.confirms check_50e926db5f3d_56.conduct = .no ∧ e.refutes check_50e926db5f3d_56.conduct = .yes) ∧
    (review check_50e926db5f3d_56 e = .conflict ↔ eligible check_50e926db5f3d_56 e ∧
      e.confirms check_50e926db5f3d_56.conduct = .yes ∧ e.refutes check_50e926db5f3d_56.conduct = .yes) :=
  outcomes check_50e926db5f3d_56 e
example : tests check_50e926db5f3d_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
