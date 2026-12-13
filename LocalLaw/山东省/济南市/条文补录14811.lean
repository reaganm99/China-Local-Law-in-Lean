import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第二十九条（节选）　建筑垃圾运输车辆应当安装卫星定位系统，采取密闭措施，途中不得遗撒、泄漏。
同句分段核对义务与禁止
-/
def check_c779bbecc27a_29 : Rule :=
  ⟨⟨"建筑垃圾运输车辆", .duty, "安装卫星定位系统，采取密闭措施"⟩, ⟨"途中", .ban, "遗撒、泄漏"⟩⟩
theorem rule_c779bbecc27a_29 (a b : Evidence) :
    review check_c779bbecc27a_29 a b =
      (interpret check_c779bbecc27a_29.first.mode .yes, interpret check_c779bbecc27a_29.second.mode .yes) ↔
      (a.applies check_c779bbecc27a_29.first = .yes ∧ a.occurrence check_c779bbecc27a_29.first = .yes) ∧
      (b.applies check_c779bbecc27a_29.second = .yes ∧ b.occurrence check_c779bbecc27a_29.second = .yes) :=
  review_iff check_c779bbecc27a_29 a b
example : tests check_c779bbecc27a_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
