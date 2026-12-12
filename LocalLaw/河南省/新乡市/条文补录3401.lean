import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第二十七条（节选）　负有传统村落保护发展工作职责的单位及其工作人员，有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制传统村落保护发展规划的；（二）不依法履行监督管理职责的；（三）发现违法行为不依法查处的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_1cb0576e86c9_27 : Rule := ⟨"负有传统村落保护发展工作职责的单位及其工作人员，", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未按照规定编制传统村落保护发展规划的", ["不依法履行监督管理职责的", "发现违法行为不依法查处的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_1cb0576e86c9_27 (e : Evidence) :
    review check_1cb0576e86c9_27 e = .matched ↔ supported check_1cb0576e86c9_27 e :=
  matched_iff check_1cb0576e86c9_27 e
example : tests check_1cb0576e86c9_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第五十二条（节选）　城市绿化行政主管部门、自然资源和规划部门和其他有关管理部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或者有关机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）擅自改变规划绿地或者其他绿地性质和用途；（二）擅自降低绿地率指标批准建设工程项目有关手续；（三）擅自调整城市绿线；（四）违法实施行政许可；（五）违法实施行政处罚；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_bb090d543ca6_52 : Rule := ⟨"城市绿化行政主管部门、自然资源和规划部门和其他有关管理部门的工作人员违反本条例规定，", "由其所在单位或者有关机关给予行政处分", some "其所在单位或者有关机关", none, .administrative,
    "擅自改变规划绿地或者其他绿地性质和用途", ["擅自降低绿地率指标批准建设工程项目有关手续", "擅自调整城市绿线", "违法实施行政许可", "违法实施行政处罚", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_bb090d543ca6_52 (e : Evidence) :
    review check_bb090d543ca6_52 e = .matched ↔ supported check_bb090d543ca6_52 e :=
  matched_iff check_bb090d543ca6_52 e
example : tests check_bb090d543ca6_52 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
