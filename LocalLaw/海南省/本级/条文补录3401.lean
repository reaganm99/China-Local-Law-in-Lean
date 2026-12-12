import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第三十一条（节选）　国家机关工作人员在城乡供水管理工作中有滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_f50b929bac03_31 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员在城乡供水管理工作中有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_f50b929bac03_31 (e : Evidence) :
    review check_f50b929bac03_31 e = .matched ↔ supported check_f50b929bac03_31 e :=
  matched_iff check_f50b929bac03_31 e
example : tests check_f50b929bac03_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第四十六条（节选）　园林绿化主管部门工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位、监察机关或者上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_aeadc4615c3a_46 : Rule := ⟨"", "由其所在单位、监察机关或者上级主管机关给予行政处分", some "其所在单位、监察机关或者上级主管机关", none, .administrative,
    "园林绿化主管部门工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_aeadc4615c3a_46 (e : Evidence) :
    review check_aeadc4615c3a_46 e = .matched ↔ supported check_aeadc4615c3a_46 e :=
  matched_iff check_aeadc4615c3a_46 e
example : tests check_aeadc4615c3a_46 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第三十七条（节选）　县级以上水行政主管部门或者其他有关部门有下列行为之一的，对直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定或者办理批准文件的；（二）发现违法行为或者接到对违法行为的举报不予查处的；（三）不按照规定履行水土保持监测职责的；（四）擅自减收、免收水土保持补偿费或者截留、挤占、挪用水土保持项目资金的；（五）其他履职不力、监管不严、失职渎职的行为。
列举行为处分核对
-/
def check_1a0fea2e80a9_37 : Rule := ⟨"县级以上水行政主管部门或者其他有关部门", "对直接负责的主管人员和其他责任人员依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "不依法作出行政许可决定或者办理批准文件的", ["发现违法行为或者接到对违法行为的举报不予查处的", "不按照规定履行水土保持监测职责的", "擅自减收、免收水土保持补偿费或者截留、挤占、挪用水土保持项目资金的", "其他履职不力、监管不严、失职渎职的行为"]⟩
theorem rule_1a0fea2e80a9_37 (e : Evidence) :
    review check_1a0fea2e80a9_37 e = .matched ↔ supported check_1a0fea2e80a9_37 e :=
  matched_iff check_1a0fea2e80a9_37 e
example : tests check_1a0fea2e80a9_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三十七条（节选）　国家机关工作人员玩忽职守或者包庇经营者侵害消费者合法权益的行为的，由其所在单位或者上级机关给予行政处分；
履职行为行政处分核对
-/
def check_f748abf5ed92_37 : Rule := ⟨"", "由其所在单位或者上级机关给予行政处分", some "其所在单位或者上级机关", none, .administrative,
    "国家机关工作人员玩忽职守或者包庇经营者侵害消费者合法权益的行为的", []⟩
theorem rule_f748abf5ed92_37 (e : Evidence) :
    review check_f748abf5ed92_37 e = .matched ↔ supported check_f748abf5ed92_37 e :=
  matched_iff check_f748abf5ed92_37 e
example : tests check_f748abf5ed92_37 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十九条（节选）　渔业行政主管部门和其所属的渔政渔港监督管理机构及其所属的工作人员违反本办法规定，有下列行为之一的，由有关行政机关依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）侵占或者私分罚没财物的；（二）参与和从事渔业生产经营活动的；（三）刁难当事人或者收受贿赂的；（四）违法实施渔业行政审批的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_0e1f08581592_39 : Rule := ⟨"渔业行政主管部门和其所属的渔政渔港监督管理机构及其所属的工作人员违反本办法规定，", "由有关行政机关依法对直接负责的主管人员和其他直接责任人员给予处分", some "有关行政机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "侵占或者私分罚没财物的", ["参与和从事渔业生产经营活动的", "刁难当事人或者收受贿赂的", "违法实施渔业行政审批的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_0e1f08581592_39 (e : Evidence) :
    review check_0e1f08581592_39 e = .matched ↔ supported check_0e1f08581592_39 e :=
  matched_iff check_0e1f08581592_39 e
