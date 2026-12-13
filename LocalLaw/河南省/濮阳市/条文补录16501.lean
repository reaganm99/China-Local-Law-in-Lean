import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十条（节选）　城镇污水处理设施维护运营单位应当按照国家和省的有关规定检测进出水水质，并对出水水质负责，不得擅自停运污水处理设施。
并列分句核对义务与禁止
-/
def check_64efa20cae60_20 : Rule :=
  ⟨⟨"城镇污水处理设施维护运营单位", .duty, "按照国家和省的有关规定检测进出水水质，并对出水水质负责"⟩, ⟨"", .ban, "擅自停运污水处理设施"⟩⟩
theorem rule_64efa20cae60_20 (a b : Evidence) :
    review check_64efa20cae60_20 a b =
      (interpret check_64efa20cae60_20.first.mode .yes, interpret check_64efa20cae60_20.second.mode .yes) ↔
      (a.applies check_64efa20cae60_20.first = .yes ∧ a.occurrence check_64efa20cae60_20.first = .yes) ∧
      (b.applies check_64efa20cae60_20.second = .yes ∧ b.occurrence check_64efa20cae60_20.second = .yes) :=
  review_iff check_64efa20cae60_20 a b
example : tests check_64efa20cae60_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
