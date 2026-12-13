import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十九条（节选）　各级人民政府应当根据自愿的原则，鼓励和引导推广农业机械新技术、新机具，任何组织和个人不得强制农业劳动者使用农业机械新技术或者新机具。
同句分段核对义务与禁止
-/
def check_9a302beea501_29 : Rule :=
  ⟨⟨"各级人民政府", .duty, "根据自愿的原则，鼓励和引导推广农业机械新技术、新机具"⟩, ⟨"任何组织和个人", .ban, "强制农业劳动者使用农业机械新技术或者新机具"⟩⟩
theorem rule_9a302beea501_29 (a b : Evidence) :
    review check_9a302beea501_29 a b =
      (interpret check_9a302beea501_29.first.mode .yes, interpret check_9a302beea501_29.second.mode .yes) ↔
      (a.applies check_9a302beea501_29.first = .yes ∧ a.occurrence check_9a302beea501_29.first = .yes) ∧
      (b.applies check_9a302beea501_29.second = .yes ∧ b.occurrence check_9a302beea501_29.second = .yes) :=
  review_iff check_9a302beea501_29 a b
example : tests check_9a302beea501_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
