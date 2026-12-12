import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第三十八条（节选）　水行政主管部门或者其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可的；（二）发现违法行为不依法查处的；（三）不依法履行保护管理职责，造成严重后果的；（四）玩忽职守、滥用职权、徇私舞弊的其他行为。
列举行为处分核对
-/
def check_dca7a61bd553_38 : Rule := ⟨"水行政主管部门或者其他有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法实施行政许可的", ["发现违法行为不依法查处的", "不依法履行保护管理职责，造成严重后果的", "玩忽职守、滥用职权、徇私舞弊的其他行为"]⟩
theorem rule_dca7a61bd553_38 (e : Evidence) :
    review check_dca7a61bd553_38 e = .matched ↔ supported check_dca7a61bd553_38 e :=
  matched_iff check_dca7a61bd553_38 e
example : tests check_dca7a61bd553_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第四十五条（节选）　各级人民政府、街道办事处和物业管理等部门及其工作人员，在物业服务监督管理工作中玩忽职守、滥用职权、徇私舞弊或者有其他不履行、不正确履行职责行为的，对直接负责的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_4a578a5cf8b0_45 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、街道办事处和物业管理等部门及其工作人员，在物业服务监督管理工作中玩忽职守、滥用职权、徇私舞弊或者有其他不履行、不正确履行职责行为的", []⟩
theorem rule_4a578a5cf8b0_45 (e : Evidence) :
    review check_4a578a5cf8b0_45 e = .matched ↔ supported check_4a578a5cf8b0_45 e :=
  matched_iff check_4a578a5cf8b0_45 e
example : tests check_4a578a5cf8b0_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
