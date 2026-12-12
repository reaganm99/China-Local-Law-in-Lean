import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第四十八条（节选）　人力资源社会保障部门和有关部门及其工作人员在人力资源市场管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的领导人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_4ca68e2d3199_48 : Rule := ⟨"", "对直接负责的领导人员和其他直接责任人员，依法给予处分", none, some "直接负责的领导人员和其他直接责任人员", .discipline,
    "人力资源社会保障部门和有关部门及其工作人员在人力资源市场管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4ca68e2d3199_48 (e : Evidence) :
    review check_4ca68e2d3199_48 e = .matched ↔ supported check_4ca68e2d3199_48 e :=
  matched_iff check_4ca68e2d3199_48 e
example : tests check_4ca68e2d3199_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第六十条（节选）　地方各级人民政府及相关部门的工作人员在农村集体资产管理的指导监督工作中违反本条例规定，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）侵害农村集体资产；（二）强制农村集体经济组织捐助；（三）向农村集体经济组织摊派；（四）滥用职权、玩忽职守、徇私舞弊的其他行为。
列举行为处分核对
-/
def check_59d375b99fa9_60 : Rule := ⟨"地方各级人民政府及相关部门的工作人员在农村集体资产管理的指导监督工作中违反本条例规定，", "依法给予处分", none, none, .discipline,
    "侵害农村集体资产", ["强制农村集体经济组织捐助", "向农村集体经济组织摊派", "滥用职权、玩忽职守、徇私舞弊的其他行为"]⟩
theorem rule_59d375b99fa9_60 (e : Evidence) :
    review check_59d375b99fa9_60 e = .matched ↔ supported check_59d375b99fa9_60 e :=
  matched_iff check_59d375b99fa9_60 e
example : tests check_59d375b99fa9_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第七十条（节选）　医疗保障等行政部门工作人员在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_270edf5e71bd_70 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "医疗保障等行政部门工作人员在工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_270edf5e71bd_70 (e : Evidence) :
    review check_270edf5e71bd_70 e = .matched ↔ supported check_270edf5e71bd_70 e :=
  matched_iff check_270edf5e71bd_70 e
