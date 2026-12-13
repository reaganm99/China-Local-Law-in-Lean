import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第六条（节选）　地方立法应当从本市实际出发，突出地方特色，适应本市经济社会发展和全面深化改革的要求。
应为事项正反记录核对
-/
def check_2171a2ca3155_6 : Rule :=
  ⟨"地方立法", .duty, "从本市实际出发，突出地方特色，适应本市经济社会发展和全面深化改革的要求"⟩
theorem rule_2171a2ca3155_6 (e : Evidence) :
    (review check_2171a2ca3155_6 e = present check_2171a2ca3155_6.mode ↔ eligible check_2171a2ca3155_6 e ∧
      e.confirms check_2171a2ca3155_6.conduct = .yes ∧ e.refutes check_2171a2ca3155_6.conduct = .no) ∧
    (review check_2171a2ca3155_6 e = absent check_2171a2ca3155_6.mode ↔ eligible check_2171a2ca3155_6 e ∧
      e.confirms check_2171a2ca3155_6.conduct = .no ∧ e.refutes check_2171a2ca3155_6.conduct = .yes) ∧
    (review check_2171a2ca3155_6 e = .conflict ↔ eligible check_2171a2ca3155_6 e ∧
      e.confirms check_2171a2ca3155_6.conduct = .yes ∧ e.refutes check_2171a2ca3155_6.conduct = .yes) :=
  outcomes check_2171a2ca3155_6 e
example : tests check_2171a2ca3155_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第三十四条（节选）　有关的专门委员会或者常务委员会工作机构应当就制定该地方性法规的必要性、可行性以及该地方性法规案中的主要问题进行审议或者审查，提出初审情况的报告和地方性法规草案初审修改稿，并在六个月内向主任会议报告。
应为事项正反记录核对
-/
def check_2171a2ca3155_34 : Rule :=
  ⟨"有关的专门委员会或者常务委员会工作机构", .duty, "就制定该地方性法规的必要性、可行性以及该地方性法规案中的主要问题进行审议或者审查，提出初审情况的报告和地方性法规草案初审修改稿，并在六个月内向主任会议报告"⟩
theorem rule_2171a2ca3155_34 (e : Evidence) :
    (review check_2171a2ca3155_34 e = present check_2171a2ca3155_34.mode ↔ eligible check_2171a2ca3155_34 e ∧
      e.confirms check_2171a2ca3155_34.conduct = .yes ∧ e.refutes check_2171a2ca3155_34.conduct = .no) ∧
    (review check_2171a2ca3155_34 e = absent check_2171a2ca3155_34.mode ↔ eligible check_2171a2ca3155_34 e ∧
      e.confirms check_2171a2ca3155_34.conduct = .no ∧ e.refutes check_2171a2ca3155_34.conduct = .yes) ∧
    (review check_2171a2ca3155_34 e = .conflict ↔ eligible check_2171a2ca3155_34 e ∧
      e.confirms check_2171a2ca3155_34.conduct = .yes ∧ e.refutes check_2171a2ca3155_34.conduct = .yes) :=
  outcomes check_2171a2ca3155_34 e
example : tests check_2171a2ca3155_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十二条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_2171a2ca3155_52 : Rule :=
  ⟨"地方性法规部分条文被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_2171a2ca3155_52 (e : Evidence) :
    (review check_2171a2ca3155_52 e = present check_2171a2ca3155_52.mode ↔ eligible check_2171a2ca3155_52 e ∧
      e.confirms check_2171a2ca3155_52.conduct = .yes ∧ e.refutes check_2171a2ca3155_52.conduct = .no) ∧
    (review check_2171a2ca3155_52 e = absent check_2171a2ca3155_52.mode ↔ eligible check_2171a2ca3155_52 e ∧
      e.confirms check_2171a2ca3155_52.conduct = .no ∧ e.refutes check_2171a2ca3155_52.conduct = .yes) ∧
    (review check_2171a2ca3155_52 e = .conflict ↔ eligible check_2171a2ca3155_52 e ∧
      e.confirms check_2171a2ca3155_52.conduct = .yes ∧ e.refutes check_2171a2ca3155_52.conduct = .yes) :=
  outcomes check_2171a2ca3155_52 e
