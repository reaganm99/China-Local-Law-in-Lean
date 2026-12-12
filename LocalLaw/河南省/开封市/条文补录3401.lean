import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第四十六条（节选）　城市绿化行政主管部门和其他有关管理部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或者有关机关给予处分；构成犯罪的，依法追究刑事责任：（一）擅自改变规划绿地或者其他绿地的性质和用途；（二）擅自降低绿地率指标批准建设项目有关手续；（三）擅自调整城市绿线；（四）违法实施行政许可；（五）违法实施行政处罚；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_025ff1eca78b_46 : Rule := ⟨"城市绿化行政主管部门和其他有关管理部门的工作人员违反本条例规定，", "由其所在单位或者有关机关给予处分", some "其所在单位或者有关机关", none, .discipline,
    "擅自改变规划绿地或者其他绿地的性质和用途", ["擅自降低绿地率指标批准建设项目有关手续", "擅自调整城市绿线", "违法实施行政许可", "违法实施行政处罚", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_025ff1eca78b_46 (e : Evidence) :
    review check_025ff1eca78b_46 e = .matched ↔ supported check_025ff1eca78b_46 e :=
  matched_iff check_025ff1eca78b_46 e
example : tests check_025ff1eca78b_46 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第三十九条（节选）　市人民政府、城市饮用水水源所在地的区、乡人民政府和有关部门的工作人员，有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例规定审批、核准建设项目的；（二）未按照规定开展城市饮用水水源水质监测、水量调度和安全巡视等工作的；（三）发生城市饮用水水源污染事故，未及时启动水污染事故应急方案，采取应急措施的；（四）不依法履行监督管理职责，对城市饮用水水源保护区内的违法行为未及时制止、报告、查处，造成严重后果的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_bf13622f74fc_39 : Rule := ⟨"市人民政府、城市饮用水水源所在地的区、乡人民政府和有关部门的工作人员，", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定审批、核准建设项目的", ["未按照规定开展城市饮用水水源水质监测、水量调度和安全巡视等工作的", "发生城市饮用水水源污染事故，未及时启动水污染事故应急方案，采取应急措施的", "不依法履行监督管理职责，对城市饮用水水源保护区内的违法行为未及时制止、报告、查处，造成严重后果的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_bf13622f74fc_39 (e : Evidence) :
    review check_bf13622f74fc_39 e = .matched ↔ supported check_bf13622f74fc_39 e :=
  matched_iff check_bf13622f74fc_39 e
example : tests check_bf13622f74fc_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