example : tests check_270edf5e71bd_70 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十四条（节选）　地方各级人民政府和自然资源等有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定权限、程序，擅自批准或者修改国土空间规划；（二）违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用；（三）违反法定权限和程序进行土地征收；（四）违法减免土地有偿使用费等费用；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_9ab3ca9b6267_74 : Rule := ⟨"地方各级人民政府和自然资源等有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定权限、程序，擅自批准或者修改国土空间规划", ["违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用", "违反法定权限和程序进行土地征收", "违法减免土地有偿使用费等费用", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_9ab3ca9b6267_74 (e : Evidence) :
    review check_9ab3ca9b6267_74 e = .matched ↔ supported check_9ab3ca9b6267_74 e :=
  matched_iff check_9ab3ca9b6267_74 e
example : tests check_9ab3ca9b6267_74 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第五十二条（节选）　地方各级人民政府、负有地下水监督管理职责的部门及其工作人员在地下水监督管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_3aa230e66e8c_52 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "地方各级人民政府、负有地下水监督管理职责的部门及其工作人员在地下水监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_3aa230e66e8c_52 (e : Evidence) :
    review check_3aa230e66e8c_52 e = .matched ↔ supported check_3aa230e66e8c_52 e :=
  matched_iff check_3aa230e66e8c_52 e
example : tests check_3aa230e66e8c_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十九条（节选）　县级以上地方人民政府及其自然资源主管部门和其他有关部门的工作人员，在地质环境保护工作中有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对审批事项不依法予以审批的；（二）发现破坏地质环境的违法行为不予查处的；（三）对因自然因素造成的地质灾害不按照规定组织治理的；（四）贪污、挪用、截留废弃矿山治理经费、地质灾害治理经费的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_e47db444bd04_39 : Rule := ⟨"县级以上地方人民政府及其自然资源主管部门和其他有关部门的工作人员，在地质环境保护工作中", "依法给予处分", none, none, .discipline,
    "对审批事项不依法予以审批的", ["发现破坏地质环境的违法行为不予查处的", "对因自然因素造成的地质灾害不按照规定组织治理的", "贪污、挪用、截留废弃矿山治理经费、地质灾害治理经费的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_e47db444bd04_39 (e : Evidence) :
    review check_e47db444bd04_39 e = .matched ↔ supported check_e47db444bd04_39 e :=
  matched_iff check_e47db444bd04_39 e
example : tests check_e47db444bd04_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第三十一条（节选）　违反本条例规定，县级以上地方人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反太湖风景名胜区规划在太湖风景名胜区内设立各类开发区、工业集中区、生产性企业的；（二）将博物馆、保管所或者辟为参观游览场所的国有文物保护单位作为企业资产经营的；（三）不依法履行监督管理职责的其他行为。
列举行为处分核对
-/
def check_7cb34833cf75_31 : Rule := ⟨"违反本条例规定，县级以上地方人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反太湖风景名胜区规划在太湖风景名胜区内设立各类开发区、工业集中区、生产性企业的", ["将博物馆、保管所或者辟为参观游览场所的国有文物保护单位作为企业资产经营的", "不依法履行监督管理职责的其他行为"]⟩
theorem rule_7cb34833cf75_31 (e : Evidence) :
    review check_7cb34833cf75_31 e = .matched ↔ supported check_7cb34833cf75_31 e :=
  matched_iff check_7cb34833cf75_31 e
example : tests check_7cb34833cf75_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第三十二条（节选）　国家工作人员在征兵工作中，有贪污贿赂、徇私舞弊、滥用职权、玩忽职守以及其他违反征兵工作规定行为的，依法给予处分。
履职行为处分核对
-/
def check_53d5586fa099_32 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在征兵工作中，有贪污贿赂、徇私舞弊、滥用职权、玩忽职守以及其他违反征兵工作规定行为的", []⟩
theorem rule_53d5586fa099_32 (e : Evidence) :
    review check_53d5586fa099_32 e = .matched ↔ supported check_53d5586fa099_32 e :=
  matched_iff check_53d5586fa099_32 e
example : tests check_53d5586fa099_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第二十七条（节选）　国家工作人员有下列行为之一的，由其所在单位或者有关主管部门给予处分；构成犯罪的，依法追究刑事责任：（一）包庇、放纵、支持违反本条例规定行为的；（二）向有违反本条例规定行为的当事人通风报信，帮助其逃避查处的；（三）阻挠、干预行政执法部门依法对违反本条例规定行为进行查处，造成严重后果的；（四）打击报复举报人的；（五）法律、法规规定的其他违法行为。
列举行为处分核对
-/
def check_afb0a8326d07_27 : Rule := ⟨"国家工作人员", "由其所在单位或者有关主管部门给予处分", some "其所在单位或者有关主管部门", none, .discipline,
    "包庇、放纵、支持违反本条例规定行为的", ["向有违反本条例规定行为的当事人通风报信，帮助其逃避查处的", "阻挠、干预行政执法部门依法对违反本条例规定行为进行查处，造成严重后果的", "打击报复举报人的", "法律、法规规定的其他违法行为"]⟩
theorem rule_afb0a8326d07_27 (e : Evidence) :
    review check_afb0a8326d07_27 e = .matched ↔ supported check_afb0a8326d07_27 e :=
  matched_iff check_afb0a8326d07_27 e
example : tests check_afb0a8326d07_27 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第六十条（节选）　地方各级人民政府、生态环境主管部门或者其他负有机动车和非道路移动机械排气污染防治监督管理职责的部门，在机动车和非道路移动机械排气污染防治工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_8efdf5b0b9d4_60 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "地方各级人民政府、生态环境主管部门或者其他负有机动车和非道路移动机械排气污染防治监督管理职责的部门，在机动车和非道路移动机械排气污染防治工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_8efdf5b0b9d4_60 (e : Evidence) :
    review check_8efdf5b0b9d4_60 e = .matched ↔ supported check_8efdf5b0b9d4_60 e :=
  matched_iff check_8efdf5b0b9d4_60 e
example : tests check_8efdf5b0b9d4_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第四十四条（节选）　气象主管机构和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照气象灾害防御规划和应急预案的要求采取必要措施、履行有关职责的；（二）因玩忽职守导致重大漏报、错报灾害性天气警报的；（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_4eaed6f18972_44 : Rule := ⟨"气象主管机构和其他有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照气象灾害防御规划和应急预案的要求采取必要措施、履行有关职责的", ["因玩忽职守导致重大漏报、错报灾害性天气警报的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_4eaed6f18972_44 (e : Evidence) :
    review check_4eaed6f18972_44 e = .matched ↔ supported check_4eaed6f18972_44 e :=
  matched_iff check_4eaed6f18972_44 e
example : tests check_4eaed6f18972_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第四十三条（节选）　有关行政主管部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合条件的单位和个人核发许可证、签署审查同意意见的；（二）不按照水量分配方案分配水量的；（三）违反规定批准凿井、违反规定下达取水计划、虚报瞒报地下水开采量、擅自减免水资源费的；（四）不履行监督职责，或者发现违法行为不予查处，造成严重后果的。
列举行为处分核对
-/
def check_2ec49ccdef84_43 : Rule := ⟨"有关行政主管部门及其工作人员", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对不符合条件的单位和个人核发许可证、签署审查同意意见的", ["不按照水量分配方案分配水量的", "违反规定批准凿井、违反规定下达取水计划、虚报瞒报地下水开采量、擅自减免水资源费的", "不履行监督职责，或者发现违法行为不予查处，造成严重后果的"]⟩
theorem rule_2ec49ccdef84_43 (e : Evidence) :
    review check_2ec49ccdef84_43 e = .matched ↔ supported check_2ec49ccdef84_43 e :=
  matched_iff check_2ec49ccdef84_43 e
example : tests check_2ec49ccdef84_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第七十二条（节选）　交通运输主管部门、交通运输综合执法机构及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可、行政处罚、行政强制的；（二）参与或者变相参与港口经营、水路运输经营的；（三）发现违法行为不及时查处或者接到举报后不予调查处理的；（四）在监督检查中发现重大隐患不及时处理的；（五）索取、收受他人财物，或者谋取其他利益的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_cea0c0e1bcaa_72 : Rule := ⟨"交通运输主管部门、交通运输综合执法机构及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法实施行政许可、行政处罚、行政强制的", ["参与或者变相参与港口经营、水路运输经营的", "发现违法行为不及时查处或者接到举报后不予调查处理的", "在监督检查中发现重大隐患不及时处理的", "索取、收受他人财物，或者谋取其他利益的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_cea0c0e1bcaa_72 (e : Evidence) :
    review check_cea0c0e1bcaa_72 e = .matched ↔ supported check_cea0c0e1bcaa_72 e :=
  matched_iff check_cea0c0e1bcaa_72 e
example : tests check_cea0c0e1bcaa_72 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第四十六条（节选）　水行政主管部门或者其他有关部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可；（二）发现违法行为不依法查处；（三）不依法履行监督职责，造成严重后果；（四）玩忽职守、滥用职权、徇私舞弊的其他行为。
列举行为处分核对
-/
def check_8acff79b0580_46 : Rule := ⟨"水行政主管部门或者其他有关部门及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违法实施行政许可", ["发现违法行为不依法查处", "不依法履行监督职责，造成严重后果", "玩忽职守、滥用职权、徇私舞弊的其他行为"]⟩
theorem rule_8acff79b0580_46 (e : Evidence) :
    review check_8acff79b0580_46 e = .matched ↔ supported check_8acff79b0580_46 e :=
  matched_iff check_8acff79b0580_46 e
example : tests check_8acff79b0580_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第四十一条（节选）　县级以上地方人民政府及其自然资源行政主管部门以及其他有关部门，在海域使用监督管理工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自改变海洋功能区划确定的海域功能的；（二）对符合法定条件的海域使用申请不予受理或者对不予批准的海域使用申请未依法说明理由的；（三）违法批准使用海域的；（四）发现违法行为不予查处的；（五）不按照国家和省的规定收取和减免海域使用金以及截留、挪用、私分或者变相私分海域使用金的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_4a1e892b9c1c_41 : Rule := ⟨"县级以上地方人民政府及其自然资源行政主管部门以及其他有关部门，在海域使用监督管理工作中，", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "擅自改变海洋功能区划确定的海域功能的", ["对符合法定条件的海域使用申请不予受理或者对不予批准的海域使用申请未依法说明理由的", "违法批准使用海域的", "发现违法行为不予查处的", "不按照国家和省的规定收取和减免海域使用金以及截留、挪用、私分或者变相私分海域使用金的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_4a1e892b9c1c_41 (e : Evidence) :
    review check_4a1e892b9c1c_41 e = .matched ↔ supported check_4a1e892b9c1c_41 e :=
  matched_iff check_4a1e892b9c1c_41 e
example : tests check_4a1e892b9c1c_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第五十一条（节选）　县级以上地方人民政府渔业渔政主管部门及其所属的渔政渔港监督管理机构、渔业船舶检验机构有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定核发渔业港口经营许可证；（二）违反规定签发捕捞许可证；（三）违反规定实施渔业船舶检验；（四）违反规定办理渔业船舶登记；（五）不履行法定职责或者监督管理不力；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_8b440ac3f355_51 : Rule := ⟨"县级以上地方人民政府渔业渔政主管部门及其所属的渔政渔港监督管理机构、渔业船舶检验机构", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反规定核发渔业港口经营许可证", ["违反规定签发捕捞许可证", "违反规定实施渔业船舶检验", "违反规定办理渔业船舶登记", "不履行法定职责或者监督管理不力", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_8b440ac3f355_51 (e : Evidence) :
    review check_8b440ac3f355_51 e = .matched ↔ supported check_8b440ac3f355_51 e :=
  matched_iff check_8b440ac3f355_51 e
example : tests check_8b440ac3f355_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第二十一条（节选）　行政机关及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反湖泊保护规划，批准开发、利用项目；（二）对围湖造地、圈圩养殖等违法行为不予查处；（三）违反规定的条件和程序实施行政许可，不履行监督职责；（四）其他玩忽职守、徇私舞弊、滥用职权。
列举行为处分核对
-/
def check_d6e230d5e98c_21 : Rule := ⟨"行政机关及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反湖泊保护规划，批准开发、利用项目", ["对围湖造地、圈圩养殖等违法行为不予查处", "违反规定的条件和程序实施行政许可，不履行监督职责", "其他玩忽职守、徇私舞弊、滥用职权"]⟩
theorem rule_d6e230d5e98c_21 (e : Evidence) :
    review check_d6e230d5e98c_21 e = .matched ↔ supported check_d6e230d5e98c_21 e :=
  matched_iff check_d6e230d5e98c_21 e
example : tests check_d6e230d5e98c_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第三十三条（节选）　县级以上地方人民政府有关行政主管部门及其工作人员，有下列行为之一的，由上级机关或者当事人所在单位依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反本条例第十九条、第二十四条第二款、第二十五条第二款规定，未组织专家进行可行性论证或者评估，致使生态公益林损毁的；（二）违反本条例第二十五条第二款规定，对造成森林生态功能破坏的项目予以批准的；（三）挪用、挤占、截留、贪污生态效益补偿基金的；（四）其他滥用职权、玩忽职守、徇私舞弊造成生态公益林损毁的。
列举行为行政处分核对
-/
def check_d0f5e6a79d4f_33 : Rule := ⟨"县级以上地方人民政府有关行政主管部门及其工作人员，", "由上级机关或者当事人所在单位依法给予行政处分", some "上级机关或者当事人所在单位", none, .administrative,
    "违反本条例第十九条、第二十四条第二款、第二十五条第二款规定，未组织专家进行可行性论证或者评估，致使生态公益林损毁的", ["违反本条例第二十五条第二款规定，对造成森林生态功能破坏的项目予以批准的", "挪用、挤占、截留、贪污生态效益补偿基金的", "其他滥用职权、玩忽职守、徇私舞弊造成生态公益林损毁的"]⟩
theorem rule_d0f5e6a79d4f_33 (e : Evidence) :
    review check_d0f5e6a79d4f_33 e = .matched ↔ supported check_d0f5e6a79d4f_33 e :=
  matched_iff check_d0f5e6a79d4f_33 e
example : tests check_d0f5e6a79d4f_33 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第八十五条（节选）　地方各级人民政府、生态环境等部门及其工作人员在履行生态环境监督管理职责中玩忽职守、滥用职权、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_494db03361b4_85 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "地方各级人民政府、生态环境等部门及其工作人员在履行生态环境监督管理职责中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_494db03361b4_85 (e : Evidence) :
    review check_494db03361b4_85 e = .matched ↔ supported check_494db03361b4_85 e :=
  matched_iff check_494db03361b4_85 e
example : tests check_494db03361b4_85 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第五十九条（节选）　国家工作人员在社会保险基金管理、监督工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_c4ffbea6240c_59 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在社会保险基金管理、监督工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c4ffbea6240c_59 (e : Evidence) :
    review check_c4ffbea6240c_59 e = .matched ↔ supported check_c4ffbea6240c_59 e :=
  matched_iff check_c4ffbea6240c_59 e
example : tests check_c4ffbea6240c_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第八十五条（节选）　县级以上地方人民政府及其有关部门工作人员在科技进步服务和管理活动中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_1ee820d50066_85 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上地方人民政府及其有关部门工作人员在科技进步服务和管理活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1ee820d50066_85 (e : Evidence) :
    review check_1ee820d50066_85 e = .matched ↔ supported check_1ee820d50066_85 e :=
  matched_iff check_1ee820d50066_85 e
example : tests check_1ee820d50066_85 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第三十四条（节选）　计量行政执法人员和计量检定测试人员在计量监督中滥用职权、玩忽职守、徇私舞弊、泄露秘密或者伪造检定、检测数据的，由所在单位或者上级主管部门给予处分；
履职行为处分核对
-/
def check_cd12087beec2_34 : Rule := ⟨"", "由所在单位或者上级主管部门给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "计量行政执法人员和计量检定测试人员在计量监督中滥用职权、玩忽职守、徇私舞弊、泄露秘密或者伪造检定、检测数据的", []⟩
theorem rule_cd12087beec2_34 (e : Evidence) :
    review check_cd12087beec2_34 e = .matched ↔ supported check_cd12087beec2_34 e :=
  matched_iff check_cd12087beec2_34 e
example : tests check_cd12087beec2_34 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第三十五条（节选）　辐射污染防治监督管理部门有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位颁发许可证或者办理批准文件；（二）发现违法行为不予查处；（三）缓报、瞒报、谎报或者漏报辐射事故；（四）未按照规定编制辐射事故应急预案或者不依法履行辐射事故应急处置职责；（五）在监督管理工作中有其他失职、渎职行为。
列举行为处分核对
-/
def check_b2882868ba6d_35 : Rule := ⟨"辐射污染防治监督管理部门", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "对不符合法定条件的单位颁发许可证或者办理批准文件", ["发现违法行为不予查处", "缓报、瞒报、谎报或者漏报辐射事故", "未按照规定编制辐射事故应急预案或者不依法履行辐射事故应急处置职责", "在监督管理工作中有其他失职、渎职行为"]⟩
theorem rule_b2882868ba6d_35 (e : Evidence) :
    review check_b2882868ba6d_35 e = .matched ↔ supported check_b2882868ba6d_35 e :=
  matched_iff check_b2882868ba6d_35 e
example : tests check_b2882868ba6d_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第十六条（节选）　地方各级人民政府和有关部门及其工作人员在院前医疗急救工作中不履行、违法履行、不当履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_5104edbc44a2_16 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "地方各级人民政府和有关部门及其工作人员在院前医疗急救工作中不履行、违法履行、不当履行职责的", []⟩
theorem rule_5104edbc44a2_16 (e : Evidence) :
    review check_5104edbc44a2_16 e = .matched ↔ supported check_5104edbc44a2_16 e :=
  matched_iff check_5104edbc44a2_16 e
example : tests check_5104edbc44a2_16 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第五十八条（节选）　违反本条例规定，文化主管部门和其他有关部门、非物质文化遗产保护工作机构及其工作人员在非物质文化遗产保护工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未对濒临消失的非物质文化遗产项目及时予以记录和收集有关实物，以及未采取有效措施及时进行抢救性保护，造成严重后果的；（二）未对征集收购和受赠的非物质文化遗产珍贵资料、实物、建（构）筑物、场所等妥善保护和管理，造成严重后果的；（三）进行非物质文化遗产调查时不尊重民族风俗、信仰和习惯，造成严重后果的；（四）违反法定条件和程序认定非物质文化遗产代表性项目及其保护单位和代表性传承人的；（五）帮助有关单位、个人提供虚假材料申报非物质文化遗产代表性项目及其保护单位和代表性传承人的；（六）未组织制定非物质文化遗产代表性项目保护规划，以及未对保护规划的实施情况进行监督检查的；（七）贪污、挪用非物质文化遗产保护经费的。
列举行为行政处分核对
-/
def check_3790a84de09f_58 : Rule := ⟨"违反本条例规定，文化主管部门和其他有关部门、非物质文化遗产保护工作机构及其工作人员在非物质文化遗产保护工作中", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未对濒临消失的非物质文化遗产项目及时予以记录和收集有关实物，以及未采取有效措施及时进行抢救性保护，造成严重后果的", ["未对征集收购和受赠的非物质文化遗产珍贵资料、实物、建（构）筑物、场所等妥善保护和管理，造成严重后果的", "进行非物质文化遗产调查时不尊重民族风俗、信仰和习惯，造成严重后果的", "违反法定条件和程序认定非物质文化遗产代表性项目及其保护单位和代表性传承人的", "帮助有关单位、个人提供虚假材料申报非物质文化遗产代表性项目及其保护单位和代表性传承人的", "未组织制定非物质文化遗产代表性项目保护规划，以及未对保护规划的实施情况进行监督检查的", "贪污、挪用非物质文化遗产保护经费的"]⟩
theorem rule_3790a84de09f_58 (e : Evidence) :
    review check_3790a84de09f_58 e = .matched ↔ supported check_3790a84de09f_58 e :=
  matched_iff check_3790a84de09f_58 e
example : tests check_3790a84de09f_58 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第三十八条（节选）　财政部门和其他有关监督管理部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）包庇或者纵容非税收入管理违法行为的；（二）对举报和投诉事项拖延、推诿或者不依法处理的；（三）不履行非税收入监督管理法定职责的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_77baf3d05e85_38 : Rule := ⟨"财政部门和其他有关监督管理部门及其工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "包庇或者纵容非税收入管理违法行为的", ["对举报和投诉事项拖延、推诿或者不依法处理的", "不履行非税收入监督管理法定职责的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_77baf3d05e85_38 (e : Evidence) :
    review check_77baf3d05e85_38 e = .matched ↔ supported check_77baf3d05e85_38 e :=
  matched_iff check_77baf3d05e85_38 e
example : tests check_77baf3d05e85_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第五十一条（节选）　市场监督管理等有关部门不履行法定职责或者玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_2a254412145f_51 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市场监督管理等有关部门不履行法定职责或者玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_2a254412145f_51 (e : Evidence) :
    review check_2a254412145f_51 e = .matched ↔ supported check_2a254412145f_51 e :=
  matched_iff check_2a254412145f_51 e
example : tests check_2a254412145f_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
