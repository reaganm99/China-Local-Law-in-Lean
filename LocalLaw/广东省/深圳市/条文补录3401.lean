import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第五十二条（节选）　人民防空主管部门、其他有关部门及其工作人员有下列情形之一的，对主要负责人和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定批准免建防空地下室的；（二）违反规定批准减少应建的防空地下室面积或者批准减免人民防空工程易地建设费的；（三）无正当理由，未修建或者未按规定易地修建人民防空工程的；（四）截留、挪用人民防空经费的；（五）隐瞒人民防空工程安全隐患的；（六）对违反人民防空法律、法规行为不查处、不追究的。
列举行为处分核对
-/
def check_e0607738a13c_52 : Rule := ⟨"人民防空主管部门、其他有关部门及其工作人员", "对主要负责人和直接责任人员依法给予处分", none, some "主要负责人和直接责任人员", .discipline,
    "违反规定批准免建防空地下室的", ["违反规定批准减少应建的防空地下室面积或者批准减免人民防空工程易地建设费的", "无正当理由，未修建或者未按规定易地修建人民防空工程的", "截留、挪用人民防空经费的", "隐瞒人民防空工程安全隐患的", "对违反人民防空法律、法规行为不查处、不追究的"]⟩
theorem rule_e0607738a13c_52 (e : Evidence) :
    review check_e0607738a13c_52 e = .matched ↔ supported check_e0607738a13c_52 e :=
  matched_iff check_e0607738a13c_52 e
example : tests check_e0607738a13c_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
