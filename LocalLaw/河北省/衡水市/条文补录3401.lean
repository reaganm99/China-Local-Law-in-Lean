import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第三十一条（节选）　各级人民政府及相关主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对发现的违法行为或者接到举报不予查处的；（二）篡改、伪造监测数据的；（三）截留、挤占或者挪用生态保护补偿资金的；（四）未依法履行监督管理职责，造成严重水质污染、生态破坏的；（五）未按照规定制定、启动水污染事故处置应急预案或者未按照规定处理本行政区域内的水污染事故的；（六）未限期关闭或者搬迁畜禽养殖场所、未限期拆除或者关闭排污口的；（七）法律法规规定的其他违法行为。
列举行为处分核对
-/
def check_d15d64d8fec7_31 : Rule := ⟨"各级人民政府及相关主管部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对发现的违法行为或者接到举报不予查处的", ["篡改、伪造监测数据的", "截留、挤占或者挪用生态保护补偿资金的", "未依法履行监督管理职责，造成严重水质污染、生态破坏的", "未按照规定制定、启动水污染事故处置应急预案或者未按照规定处理本行政区域内的水污染事故的", "未限期关闭或者搬迁畜禽养殖场所、未限期拆除或者关闭排污口的", "法律法规规定的其他违法行为"]⟩
theorem rule_d15d64d8fec7_31 (e : Evidence) :
    review check_d15d64d8fec7_31 e = .matched ↔ supported check_d15d64d8fec7_31 e :=
  matched_iff check_d15d64d8fec7_31 e
example : tests check_d15d64d8fec7_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
