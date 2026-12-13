import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第二十七条（节选）　单位和个人有权向市生态环境主管部门和其他负有监督管理职责的部门投诉、举报违反本条例规定的行为，相关部门应当依法办理。
相邻行为分别核对权利与义务
-/
def check_007f4facfc71_27 : Rule :=
  ⟨⟨"单位和个人", .right, "向市生态环境主管部门和其他负有监督管理职责的部门投诉、举报违反本条例规定的行为"⟩, ⟨"相关部门", .duty, "依法办理"⟩⟩
theorem rule_007f4facfc71_27 (a b : Evidence) :
    review check_007f4facfc71_27 a b =
      (interpret check_007f4facfc71_27.first.mode .yes, interpret check_007f4facfc71_27.second.mode .yes) ↔
      (a.applies check_007f4facfc71_27.first = .yes ∧ a.occurrence check_007f4facfc71_27.first = .yes) ∧
      (b.applies check_007f4facfc71_27.second = .yes ∧ b.occurrence check_007f4facfc71_27.second = .yes) :=
  review_iff check_007f4facfc71_27 a b
example : tests check_007f4facfc71_27 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
