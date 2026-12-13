import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第三条（节选）　开展留守儿童关爱保护应当适应留守儿童身心健康发展的规律和特点，尊重留守儿童人格尊严，保护留守儿童隐私权和个人信息。
同一义务下的连续要求记录
-/
def check_641f3b59ba48_3 : Rule :=
  ⟨"开展留守儿童关爱保护", ["适应留守儿童身心健康发展的规律和特点", "尊重留守儿童人格尊严", "保护留守儿童隐私权和个人信息"]⟩
theorem rule_641f3b59ba48_3 (e : Evidence) :
    complete check_641f3b59ba48_3 e = true ↔ e.sameCase = true ∧ e.context check_641f3b59ba48_3.subject = .yes ∧
      (∃ a ∈ check_641f3b59ba48_3.actions, documented check_641f3b59ba48_3 e a = true) ∧
      ∀ a ∈ check_641f3b59ba48_3.actions, e.applicable a = .no ∨ documented check_641f3b59ba48_3 e a = true :=
  complete_iff check_641f3b59ba48_3 e
set_option maxRecDepth 4096 in
example : tests check_641f3b59ba48_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十六条（节选）　留守儿童的父母、被委托人、学校、幼儿园应当合理安排留守儿童学习、休息、娱乐和体育锻炼的时间，引导留守儿童合理使用手机等智能终端产品，预防沉迷网络。
同一义务下的连续要求记录
-/
def check_641f3b59ba48_16 : Rule :=
  ⟨"留守儿童的父母、被委托人、学校、幼儿园", ["合理安排留守儿童学习、休息、娱乐和体育锻炼的时间", "引导留守儿童合理使用手机等智能终端产品", "预防沉迷网络"]⟩
theorem rule_641f3b59ba48_16 (e : Evidence) :
    complete check_641f3b59ba48_16 e = true ↔ e.sameCase = true ∧ e.context check_641f3b59ba48_16.subject = .yes ∧
      (∃ a ∈ check_641f3b59ba48_16.actions, documented check_641f3b59ba48_16 e a = true) ∧
      ∀ a ∈ check_641f3b59ba48_16.actions, e.applicable a = .no ∨ documented check_641f3b59ba48_16 e a = true :=
  complete_iff check_641f3b59ba48_16 e
set_option maxRecDepth 4096 in
example : tests check_641f3b59ba48_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十三条（节选）　教育体育部门、学校、留守儿童的父母应当保障适龄留守儿童接受并完成义务教育，督促辍学的留守儿童返校就读。
同一义务下的连续要求记录
-/
def check_641f3b59ba48_23 : Rule :=
  ⟨"教育体育部门、学校、留守儿童的父母", ["保障适龄留守儿童接受并完成义务教育", "督促辍学的留守儿童返校就读"]⟩
theorem rule_641f3b59ba48_23 (e : Evidence) :
    complete check_641f3b59ba48_23 e = true ↔ e.sameCase = true ∧ e.context check_641f3b59ba48_23.subject = .yes ∧
      (∃ a ∈ check_641f3b59ba48_23.actions, documented check_641f3b59ba48_23 e a = true) ∧
      ∀ a ∈ check_641f3b59ba48_23.actions, e.applicable a = .no ∨ documented check_641f3b59ba48_23 e a = true :=
  complete_iff check_641f3b59ba48_23 e
set_option maxRecDepth 4096 in
example : tests check_641f3b59ba48_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第七条（节选）　城市规划的编制应当符合经济社会发展要求，体现地域文化、民族特色和时代风貌。
同一义务下的连续要求记录
-/
def check_e574ee3bd24c_7 : Rule :=
  ⟨"城市规划的编制", ["符合经济社会发展要求", "体现地域文化、民族特色和时代风貌"]⟩
theorem rule_e574ee3bd24c_7 (e : Evidence) :
    complete check_e574ee3bd24c_7 e = true ↔ e.sameCase = true ∧ e.context check_e574ee3bd24c_7.subject = .yes ∧
      (∃ a ∈ check_e574ee3bd24c_7.actions, documented check_e574ee3bd24c_7 e a = true) ∧
      ∀ a ∈ check_e574ee3bd24c_7.actions, e.applicable a = .no ∨ documented check_e574ee3bd24c_7 e a = true :=
  complete_iff check_e574ee3bd24c_7 e
set_option maxRecDepth 4096 in
example : tests check_e574ee3bd24c_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十九条（节选）　城市绿化应当因地制宜，优先选用适合本地自然条件的植物。
同一义务下的连续要求记录
-/
def check_e574ee3bd24c_29 : Rule :=
  ⟨"城市绿化", ["因地制宜", "优先选用适合本地自然条件的植物"]⟩
theorem rule_e574ee3bd24c_29 (e : Evidence) :
    complete check_e574ee3bd24c_29 e = true ↔ e.sameCase = true ∧ e.context check_e574ee3bd24c_29.subject = .yes ∧
      (∃ a ∈ check_e574ee3bd24c_29.actions, documented check_e574ee3bd24c_29 e a = true) ∧
      ∀ a ∈ check_e574ee3bd24c_29.actions, e.applicable a = .no ∨ documented check_e574ee3bd24c_29 e a = true :=
  complete_iff check_e574ee3bd24c_29 e
set_option maxRecDepth 4096 in
example : tests check_e574ee3bd24c_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
