import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第四十七条（节选）　城市绿化行政主管部门、城乡规划部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位、上级主管机关或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自调整城市绿线的；（二）擅自降低绿地率指标批准建设工程项目有关手续的；（三）擅自改变规划绿地或者其他绿地性质和用途的；（四）违法实施行政许可的；（五）违法实施行政处罚的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_c638dae2c9b7_47 : Rule := ⟨"城市绿化行政主管部门、城乡规划部门和其他有关部门及其工作人员违反本条例规定，", "由其所在单位、上级主管机关或者监察机关依法给予处分", some "其所在单位、上级主管机关或者监察机关", none, .discipline,
    "擅自调整城市绿线的", ["擅自降低绿地率指标批准建设工程项目有关手续的", "擅自改变规划绿地或者其他绿地性质和用途的", "违法实施行政许可的", "违法实施行政处罚的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_c638dae2c9b7_47 (e : Evidence) :
    review check_c638dae2c9b7_47 e = .matched ↔ supported check_c638dae2c9b7_47 e :=
  matched_iff check_c638dae2c9b7_47 e
example : tests check_c638dae2c9b7_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第五十三条（节选）　市、贾鲁河流域县、区人民政府、有关部门及其工作人员在贾鲁河保护工作中有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定审批建设工程项目；（二）发生环境污染事故或者生态破坏事故，不依法采取必要措施处理；（三）对相关投诉、举报不及时处理；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_d6b620e80e3c_53 : Rule := ⟨"市、贾鲁河流域县、区人民政府、有关部门及其工作人员在贾鲁河保护工作中", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反规定审批建设工程项目", ["发生环境污染事故或者生态破坏事故，不依法采取必要措施处理", "对相关投诉、举报不及时处理", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_d6b620e80e3c_53 (e : Evidence) :
    review check_d6b620e80e3c_53 e = .matched ↔ supported check_d6b620e80e3c_53 e :=
  matched_iff check_d6b620e80e3c_53 e
example : tests check_d6b620e80e3c_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