example : tests check_2171a2ca3155_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第二十三条（节选）　保护和管理责任主体应当按照绿化养护技术规范对城市绿地进行养护管理，保持树木花草繁茂，绿化设施完好。
应为事项正反记录核对
-/
def check_49d37d16ddd2_23 : Rule :=
  ⟨"保护和管理责任主体", .duty, "按照绿化养护技术规范对城市绿地进行养护管理，保持树木花草繁茂，绿化设施完好"⟩
theorem rule_49d37d16ddd2_23 (e : Evidence) :
    (review check_49d37d16ddd2_23 e = present check_49d37d16ddd2_23.mode ↔ eligible check_49d37d16ddd2_23 e ∧
      e.confirms check_49d37d16ddd2_23.conduct = .yes ∧ e.refutes check_49d37d16ddd2_23.conduct = .no) ∧
    (review check_49d37d16ddd2_23 e = absent check_49d37d16ddd2_23.mode ↔ eligible check_49d37d16ddd2_23 e ∧
      e.confirms check_49d37d16ddd2_23.conduct = .no ∧ e.refutes check_49d37d16ddd2_23.conduct = .yes) ∧
    (review check_49d37d16ddd2_23 e = .conflict ↔ eligible check_49d37d16ddd2_23 e ∧
      e.confirms check_49d37d16ddd2_23.conduct = .yes ∧ e.refutes check_49d37d16ddd2_23.conduct = .yes) :=
  outcomes check_49d37d16ddd2_23 e
example : tests check_49d37d16ddd2_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_0abe56a7124d_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_0abe56a7124d_3 (e : Evidence) :
    (review check_0abe56a7124d_3 e = present check_0abe56a7124d_3.mode ↔ eligible check_0abe56a7124d_3 e ∧
      e.confirms check_0abe56a7124d_3.conduct = .yes ∧ e.refutes check_0abe56a7124d_3.conduct = .no) ∧
    (review check_0abe56a7124d_3 e = absent check_0abe56a7124d_3.mode ↔ eligible check_0abe56a7124d_3 e ∧
      e.confirms check_0abe56a7124d_3.conduct = .no ∧ e.refutes check_0abe56a7124d_3.conduct = .yes) ∧
    (review check_0abe56a7124d_3 e = .conflict ↔ eligible check_0abe56a7124d_3 e ∧
      e.confirms check_0abe56a7124d_3.conduct = .yes ∧ e.refutes check_0abe56a7124d_3.conduct = .yes) :=
  outcomes check_0abe56a7124d_3 e
example : tests check_0abe56a7124d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第十四条（节选）　水泥、石灰、砖瓦、陶瓷、玻璃、耐火材料等建材行业企业，应当加强精细化管理，采取集中收集处理等措施，严格控制粉尘和气态污染物的排放。
应为事项正反记录核对
-/
def check_0abe56a7124d_14 : Rule :=
  ⟨"水泥、石灰、砖瓦、陶瓷、玻璃、耐火材料等建材行业企业，", .duty, "加强精细化管理，采取集中收集处理等措施，严格控制粉尘和气态污染物的排放"⟩
theorem rule_0abe56a7124d_14 (e : Evidence) :
    (review check_0abe56a7124d_14 e = present check_0abe56a7124d_14.mode ↔ eligible check_0abe56a7124d_14 e ∧
      e.confirms check_0abe56a7124d_14.conduct = .yes ∧ e.refutes check_0abe56a7124d_14.conduct = .no) ∧
    (review check_0abe56a7124d_14 e = absent check_0abe56a7124d_14.mode ↔ eligible check_0abe56a7124d_14 e ∧
      e.confirms check_0abe56a7124d_14.conduct = .no ∧ e.refutes check_0abe56a7124d_14.conduct = .yes) ∧
    (review check_0abe56a7124d_14 e = .conflict ↔ eligible check_0abe56a7124d_14 e ∧
      e.confirms check_0abe56a7124d_14.conduct = .yes ∧ e.refutes check_0abe56a7124d_14.conduct = .yes) :=
  outcomes check_0abe56a7124d_14 e
example : tests check_0abe56a7124d_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
