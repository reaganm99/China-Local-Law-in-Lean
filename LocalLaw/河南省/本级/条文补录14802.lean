import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第六十一条（节选）　省、设区的市人民政府以及可能发生重污染天气的县级人民政府应当制定重污染天气应对预案，向社会公布并向上一级人民政府生态环境主管部门备案。
同一义务下的连续要求记录
-/
def check_770015c23e98_61 : Rule :=
  ⟨"省、设区的市人民政府以及可能发生重污染天气的县级人民政府", ["制定重污染天气应对预案", "向社会公布并向上一级人民政府生态环境主管部门备案"]⟩
theorem rule_770015c23e98_61 (e : Evidence) :
    complete check_770015c23e98_61 e = true ↔ e.sameCase = true ∧ e.context check_770015c23e98_61.subject = .yes ∧
      (∃ a ∈ check_770015c23e98_61.actions, documented check_770015c23e98_61 e a = true) ∧
      ∀ a ∈ check_770015c23e98_61.actions, e.applicable a = .no ∨ documented check_770015c23e98_61 e a = true :=
  complete_iff check_770015c23e98_61 e
set_option maxRecDepth 4096 in
example : tests check_770015c23e98_61 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第十二条（节选）　督学应当服从教育督导机构的管理，认真履行经常性督导职责，按时完成督导工作。
同一义务下的连续要求记录
-/
def check_7fe741706a5f_12 : Rule :=
  ⟨"督学", ["服从教育督导机构的管理", "认真履行经常性督导职责", "按时完成督导工作"]⟩
theorem rule_7fe741706a5f_12 (e : Evidence) :
    complete check_7fe741706a5f_12 e = true ↔ e.sameCase = true ∧ e.context check_7fe741706a5f_12.subject = .yes ∧
      (∃ a ∈ check_7fe741706a5f_12.actions, documented check_7fe741706a5f_12 e a = true) ∧
      ∀ a ∈ check_7fe741706a5f_12.actions, e.applicable a = .no ∨ documented check_7fe741706a5f_12 e a = true :=
  complete_iff check_7fe741706a5f_12 e
set_option maxRecDepth 4096 in
example : tests check_7fe741706a5f_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第三条（节选）　国家机关、社会、学校和家庭应当教育和帮助未成年人维护自身合法权益，增强自我保护的意识和能力。
同一义务下的连续要求记录
-/
def check_fdb00678f43a_3 : Rule :=
  ⟨"国家机关、社会、学校和家庭", ["教育和帮助未成年人维护自身合法权益", "增强自我保护的意识和能力"]⟩
theorem rule_fdb00678f43a_3 (e : Evidence) :
    complete check_fdb00678f43a_3 e = true ↔ e.sameCase = true ∧ e.context check_fdb00678f43a_3.subject = .yes ∧
      (∃ a ∈ check_fdb00678f43a_3.actions, documented check_fdb00678f43a_3 e a = true) ∧
      ∀ a ∈ check_fdb00678f43a_3.actions, e.applicable a = .no ∨ documented check_fdb00678f43a_3 e a = true :=
  complete_iff check_fdb00678f43a_3 e
set_option maxRecDepth 4096 in
example : tests check_fdb00678f43a_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十五条（节选）　全社会应当树立关心、爱护未成年人的良好风尚，保护未成年人合法权益，优化未成年人成长环境。
同一义务下的连续要求记录
-/
def check_fdb00678f43a_25 : Rule :=
  ⟨"全社会", ["树立关心、爱护未成年人的良好风尚", "保护未成年人合法权益", "优化未成年人成长环境"]⟩
theorem rule_fdb00678f43a_25 (e : Evidence) :
    complete check_fdb00678f43a_25 e = true ↔ e.sameCase = true ∧ e.context check_fdb00678f43a_25.subject = .yes ∧
      (∃ a ∈ check_fdb00678f43a_25.actions, documented check_fdb00678f43a_25 e a = true) ∧
      ∀ a ∈ check_fdb00678f43a_25.actions, e.applicable a = .no ∨ documented check_fdb00678f43a_25 e a = true :=
  complete_iff check_fdb00678f43a_25 e
set_option maxRecDepth 4096 in
example : tests check_fdb00678f43a_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第二十九条（节选）　档案馆和机关、团体、企业事业单位以及其他组织委托档案服务应当依法进行，对受托方的服务进行全程指导和监督，确保档案安全和服务质量。
同一义务下的连续要求记录
-/
def check_072672fd3846_29 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织委托档案服务", ["依法进行", "对受托方的服务进行全程指导和监督", "确保档案安全和服务质量"]⟩
theorem rule_072672fd3846_29 (e : Evidence) :
    complete check_072672fd3846_29 e = true ↔ e.sameCase = true ∧ e.context check_072672fd3846_29.subject = .yes ∧
      (∃ a ∈ check_072672fd3846_29.actions, documented check_072672fd3846_29 e a = true) ∧
      ∀ a ∈ check_072672fd3846_29.actions, e.applicable a = .no ∨ documented check_072672fd3846_29 e a = true :=
  complete_iff check_072672fd3846_29 e
set_option maxRecDepth 4096 in
example : tests check_072672fd3846_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二十二条（节选）　房产交易必须标注实际建筑面积和使用面积，并按照国家和省有关面积结算方式的规定结算。
同一义务下的连续要求记录
-/
def check_12406aee531a_22 : Rule :=
  ⟨"房产交易", ["标注实际建筑面积和使用面积", "并按照国家和省有关面积结算方式的规定结算"]⟩
theorem rule_12406aee531a_22 (e : Evidence) :
    complete check_12406aee531a_22 e = true ↔ e.sameCase = true ∧ e.context check_12406aee531a_22.subject = .yes ∧
      (∃ a ∈ check_12406aee531a_22.actions, documented check_12406aee531a_22 e a = true) ∧
      ∀ a ∈ check_12406aee531a_22.actions, e.applicable a = .no ∨ documented check_12406aee531a_22 e a = true :=
  complete_iff check_12406aee531a_22 e
set_option maxRecDepth 4096 in
example : tests check_12406aee531a_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
