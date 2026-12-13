import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二十条（节选）　市、县（区）人民政府应当根据当地水资源状况，科学制定海水淡化综合利用计划，扩大海水利用规模，推广海水淡化综合利用技术，可以对淡化海水与公共供水水价差额进行补贴或者购买。
相邻行为分别核对义务与可选行为
-/
def check_106482520aac_20 : Rule :=
  ⟨⟨"市、县（区）人民政府", .duty, "根据当地水资源状况，科学制定海水淡化综合利用计划，扩大海水利用规模，推广海水淡化综合利用技术"⟩, ⟨"", .option, "对淡化海水与公共供水水价差额进行补贴或者购买"⟩⟩
theorem rule_106482520aac_20 (a b : Evidence) :
    review check_106482520aac_20 a b =
      (interpret check_106482520aac_20.first.mode .yes, interpret check_106482520aac_20.second.mode .yes) ↔
      (a.applies check_106482520aac_20.first = .yes ∧ a.occurrence check_106482520aac_20.first = .yes) ∧
      (b.applies check_106482520aac_20.second = .yes ∧ b.occurrence check_106482520aac_20.second = .yes) :=
  review_iff check_106482520aac_20 a b
example : tests check_106482520aac_20 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
