import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十二条（节选）　商事主体应当按照国家规定的期限及时通过商事主体信用信息公示系统向登记机关报送年度报告及其他相关信息，并向社会公示。
同一义务下的连续要求记录
-/
def check_9722add26f57_52 : Rule :=
  ⟨"商事主体", ["按照国家规定的期限及时通过商事主体信用信息公示系统向登记机关报送年度报告及其他相关信息", "并向社会公示"]⟩
theorem rule_9722add26f57_52 (e : Evidence) :
    complete check_9722add26f57_52 e = true ↔ e.sameCase = true ∧ e.context check_9722add26f57_52.subject = .yes ∧
      (∃ a ∈ check_9722add26f57_52.actions, documented check_9722add26f57_52 e a = true) ∧
      ∀ a ∈ check_9722add26f57_52.actions, e.applicable a = .no ∨ documented check_9722add26f57_52 e a = true :=
  complete_iff check_9722add26f57_52 e
set_option maxRecDepth 4096 in
example : tests check_9722add26f57_52 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第十二条（节选）　各级人民政府教育行政部门、学校主管部门和学校应当制定教师继续教育计划，对教师进行多种形式的思想政治教育和业务培训工作。
同一义务下的连续要求记录
-/
def check_af53c6979373_12 : Rule :=
  ⟨"各级人民政府教育行政部门、学校主管部门和学校", ["制定教师继续教育计划", "对教师进行多种形式的思想政治教育和业务培训工作"]⟩
theorem rule_af53c6979373_12 (e : Evidence) :
    complete check_af53c6979373_12 e = true ↔ e.sameCase = true ∧ e.context check_af53c6979373_12.subject = .yes ∧
      (∃ a ∈ check_af53c6979373_12.actions, documented check_af53c6979373_12 e a = true) ∧
      ∀ a ∈ check_af53c6979373_12.actions, e.applicable a = .no ∨ documented check_af53c6979373_12 e a = true :=
  complete_iff check_af53c6979373_12 e
set_option maxRecDepth 4096 in
example : tests check_af53c6979373_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
