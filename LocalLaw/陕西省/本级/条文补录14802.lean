import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第五十九条（节选）　中标人应当按照合同约定履行义务，完成中标项目。
同一义务下的连续要求记录
-/
def check_cea0dbc5abea_59 : Rule :=
  ⟨"中标人", ["按照合同约定履行义务", "完成中标项目"]⟩
theorem rule_cea0dbc5abea_59 (e : Evidence) :
    complete check_cea0dbc5abea_59 e = true ↔ e.sameCase = true ∧ e.context check_cea0dbc5abea_59.subject = .yes ∧
      (∃ a ∈ check_cea0dbc5abea_59.actions, documented check_cea0dbc5abea_59 e a = true) ∧
      ∀ a ∈ check_cea0dbc5abea_59.actions, e.applicable a = .no ∨ documented check_cea0dbc5abea_59 e a = true :=
  complete_iff check_cea0dbc5abea_59 e
set_option maxRecDepth 4096 in
example : tests check_cea0dbc5abea_59 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十九条（节选）　网络产品和服务提供者应当接受政府和社会的监督，配合有关部门依法实施涉及未成年人网络保护工作的监督检查，在显著位置公布投诉举报途径，及时处理公众投诉举报。
同一义务下的连续要求记录
-/
def check_22c5cd8c48b6_39 : Rule :=
  ⟨"网络产品和服务提供者", ["接受政府和社会的监督", "配合有关部门依法实施涉及未成年人网络保护工作的监督检查", "在显著位置公布投诉举报途径", "及时处理公众投诉举报"]⟩
theorem rule_22c5cd8c48b6_39 (e : Evidence) :
    complete check_22c5cd8c48b6_39 e = true ↔ e.sameCase = true ∧ e.context check_22c5cd8c48b6_39.subject = .yes ∧
      (∃ a ∈ check_22c5cd8c48b6_39.actions, documented check_22c5cd8c48b6_39 e a = true) ∧
      ∀ a ∈ check_22c5cd8c48b6_39.actions, e.applicable a = .no ∨ documented check_22c5cd8c48b6_39 e a = true :=
  complete_iff check_22c5cd8c48b6_39 e
set_option maxRecDepth 4096 in
example : tests check_22c5cd8c48b6_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第六条（节选）　统计机构、统计人员必须履行统计法律、法规规定的职责，对所报送的统计资料的真实性负责。
同一义务下的连续要求记录
-/
def check_6130e969ab9d_6 : Rule :=
  ⟨"统计机构、统计人员", ["履行统计法律、法规规定的职责", "对所报送的统计资料的真实性负责"]⟩
theorem rule_6130e969ab9d_6 (e : Evidence) :
    complete check_6130e969ab9d_6 e = true ↔ e.sameCase = true ∧ e.context check_6130e969ab9d_6.subject = .yes ∧
      (∃ a ∈ check_6130e969ab9d_6.actions, documented check_6130e969ab9d_6 e a = true) ∧
      ∀ a ∈ check_6130e969ab9d_6.actions, e.applicable a = .no ∨ documented check_6130e969ab9d_6 e a = true :=
  complete_iff check_6130e969ab9d_6 e
set_option maxRecDepth 4096 in
example : tests check_6130e969ab9d_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
