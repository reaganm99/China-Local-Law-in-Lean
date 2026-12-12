import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第三十六条（节选）　违反本条例第三十二条规定，评估报告无专门的专利评估内容，未将结果及时报送同级国有资产管理机构备案的，由有关主管部门依法对直接责任人员和直接负责的主管人员给予行政处分。
履职行为行政处分核对
-/
def check_511dfeb2afa4_36 : Rule := ⟨"", "由有关主管部门依法对直接责任人员和直接负责的主管人员给予行政处分", some "有关主管部门", some "直接责任人员和直接负责的主管人员", .administrative,
    "违反本条例第三十二条规定，评估报告无专门的专利评估内容，未将结果及时报送同级国有资产管理机构备案的", []⟩
theorem rule_511dfeb2afa4_36 (e : Evidence) :
    review check_511dfeb2afa4_36 e = .matched ↔ supported check_511dfeb2afa4_36 e :=
  matched_iff check_511dfeb2afa4_36 e
example : tests check_511dfeb2afa4_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第二十二条（节选）　市和旗县区人民政府林业和草原行政主管部门和有关部门、单位的工作人员在义务植树工作中有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）贪污、挪用、私分义务植树相关经费和社会捐赠资金、物资的；（二）提供的苗木不符合规定标准造成损失的；（三）瞒报、拒报义务植树适龄公民人数和义务植树任务完成情况的；（四）在义务植树的组织、管理和检查验收中严重失职的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_f22c9cd98c73_22 : Rule := ⟨"市和旗县区人民政府林业和草原行政主管部门和有关部门、单位的工作人员在义务植树工作中", "对直接负责的主管人员和直接责任人员依法给予处分", none, some "直接负责的主管人员和直接责任人员", .discipline,
    "贪污、挪用、私分义务植树相关经费和社会捐赠资金、物资的", ["提供的苗木不符合规定标准造成损失的", "瞒报、拒报义务植树适龄公民人数和义务植树任务完成情况的", "在义务植树的组织、管理和检查验收中严重失职的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_f22c9cd98c73_22 (e : Evidence) :
    review check_f22c9cd98c73_22 e = .matched ↔ supported check_f22c9cd98c73_22 e :=
  matched_iff check_f22c9cd98c73_22 e
example : tests check_f22c9cd98c73_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第十八条（节选）　市和旗县区人民政府自然资源主管部门和有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定划定、调整城镇开发边界的；（二）在城镇开发边界外违法审批集中开发建设项目相关手续的；（三）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_6b6085fcc2d8_18 : Rule := ⟨"市和旗县区人民政府自然资源主管部门和有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照本条例规定划定、调整城镇开发边界的", ["在城镇开发边界外违法审批集中开发建设项目相关手续的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_6b6085fcc2d8_18 (e : Evidence) :
    review check_6b6085fcc2d8_18 e = .matched ↔ supported check_6b6085fcc2d8_18 e :=
  matched_iff check_6b6085fcc2d8_18 e
example : tests check_6b6085fcc2d8_18 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第三十七条（节选）　河道主管部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）河道整治规划和年度计划未能全面实施，造成重大损失的；（二）未依法全面履行河道整治工程项目、河道管理范围和保护范围内依法实施的工程设施建设项目的监督检查职责的；（三）玩忽职守、滥用职权、徇私舞弊，对破坏河道行为未依法及时制止和进行处罚的。
列举行为处分核对
-/
def check_882f73f9d970_37 : Rule := ⟨"河道主管部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "河道整治规划和年度计划未能全面实施，造成重大损失的", ["未依法全面履行河道整治工程项目、河道管理范围和保护范围内依法实施的工程设施建设项目的监督检查职责的", "玩忽职守、滥用职权、徇私舞弊，对破坏河道行为未依法及时制止和进行处罚的"]⟩
theorem rule_882f73f9d970_37 (e : Evidence) :
    review check_882f73f9d970_37 e = .matched ↔ supported check_882f73f9d970_37 e :=
  matched_iff check_882f73f9d970_37 e
example : tests check_882f73f9d970_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第五十二条（节选）　燃气主管部门和其他有关行政主管部门的工作人员在燃气管理工作中有下列行为之一的，由其所在单位或者上级机关依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反法定职权或者法定程序进行审批的；（二）对不符合规定条件的企业颁发燃气经营许可证的；（三）不依法履行监管职责或者监管不力造成严重后果的；（四）发生重大燃气事故后不及时组织抢修、调查处理的；（五）利用职权谋取非法利益的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_7ab5320e6888_52 : Rule := ⟨"燃气主管部门和其他有关行政主管部门的工作人员在燃气管理工作中", "由其所在单位或者上级机关依法给予行政处分", some "其所在单位或者上级机关", none, .administrative,
    "违反法定职权或者法定程序进行审批的", ["对不符合规定条件的企业颁发燃气经营许可证的", "不依法履行监管职责或者监管不力造成严重后果的", "发生重大燃气事故后不及时组织抢修、调查处理的", "利用职权谋取非法利益的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_7ab5320e6888_52 (e : Evidence) :
    review check_7ab5320e6888_52 e = .matched ↔ supported check_7ab5320e6888_52 e :=
  matched_iff check_7ab5320e6888_52 e
example : tests check_7ab5320e6888_52 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第十八条（节选）　市和旗县区人民政府林业草原主管部门、其他相关部门、苏木乡镇人民政府、街道办事处及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法履行禁牧、休牧工作职责；（二）发现违法行为不予查处或者查处明显失当；（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_c10702ffd8f8_18 : Rule := ⟨"市和旗县区人民政府林业草原主管部门、其他相关部门、苏木乡镇人民政府、街道办事处及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "不依法履行禁牧、休牧工作职责", ["发现违法行为不予查处或者查处明显失当", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_c10702ffd8f8_18 (e : Evidence) :
    review check_c10702ffd8f8_18 e = .matched ↔ supported check_c10702ffd8f8_18 e :=
  matched_iff check_c10702ffd8f8_18 e
example : tests check_c10702ffd8f8_18 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
