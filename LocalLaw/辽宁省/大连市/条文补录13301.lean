import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市高质量发展提供法治保障。
同一义务下的连续要求记录
-/
def check_36c6976a8d08_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "为在中国式现代化进程中推进本市高质量发展提供法治保障"]⟩
theorem rule_36c6976a8d08_3 (e : Evidence) :
    complete check_36c6976a8d08_3 e = true ↔ e.sameCase = true ∧ e.context check_36c6976a8d08_3.subject = .yes ∧
      (∃ a ∈ check_36c6976a8d08_3.actions, documented check_36c6976a8d08_3 e a = true) ∧
      ∀ a ∈ check_36c6976a8d08_3.actions, e.applicable a = .no ∨ documented check_36c6976a8d08_3 e a = true :=
  complete_iff check_36c6976a8d08_3 e
set_option maxRecDepth 4096 in
example : tests check_36c6976a8d08_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十二条（节选）　有关部门应当根据华侨的合理请求，对其在本市继承遗产、接受遗赠和赠与提供必要的协助。
同一义务下的连续要求记录
-/
def check_54ae7fbd9045_22 : Rule :=
  ⟨"有关部门", ["根据华侨的合理请求", "对其在本市继承遗产、接受遗赠和赠与提供必要的协助"]⟩
theorem rule_54ae7fbd9045_22 (e : Evidence) :
    complete check_54ae7fbd9045_22 e = true ↔ e.sameCase = true ∧ e.context check_54ae7fbd9045_22.subject = .yes ∧
      (∃ a ∈ check_54ae7fbd9045_22.actions, documented check_54ae7fbd9045_22 e a = true) ∧
      ∀ a ∈ check_54ae7fbd9045_22.actions, e.applicable a = .no ∨ documented check_54ae7fbd9045_22 e a = true :=
  complete_iff check_54ae7fbd9045_22 e
set_option maxRecDepth 4096 in
example : tests check_54ae7fbd9045_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第二十二条（节选）　依据国家有关规定确定的本行政区域内的畜牧大县应当根据环境容量和土地承载力，编制种养循环发展规划，明确粪肥利用的目标、途径和任务，推动种植业和养殖业协调布局、循环发展。
同一义务下的连续要求记录
-/
def check_2ee7efad73e6_22 : Rule :=
  ⟨"依据国家有关规定确定的本行政区域内的畜牧大县", ["根据环境容量和土地承载力", "编制种养循环发展规划", "明确粪肥利用的目标、途径和任务", "推动种植业和养殖业协调布局、循环发展"]⟩
theorem rule_2ee7efad73e6_22 (e : Evidence) :
    complete check_2ee7efad73e6_22 e = true ↔ e.sameCase = true ∧ e.context check_2ee7efad73e6_22.subject = .yes ∧
      (∃ a ∈ check_2ee7efad73e6_22.actions, documented check_2ee7efad73e6_22 e a = true) ∧
      ∀ a ∈ check_2ee7efad73e6_22.actions, e.applicable a = .no ∨ documented check_2ee7efad73e6_22 e a = true :=
  complete_iff check_2ee7efad73e6_22 e
set_option maxRecDepth 4096 in
example : tests check_2ee7efad73e6_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
