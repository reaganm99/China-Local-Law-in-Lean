import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第二十二条（节选）　加气汽车报废或者维修时拆卸气瓶的，应当在政府指定的地点进行，拆卸后的气瓶应当安全处置。
同句分段核对义务与义务
-/
def check_615ac503356b_22 : Rule :=
  ⟨⟨"加气汽车报废或者维修时拆卸气瓶的，", .duty, "在政府指定的地点进行"⟩, ⟨"拆卸后的气瓶", .duty, "安全处置"⟩⟩
theorem rule_615ac503356b_22 (a b : Evidence) :
    review check_615ac503356b_22 a b =
      (interpret check_615ac503356b_22.first.mode .yes, interpret check_615ac503356b_22.second.mode .yes) ↔
      (a.applies check_615ac503356b_22.first = .yes ∧ a.occurrence check_615ac503356b_22.first = .yes) ∧
      (b.applies check_615ac503356b_22.second = .yes ∧ b.occurrence check_615ac503356b_22.second = .yes) :=
  review_iff check_615ac503356b_22 a b
example : tests check_615ac503356b_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
