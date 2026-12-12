import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第二十一条（节选）　保护区管理机构按照依法、自愿、有偿的原则，
多项原则分项复核
-/
def check_af16bb8c4a13_21 : Rule :=
  ⟨"保护区管理机构", "按照", "依法", "自愿", ["有偿"]⟩
theorem rule_af16bb8c4a13_21 (e : Evidence) :
    review check_af16bb8c4a13_21 e = .met ↔ confirmed check_af16bb8c4a13_21 e :=
  met_iff check_af16bb8c4a13_21 e
example : tests check_af16bb8c4a13_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