example : tests check_0e1f08581592_39 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第五十七条（节选）　省人民政府无线电主管部门及其他相关部门在无线电监督管理工作中，有下列行为之一的，对主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定条件、程序许可频率、批准设置、使用无线电台（站）、发放无线电台执照的；（二）利用职权收受、索取财物的；（三）对违法行为不及时查处的；（四）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_f42452526143_57 : Rule := ⟨"省人民政府无线电主管部门及其他相关部门在无线电监督管理工作中，", "对主管人员和其他直接责任人员依法给予处分", none, some "主管人员和其他直接责任人员", .discipline,
    "违反规定条件、程序许可频率、批准设置、使用无线电台（站）、发放无线电台执照的", ["利用职权收受、索取财物的", "对违法行为不及时查处的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_f42452526143_57 (e : Evidence) :
    review check_f42452526143_57 e = .matched ↔ supported check_f42452526143_57 e :=
  matched_iff check_f42452526143_57 e
example : tests check_f42452526143_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第三十五条（节选）　无障碍环境建设管理相关部门的工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_a5a87b670d7f_35 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "无障碍环境建设管理相关部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a5a87b670d7f_35 (e : Evidence) :
    review check_a5a87b670d7f_35 e = .matched ↔ supported check_a5a87b670d7f_35 e :=
  matched_iff check_a5a87b670d7f_35 e
example : tests check_a5a87b670d7f_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第二十二条（节选）　县级以上人民政府生态环境主管部门和其他有关主管部门的工作人员，在机动车排气污染防治监督管理工作中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对擅自从事机动车排放定期检测，不予取缔或者不依法予以处理的；（二）违反规定要求机动车的所有人、使用人到其指定的场所接受机动车排放检验的；（三）违反规定对机动车排气污染进行监督抽测、收取费用的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_020c32d3a2f5_22 : Rule := ⟨"县级以上人民政府生态环境主管部门和其他有关主管部门的工作人员，在机动车排气污染防治监督管理工作中，", "依法给予处分", none, none, .discipline,
    "对擅自从事机动车排放定期检测，不予取缔或者不依法予以处理的", ["违反规定要求机动车的所有人、使用人到其指定的场所接受机动车排放检验的", "违反规定对机动车排气污染进行监督抽测、收取费用的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_020c32d3a2f5_22 (e : Evidence) :
    review check_020c32d3a2f5_22 e = .matched ↔ supported check_020c32d3a2f5_22 e :=
  matched_iff check_020c32d3a2f5_22 e
example : tests check_020c32d3a2f5_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第五十条（节选）　林业主管部门及其工作人员有下列行为之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）发现违法行为或者接到对违法行为的举报，不予查处的；（二）对未经审定、认定的品种违反规定予以推广的；（三）未按照规定履行监督管理职责的；（四）其他违反本条例规定的行为。
列举行为处分核对
-/
def check_b74b4ce88ee8_50 : Rule := ⟨"林业主管部门及其工作人员", "由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "发现违法行为或者接到对违法行为的举报，不予查处的", ["对未经审定、认定的品种违反规定予以推广的", "未按照规定履行监督管理职责的", "其他违反本条例规定的行为"]⟩
theorem rule_b74b4ce88ee8_50 (e : Evidence) :
    review check_b74b4ce88ee8_50 e = .matched ↔ supported check_b74b4ce88ee8_50 e :=
  matched_iff check_b74b4ce88ee8_50 e
example : tests check_b74b4ce88ee8_50 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第二十七条（节选）　负有珊瑚礁、砗磲保护职责的有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）非法批准占用、填毁珊瑚礁的；（二）未按规定受理投诉或者举报的；（三）对依法应当予以制止、处罚的违法行为不予制止、处罚的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_d6b24cae87af_27 : Rule := ⟨"负有珊瑚礁、砗磲保护职责的有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "非法批准占用、填毁珊瑚礁的", ["未按规定受理投诉或者举报的", "对依法应当予以制止、处罚的违法行为不予制止、处罚的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_d6b24cae87af_27 (e : Evidence) :
    review check_d6b24cae87af_27 e = .matched ↔ supported check_d6b24cae87af_27 e :=
  matched_iff check_d6b24cae87af_27 e
example : tests check_d6b24cae87af_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第二十三条（节选）　各级人民政府及其有关主管部门的工作人员有下列行为之一的，依法给予处分:（一）对不符合法定安全生产条件的涉及铁路安全的事项予以批准或者验收通过的；（二）发现危及铁路安全的重大隐患或者接到相关通报、投诉、举报后，不立即采取措施，或者不及时报告、查处的；（三）对铁路安全违法行为不及时查处或者推诿处理，以及对重大铁路安全隐患有失察责任的；（四）泄露举报人相关信息的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_bdadb3aadfc6_23 : Rule := ⟨"各级人民政府及其有关主管部门的工作人员", "依法给予处分", none, none, .discipline,
    "对不符合法定安全生产条件的涉及铁路安全的事项予以批准或者验收通过的", ["发现危及铁路安全的重大隐患或者接到相关通报、投诉、举报后，不立即采取措施，或者不及时报告、查处的", "对铁路安全违法行为不及时查处或者推诿处理，以及对重大铁路安全隐患有失察责任的", "泄露举报人相关信息的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_bdadb3aadfc6_23 (e : Evidence) :
    review check_bdadb3aadfc6_23 e = .matched ↔ supported check_bdadb3aadfc6_23 e :=
  matched_iff check_bdadb3aadfc6_23 e
example : tests check_bdadb3aadfc6_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第四十七条（节选）　县级以上人民政府环境保护、水务主管部门和其他相关部门及其工作人员，违反本条例规定，有下列行为之一，由相关主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可、行政处罚或者采取行政强制措施的；（二）未依法开展饮用水水源巡查、水质监测和综合评估的；（三）未依法处置饮用水水源污染事故，造成严重后果的；（四）发现违法行为或者接到对违法行为的举报后不依法查处的；（五）其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_b5843ebd5bd0_47 : Rule := ⟨"县级以上人民政府环境保护、水务主管部门和其他相关部门及其工作人员，违反本条例规定，", "由相关主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "相关主管部门、监察机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违法实施行政许可、行政处罚或者采取行政强制措施的", ["未依法开展饮用水水源巡查、水质监测和综合评估的", "未依法处置饮用水水源污染事故，造成严重后果的", "发现违法行为或者接到对违法行为的举报后不依法查处的", "其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_b5843ebd5bd0_47 (e : Evidence) :
    review check_b5843ebd5bd0_47 e = .matched ↔ supported check_b5843ebd5bd0_47 e :=
  matched_iff check_b5843ebd5bd0_47 e
example : tests check_b5843ebd5bd0_47 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
