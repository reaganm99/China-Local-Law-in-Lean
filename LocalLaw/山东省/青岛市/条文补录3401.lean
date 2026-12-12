import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第二十五条（节选）　专利行政执法人员有下列行为之一的,依法给予行政处分;构成犯罪的,依法追究刑事责任:（一）侵犯当事人的人身权、财产权和其他合法权益的;（二）挪用、贪污办案经费或者侵权案件处理费的;（三）包庇或者放纵假冒他人专利、冒充专利、侵犯专利权的单位或者个人的;（四）向假冒他人专利、冒充专利、侵犯专利权的单位或者个人泄露信息,帮助其逃避查处的;（五）泄露当事人的商业秘密的。
列举行为行政处分核对
-/
def check_46af0c27b3cf_25 : Rule := ⟨"专利行政执法人员", "依法给予行政处分", none, none, .administrative,
    "侵犯当事人的人身权、财产权和其他合法权益的", ["挪用、贪污办案经费或者侵权案件处理费的", "包庇或者放纵假冒他人专利、冒充专利、侵犯专利权的单位或者个人的", "向假冒他人专利、冒充专利、侵犯专利权的单位或者个人泄露信息,帮助其逃避查处的", "泄露当事人的商业秘密的"]⟩
theorem rule_46af0c27b3cf_25 (e : Evidence) :
    review check_46af0c27b3cf_25 e = .matched ↔ supported check_46af0c27b3cf_25 e :=
  matched_iff check_46af0c27b3cf_25 e
example : tests check_46af0c27b3cf_25 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第三十条（节选）　价格主管部门工作人员违反本条例规定，有下列行为之一的，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）拒不执行价格监测相关制度，影响价格监测正常实施的；（二）上报的价格监测数据审核不严，严重影响监测数据准确性、代表性的；（三）虚报、瞒报、伪造或者篡改价格监测数据，造成汇总数据严重失实的；（四）泄露国家秘密和商业秘密的。
列举行为处分核对
-/
def check_daec50664faf_30 : Rule := ⟨"价格主管部门工作人员违反本条例规定，", "由有关机关依法给予处分", some "有关机关", none, .discipline,
    "拒不执行价格监测相关制度，影响价格监测正常实施的", ["上报的价格监测数据审核不严，严重影响监测数据准确性、代表性的", "虚报、瞒报、伪造或者篡改价格监测数据，造成汇总数据严重失实的", "泄露国家秘密和商业秘密的"]⟩
theorem rule_daec50664faf_30 (e : Evidence) :
    review check_daec50664faf_30 e = .matched ↔ supported check_daec50664faf_30 e :=
  matched_iff check_daec50664faf_30 e
example : tests check_daec50664faf_30 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第五十二条（节选）　供水管理工作人员滥用职权、玩忽职守、徇私舞弊的,由有关部门给予处分;
履职行为处分核对
-/
def check_4b925ffb6665_52 : Rule := ⟨"", "由有关部门给予处分", some "有关部门", none, .discipline,
    "供水管理工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_4b925ffb6665_52 (e : Evidence) :
    review check_4b925ffb6665_52 e = .matched ↔ supported check_4b925ffb6665_52 e :=
  matched_iff check_4b925ffb6665_52 e
example : tests check_4b925ffb6665_52 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第三十二条（节选）　节水行政管理部门的工作人员玩忽职守、滥用职权、徇私舞弊的,由其所在单位或上级主管部门给予行政处分;
履职行为行政处分核对
-/
def check_4d2331ec7b76_32 : Rule := ⟨"", "由其所在单位或上级主管部门给予行政处分", some "其所在单位或上级主管部门", none, .administrative,
    "节水行政管理部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4d2331ec7b76_32 (e : Evidence) :
    review check_4d2331ec7b76_32 e = .matched ↔ supported check_4d2331ec7b76_32 e :=
  matched_iff check_4d2331ec7b76_32 e
example : tests check_4d2331ec7b76_32 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第十八条（节选）　烟草专卖行政主管部门的工作人员滥用职权、徇私舞弊、玩忽职守的,给予行政处分;
履职行为行政处分核对
-/
def check_0c68bfe09d54_18 : Rule := ⟨"", "给予行政处分", none, none, .administrative,
    "烟草专卖行政主管部门的工作人员滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_0c68bfe09d54_18 (e : Evidence) :
    review check_0c68bfe09d54_18 e = .matched ↔ supported check_0c68bfe09d54_18 e :=
  matched_iff check_0c68bfe09d54_18 e
