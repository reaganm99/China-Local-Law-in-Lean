import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第四十四条（节选）　城市绿化行政主管部门和其他有关部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自改变规划绿地或者其他绿地性质和用途的；（二）擅自降低绿地率指标批准建设项目有关手续的；（三）擅自调整城市绿线的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_c00ed16539d1_44 : Rule := ⟨"城市绿化行政主管部门和其他有关部门及其工作人员", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "擅自改变规划绿地或者其他绿地性质和用途的", ["擅自降低绿地率指标批准建设项目有关手续的", "擅自调整城市绿线的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_c00ed16539d1_44 (e : Evidence) :
    review check_c00ed16539d1_44 e = .matched ↔ supported check_c00ed16539d1_44 e :=
  matched_iff check_c00ed16539d1_44 e
example : tests check_c00ed16539d1_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第十七条（节选）　城乡规划、城市绿化等有关行政主管部门及其工作人员在城市绿线管理工作中有下列行为之一的，由有关部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法调整城市绿线和批准占用城市绿线范围内用地的;（二）违法批准在城市绿线范围内进行建设的;（三）发现违反本条例的行为或者接到举报，未依法查处的;（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_5c446d6390f4_17 : Rule := ⟨"城乡规划、城市绿化等有关行政主管部门及其工作人员在城市绿线管理工作中", "由有关部门依法给予处分", some "有关部门", none, .discipline,
    "违法调整城市绿线和批准占用城市绿线范围内用地的", ["违法批准在城市绿线范围内进行建设的", "发现违反本条例的行为或者接到举报，未依法查处的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_5c446d6390f4_17 (e : Evidence) :
    review check_5c446d6390f4_17 e = .matched ↔ supported check_5c446d6390f4_17 e :=
  matched_iff check_5c446d6390f4_17 e
example : tests check_5c446d6390f4_17 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第四十五条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定制定、实施大气环境质量限期达标规划、大气污染防治年度实施计划的；（二）应当依法公开大气环境信息而未公开的；（三）篡改、伪造或者指使篡改、伪造原始监测数据的；（四）未按照规定实施重污染天气应急处置的；（五）未依法履行大气污染防治监督管理职责的；（六）未依法查处大气污染违法行为的；（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_93b9ec6be6c3_45 : Rule := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未按照规定制定、实施大气环境质量限期达标规划、大气污染防治年度实施计划的", ["应当依法公开大气环境信息而未公开的", "篡改、伪造或者指使篡改、伪造原始监测数据的", "未按照规定实施重污染天气应急处置的", "未依法履行大气污染防治监督管理职责的", "未依法查处大气污染违法行为的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_93b9ec6be6c3_45 (e : Evidence) :
    review check_93b9ec6be6c3_45 e = .matched ↔ supported check_93b9ec6be6c3_45 e :=
  matched_iff check_93b9ec6be6c3_45 e
example : tests check_93b9ec6be6c3_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第十七条（节选）　市文物行政部门、汉魏故城保护管理机构及其工作人员，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对责任人给予行政处分；
履职行为行政处分核对
-/
def check_2788ff0531ad_17 : Rule := ⟨"", "对责任人给予行政处分", none, some "责任人", .administrative,
    "市文物行政部门、汉魏故城保护管理机构及其工作人员，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_2788ff0531ad_17 (e : Evidence) :
    review check_2788ff0531ad_17 e = .matched ↔ supported check_2788ff0531ad_17 e :=
  matched_iff check_2788ff0531ad_17 e
example : tests check_2788ff0531ad_17 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第三十七条（节选）　违反本条例规定，林业主管部门和其他湿地保护管理部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）在湿地范围内设立开发区、产业园区；（二）在湿地保护范围内违法审批建设项目的；（三）未按照湿地保护规划采取保护措施的；（四）未按照法定职责进行监督管理的；（五）发现破坏湿地的行为不依法查处的；（六）对违法造成湿地严重污染制止不力的；（七）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_feaebb307d06_37 : Rule := ⟨"违反本条例规定，林业主管部门和其他湿地保护管理部门及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "在湿地范围内设立开发区、产业园区", ["在湿地保护范围内违法审批建设项目的", "未按照湿地保护规划采取保护措施的", "未按照法定职责进行监督管理的", "发现破坏湿地的行为不依法查处的", "对违法造成湿地严重污染制止不力的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_feaebb307d06_37 (e : Evidence) :
    review check_feaebb307d06_37 e = .matched ↔ supported check_feaebb307d06_37 e :=
  matched_iff check_feaebb307d06_37 e
example : tests check_feaebb307d06_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第四十六条（节选）　水行政主管部门及市、县（市）节约用水管理机构的工作人员有下列行为之一的，由有关部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定核定计划用水指标的；（二）违反规定收取加价水费的；（三）强制用户购买、使用特定的节水设备或者器具的；（四）侵占、截留、挪用节水专项资金的；（五）发现违法行为不及时查处或违法实施行政处罚的；（六）未按规定公开年度用水指标、用水指标调整情况等政府信息的；（七）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_e0e9044255aa_46 : Rule := ⟨"水行政主管部门及市、县（市）节约用水管理机构的工作人员", "由有关部门给予行政处分", some "有关部门", none, .administrative,
    "违反规定核定计划用水指标的", ["违反规定收取加价水费的", "强制用户购买、使用特定的节水设备或者器具的", "侵占、截留、挪用节水专项资金的", "发现违法行为不及时查处或违法实施行政处罚的", "未按规定公开年度用水指标、用水指标调整情况等政府信息的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_e0e9044255aa_46 (e : Evidence) :
    review check_e0e9044255aa_46 e = .matched ↔ supported check_e0e9044255aa_46 e :=
  matched_iff check_e0e9044255aa_46 e
example : tests check_e0e9044255aa_46 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
