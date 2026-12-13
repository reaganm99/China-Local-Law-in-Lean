import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三条（节选）　传统村落、民族村寨保护和利用应当遵循保护优先、科学规划、合理利用、可持续发展的原则，实行政府主导、村民自治、社会参与的工作机制。
同一义务下的连续要求记录
-/
def check_d877b82cdf5d_3 : Rule :=
  ⟨"传统村落、民族村寨保护和利用", ["遵循保护优先、科学规划、合理利用、可持续发展的原则", "实行政府主导、村民自治、社会参与的工作机制"]⟩
theorem rule_d877b82cdf5d_3 (e : Evidence) :
    complete check_d877b82cdf5d_3 e = true ↔ e.sameCase = true ∧ e.context check_d877b82cdf5d_3.subject = .yes ∧
      (∃ a ∈ check_d877b82cdf5d_3.actions, documented check_d877b82cdf5d_3 e a = true) ∧
      ∀ a ∈ check_d877b82cdf5d_3.actions, e.applicable a = .no ∨ documented check_d877b82cdf5d_3 e a = true :=
  complete_iff check_d877b82cdf5d_3 e
set_option maxRecDepth 4096 in
example : tests check_d877b82cdf5d_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第三条（节选）　爱国卫生工作应当坚持中国共产党的领导，坚持以人民健康为中心，遵循政府主导、部门协作、全民参与、预防为主、综合治理的原则。
同一义务下的连续要求记录
-/
def check_5dcd7165284e_3 : Rule :=
  ⟨"爱国卫生工作", ["坚持中国共产党的领导", "坚持以人民健康为中心", "遵循政府主导、部门协作、全民参与、预防为主、综合治理的原则"]⟩
theorem rule_5dcd7165284e_3 (e : Evidence) :
    complete check_5dcd7165284e_3 e = true ↔ e.sameCase = true ∧ e.context check_5dcd7165284e_3.subject = .yes ∧
      (∃ a ∈ check_5dcd7165284e_3.actions, documented check_5dcd7165284e_3 e a = true) ∧
      ∀ a ∈ check_5dcd7165284e_3.actions, e.applicable a = .no ∨ documented check_5dcd7165284e_3 e a = true :=
  complete_iff check_5dcd7165284e_3 e
set_option maxRecDepth 4096 in
example : tests check_5dcd7165284e_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第七条（节选）　每年四月全州应当集中宣传爱国卫生知识，组织开展全国爱国卫生月活动。
同一义务下的连续要求记录
-/
def check_5dcd7165284e_7 : Rule :=
  ⟨"每年四月全州", ["集中宣传爱国卫生知识", "组织开展全国爱国卫生月活动"]⟩
theorem rule_5dcd7165284e_7 (e : Evidence) :
    complete check_5dcd7165284e_7 e = true ↔ e.sameCase = true ∧ e.context check_5dcd7165284e_7.subject = .yes ∧
      (∃ a ∈ check_5dcd7165284e_7.actions, documented check_5dcd7165284e_7 e a = true) ∧
      ∀ a ∈ check_5dcd7165284e_7.actions, e.applicable a = .no ∨ documented check_5dcd7165284e_7 e a = true :=
  complete_iff check_5dcd7165284e_7 e
set_option maxRecDepth 4096 in
example : tests check_5dcd7165284e_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十六条（节选）　州、县（市）爱卫会应当推进爱国卫生信息化建设，建立爱国卫生基础数据系统，推进信息共享。
同一义务下的连续要求记录
-/
def check_5dcd7165284e_26 : Rule :=
  ⟨"州、县（市）爱卫会", ["推进爱国卫生信息化建设", "建立爱国卫生基础数据系统", "推进信息共享"]⟩
theorem rule_5dcd7165284e_26 (e : Evidence) :
    complete check_5dcd7165284e_26 e = true ↔ e.sameCase = true ∧ e.context check_5dcd7165284e_26.subject = .yes ∧
      (∃ a ∈ check_5dcd7165284e_26.actions, documented check_5dcd7165284e_26 e a = true) ∧
      ∀ a ∈ check_5dcd7165284e_26.actions, e.applicable a = .no ∨ documented check_5dcd7165284e_26 e a = true :=
  complete_iff check_5dcd7165284e_26 e
set_option maxRecDepth 4096 in
example : tests check_5dcd7165284e_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十一条（节选）　酉水河保护中的重大决策事项应当采取座谈会、协商会、论证会、听证会等方式，听取公民代表和专家学者等方面的意见。
同一义务下的连续要求记录
-/
def check_7d43e321c21c_11 : Rule :=
  ⟨"酉水河保护中的重大决策事项", ["采取座谈会、协商会、论证会、听证会等方式", "听取公民代表和专家学者等方面的意见"]⟩
theorem rule_7d43e321c21c_11 (e : Evidence) :
    complete check_7d43e321c21c_11 e = true ↔ e.sameCase = true ∧ e.context check_7d43e321c21c_11.subject = .yes ∧
      (∃ a ∈ check_7d43e321c21c_11.actions, documented check_7d43e321c21c_11 e a = true) ∧
      ∀ a ∈ check_7d43e321c21c_11.actions, e.applicable a = .no ∨ documented check_7d43e321c21c_11 e a = true :=
  complete_iff check_7d43e321c21c_11 e
set_option maxRecDepth 4096 in
example : tests check_7d43e321c21c_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
