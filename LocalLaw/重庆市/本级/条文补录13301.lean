import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三条（节选）　市人民代表大会代表（以下简称代表）应当勤勉尽责，认真参与各项审议、表决和选举等活动，严格遵守会议纪律。
同一义务下的连续要求记录
-/
def check_d51fe30272d4_3 : Rule :=
  ⟨"市人民代表大会代表（以下简称代表）", ["勤勉尽责", "认真参与各项审议、表决和选举等活动", "严格遵守会议纪律"]⟩
theorem rule_d51fe30272d4_3 (e : Evidence) :
    complete check_d51fe30272d4_3 e = true ↔ e.sameCase = true ∧ e.context check_d51fe30272d4_3.subject = .yes ∧
      (∃ a ∈ check_d51fe30272d4_3.actions, documented check_d51fe30272d4_3 e a = true) ∧
      ∀ a ∈ check_d51fe30272d4_3.actions, e.applicable a = .no ∨ documented check_d51fe30272d4_3 e a = true :=
  complete_iff check_d51fe30272d4_3 e
set_option maxRecDepth 4096 in
example : tests check_d51fe30272d4_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为新时代新征程全面建设社会主义现代化新重庆提供法治保障。
同一义务下的连续要求记录
-/
def check_6e1533977beb_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "为新时代新征程全面建设社会主义现代化新重庆提供法治保障"]⟩
theorem rule_6e1533977beb_3 (e : Evidence) :
    complete check_6e1533977beb_3 e = true ↔ e.sameCase = true ∧ e.context check_6e1533977beb_3.subject = .yes ∧
      (∃ a ∈ check_6e1533977beb_3.actions, documented check_6e1533977beb_3 e a = true) ∧
      ∀ a ∈ check_6e1533977beb_3.actions, e.applicable a = .no ∨ documented check_6e1533977beb_3 e a = true :=
  complete_iff check_6e1533977beb_3 e
set_option maxRecDepth 4096 in
example : tests check_6e1533977beb_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十七条（节选）　国家机关、人民团体、企业事业单位等应当在清明节、“七一”、烈士纪念日、国庆节、“一一·二七”烈士殉难日等重要纪念日，组织开展红色宣传教育活动。
同一义务下的连续要求记录
-/
def check_460a103c8bc2_17 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位等", ["在清明节、“七一”、烈士纪念日、国庆节、“一一·二七”烈士殉难日等重要纪念日", "组织开展红色宣传教育活动"]⟩
theorem rule_460a103c8bc2_17 (e : Evidence) :
    complete check_460a103c8bc2_17 e = true ↔ e.sameCase = true ∧ e.context check_460a103c8bc2_17.subject = .yes ∧
      (∃ a ∈ check_460a103c8bc2_17.actions, documented check_460a103c8bc2_17 e a = true) ∧
      ∀ a ∈ check_460a103c8bc2_17.actions, e.applicable a = .no ∨ documented check_460a103c8bc2_17 e a = true :=
  complete_iff check_460a103c8bc2_17 e
set_option maxRecDepth 4096 in
example : tests check_460a103c8bc2_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第四条（节选）　非物质文化遗产保护、保存应当坚持政府主导、社会参与、保护优先、合理利用，注重其真实性、整体性和传承性。
同一义务下的连续要求记录
-/
def check_004e049e1fa0_4 : Rule :=
  ⟨"非物质文化遗产保护、保存", ["坚持政府主导、社会参与、保护优先、合理利用", "注重其真实性、整体性和传承性"]⟩
theorem rule_004e049e1fa0_4 (e : Evidence) :
    complete check_004e049e1fa0_4 e = true ↔ e.sameCase = true ∧ e.context check_004e049e1fa0_4.subject = .yes ∧
      (∃ a ∈ check_004e049e1fa0_4.actions, documented check_004e049e1fa0_4 e a = true) ∧
      ∀ a ∈ check_004e049e1fa0_4.actions, e.applicable a = .no ∨ documented check_004e049e1fa0_4 e a = true :=
  complete_iff check_004e049e1fa0_4 e
set_option maxRecDepth 4096 in
example : tests check_004e049e1fa0_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
