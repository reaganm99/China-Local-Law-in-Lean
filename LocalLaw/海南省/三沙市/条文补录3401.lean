import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第二十六条（节选）　违反本办法规定，市人民政府、有关行政管理部门及其工作人员有下列行为之一的，由所在单位或者其上级主管部门依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定履行生活垃圾源头减量以及分类投放、收集、运输、处置监督管理职责的；（二）未按照要求落实生活垃圾处理设施建设的；（三）接到相关投诉、举报，未依法调查处理的；（四）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_1ce80707bce2_26 : Rule := ⟨"违反本办法规定，市人民政府、有关行政管理部门及其工作人员", "由所在单位或者其上级主管部门依法对直接负责的主管人员和其他直接责任人员给予处分", some "所在单位或者其上级主管部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定履行生活垃圾源头减量以及分类投放、收集、运输、处置监督管理职责的", ["未按照要求落实生活垃圾处理设施建设的", "接到相关投诉、举报，未依法调查处理的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_1ce80707bce2_26 (e : Evidence) :
    review check_1ce80707bce2_26 e = .matched ↔ supported check_1ce80707bce2_26 e :=
  matched_iff check_1ce80707bce2_26 e
example : tests check_1ce80707bce2_26 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
