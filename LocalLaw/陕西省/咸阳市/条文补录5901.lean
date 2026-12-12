import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三条（节选）　科技成果转化活动应当尊重科技创新和市场经济规律，发挥企业主体作用与政府引导作用，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_736701d5a470_3 : Rule :=
  ⟨"科技成果转化活动应当尊重科技创新和市场经济规律，发挥企业主体作用与政府引导作用，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_736701d5a470_3 (e : Evidence) :
    review check_736701d5a470_3 e = .met ↔ confirmed check_736701d5a470_3 e :=
  met_iff check_736701d5a470_3 e
example : tests check_736701d5a470_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第四条（节选）　秸秆露天焚烧管理和综合利用工作坚持政府主导、科学精准、疏堵结合、综合利用、因地制宜、标本兼治的原则。
多项原则分项复核
-/
def check_c3614a2155ae_4 : Rule :=
  ⟨"秸秆露天焚烧管理和综合利用工作", "坚持", "政府主导", "科学精准", ["疏堵结合", "综合利用", "因地制宜", "标本兼治"]⟩
theorem rule_c3614a2155ae_4 (e : Evidence) :
    review check_c3614a2155ae_4 e = .met ↔ confirmed check_c3614a2155ae_4 e :=
  met_iff check_c3614a2155ae_4 e
example : tests check_c3614a2155ae_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
