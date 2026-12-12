import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第六十条（节选）　履行乡村振兴促进工作职责的行政机关及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法依规给予处分；构成犯罪的，依法追究刑事责任：（一）不履行或者不正确履行乡村振兴促进工作职责，造成不良影响的；（二）未按照规定拨付、使用乡村振兴相关财政资金，造成不良后果的；（三）截留、挪用、侵占和套取乡村振兴相关专项资金、基金或者补贴资金的；（四）虚报、瞒报、不报或者伪造、篡改乡村振兴战略实施情况以及相关数据的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_bf45ff4b7389_60 : Rule := ⟨"履行乡村振兴促进工作职责的行政机关及其工作人员，", "对直接负责的主管人员和其他直接责任人员依法依规给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行或者不正确履行乡村振兴促进工作职责，造成不良影响的", ["未按照规定拨付、使用乡村振兴相关财政资金，造成不良后果的", "截留、挪用、侵占和套取乡村振兴相关专项资金、基金或者补贴资金的", "虚报、瞒报、不报或者伪造、篡改乡村振兴战略实施情况以及相关数据的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_bf45ff4b7389_60 (e : Evidence) :
    review check_bf45ff4b7389_60 e = .matched ↔ supported check_bf45ff4b7389_60 e :=
  matched_iff check_bf45ff4b7389_60 e
example : tests check_bf45ff4b7389_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
