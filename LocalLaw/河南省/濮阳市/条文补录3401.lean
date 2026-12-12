import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文节选
第十六条（节选）　有关行政部门、戚城遗址保护管理机构及其工作人员，在戚城遗址保护管理工作中，滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；
履职行为行政处分核对
-/
def check_282153c93621_16 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "有关行政部门、戚城遗址保护管理机构及其工作人员，在戚城遗址保护管理工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_282153c93621_16 (e : Evidence) :
    review check_282153c93621_16 e = .matched ↔ supported check_282153c93621_16 e :=
  matched_iff check_282153c93621_16 e
example : tests check_282153c93621_16 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第四十二条（节选）　各级人民政府、有关部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不符合排污许可条件准予排污许可的；（二）对违反规定排污及其他破坏马颊河生态环境的行为不监督、不制止的；（三）对公民、法人和其他组织的举报，不依法受理、处理的；（四）其他滥用职权、玩忽职守、徇私舞弊、索贿受贿的行为。
列举行为处分核对
-/
def check_64efa20cae60_42 : Rule := ⟨"各级人民政府、有关部门及其工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "不符合排污许可条件准予排污许可的", ["对违反规定排污及其他破坏马颊河生态环境的行为不监督、不制止的", "对公民、法人和其他组织的举报，不依法受理、处理的", "其他滥用职权、玩忽职守、徇私舞弊、索贿受贿的行为"]⟩
theorem rule_64efa20cae60_42 (e : Evidence) :
    review check_64efa20cae60_42 e = .matched ↔ supported check_64efa20cae60_42 e :=
  matched_iff check_64efa20cae60_42 e
example : tests check_64efa20cae60_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
