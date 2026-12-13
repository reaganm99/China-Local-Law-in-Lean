import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第三十三条（节选）　停车人应当按照规定停车和缴纳停车费用，不得妨碍其他行人和车辆通行。
并列分句核对义务与禁止
-/
def check_32942594e3c1_33 : Rule :=
  ⟨⟨"停车人", .duty, "按照规定停车和缴纳停车费用"⟩, ⟨"", .ban, "妨碍其他行人和车辆通行"⟩⟩
theorem rule_32942594e3c1_33 (a b : Evidence) :
    review check_32942594e3c1_33 a b =
      (interpret check_32942594e3c1_33.first.mode .yes, interpret check_32942594e3c1_33.second.mode .yes) ↔
      (a.applies check_32942594e3c1_33.first = .yes ∧ a.occurrence check_32942594e3c1_33.first = .yes) ∧
      (b.applies check_32942594e3c1_33.second = .yes ∧ b.occurrence check_32942594e3c1_33.second = .yes) :=
  review_iff check_32942594e3c1_33 a b
example : tests check_32942594e3c1_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
