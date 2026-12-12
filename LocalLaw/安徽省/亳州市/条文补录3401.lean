import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第三十六条（节选）　违反本条例规定，市、县（区）物业管理主管部门、街道办事处（乡镇人民政府）或者其他有关部门及其工作人员在物业管理活动中有滥用职权、玩忽职守、徇私舞弊等行为的，由有关机关按照管理权限对负有直接责任和领导责任的人员，依法给予处分。
履职行为处分核对
-/
def check_fc821af5943a_36 : Rule := ⟨"", "由有关机关按照管理权限对负有直接责任和领导责任的人员，依法给予处分", some "有关机关", some "负有直接责任和领导责任的人员", .discipline,
    "违反本条例规定，市、县（区）物业管理主管部门、街道办事处（乡镇人民政府）或者其他有关部门及其工作人员在物业管理活动中有滥用职权、玩忽职守、徇私舞弊等行为的", []⟩
theorem rule_fc821af5943a_36 (e : Evidence) :
    review check_fc821af5943a_36 e = .matched ↔ supported check_fc821af5943a_36 e :=
  matched_iff check_fc821af5943a_36 e
example : tests check_fc821af5943a_36 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第二十四条（节选）　各级人民政府有关部门及其工作人员在居家养老服务工作中滥用职权、玩忽职守、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6008dd937911_24 : Rule := ⟨"", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府有关部门及其工作人员在居家养老服务工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6008dd937911_24 (e : Evidence) :
    review check_6008dd937911_24 e = .matched ↔ supported check_6008dd937911_24 e :=
  matched_iff check_6008dd937911_24 e
example : tests check_6008dd937911_24 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第十八条（节选）　违反本条例规定，湿地保护管理相关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行湿地保护、修复、监督管理等职责，致使湿地资源受到损害的；（二）在湿地保护范围内违法审批建设项目的；（三）发现破坏湿地的违法行为或者接到违法行为举报后不予查处或者不依法查处的；（四）对违法造成湿地污染制止不力的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_3268dfc660fc_18 : Rule := ⟨"违反本条例规定，湿地保护管理相关部门及其工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法履行湿地保护、修复、监督管理等职责，致使湿地资源受到损害的", ["在湿地保护范围内违法审批建设项目的", "发现破坏湿地的违法行为或者接到违法行为举报后不予查处或者不依法查处的", "对违法造成湿地污染制止不力的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_3268dfc660fc_18 (e : Evidence) :
    review check_3268dfc660fc_18 e = .matched ↔ supported check_3268dfc660fc_18 e :=
  matched_iff check_3268dfc660fc_18 e
example : tests check_3268dfc660fc_18 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
