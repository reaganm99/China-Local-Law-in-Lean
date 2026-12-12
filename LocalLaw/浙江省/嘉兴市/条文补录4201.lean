import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第二十条（节选）　各级人民政府和有关部门及其工作人员有下列行为之一的，由其上级行政机关、所在单位或者行政监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员给予处分：（一）截留、挪用、侵占秸秆综合利用政府扶持资金的；（二）发现违法行为或者接到违法行为举报后，不及时依法予以处理的；（三）不依法履行监督管理职责的；（四）有其他滥用职权、徇私舞弊、玩忽职守行为的。
列举行为择一核对
-/
def check_29dd184984ab_20 : Rule := ⟨"各级人民政府和有关部门及其工作人员有", "下列行为之一的，由其上级行政机关、所在单位或者行政监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员给予处分",
    "截留、挪用、侵占秸秆综合利用政府扶持资金的", "发现违法行为或者接到违法行为举报后，不及时依法予以处理的", ["不依法履行监督管理职责的", "有其他滥用职权、徇私舞弊、玩忽职守行为的"], some "有其他滥用职权、徇私舞弊、玩忽职守行为的"⟩
theorem rule_29dd184984ab_20 (e : Evidence) :
    review check_29dd184984ab_20 e = .triggered ↔ hit check_29dd184984ab_20 e :=
  hit_iff check_29dd184984ab_20 e
example : tests check_29dd184984ab_20 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
