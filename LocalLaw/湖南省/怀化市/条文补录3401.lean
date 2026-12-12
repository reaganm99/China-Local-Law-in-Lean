import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第三十三条（节选）　国家机关及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按规定制定停车设施配建标准，以及在规划许可、竣工验收等管理环节未严格执行或者擅自降低停车设施配建标准的；（二）未按规定将停车设施相关信息录入智慧停车公共服务信息系统的;（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_30470bf9a6cb_33 : Rule := ⟨"国家机关及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按规定制定停车设施配建标准，以及在规划许可、竣工验收等管理环节未严格执行或者擅自降低停车设施配建标准的", ["未按规定将停车设施相关信息录入智慧停车公共服务信息系统的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_30470bf9a6cb_33 (e : Evidence) :
    review check_30470bf9a6cb_33 e = .matched ↔ supported check_30470bf9a6cb_33 e :=
  matched_iff check_30470bf9a6cb_33 e
example : tests check_30470bf9a6cb_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第二十一条（节选）　市、县（市、区）人民政府、有关主管部门、乡（镇）人民政府及其工作人员违反本条例规定，有下列情形之一的，对主要责任人和直接责任人给予处分;构成犯罪的，依法追究刑事责任：（一）未按规定提供村民建房施工合同示范文本、村民建房设计图，或者未按规定组织开展农村建筑工匠教育培训和技术指导的；（二）在村民建房审批中要求提交没有法律法规规章依据的申请材料或者增设没有法律法规规章依据的前置审查条件的;（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_b4ed4de3f226_21 : Rule := ⟨"市、县（市、区）人民政府、有关主管部门、乡（镇）人民政府及其工作人员违反本条例规定，", "对主要责任人和直接责任人给予处分", none, some "主要责任人和直接责任人", .discipline,
    "未按规定提供村民建房施工合同示范文本、村民建房设计图，或者未按规定组织开展农村建筑工匠教育培训和技术指导的", ["在村民建房审批中要求提交没有法律法规规章依据的申请材料或者增设没有法律法规规章依据的前置审查条件的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_b4ed4de3f226_21 (e : Evidence) :
    review check_b4ed4de3f226_21 e = .matched ↔ supported check_b4ed4de3f226_21 e :=
  matched_iff check_b4ed4de3f226_21 e
example : tests check_b4ed4de3f226_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
