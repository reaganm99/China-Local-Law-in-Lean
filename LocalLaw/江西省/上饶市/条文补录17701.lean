import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十七条（节选）　允许社会车辆通行的旅游景区、住宅小区、商贸市场，其所有者或者管理者应当完善道路交通安全设施，加强道路通行秩序和车辆停放的管理，公安机关交通管理部门应当予以指导，对交通违法行为依法处理。
相邻行为分别核对义务与义务
-/
def check_5d7f81370d13_27 : Rule :=
  ⟨⟨"允许社会车辆通行的旅游景区、住宅小区、商贸市场，其所有者或者管理者", .duty, "完善道路交通安全设施，加强道路通行秩序和车辆停放的管理"⟩, ⟨"公安机关交通管理部门", .duty, "予以指导，对交通违法行为依法处理"⟩⟩
theorem rule_5d7f81370d13_27 (a b : Evidence) :
    review check_5d7f81370d13_27 a b =
      (interpret check_5d7f81370d13_27.first.mode .yes, interpret check_5d7f81370d13_27.second.mode .yes) ↔
      (a.applies check_5d7f81370d13_27.first = .yes ∧ a.occurrence check_5d7f81370d13_27.first = .yes) ∧
      (b.applies check_5d7f81370d13_27.second = .yes ∧ b.occurrence check_5d7f81370d13_27.second = .yes) :=
  review_iff check_5d7f81370d13_27 a b
example : tests check_5d7f81370d13_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