example : tests check_0c68bfe09d54_18 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第二十六条（节选）　国家工作人员玩忽职守、滥用职权、徇私舞弊、不履行法定职责或者违法履行职责,致使老年人合法权益受到损害的,依法给予行政处分;
履职行为行政处分核对
-/
def check_18ac2ae92b39_26 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "国家工作人员玩忽职守、滥用职权、徇私舞弊、不履行法定职责或者违法履行职责,致使老年人合法权益受到损害的", []⟩
theorem rule_18ac2ae92b39_26 (e : Evidence) :
    review check_18ac2ae92b39_26 e = .matched ↔ supported check_18ac2ae92b39_26 e :=
  matched_iff check_18ac2ae92b39_26 e
example : tests check_18ac2ae92b39_26 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第四十八条（节选）　有关行政机关及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可的；（二）发现违法行为不及时查处的；（三）索取、收受他人财物或者谋取其他利益的；（四）参与或者变相参与机动车驾驶员培训、从业资格培训或者教练场经营业务的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_9b9ed1827e16_48 : Rule := ⟨"有关行政机关及其工作人员", "依法给予处分", none, none, .discipline,
    "违法实施行政许可的", ["发现违法行为不及时查处的", "索取、收受他人财物或者谋取其他利益的", "参与或者变相参与机动车驾驶员培训、从业资格培训或者教练场经营业务的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_9b9ed1827e16_48 (e : Evidence) :
    review check_9b9ed1827e16_48 e = .matched ↔ supported check_9b9ed1827e16_48 e :=
  matched_iff check_9b9ed1827e16_48 e
example : tests check_9b9ed1827e16_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第四十八条（节选）　有关行政机关工作人员在海洋渔业管理过程中有下列情形之一的,由其上级主管部门或者监察机关给予行政处分;构成犯罪的,依法追究刑事责任:（一）对符合条件的申请不予受理或者超越审批时限审批的;（二）对举报的违法行为不及时查处或者泄露举报人情况的;（三）滥用职权、玩忽职守的;（四）贪污受贿、徇私舞弊的;（五）泄露检查中知悉的商业秘密的。
列举行为行政处分核对
-/
def check_0072a0012f50_48 : Rule := ⟨"有关行政机关工作人员在海洋渔业管理过程中", "由其上级主管部门或者监察机关给予行政处分", some "其上级主管部门或者监察机关", none, .administrative,
    "对符合条件的申请不予受理或者超越审批时限审批的", ["对举报的违法行为不及时查处或者泄露举报人情况的", "滥用职权、玩忽职守的", "贪污受贿、徇私舞弊的", "泄露检查中知悉的商业秘密的"]⟩
theorem rule_0072a0012f50_48 (e : Evidence) :
    review check_0072a0012f50_48 e = .matched ↔ supported check_0072a0012f50_48 e :=
  matched_iff check_0072a0012f50_48 e
example : tests check_0072a0012f50_48 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三十九条（节选）　查处机关、相关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予处分；构成犯罪的，依法追究刑事责任：（一）未履行日常巡查职责的，或者发现违法建设不报告、不制止的；（二）接到投诉举报后未按照规定处理的；（三）不履行或者不正确履行违法建设查处职责的；（四）未按照规定履行协助、配合职责，对属于本部门的职责推诿、拖延或者拒绝履行的；（五）其他玩忽职守、滥用职权、徇私舞弊的情形。
列举行为处分核对
-/
def check_c24146af72c0_39 : Rule := ⟨"查处机关、相关部门及其工作人员", "对直接负责的主管人员和其他直接责任人依法给予处分", none, some "直接负责的主管人员和其他直接责任人", .discipline,
    "未履行日常巡查职责的，或者发现违法建设不报告、不制止的", ["接到投诉举报后未按照规定处理的", "不履行或者不正确履行违法建设查处职责的", "未按照规定履行协助、配合职责，对属于本部门的职责推诿、拖延或者拒绝履行的", "其他玩忽职守、滥用职权、徇私舞弊的情形"]⟩
theorem rule_c24146af72c0_39 (e : Evidence) :
    review check_c24146af72c0_39 e = .matched ↔ supported check_c24146af72c0_39 e :=
  matched_iff check_c24146af72c0_39 e
example : tests check_c24146af72c0_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
