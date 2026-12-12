import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第二十八条（节选）　违反本条例规定，南雄市人民政府及其有关部门的工作人员有下列情形之一的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法履行监督管理职责的；（二）发现违法行为不依法查处的；（三）擅自调整、修改保护规划的；（四）截留、侵占、挪用珠玑古巷历史文化资源保护资金的；（五）其他玩忽职守、滥用职权、徇私舞弊等行为的。
列举行为处分核对
-/
def check_53ddcadd0308_28 : Rule := ⟨"违反本条例规定，南雄市人民政府及其有关部门的工作人员", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "不依法履行监督管理职责的", ["发现违法行为不依法查处的", "擅自调整、修改保护规划的", "截留、侵占、挪用珠玑古巷历史文化资源保护资金的", "其他玩忽职守、滥用职权、徇私舞弊等行为的"]⟩
theorem rule_53ddcadd0308_28 (e : Evidence) :
    review check_53ddcadd0308_28 e = .matched ↔ supported check_53ddcadd0308_28 e :=
  matched_iff check_53ddcadd0308_28 e
example : tests check_53ddcadd0308_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
