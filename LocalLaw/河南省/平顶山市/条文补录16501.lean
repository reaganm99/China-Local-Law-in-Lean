import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第十三条（节选）　楼层内清扫出的建筑垃圾应当密封清运，不得高空抛撒。
并列分句核对义务与禁止
-/
def check_a44181cdb2bd_13 : Rule :=
  ⟨⟨"楼层内清扫出的建筑垃圾", .duty, "密封清运"⟩, ⟨"", .ban, "高空抛撒"⟩⟩
theorem rule_a44181cdb2bd_13 (a b : Evidence) :
    review check_a44181cdb2bd_13 a b =
      (interpret check_a44181cdb2bd_13.first.mode .yes, interpret check_a44181cdb2bd_13.second.mode .yes) ↔
      (a.applies check_a44181cdb2bd_13.first = .yes ∧ a.occurrence check_a44181cdb2bd_13.first = .yes) ∧
      (b.applies check_a44181cdb2bd_13.second = .yes ∧ b.occurrence check_a44181cdb2bd_13.second = .yes) :=
  review_iff check_a44181cdb2bd_13 a b
example : tests check_a44181cdb2bd_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
