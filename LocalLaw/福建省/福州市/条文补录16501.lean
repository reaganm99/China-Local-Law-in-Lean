import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十二条（节选）　未经双方约定，供水、供电、供气、通讯、有线电视等公用企业不得要求物业服务企业代收代付有关费用，不得向物业服务企业扣收业主应承担的有关费用。
并列分句核对禁止与禁止
-/
def check_e2cc5eec283e_32 : Rule :=
  ⟨⟨"未经双方约定，供水、供电、供气、通讯、有线电视等公用企业", .ban, "要求物业服务企业代收代付有关费用"⟩, ⟨"", .ban, "向物业服务企业扣收业主应承担的有关费用"⟩⟩
theorem rule_e2cc5eec283e_32 (a b : Evidence) :
    review check_e2cc5eec283e_32 a b =
      (interpret check_e2cc5eec283e_32.first.mode .yes, interpret check_e2cc5eec283e_32.second.mode .yes) ↔
      (a.applies check_e2cc5eec283e_32.first = .yes ∧ a.occurrence check_e2cc5eec283e_32.first = .yes) ∧
      (b.applies check_e2cc5eec283e_32.second = .yes ∧ b.occurrence check_e2cc5eec283e_32.second = .yes) :=
  review_iff check_e2cc5eec283e_32 a b
example : tests check_e2cc5eec283e_32 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
