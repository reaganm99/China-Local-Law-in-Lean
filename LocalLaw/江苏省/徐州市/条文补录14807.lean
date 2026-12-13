import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第十七条（节选）　校车的车型应当是客车，其他类型车辆以及报废车辆不得用作校车。
同句分段核对义务与禁止
-/
def check_1c57a82d2139_17 : Rule :=
  ⟨⟨"校车的车型", .duty, "是客车"⟩, ⟨"其他类型车辆以及报废车辆", .ban, "用作校车"⟩⟩
theorem rule_1c57a82d2139_17 (a b : Evidence) :
    review check_1c57a82d2139_17 a b =
      (interpret check_1c57a82d2139_17.first.mode .yes, interpret check_1c57a82d2139_17.second.mode .yes) ↔
      (a.applies check_1c57a82d2139_17.first = .yes ∧ a.occurrence check_1c57a82d2139_17.first = .yes) ∧
      (b.applies check_1c57a82d2139_17.second = .yes ∧ b.occurrence check_1c57a82d2139_17.second = .yes) :=
  review_iff check_1c57a82d2139_17 a b
example : tests check_1c57a82d2139_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
