import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十二条（节选）　自贸试验区应当按照国家规定开展税收政策试点改革，
依指定依据办理
-/
def check_42a3bf1a96dd_22 : Rule := ⟨.basis, "自贸试验区", "按照国家规定", "开展税收政策试点改革"⟩
theorem rule_42a3bf1a96dd_22 (e : Evidence) :
    review check_42a3bf1a96dd_22 e = .complete ↔ fulfilled check_42a3bf1a96dd_22 e :=
  complete_iff check_42a3bf1a96dd_22 e
example : tests check_42a3bf1a96dd_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十六条（节选）　对接受自贸试验区内有关单位和组织邀请开展商务贸易的外籍人员，出入境管理部门应当按照国家规定给予过境免签和临时入境便利。
依指定依据办理
-/
def check_42a3bf1a96dd_26 : Rule := ⟨.basis, "对接受自贸试验区内有关单位和组织邀请开展商务贸易的外籍人员，出入境管理部门", "按照国家规定", "给予过境免签和临时入境便利"⟩
theorem rule_42a3bf1a96dd_26 (e : Evidence) :
    review check_42a3bf1a96dd_26 e = .complete ↔ fulfilled check_42a3bf1a96dd_26 e :=
  complete_iff check_42a3bf1a96dd_26 e
example : tests check_42a3bf1a96dd_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十四条（节选）　自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章的部分规定的，有关部门应当及时提出意见，
及时办理
-/
def check_42a3bf1a96dd_64 : Rule := ⟨.time, "自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章的部分规定的，有关部门", "及时", "提出意见"⟩
theorem rule_42a3bf1a96dd_64 (e : Evidence) :
    review check_42a3bf1a96dd_64 e = .complete ↔ fulfilled check_42a3bf1a96dd_64 e :=
  complete_iff check_42a3bf1a96dd_64 e
example : tests check_42a3bf1a96dd_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第三十五条（节选）　专利权人或者利害关系人有证据证明相关产品、技术和服务假冒专利的，或者证明侵犯他人专利权并提供相关担保的，交易平台运营商应当及时采取删除、屏蔽等必要措施予以制止。
及时办理
-/
def check_5516b293877e_35 : Rule := ⟨.time, "专利权人或者利害关系人有证据证明相关产品、技术和服务假冒专利的，或者证明侵犯他人专利权并提供相关担保的，交易平台运营商", "及时", "采取删除、屏蔽等必要措施予以制止"⟩
theorem rule_5516b293877e_35 (e : Evidence) :
    review check_5516b293877e_35 e = .complete ↔ fulfilled check_5516b293877e_35 e :=
  complete_iff check_5516b293877e_35 e
example : tests check_5516b293877e_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二十二条（节选）　未成年犯管教机构和未成年人强制性教育机构应当按照有关规定组织实施义务教育的教学活动。
依指定依据办理
-/
def check_ff0a24b463c4_22 : Rule := ⟨.basis, "未成年犯管教机构和未成年人强制性教育机构", "按照有关规定", "组织实施义务教育的教学活动"⟩
theorem rule_ff0a24b463c4_22 (e : Evidence) :
    review check_ff0a24b463c4_22 e = .complete ↔ fulfilled check_ff0a24b463c4_22 e :=
  complete_iff check_ff0a24b463c4_22 e
example : tests check_ff0a24b463c4_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十四条（节选）　县级人民政府定期组织对学校校舍安全进行检查，对需要维修、改造的，应当及时予以维修、改造；
及时办理
-/
def check_ff0a24b463c4_34 : Rule := ⟨.time, "县级人民政府定期组织对学校校舍安全进行检查，对需要维修、改造的，", "及时", "予以维修、改造"⟩
theorem rule_ff0a24b463c4_34 (e : Evidence) :
    review check_ff0a24b463c4_34 e = .complete ↔ fulfilled check_ff0a24b463c4_34 e :=
  complete_iff check_ff0a24b463c4_34 e
example : tests check_ff0a24b463c4_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第二十六条（节选）　个人求职，应当如实提供本人基本信息以及与应聘岗位相关的知识、技能、工作经历、身体条件等情况。
如实提供
-/
def check_e89c8cff8cf9_26 : Rule := ⟨.truthful, "个人求职，", "如实", "提供本人基本信息以及与应聘岗位相关的知识、技能、工作经历、身体条件等情况"⟩
theorem rule_e89c8cff8cf9_26 (e : Evidence) :
    review check_e89c8cff8cf9_26 e = .complete ↔ fulfilled check_e89c8cff8cf9_26 e :=
  complete_iff check_e89c8cff8cf9_26 e
example : tests check_e89c8cff8cf9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十一条（节选）　承办单位答复代表后，如因各类原因答复内容有所调整的，应当及时将调整内容向代表反馈并说明相关情况。
及时办理
-/
def check_b3036c6a0651_21 : Rule := ⟨.time, "承办单位答复代表后，如因各类原因答复内容有所调整的，", "及时", "将调整内容向代表反馈并说明相关情况"⟩
theorem rule_b3036c6a0651_21 (e : Evidence) :
    review check_b3036c6a0651_21 e = .complete ↔ fulfilled check_b3036c6a0651_21 e :=
  complete_iff check_b3036c6a0651_21 e
example : tests check_b3036c6a0651_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第八十四条（节选）　有关专门委员会、常务委员会工作机构、省人民政府法制机构和有关部门、单位发现地方性法规存在与宪法、法律、行政法规相抵触，以及与本省其他法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止有关地方性法规的建议。
及时办理
-/
def check_52bf21deac90_84 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、省人民政府法制机构和有关部门、单位发现地方性法规存在与宪法、法律、行政法规相抵触，以及与本省其他法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止有关地方性法规的建议"⟩
theorem rule_52bf21deac90_84 (e : Evidence) :
    review check_52bf21deac90_84 e = .complete ↔ fulfilled check_52bf21deac90_84 e :=
  complete_iff check_52bf21deac90_84 e
example : tests check_52bf21deac90_84 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十条（节选）　常委会组成人员或者列席会议的人员，应当按时出席或者列席常委会会议。
按时办理
-/
def check_38997af1f283_10 : Rule := ⟨.time, "常委会组成人员或者列席会议的人员，", "按时", "出席或者列席常委会会议"⟩
theorem rule_38997af1f283_10 (e : Evidence) :
    review check_38997af1f283_10 e = .complete ↔ fulfilled check_38997af1f283_10 e :=
  complete_iff check_38997af1f283_10 e
example : tests check_38997af1f283_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十八条（节选）　在调查中有关单位应当如实提供情况和资料。
如实提供
-/
def check_38997af1f283_28 : Rule := ⟨.truthful, "在调查中有关单位", "如实", "提供情况和资料"⟩
theorem rule_38997af1f283_28 (e : Evidence) :
    review check_38997af1f283_28 e = .complete ↔ fulfilled check_38997af1f283_28 e :=
  complete_iff check_38997af1f283_28 e
example : tests check_38997af1f283_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十七条（节选）　代表应当按时出席会议，
按时办理
-/
def check_84590a6880d3_17 : Rule := ⟨.time, "代表", "按时", "出席会议"⟩
theorem rule_84590a6880d3_17 (e : Evidence) :
    review check_84590a6880d3_17 e = .complete ↔ fulfilled check_84590a6880d3_17 e :=
  complete_iff check_84590a6880d3_17 e
example : tests check_84590a6880d3_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第七十一条（节选）　省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告等，应当及时在湖北人大网、《湖北日报》等媒体上公布，
及时办理
-/
def check_84590a6880d3_71 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告等，", "及时", "在湖北人大网、《湖北日报》等媒体上公布"⟩
theorem rule_84590a6880d3_71 (e : Evidence) :
    review check_84590a6880d3_71 e = .complete ↔ fulfilled check_84590a6880d3_71 e :=
  complete_iff check_84590a6880d3_71 e
example : tests check_84590a6880d3_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第二十七条（节选）　省人民政府采取价格干预措施，应当及时向社会公告实施价格干预措施的地域范围、商品或者服务品种和具体内容。
及时办理
-/
def check_6de1381e0511_27 : Rule := ⟨.time, "省人民政府采取价格干预措施，", "及时", "向社会公告实施价格干预措施的地域范围、商品或者服务品种和具体内容"⟩
theorem rule_6de1381e0511_27 (e : Evidence) :
    review check_6de1381e0511_27 e = .complete ↔ fulfilled check_6de1381e0511_27 e :=
  complete_iff check_6de1381e0511_27 e
example : tests check_6de1381e0511_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二十八条（节选）　对企业不履行相关义务的，应当及时提出纠正意见，
及时办理
-/
def check_a5e0560f81e7_28 : Rule := ⟨.time, "对企业不履行相关义务的，", "及时", "提出纠正意见"⟩
theorem rule_a5e0560f81e7_28 (e : Evidence) :
    review check_a5e0560f81e7_28 e = .complete ↔ fulfilled check_a5e0560f81e7_28 e :=
  complete_iff check_a5e0560f81e7_28 e
example : tests check_a5e0560f81e7_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十二条（节选）　县级以上地方总工会对重大集体劳动争议，应当及时向同级人民政府报告，
及时办理
-/
def check_a5e0560f81e7_32 : Rule := ⟨.time, "县级以上地方总工会对重大集体劳动争议，", "及时", "向同级人民政府报告"⟩
theorem rule_a5e0560f81e7_32 (e : Evidence) :
    review check_a5e0560f81e7_32 e = .complete ↔ fulfilled check_a5e0560f81e7_32 e :=
  complete_iff check_a5e0560f81e7_32 e
example : tests check_a5e0560f81e7_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第十条（节选）　职工代表应当及时向企业反映涉及职工权益的意见、要求以及职工对企业生产经营、管理等方面提出的建议，
及时办理
-/
def check_b9e68fa0a43b_10 : Rule := ⟨.time, "职工代表", "及时", "向企业反映涉及职工权益的意见、要求以及职工对企业生产经营、管理等方面提出的建议"⟩
theorem rule_b9e68fa0a43b_10 (e : Evidence) :
    review check_b9e68fa0a43b_10 e = .complete ↔ fulfilled check_b9e68fa0a43b_10 e :=
  complete_iff check_b9e68fa0a43b_10 e
example : tests check_b9e68fa0a43b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第三十条（节选）　企业对依法行使民主管理权利的职工、职工代表和工会工作人员进行压制、阻挠和打击报复，有关部门应当及时依法处理，
及时办理
-/
def check_b9e68fa0a43b_30 : Rule := ⟨.time, "企业对依法行使民主管理权利的职工、职工代表和工会工作人员进行压制、阻挠和打击报复，有关部门", "及时", "依法处理"⟩
theorem rule_b9e68fa0a43b_30 (e : Evidence) :
    review check_b9e68fa0a43b_30 e = .complete ↔ fulfilled check_b9e68fa0a43b_30 e :=
  complete_iff check_b9e68fa0a43b_30 e
example : tests check_b9e68fa0a43b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二十三条（节选）　被举报、投诉的单位及其工作人员，在接受有关行政机关调查时，应当如实反映情况，
如实提供
-/
def check_26ab622a738a_23 : Rule := ⟨.truthful, "被举报、投诉的单位及其工作人员，在接受有关行政机关调查时，", "如实", "反映情况"⟩
theorem rule_26ab622a738a_23 (e : Evidence) :
    review check_26ab622a738a_23 e = .complete ↔ fulfilled check_26ab622a738a_23 e :=
  complete_iff check_26ab622a738a_23 e
example : tests check_26ab622a738a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第十条（节选）　省和茶叶主产区人民政府农业农村主管部门应当会同自然资源等主管部门加强对茶树种质资源的保护和利用，
会同办理
-/
def check_77bfe32ea24e_10 : Rule := ⟨.joint, "省和茶叶主产区人民政府农业农村主管部门", "会同自然资源等主管部门", "加强对茶树种质资源的保护和利用"⟩
theorem rule_77bfe32ea24e_10 (e : Evidence) :
    review check_77bfe32ea24e_10 e = .complete ↔ fulfilled check_77bfe32ea24e_10 e :=
  complete_iff check_77bfe32ea24e_10 e
example : tests check_77bfe32ea24e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二十八条（节选）　革命老区发展资金应当及时拨付到位，
及时办理
-/
def check_c07c8100ec8d_28 : Rule := ⟨.time, "革命老区发展资金", "及时", "拨付到位"⟩
theorem rule_c07c8100ec8d_28 (e : Evidence) :
    review check_c07c8100ec8d_28 e = .complete ↔ fulfilled check_c07c8100ec8d_28 e :=
  complete_iff check_c07c8100ec8d_28 e
example : tests check_c07c8100ec8d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第二十五条（节选）　市（州）、县（市、区）人民政府应当定期举办本行政区域的运动会；
周期办理
-/
def check_6b7b02789fb2_25 : Rule := ⟨.period, "市（州）、县（市、区）人民政府", "定期", "举办本行政区域的运动会"⟩
theorem rule_6b7b02789fb2_25 (e : Evidence) :
    review check_6b7b02789fb2_25 e = .complete ↔ fulfilled check_6b7b02789fb2_25 e :=
  complete_iff check_6b7b02789fb2_25 e
example : tests check_6b7b02789fb2_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十九条（节选）　改革主体应当及时发布改革信息，
及时办理
-/
def check_48e33b1633c8_29 : Rule := ⟨.time, "改革主体", "及时", "发布改革信息"⟩
theorem rule_48e33b1633c8_29 (e : Evidence) :
    review check_48e33b1633c8_29 e = .complete ↔ fulfilled check_48e33b1633c8_29 e :=
  complete_iff check_48e33b1633c8_29 e
example : tests check_48e33b1633c8_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十四条（节选）　对确需处置的馆藏文献信息，应当根据国家有关规定进行处置。
依指定依据办理
-/
def check_50741d75a530_24 : Rule := ⟨.basis, "对确需处置的馆藏文献信息，", "根据国家有关规定", "进行处置"⟩
theorem rule_50741d75a530_24 (e : Evidence) :
    review check_50741d75a530_24 e = .complete ↔ fulfilled check_50741d75a530_24 e :=
  complete_iff check_50741d75a530_24 e
example : tests check_50741d75a530_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第三十四条（节选）　公共图书馆应当定期组织有资质的第三方专业检测机构对馆内空气中持久性有机污染物进行监测，
周期办理
-/
def check_50741d75a530_34 : Rule := ⟨.period, "公共图书馆", "定期", "组织有资质的第三方专业检测机构对馆内空气中持久性有机污染物进行监测"⟩
theorem rule_50741d75a530_34 (e : Evidence) :
    review check_50741d75a530_34 e = .complete ↔ fulfilled check_50741d75a530_34 e :=
  complete_iff check_50741d75a530_34 e
example : tests check_50741d75a530_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第十四条（节选）　公安机关交通管理部门在调查处理道路交通安全违法行为或者交通事故时，发现公路路产损坏或者存在安全隐患的，应当及时告知并协助公路管理机构依法处理。
及时办理
-/
def check_90ef4a6a5fc5_14 : Rule := ⟨.time, "公安机关交通管理部门在调查处理道路交通安全违法行为或者交通事故时，发现公路路产损坏或者存在安全隐患的，", "及时", "告知并协助公路管理机构依法处理"⟩
theorem rule_90ef4a6a5fc5_14 (e : Evidence) :
    review check_90ef4a6a5fc5_14 e = .complete ↔ fulfilled check_90ef4a6a5fc5_14 e :=
  complete_iff check_90ef4a6a5fc5_14 e
example : tests check_90ef4a6a5fc5_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第二十七条（节选）　公路管理机构、道路运输管理机构发现拼装或者擅自改装的货运车辆，应当及时告知公安机关交通管理部门，
及时办理
-/
def check_90ef4a6a5fc5_27 : Rule := ⟨.time, "公路管理机构、道路运输管理机构发现拼装或者擅自改装的货运车辆，", "及时", "告知公安机关交通管理部门"⟩
theorem rule_90ef4a6a5fc5_27 (e : Evidence) :
    review check_90ef4a6a5fc5_27 e = .complete ↔ fulfilled check_90ef4a6a5fc5_27 e :=
  complete_iff check_90ef4a6a5fc5_27 e
example : tests check_90ef4a6a5fc5_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第三十条（节选）　对内部审计发现的典型性、普遍性、倾向性问题，单位应当及时分析研究，
及时办理
-/
def check_2db6416b9e89_30 : Rule := ⟨.time, "对内部审计发现的典型性、普遍性、倾向性问题，单位", "及时", "分析研究"⟩
theorem rule_2db6416b9e89_30 (e : Evidence) :
    review check_2db6416b9e89_30 e = .complete ↔ fulfilled check_2db6416b9e89_30 e :=
  complete_iff check_2db6416b9e89_30 e
example : tests check_2db6416b9e89_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第十四条（节选）　因发生污染事故，造成或者可能造成农产品产地环境污染的，有关单位和个人应当及时采取控制措施，
及时办理
-/
def check_c543ab12af9d_14 : Rule := ⟨.time, "因发生污染事故，造成或者可能造成农产品产地环境污染的，有关单位和个人", "及时", "采取控制措施"⟩
theorem rule_c543ab12af9d_14 (e : Evidence) :
    review check_c543ab12af9d_14 e = .complete ↔ fulfilled check_c543ab12af9d_14 e :=
  complete_iff check_c543ab12af9d_14 e
example : tests check_c543ab12af9d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第二十条（节选）　农药、兽药经营者应当如实向购买者说明农药、兽药的使用范围、使用方法及剂量、使用技术要求及注意事项，
如实提供
-/
def check_c543ab12af9d_20 : Rule := ⟨.truthful, "农药、兽药经营者", "如实", "向购买者说明农药、兽药的使用范围、使用方法及剂量、使用技术要求及注意事项"⟩
theorem rule_c543ab12af9d_20 (e : Evidence) :
    review check_c543ab12af9d_20 e = .complete ↔ fulfilled check_c543ab12af9d_20 e :=
  complete_iff check_c543ab12af9d_20 e
example : tests check_c543ab12af9d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第二十八条（节选）　经检测不符合农产品质量安全标准的农产品，应当及时采取管控措施，
及时办理
-/
def check_c543ab12af9d_28 : Rule := ⟨.time, "经检测不符合农产品质量安全标准的农产品，", "及时", "采取管控措施"⟩
theorem rule_c543ab12af9d_28 (e : Evidence) :
    review check_c543ab12af9d_28 e = .complete ↔ fulfilled check_c543ab12af9d_28 e :=
  complete_iff check_c543ab12af9d_28 e
example : tests check_c543ab12af9d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第三十条（节选）　县级人民政府民政部门应当定期组织工作人员进行业务培训。
周期办理
-/
def check_d1ef06c1e5ea_30 : Rule := ⟨.period, "县级人民政府民政部门", "定期", "组织工作人员进行业务培训"⟩
theorem rule_d1ef06c1e5ea_30 (e : Evidence) :
    review check_d1ef06c1e5ea_30 e = .complete ↔ fulfilled check_d1ef06c1e5ea_30 e :=
  complete_iff check_d1ef06c1e5ea_30 e
example : tests check_d1ef06c1e5ea_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第二十九条（节选）　农业农村、市场监督管理部门应当及时受理和查处有关农村可再生能源设备和产品质量的举报和投诉。
及时办理
-/
def check_93db01053232_29 : Rule := ⟨.time, "农业农村、市场监督管理部门", "及时", "受理和查处有关农村可再生能源设备和产品质量的举报和投诉"⟩
theorem rule_93db01053232_29 (e : Evidence) :
    review check_93db01053232_29 e = .complete ↔ fulfilled check_93db01053232_29 e :=
  complete_iff check_93db01053232_29 e
example : tests check_93db01053232_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第二十二条（节选）　从事动物和动物产品生产、经营、加工、贮藏、运输、无害化处理等活动的单位和个人，应当按照国家规定处理相关运载工具、垫料、包装物、容器等被污染的物品，
依指定依据办理
-/
def check_9375f55d4569_22 : Rule := ⟨.basis, "从事动物和动物产品生产、经营、加工、贮藏、运输、无害化处理等活动的单位和个人，", "按照国家规定", "处理相关运载工具、垫料、包装物、容器等被污染的物品"⟩
theorem rule_9375f55d4569_22 (e : Evidence) :
    review check_9375f55d4569_22 e = .complete ↔ fulfilled check_9375f55d4569_22 e :=
  complete_iff check_9375f55d4569_22 e
example : tests check_9375f55d4569_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第五十六条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_1baae04b3e56_56 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_1baae04b3e56_56 (e : Evidence) :
    review check_1baae04b3e56_56 e = .complete ↔ fulfilled check_1baae04b3e56_56 e :=
  complete_iff check_1baae04b3e56_56 e
example : tests check_1baae04b3e56_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第二十一条（节选）　家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关应当当场出具告诫书。
当场办理
-/
def check_6a402c77fa88_21 : Rule := ⟨.time, "家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关", "当场", "出具告诫书"⟩
theorem rule_6a402c77fa88_21 (e : Evidence) :
    review check_6a402c77fa88_21 e = .complete ↔ fulfilled check_6a402c77fa88_21 e :=
  complete_iff check_6a402c77fa88_21 e
example : tests check_6a402c77fa88_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十四条（节选）　人大常委会通过人事任免事项后，应当及时行文通知提请机关，
及时办理
-/
def check_6d0701d9bc1f_44 : Rule := ⟨.time, "人大常委会通过人事任免事项后，", "及时", "行文通知提请机关"⟩
theorem rule_6d0701d9bc1f_44 (e : Evidence) :
    review check_6d0701d9bc1f_44 e = .complete ↔ fulfilled check_6d0701d9bc1f_44 e :=
  complete_iff check_6d0701d9bc1f_44 e
example : tests check_6d0701d9bc1f_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十条（节选）　人大常委会工作机构应当每年年底向人民政府、人民法院、人民检察院和专门委员会、人大常委会组成人员、人大代表以及社会公众征集重大事项议题，
逐年办理
-/
def check_0944aa481ec4_10 : Rule := ⟨.period, "人大常委会工作机构", "每年", "年底向人民政府、人民法院、人民检察院和专门委员会、人大常委会组成人员、人大代表以及社会公众征集重大事项议题"⟩
theorem rule_0944aa481ec4_10 (e : Evidence) :
    review check_0944aa481ec4_10 e = .complete ↔ fulfilled check_0944aa481ec4_10 e :=
  complete_iff check_0944aa481ec4_10 e
example : tests check_0944aa481ec4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十九条（节选）　市场监督管理部门或者其他有关行政主管部门查处合同违法行为时，对涉嫌犯罪的案件，应当及时移送司法机关。
及时办理
-/
def check_9334f90994ee_19 : Rule := ⟨.time, "市场监督管理部门或者其他有关行政主管部门查处合同违法行为时，对涉嫌犯罪的案件，", "及时", "移送司法机关"⟩
theorem rule_9334f90994ee_19 (e : Evidence) :
    review check_9334f90994ee_19 e = .complete ↔ fulfilled check_9334f90994ee_19 e :=
  complete_iff check_9334f90994ee_19 e
example : tests check_9334f90994ee_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第五十三条（节选）　接受举报的机关应当及时调查处理，
及时办理
-/
def check_b306c911ce54_53 : Rule := ⟨.time, "接受举报的机关", "及时", "调查处理"⟩
theorem rule_b306c911ce54_53 (e : Evidence) :
    review check_b306c911ce54_53 e = .complete ↔ fulfilled check_b306c911ce54_53 e :=
  complete_iff check_b306c911ce54_53 e
example : tests check_b306c911ce54_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第七条（节选）　制定国土空间规划、区域经济开发规划，必须按照国家规定进行地质环境影响评价。
依指定依据办理
-/
def check_0c3a3bae48f9_7 : Rule := ⟨.basis, "制定国土空间规划、区域经济开发规划，", "按照国家规定", "进行地质环境影响评价"⟩
theorem rule_0c3a3bae48f9_7 (e : Evidence) :
    review check_0c3a3bae48f9_7 e = .complete ↔ fulfilled check_0c3a3bae48f9_7 e :=
  complete_iff check_0c3a3bae48f9_7 e
example : tests check_0c3a3bae48f9_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第十八条（节选）　勘查、开采矿产资源造成地质环境破坏或者诱发地质灾害的，应当及时向当地自然资源主管部门报告，
及时办理
-/
def check_0c3a3bae48f9_18 : Rule := ⟨.time, "勘查、开采矿产资源造成地质环境破坏或者诱发地质灾害的，", "及时", "向当地自然资源主管部门报告"⟩
theorem rule_0c3a3bae48f9_18 (e : Evidence) :
    review check_0c3a3bae48f9_18 e = .complete ↔ fulfilled check_0c3a3bae48f9_18 e :=
  complete_iff check_0c3a3bae48f9_18 e
example : tests check_0c3a3bae48f9_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第三十二条（节选）　城乡规划主管部门应当会同国土资源、公安、消防、环保、人防等有关部门编制地下空间开发利用规划，
会同办理
-/
def check_8182a9dcd187_32 : Rule := ⟨.joint, "城乡规划主管部门", "会同国土资源、公安、消防、环保、人防等有关部门", "编制地下空间开发利用规划"⟩
theorem rule_8182a9dcd187_32 (e : Evidence) :
    review check_8182a9dcd187_32 e = .complete ↔ fulfilled check_8182a9dcd187_32 e :=
  complete_iff check_8182a9dcd187_32 e
example : tests check_8182a9dcd187_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第五十九条（节选）　城乡规划主管部门作出责令停止违法建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，城乡规划主管部门应当及时报由本级人民政府责成有关执法部门依法采取查封施工现场、强制拆除等措施，
及时办理
-/
def check_8182a9dcd187_59 : Rule := ⟨.time, "城乡规划主管部门作出责令停止违法建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，城乡规划主管部门", "及时", "报由本级人民政府责成有关执法部门依法采取查封施工现场、强制拆除等措施"⟩
theorem rule_8182a9dcd187_59 (e : Evidence) :
    review check_8182a9dcd187_59 e = .complete ↔ fulfilled check_8182a9dcd187_59 e :=
  complete_iff check_8182a9dcd187_59 e
example : tests check_8182a9dcd187_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第十三条（节选）　出现污染、损毁、移位或者丢失，影响市容的，产权单位、维护单位应当及时维修、更换、复位或者补设。
及时办理
-/
def check_9cd7a1ce2d4c_13 : Rule := ⟨.time, "出现污染、损毁、移位或者丢失，影响市容的，产权单位、维护单位", "及时", "维修、更换、复位或者补设"⟩
theorem rule_9cd7a1ce2d4c_13 (e : Evidence) :
    review check_9cd7a1ce2d4c_13 e = .complete ↔ fulfilled check_9cd7a1ce2d4c_13 e :=
  complete_iff check_9cd7a1ce2d4c_13 e
example : tests check_9cd7a1ce2d4c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第二十七条（节选）　城市生活垃圾产生者应当按照国家有关规定缴纳生活垃圾处理费。
依指定依据办理
-/
def check_9cd7a1ce2d4c_27 : Rule := ⟨.basis, "城市生活垃圾产生者", "按照国家有关规定", "缴纳生活垃圾处理费"⟩
theorem rule_9cd7a1ce2d4c_27 (e : Evidence) :
    review check_9cd7a1ce2d4c_27 e = .complete ↔ fulfilled check_9cd7a1ce2d4c_27 e :=
  complete_iff check_9cd7a1ce2d4c_27 e
example : tests check_9cd7a1ce2d4c_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第三十八条（节选）　大气污染防治设施因维修、故障等原因不能正常使用的，排污单位应当及时报告所在地县级以上人民政府生态环境主管部门，
及时办理
-/
def check_5be3f7717b57_38 : Rule := ⟨.time, "大气污染防治设施因维修、故障等原因不能正常使用的，排污单位", "及时", "报告所在地县级以上人民政府生态环境主管部门"⟩
theorem rule_5be3f7717b57_38 (e : Evidence) :
    review check_5be3f7717b57_38 e = .complete ↔ fulfilled check_5be3f7717b57_38 e :=
  complete_iff check_5be3f7717b57_38 e
example : tests check_5be3f7717b57_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第五十六条（节选）　探矿权人、采矿权人应当及时整修被损坏的道路和露天采矿场的边坡、断面，
及时办理
-/
def check_5be3f7717b57_56 : Rule := ⟨.time, "探矿权人、采矿权人", "及时", "整修被损坏的道路和露天采矿场的边坡、断面"⟩
theorem rule_5be3f7717b57_56 (e : Evidence) :
    review check_5be3f7717b57_56 e = .complete ↔ fulfilled check_5be3f7717b57_56 e :=
  complete_iff check_5be3f7717b57_56 e
example : tests check_5be3f7717b57_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第二十二条（节选）　在二级天然林保护范围内从事采集种子、采挖野生植物、开展游憩等活动，应当依照法律、法规的规定办理相关手续，
依指定依据办理
-/
def check_a4ed74d30762_22 : Rule := ⟨.basis, "在二级天然林保护范围内从事采集种子、采挖野生植物、开展游憩等活动，", "依照法律、法规的规定", "办理相关手续"⟩
theorem rule_a4ed74d30762_22 (e : Evidence) :
    review check_a4ed74d30762_22 e = .complete ↔ fulfilled check_a4ed74d30762_22 e :=
  complete_iff check_a4ed74d30762_22 e
example : tests check_a4ed74d30762_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第三十七条（节选）　学校发现教职工患有精神性疾病或者具有其他可能影响学生身心健康的情形，应当及时采取调整工作岗位等必要措施。
及时办理
-/
def check_baff3bd55a11_37 : Rule := ⟨.time, "学校发现教职工患有精神性疾病或者具有其他可能影响学生身心健康的情形，", "及时", "采取调整工作岗位等必要措施"⟩
theorem rule_baff3bd55a11_37 (e : Evidence) :
    review check_baff3bd55a11_37 e = .complete ↔ fulfilled check_baff3bd55a11_37 e :=
  complete_iff check_baff3bd55a11_37 e
example : tests check_baff3bd55a11_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十五条（节选）　中小学校和幼儿园应当按照国家规定办理校方责任保险。
依指定依据办理
-/
def check_baff3bd55a11_45 : Rule := ⟨.basis, "中小学校和幼儿园", "按照国家规定", "办理校方责任保险"⟩
theorem rule_baff3bd55a11_45 (e : Evidence) :
    review check_baff3bd55a11_45 e = .complete ↔ fulfilled check_baff3bd55a11_45 e :=
  complete_iff check_baff3bd55a11_45 e
example : tests check_baff3bd55a11_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第二十六条（节选）　出现险情时，应当立即下达停产或者停止作业命令，
立即办理
-/
def check_aada10e7d458_26 : Rule := ⟨.time, "出现险情时，", "立即", "下达停产或者停止作业命令"⟩
theorem rule_aada10e7d458_26 (e : Evidence) :
    review check_aada10e7d458_26 e = .complete ↔ fulfilled check_aada10e7d458_26 e :=
  complete_iff check_aada10e7d458_26 e
example : tests check_aada10e7d458_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第二十八条（节选）　工作场所有毒有害物质浓度不符合标准时，应当立即采取治理措施，
立即办理
-/
def check_aada10e7d458_28 : Rule := ⟨.time, "工作场所有毒有害物质浓度不符合标准时，", "立即", "采取治理措施"⟩
theorem rule_aada10e7d458_28 (e : Evidence) :
    review check_aada10e7d458_28 e = .complete ↔ fulfilled check_aada10e7d458_28 e :=
  complete_iff check_aada10e7d458_28 e
example : tests check_aada10e7d458_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十四条（节选）　发现违法信息，应当立即采取处置措施，
立即办理
-/
def check_eb60720ae008_44 : Rule := ⟨.time, "发现违法信息，", "立即", "采取处置措施"⟩
theorem rule_eb60720ae008_44 (e : Evidence) :
    review check_eb60720ae008_44 e = .complete ↔ fulfilled check_eb60720ae008_44 e :=
  complete_iff check_eb60720ae008_44 e
example : tests check_eb60720ae008_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第八条（节选）　财政部门应当会同有关部门建立会计人员诚信档案，
会同办理
-/
def check_b2205d435db5_8 : Rule := ⟨.joint, "财政部门", "会同有关部门", "建立会计人员诚信档案"⟩
theorem rule_b2205d435db5_8 (e : Evidence) :
    review check_b2205d435db5_8 e = .complete ↔ fulfilled check_b2205d435db5_8 e :=
  complete_iff check_b2205d435db5_8 e
example : tests check_b2205d435db5_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十条（节选）　单位发生的经济业务事项，必须及时办理会计手续，
及时办理
-/
def check_b2205d435db5_10 : Rule := ⟨.time, "单位发生的经济业务事项，", "及时", "办理会计手续"⟩
theorem rule_b2205d435db5_10 (e : Evidence) :
    review check_b2205d435db5_10 e = .complete ↔ fulfilled check_b2205d435db5_10 e :=
  complete_iff check_b2205d435db5_10 e
example : tests check_b2205d435db5_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十二条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当及时向代表和交办机构反馈。
及时办理
-/
def check_8ce4bcdbcd26_32 : Rule := ⟨.time, "有关机关、组织对报告中提出的意见和建议的研究处理情况", "及时", "向代表和交办机构反馈"⟩
theorem rule_8ce4bcdbcd26_32 (e : Evidence) :
    review check_8ce4bcdbcd26_32 e = .complete ↔ fulfilled check_8ce4bcdbcd26_32 e :=
  complete_iff check_8ce4bcdbcd26_32 e
example : tests check_8ce4bcdbcd26_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第四十一条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_8ce4bcdbcd26_41 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_8ce4bcdbcd26_41 (e : Evidence) :
    review check_8ce4bcdbcd26_41 e = .complete ↔ fulfilled check_8ce4bcdbcd26_41 e :=
  complete_iff check_8ce4bcdbcd26_41 e
example : tests check_8ce4bcdbcd26_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第四十九条（节选）　县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_8ce4bcdbcd26_49 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_8ce4bcdbcd26_49 (e : Evidence) :
    review check_8ce4bcdbcd26_49 e = .complete ↔ fulfilled check_8ce4bcdbcd26_49 e :=
  complete_iff check_8ce4bcdbcd26_49 e
example : tests check_8ce4bcdbcd26_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十六条（节选）　农民专业合作社应当及时向成员提供生产经营服务，
及时办理
-/
def check_a62a4bae143c_16 : Rule := ⟨.time, "农民专业合作社", "及时", "向成员提供生产经营服务"⟩
theorem rule_a62a4bae143c_16 (e : Evidence) :
    review check_a62a4bae143c_16 e = .complete ↔ fulfilled check_a62a4bae143c_16 e :=
  complete_iff check_a62a4bae143c_16 e
example : tests check_a62a4bae143c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第十四条（节选）　人民政府应当按照监督法第十八条以及本办法的规定提交决算草案和计划、预算执行情况的报告。
依指定依据办理
-/
def check_7398f4c8ec8c_14 : Rule := ⟨.basis, "人民政府", "按照监督法第十八条以及本办法的规定", "提交决算草案和计划、预算执行情况的报告"⟩
theorem rule_7398f4c8ec8c_14 (e : Evidence) :
    review check_7398f4c8ec8c_14 e = .complete ↔ fulfilled check_7398f4c8ec8c_14 e :=
  complete_iff check_7398f4c8ec8c_14 e
example : tests check_7398f4c8ec8c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三十八条（节选）　人民政府及其有关部门、人民法院和人民检察院的负责人，应当当场答复询问；
当场办理
-/
def check_7398f4c8ec8c_38 : Rule := ⟨.time, "人民政府及其有关部门、人民法院和人民检察院的负责人，", "当场", "答复询问"⟩
theorem rule_7398f4c8ec8c_38 (e : Evidence) :
    review check_7398f4c8ec8c_38 e = .complete ↔ fulfilled check_7398f4c8ec8c_38 e :=
  complete_iff check_7398f4c8ec8c_38 e
example : tests check_7398f4c8ec8c_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第二十二条（节选）　娱乐场所经营者、住宿经营者、房屋出租人发现可能侵害妇女权益的违法犯罪行为，应当及时向公安机关报告。
及时办理
-/
def check_404c86af48be_22 : Rule := ⟨.time, "娱乐场所经营者、住宿经营者、房屋出租人发现可能侵害妇女权益的违法犯罪行为，", "及时", "向公安机关报告"⟩
theorem rule_404c86af48be_22 (e : Evidence) :
    review check_404c86af48be_22 e = .complete ↔ fulfilled check_404c86af48be_22 e :=
  complete_iff check_404c86af48be_22 e
example : tests check_404c86af48be_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第二十条（节选）　职工董事和职工监事应当定期向产生其的职工（代表）大会报告履行职责情况，
周期办理
-/
def check_6d2ca807370c_20 : Rule := ⟨.period, "职工董事和职工监事", "定期", "向产生其的职工（代表）大会报告履行职责情况"⟩
theorem rule_6d2ca807370c_20 (e : Evidence) :
    review check_6d2ca807370c_20 e = .complete ↔ fulfilled check_6d2ca807370c_20 e :=
  complete_iff check_6d2ca807370c_20 e
example : tests check_6d2ca807370c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十五条（节选）　经办侨汇的银行应当及时兑付侨汇，
及时办理
-/
def check_51376753f2ce_25 : Rule := ⟨.time, "经办侨汇的银行", "及时", "兑付侨汇"⟩
theorem rule_51376753f2ce_25 (e : Evidence) :
    review check_51376753f2ce_25 e = .complete ↔ fulfilled check_51376753f2ce_25 e :=
  complete_iff check_51376753f2ce_25 e
example : tests check_51376753f2ce_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十九条（节选）　各地应当定期组织教师进行身体健康检查，
周期办理
-/
def check_db3efb96d407_29 : Rule := ⟨.period, "各地", "定期", "组织教师进行身体健康检查"⟩
theorem rule_db3efb96d407_29 (e : Evidence) :
    review check_db3efb96d407_29 e = .complete ↔ fulfilled check_db3efb96d407_29 e :=
  complete_iff check_db3efb96d407_29 e
example : tests check_db3efb96d407_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第六条（节选）　村民委员会每届任期五年，届满应当及时举行换届选举。
及时办理
-/
def check_d83a689ed2cf_6 : Rule := ⟨.time, "村民委员会每届任期五年，届满", "及时", "举行换届选举"⟩
theorem rule_d83a689ed2cf_6 (e : Evidence) :
    review check_d83a689ed2cf_6 e = .complete ↔ fulfilled check_d83a689ed2cf_6 e :=
  complete_iff check_d83a689ed2cf_6 e
example : tests check_d83a689ed2cf_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第十一条（节选）　属于村民小组集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况应当及时向本村民小组的村民公布。
及时办理
-/
def check_d83a689ed2cf_11 : Rule := ⟨.time, "属于村民小组集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况", "及时", "向本村民小组的村民公布"⟩
theorem rule_d83a689ed2cf_11 (e : Evidence) :
    review check_d83a689ed2cf_11 e = .complete ↔ fulfilled check_d83a689ed2cf_11 e :=
  complete_iff check_d83a689ed2cf_11 e
example : tests check_d83a689ed2cf_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第十九条（节选）　村民委员会换届选举时应当及时召集村民会议，
及时办理
-/
def check_d83a689ed2cf_19 : Rule := ⟨.time, "村民委员会换届选举时", "及时", "召集村民会议"⟩
theorem rule_d83a689ed2cf_19 (e : Evidence) :
    review check_d83a689ed2cf_19 e = .complete ↔ fulfilled check_d83a689ed2cf_19 e :=
  complete_iff check_d83a689ed2cf_19 e
example : tests check_d83a689ed2cf_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第二十八条（节选）　民主评议应当每年至少进行一次，
逐年办理
-/
def check_d83a689ed2cf_28 : Rule := ⟨.period, "民主评议", "每年", "至少进行一次"⟩
theorem rule_d83a689ed2cf_28 (e : Evidence) :
    review check_d83a689ed2cf_28 e = .complete ↔ fulfilled check_d83a689ed2cf_28 e :=
  complete_iff check_d83a689ed2cf_28 e
example : tests check_d83a689ed2cf_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第四十六条（节选）　有关部门应当及时调查处理和反馈处理结果。
及时办理
-/
def check_b335d74bc9ca_46 : Rule := ⟨.time, "有关部门", "及时", "调查处理和反馈处理结果"⟩
theorem rule_b335d74bc9ca_46 (e : Evidence) :
    review check_b335d74bc9ca_46 e = .complete ↔ fulfilled check_b335d74bc9ca_46 e :=
  complete_iff check_b335d74bc9ca_46 e
example : tests check_b335d74bc9ca_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第十一条（节选）　对重大灾害性天气警报以及补充或订正的气象预报，广播、电视台站应当及时增播或插播。
及时办理
-/
def check_cb57d4479c58_11 : Rule := ⟨.time, "对重大灾害性天气警报以及补充或订正的气象预报，广播、电视台站", "及时", "增播或插播"⟩
theorem rule_cb57d4479c58_11 (e : Evidence) :
    review check_cb57d4479c58_11 e = .complete ↔ fulfilled check_cb57d4479c58_11 e :=
  complete_iff check_cb57d4479c58_11 e
example : tests check_cb57d4479c58_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十四条（节选）　已经围垦的，县级以上人民政府水行政主管部门应当会同有关部门按照国家规定的防洪标准拟订退地还湖的具体方案，
会同办理
-/
def check_516d8b90dda1_24 : Rule := ⟨.joint, "已经围垦的，县级以上人民政府水行政主管部门", "会同有关部门", "按照国家规定的防洪标准拟订退地还湖的具体方案"⟩
theorem rule_516d8b90dda1_24 (e : Evidence) :
    review check_516d8b90dda1_24 e = .complete ↔ fulfilled check_516d8b90dda1_24 e :=
  complete_iff check_516d8b90dda1_24 e
example : tests check_516d8b90dda1_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十二条（节选）　使用水工程供应的水，应当按照国家和省有关规定向供水单位缴纳水利工程水费。
依指定依据办理
-/
def check_516d8b90dda1_32 : Rule := ⟨.basis, "使用水工程供应的水，", "按照国家和省有关规定", "向供水单位缴纳水利工程水费"⟩
theorem rule_516d8b90dda1_32 (e : Evidence) :
    review check_516d8b90dda1_32 e = .complete ↔ fulfilled check_516d8b90dda1_32 e :=
  complete_iff check_516d8b90dda1_32 e
example : tests check_516d8b90dda1_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第十六条（节选）　进出渔港的船舶必须按照国家和省政府有关规定办理进出港签证。
依指定依据办理
-/
def check_0cb718d21210_16 : Rule := ⟨.basis, "进出渔港的船舶", "按照国家和省政府有关规定", "办理进出港签证"⟩
theorem rule_0cb718d21210_16 (e : Evidence) :
    review check_0cb718d21210_16 e = .complete ↔ fulfilled check_0cb718d21210_16 e :=
  complete_iff check_0cb718d21210_16 e
example : tests check_0cb718d21210_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第十七条（节选）　养殖证、捕捞许可证等渔业许可证书的持证单位和个人应当按照国家规定向发证机关申请核检。
依指定依据办理
-/
def check_0cb718d21210_17 : Rule := ⟨.basis, "养殖证、捕捞许可证等渔业许可证书的持证单位和个人", "按照国家规定", "向发证机关申请核检"⟩
theorem rule_0cb718d21210_17 (e : Evidence) :
    review check_0cb718d21210_17 e = .complete ↔ fulfilled check_0cb718d21210_17 e :=
  complete_iff check_0cb718d21210_17 e
example : tests check_0cb718d21210_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十四条（节选）　发生矿山事故，矿山企业必须立即组织抢救，
立即办理
-/
def check_1b9e4bea41df_24 : Rule := ⟨.time, "发生矿山事故，矿山企业", "立即", "组织抢救"⟩
theorem rule_1b9e4bea41df_24 (e : Evidence) :
    review check_1b9e4bea41df_24 e = .complete ↔ fulfilled check_1b9e4bea41df_24 e :=
  complete_iff check_1b9e4bea41df_24 e
example : tests check_1b9e4bea41df_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第二十七条（节选）　年综合能源消费总量3000吨以上不满5000吨标准煤的用能单位，应当每年向所在地的县级人民政府节能行政主管部门报送能源利用状况报告。
逐年办理
-/
def check_60eb3371f326_27 : Rule := ⟨.period, "年综合能源消费总量3000吨以上不满5000吨标准煤的用能单位，", "每年", "向所在地的县级人民政府节能行政主管部门报送能源利用状况报告"⟩
theorem rule_60eb3371f326_27 (e : Evidence) :
    review check_60eb3371f326_27 e = .complete ↔ fulfilled check_60eb3371f326_27 e :=
  complete_iff check_60eb3371f326_27 e
example : tests check_60eb3371f326_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四十五条（节选）　公安机关交通管理部门调查交通事故，因收集证据需要查阅或者复制道路收费站、渡口以及其他有关单位记载过往车辆信息资料的，有关单位应当及时无偿提供。
及时办理
-/
def check_c95c89e21102_45 : Rule := ⟨.time, "公安机关交通管理部门调查交通事故，因收集证据需要查阅或者复制道路收费站、渡口以及其他有关单位记载过往车辆信息资料的，有关单位", "及时", "无偿提供"⟩
theorem rule_c95c89e21102_45 (e : Evidence) :
    review check_c95c89e21102_45 e = .complete ↔ fulfilled check_c95c89e21102_45 e :=
  complete_iff check_c95c89e21102_45 e
example : tests check_c95c89e21102_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十七条（节选）　新闻出版、广播电视等单位，应当及时报道道路交通安全信息，
及时办理
-/
def check_c95c89e21102_57 : Rule := ⟨.time, "新闻出版、广播电视等单位，", "及时", "报道道路交通安全信息"⟩
theorem rule_c95c89e21102_57 (e : Evidence) :
    review check_c95c89e21102_57 e = .complete ↔ fulfilled check_c95c89e21102_57 e :=
  complete_iff check_c95c89e21102_57 e
example : tests check_c95c89e21102_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第六十条（节选）　发现有交通事故逃逸嫌疑的车辆，必须立即报告公安机关交通管理部门。
立即办理
-/
def check_c95c89e21102_60 : Rule := ⟨.time, "发现有交通事故逃逸嫌疑的车辆，", "立即", "报告公安机关交通管理部门"⟩
theorem rule_c95c89e21102_60 (e : Evidence) :
    review check_c95c89e21102_60 e = .complete ↔ fulfilled check_c95c89e21102_60 e :=
  complete_iff check_c95c89e21102_60 e
example : tests check_c95c89e21102_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第八条（节选）　县级以上人民政府及其野生动物行政主管部门，应当定期组织野生动物资源调查，
周期办理
-/
def check_5354f9d80627_8 : Rule := ⟨.period, "县级以上人民政府及其野生动物行政主管部门，", "定期", "组织野生动物资源调查"⟩
theorem rule_5354f9d80627_8 (e : Evidence) :
    review check_5354f9d80627_8 e = .complete ↔ fulfilled check_5354f9d80627_8 e :=
  complete_iff check_5354f9d80627_8 e
example : tests check_5354f9d80627_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十四条（节选）　属国家重点保护的野生动物，必须立即报告省野生动物行政主管部门。
立即办理
-/
def check_5354f9d80627_14 : Rule := ⟨.time, "属国家重点保护的野生动物，", "立即", "报告省野生动物行政主管部门"⟩
theorem rule_5354f9d80627_14 (e : Evidence) :
    review check_5354f9d80627_14 e = .complete ↔ fulfilled check_5354f9d80627_14 e :=
  complete_iff check_5354f9d80627_14 e
example : tests check_5354f9d80627_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十三条（节选）　对重大险情，必须立即进行排除，
立即办理
-/
def check_b04108c9d107_23 : Rule := ⟨.time, "对重大险情，", "立即", "进行排除"⟩
theorem rule_b04108c9d107_23 (e : Evidence) :
    review check_b04108c9d107_23 e = .complete ↔ fulfilled check_b04108c9d107_23 e :=
  complete_iff check_b04108c9d107_23 e
example : tests check_b04108c9d107_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第四十四条（节选）　劳动者求职，应当如实向公共就业服务机构、职业中介机构或者用人单位提供个人基本情况以及相关知识技能、工作经历、求职愿望等情况。
如实提供
-/
def check_436973e351c5_44 : Rule := ⟨.truthful, "劳动者求职，", "如实", "向公共就业服务机构、职业中介机构或者用人单位提供个人基本情况以及相关知识技能、工作经历、求职愿望等情况"⟩
theorem rule_436973e351c5_44 (e : Evidence) :
    review check_436973e351c5_44 e = .complete ↔ fulfilled check_436973e351c5_44 e :=
  complete_iff check_436973e351c5_44 e
example : tests check_436973e351c5_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三十四条（节选）　因得票数相同而不能确定当选人时，应当当场就得票数相同的候选人再次投票，
当场办理
-/
def check_a588f2b4c5d3_34 : Rule := ⟨.time, "因得票数相同而不能确定当选人时，", "当场", "就得票数相同的候选人再次投票"⟩
theorem rule_a588f2b4c5d3_34 (e : Evidence) :
    review check_a588f2b4c5d3_34 e = .complete ↔ fulfilled check_a588f2b4c5d3_34 e :=
  complete_iff check_a588f2b4c5d3_34 e
example : tests check_a588f2b4c5d3_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第十六条（节选）　对上级工会交办的劳动法律监督事项，下级工会应当及时办理并报告。
及时办理
-/
def check_72726385ed4a_16 : Rule := ⟨.time, "对上级工会交办的劳动法律监督事项，下级工会", "及时", "办理并报告"⟩
theorem rule_72726385ed4a_16 (e : Evidence) :
    review check_72726385ed4a_16 e = .complete ↔ fulfilled check_72726385ed4a_16 e :=
  complete_iff check_72726385ed4a_16 e
example : tests check_72726385ed4a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十三条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当及时预防化解政治安全风险，
及时办理
-/
def check_1f657c3caf6d_13 : Rule := ⟨.time, "国家机关、人民团体、企业事业单位以及其他组织", "及时", "预防化解政治安全风险"⟩
theorem rule_1f657c3caf6d_13 (e : Evidence) :
    review check_1f657c3caf6d_13 e = .complete ↔ fulfilled check_1f657c3caf6d_13 e :=
  complete_iff check_1f657c3caf6d_13 e
example : tests check_1f657c3caf6d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十七条（节选）　各级人民政府及网信、公安、国家安全、通信管理等部门和其他相关单位应当及时预防化解网络安全风险，
及时办理
-/
def check_1f657c3caf6d_17 : Rule := ⟨.time, "各级人民政府及网信、公安、国家安全、通信管理等部门和其他相关单位", "及时", "预防化解网络安全风险"⟩
theorem rule_1f657c3caf6d_17 (e : Evidence) :
    review check_1f657c3caf6d_17 e = .complete ↔ fulfilled check_1f657c3caf6d_17 e :=
  complete_iff check_1f657c3caf6d_17 e
example : tests check_1f657c3caf6d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第三十三条（节选）　公安机关牵头负责反电信网络诈骗工作，应当会同相关部门建立健全反诈骗宣传、信息共享、会商研判、违法信息拦截、预警劝阻、协调处置、案件移送等机制，
会同办理
-/
def check_1f657c3caf6d_33 : Rule := ⟨.joint, "公安机关牵头负责反电信网络诈骗工作，", "会同相关部门", "建立健全反诈骗宣传、信息共享、会商研判、违法信息拦截、预警劝阻、协调处置、案件移送等机制"⟩
theorem rule_1f657c3caf6d_33 (e : Evidence) :
    review check_1f657c3caf6d_33 e = .complete ↔ fulfilled check_1f657c3caf6d_33 e :=
  complete_iff check_1f657c3caf6d_33 e
example : tests check_1f657c3caf6d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第四十三条（节选）　广播电视播出机构、广播电视传送服务单位应当按照国家和省有关规定履行提供广播电视公共服务的职责和义务，
依指定依据办理
-/
def check_361ff688f952_43 : Rule := ⟨.basis, "广播电视播出机构、广播电视传送服务单位", "按照国家和省有关规定", "履行提供广播电视公共服务的职责和义务"⟩
theorem rule_361ff688f952_43 (e : Evidence) :
    review check_361ff688f952_43 e = .complete ↔ fulfilled check_361ff688f952_43 e :=
  complete_iff check_361ff688f952_43 e
example : tests check_361ff688f952_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第五条（节选）　县级以上人民政府水行政主管部门应当会同有关部门组织编制本行政区域抗旱规划，
会同办理
-/
def check_1adf542f1ca6_5 : Rule := ⟨.joint, "县级以上人民政府水行政主管部门", "会同有关部门", "组织编制本行政区域抗旱规划"⟩
theorem rule_1adf542f1ca6_5 (e : Evidence) :
    review check_1adf542f1ca6_5 e = .complete ↔ fulfilled check_1adf542f1ca6_5 e :=
  complete_iff check_1adf542f1ca6_5 e
example : tests check_1adf542f1ca6_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十九条（节选）　有关国家机关对散居少数民族公民的控告和申诉，应当及时调查处理。
及时办理
-/
def check_862d13e5b518_19 : Rule := ⟨.time, "有关国家机关对散居少数民族公民的控告和申诉，", "及时", "调查处理"⟩
theorem rule_862d13e5b518_19 (e : Evidence) :
    review check_862d13e5b518_19 e = .complete ↔ fulfilled check_862d13e5b518_19 e :=
  complete_iff check_862d13e5b518_19 e
example : tests check_862d13e5b518_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第六十一条（节选）　省人民政府财政主管部门应当会同数据等有关部门建立健全数据资产管理制度，
会同办理
-/
def check_20f8718c0a5b_61 : Rule := ⟨.joint, "省人民政府财政主管部门", "会同数据等有关部门", "建立健全数据资产管理制度"⟩
theorem rule_20f8718c0a5b_61 (e : Evidence) :
    review check_20f8718c0a5b_61 e = .complete ↔ fulfilled check_20f8718c0a5b_61 e :=
  complete_iff check_20f8718c0a5b_61 e
example : tests check_20f8718c0a5b_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第三十条（节选）　因得票数相同而不能确定当选人时，应当当场就得票数相同的候选人再次投票，
当场办理
-/
def check_1fce0984abe0_30 : Rule := ⟨.time, "因得票数相同而不能确定当选人时，", "当场", "就得票数相同的候选人再次投票"⟩
theorem rule_1fce0984abe0_30 (e : Evidence) :
    review check_1fce0984abe0_30 e = .complete ↔ fulfilled check_1fce0984abe0_30 e :=
  complete_iff check_1fce0984abe0_30 e
example : tests check_1fce0984abe0_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第十条（节选）　单位和个人发现森林植物出现异常情况，应当及时向林业主管部门报告，
及时办理
-/
def check_1b3e925060c1_10 : Rule := ⟨.time, "单位和个人发现森林植物出现异常情况，", "及时", "向林业主管部门报告"⟩
theorem rule_1b3e925060c1_10 (e : Evidence) :
    review check_1b3e925060c1_10 e = .complete ↔ fulfilled check_1b3e925060c1_10 e :=
  complete_iff check_1b3e925060c1_10 e
example : tests check_1b3e925060c1_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第二十六条（节选）　对新发现和新传入的林业有害生物，县级以上人民政府林业主管部门应当及时查清情况，
及时办理
-/
def check_1b3e925060c1_26 : Rule := ⟨.time, "对新发现和新传入的林业有害生物，县级以上人民政府林业主管部门", "及时", "查清情况"⟩
theorem rule_1b3e925060c1_26 (e : Evidence) :
    review check_1b3e925060c1_26 e = .complete ↔ fulfilled check_1b3e925060c1_26 e :=
  complete_iff check_1b3e925060c1_26 e
example : tests check_1b3e925060c1_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十五条（节选）　单位内设机构或者工作职能发生重大变化时，应当及时调整档案分类方案、文件材料归档范围和档案保管期限表，
及时办理
-/
def check_068a878dedaa_15 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化时，", "及时", "调整档案分类方案、文件材料归档范围和档案保管期限表"⟩
theorem rule_068a878dedaa_15 (e : Evidence) :
    review check_068a878dedaa_15 e = .complete ↔ fulfilled check_068a878dedaa_15 e :=
  complete_iff check_068a878dedaa_15 e
example : tests check_068a878dedaa_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第二十二条（节选）　重大建设项目的档案应当按照国家有关规定进行档案验收。
依指定依据办理
-/
def check_068a878dedaa_22 : Rule := ⟨.basis, "重大建设项目的档案", "按照国家有关规定", "进行档案验收"⟩
theorem rule_068a878dedaa_22 (e : Evidence) :
    review check_068a878dedaa_22 e = .complete ↔ fulfilled check_068a878dedaa_22 e :=
  complete_iff check_068a878dedaa_22 e
example : tests check_068a878dedaa_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第四十八条（节选）　接到举报、投诉的档案主管部门或者有关机关应当及时依法处理，
及时办理
-/
def check_068a878dedaa_48 : Rule := ⟨.time, "接到举报、投诉的档案主管部门或者有关机关", "及时", "依法处理"⟩
theorem rule_068a878dedaa_48 (e : Evidence) :
    review check_068a878dedaa_48 e = .complete ↔ fulfilled check_068a878dedaa_48 e :=
  complete_iff check_068a878dedaa_48 e
example : tests check_068a878dedaa_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第十六条（节选）　发生森林火灾后，当地森林防火指挥部应当及时组织对起火原因、火灾损失及扑救情况进行调查、鉴定、统计和建档。
及时办理
-/
def check_92b41408f060_16 : Rule := ⟨.time, "发生森林火灾后，当地森林防火指挥部", "及时", "组织对起火原因、火灾损失及扑救情况进行调查、鉴定、统计和建档"⟩
theorem rule_92b41408f060_16 (e : Evidence) :
    review check_92b41408f060_16 e = .complete ↔ fulfilled check_92b41408f060_16 e :=
  complete_iff check_92b41408f060_16 e
example : tests check_92b41408f060_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十条（节选）　县级以上建设主管部门应当会同有关部门依照建筑节能中长期规划，
会同办理
-/
def check_eb0208c26ead_20 : Rule := ⟨.joint, "县级以上建设主管部门", "会同有关部门", "依照建筑节能中长期规划"⟩
theorem rule_eb0208c26ead_20 (e : Evidence) :
    review check_eb0208c26ead_20 e = .complete ↔ fulfilled check_eb0208c26ead_20 e :=
  complete_iff check_eb0208c26ead_20 e
example : tests check_eb0208c26ead_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十五条（节选）　省节能工作主管部门应当会同省建设主管部门根据公共建筑的类型和能耗情况，
会同办理
-/
def check_eb0208c26ead_25 : Rule := ⟨.joint, "省节能工作主管部门", "会同省建设主管部门", "根据公共建筑的类型和能耗情况"⟩
theorem rule_eb0208c26ead_25 (e : Evidence) :
    review check_eb0208c26ead_25 e = .complete ↔ fulfilled check_eb0208c26ead_25 e :=
  complete_iff check_eb0208c26ead_25 e
example : tests check_eb0208c26ead_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第十二条（节选）　依法从事气候资源探测的公民、法人和其他组织，应当按照国家有关规定向省气象主管机构汇交所获得的气候资源探测资料。
依指定依据办理
-/
def check_abc73e5515db_12 : Rule := ⟨.basis, "依法从事气候资源探测的公民、法人和其他组织，", "按照国家有关规定", "向省气象主管机构汇交所获得的气候资源探测资料"⟩
theorem rule_abc73e5515db_12 (e : Evidence) :
    review check_abc73e5515db_12 e = .complete ↔ fulfilled check_abc73e5515db_12 e :=
  complete_iff check_abc73e5515db_12 e
example : tests check_abc73e5515db_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第二十一条（节选）　使用水利工程供应的水，应当按照国家规定缴纳水费。
依指定依据办理
-/
def check_8fea2cc63fca_21 : Rule := ⟨.basis, "使用水利工程供应的水，", "按照国家规定", "缴纳水费"⟩
theorem rule_8fea2cc63fca_21 (e : Evidence) :
    review check_8fea2cc63fca_21 e = .complete ↔ fulfilled check_8fea2cc63fca_21 e :=
  complete_iff check_8fea2cc63fca_21 e
example : tests check_8fea2cc63fca_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第三十八条（节选）　省人民政府应当每年公布市（州）、县（市、区）人民政府城镇污水集中处理设施的建设、运营、达标排放情况；
逐年办理
-/
def check_11584eabb1f8_38 : Rule := ⟨.period, "省人民政府", "每年", "公布市（州）、县（市、区）人民政府城镇污水集中处理设施的建设、运营、达标排放情况"⟩
theorem rule_11584eabb1f8_38 (e : Evidence) :
    review check_11584eabb1f8_38 e = .complete ↔ fulfilled check_11584eabb1f8_38 e :=
  complete_iff check_11584eabb1f8_38 e
example : tests check_11584eabb1f8_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第四十二条（节选）　船舶应当按照国家和本省的规定配备相应的防污设备和器材，
依指定依据办理
-/
def check_11584eabb1f8_42 : Rule := ⟨.basis, "船舶", "按照国家和本省的规定", "配备相应的防污设备和器材"⟩
theorem rule_11584eabb1f8_42 (e : Evidence) :
    review check_11584eabb1f8_42 e = .complete ↔ fulfilled check_11584eabb1f8_42 e :=
  complete_iff check_11584eabb1f8_42 e
example : tests check_11584eabb1f8_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第九条（节选）　港口规划应当依照《中华人民共和国港口法》及其有关规定编制、审批和公布实施。
依指定依据办理
-/
def check_9e49b8e8a7f1_9 : Rule := ⟨.basis, "港口规划", "依照《中华人民共和国港口法》及其有关规定", "编制、审批和公布实施"⟩
theorem rule_9e49b8e8a7f1_9 (e : Evidence) :
    review check_9e49b8e8a7f1_9 e = .complete ↔ fulfilled check_9e49b8e8a7f1_9 e :=
  complete_iff check_9e49b8e8a7f1_9 e
example : tests check_9e49b8e8a7f1_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第五十一条（节选）　设置和撤销渡口，由县级人民政府审批，相关情况应当及时向社会公布。
及时办理
-/
def check_9e49b8e8a7f1_51 : Rule := ⟨.time, "设置和撤销渡口，由县级人民政府审批，相关情况", "及时", "向社会公布"⟩
theorem rule_9e49b8e8a7f1_51 (e : Evidence) :
    review check_9e49b8e8a7f1_51 e = .complete ↔ fulfilled check_9e49b8e8a7f1_51 e :=
  complete_iff check_9e49b8e8a7f1_51 e
example : tests check_9e49b8e8a7f1_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第五十五条（节选）　交通运输主管部门发现或者接到事故报告后，应当立即组织救助，
立即办理
-/
def check_9e49b8e8a7f1_55 : Rule := ⟨.time, "交通运输主管部门发现或者接到事故报告后，", "立即", "组织救助"⟩
theorem rule_9e49b8e8a7f1_55 (e : Evidence) :
    review check_9e49b8e8a7f1_55 e = .complete ↔ fulfilled check_9e49b8e8a7f1_55 e :=
  complete_iff check_9e49b8e8a7f1_55 e
example : tests check_9e49b8e8a7f1_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第五十一条（节选）　省人民政府生态环境主管部门应当会同有关部门建立汉江水华应急预案，
会同办理
-/
def check_c678db679fa1_51 : Rule := ⟨.joint, "省人民政府生态环境主管部门", "会同有关部门", "建立汉江水华应急预案"⟩
theorem rule_c678db679fa1_51 (e : Evidence) :
    review check_c678db679fa1_51 e = .complete ↔ fulfilled check_c678db679fa1_51 e :=
  complete_iff check_c678db679fa1_51 e
example : tests check_c678db679fa1_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第五十九条（节选）　对重大水环境事件的发生和处理情况应当及时向本级人民代表大会常务委员会报告，
及时办理
-/
def check_c678db679fa1_59 : Rule := ⟨.time, "对重大水环境事件的发生和处理情况", "及时", "向本级人民代表大会常务委员会报告"⟩
theorem rule_c678db679fa1_59 (e : Evidence) :
    review check_c678db679fa1_59 e = .complete ↔ fulfilled check_c678db679fa1_59 e :=
  complete_iff check_c678db679fa1_59 e
example : tests check_c678db679fa1_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第九条（节选）　消费者人身财产安全发生危险或者受到不法侵害，经营者应当及时给予必要的救助。
及时办理
-/
def check_95bd2cc527c3_9 : Rule := ⟨.time, "消费者人身财产安全发生危险或者受到不法侵害，经营者", "及时", "给予必要的救助"⟩
theorem rule_95bd2cc527c3_9 (e : Evidence) :
    review check_95bd2cc527c3_9 e = .complete ↔ fulfilled check_95bd2cc527c3_9 e :=
  complete_iff check_95bd2cc527c3_9 e
example : tests check_95bd2cc527c3_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第十条（节选）　发生或者可能发生信息泄露、篡改、丢失的，经营者应当及时通知消费者，
及时办理
-/
def check_95bd2cc527c3_10 : Rule := ⟨.time, "发生或者可能发生信息泄露、篡改、丢失的，经营者", "及时", "通知消费者"⟩
theorem rule_95bd2cc527c3_10 (e : Evidence) :
    review check_95bd2cc527c3_10 e = .complete ↔ fulfilled check_95bd2cc527c3_10 e :=
  complete_iff check_95bd2cc527c3_10 e
example : tests check_95bd2cc527c3_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第二十四条（节选）　餐饮业经营者应当免费提供符合质量标准和卫生条件的餐具，
免费办理
-/
def check_95bd2cc527c3_24 : Rule := ⟨.free, "餐饮业经营者", "免费", "提供符合质量标准和卫生条件的餐具"⟩
theorem rule_95bd2cc527c3_24 (e : Evidence) :
    review check_95bd2cc527c3_24 e = .complete ↔ fulfilled check_95bd2cc527c3_24 e :=
  complete_iff check_95bd2cc527c3_24 e
example : tests check_95bd2cc527c3_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第八条（节选）　各级人民政府和有关部门对在火灾预防、扑救以及应急救援工作中作出突出贡献的单位和个人，应当按照国家、省有关规定给予表彰、奖励。
依指定依据办理
-/
def check_0292a1a33743_8 : Rule := ⟨.basis, "各级人民政府和有关部门对在火灾预防、扑救以及应急救援工作中作出突出贡献的单位和个人，", "按照国家、省有关规定", "给予表彰、奖励"⟩
theorem rule_0292a1a33743_8 (e : Evidence) :
    review check_0292a1a33743_8 e = .complete ↔ fulfilled check_0292a1a33743_8 e :=
  complete_iff check_0292a1a33743_8 e
example : tests check_0292a1a33743_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第十二条（节选）　报刊、广播、电影、电视、互联网站等公众媒体应当无偿开展消防宣传教育。
无偿办理
-/
def check_0292a1a33743_12 : Rule := ⟨.free, "报刊、广播、电影、电视、互联网站等公众媒体", "无偿", "开展消防宣传教育"⟩
theorem rule_0292a1a33743_12 (e : Evidence) :
    review check_0292a1a33743_12 e = .complete ↔ fulfilled check_0292a1a33743_12 e :=
  complete_iff check_0292a1a33743_12 e
example : tests check_0292a1a33743_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第二十五条（节选）　高层建筑应当按照国家规定配备火灾预防、灭火救援和火灾防护、避难、逃生等器材；
依指定依据办理
-/
def check_0292a1a33743_25 : Rule := ⟨.basis, "高层建筑", "按照国家规定", "配备火灾预防、灭火救援和火灾防护、避难、逃生等器材"⟩
theorem rule_0292a1a33743_25 (e : Evidence) :
    review check_0292a1a33743_25 e = .complete ↔ fulfilled check_0292a1a33743_25 e :=
  complete_iff check_0292a1a33743_25 e
example : tests check_0292a1a33743_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第四十条（节选）　志愿消防队应当定期组织开展消防技能训练，
周期办理
-/
def check_0292a1a33743_40 : Rule := ⟨.period, "志愿消防队", "定期", "组织开展消防技能训练"⟩
theorem rule_0292a1a33743_40 (e : Evidence) :
    review check_0292a1a33743_40 e = .complete ↔ fulfilled check_0292a1a33743_40 e :=
  complete_iff check_0292a1a33743_40 e
example : tests check_0292a1a33743_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第四十三条（节选）　任何单位发生火灾，必须立即组织力量扑救。
立即办理
-/
def check_0292a1a33743_43 : Rule := ⟨.time, "任何单位发生火灾，", "立即", "组织力量扑救"⟩
theorem rule_0292a1a33743_43 (e : Evidence) :
    review check_0292a1a33743_43 e = .complete ↔ fulfilled check_0292a1a33743_43 e :=
  complete_iff check_0292a1a33743_43 e
example : tests check_0292a1a33743_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第五十四条（节选）　人民政府应当及时组织或者责成有关部门、单位采取措施整改；
及时办理
-/
def check_0292a1a33743_54 : Rule := ⟨.time, "人民政府", "及时", "组织或者责成有关部门、单位采取措施整改"⟩
theorem rule_0292a1a33743_54 (e : Evidence) :
    review check_0292a1a33743_54 e = .complete ↔ fulfilled check_0292a1a33743_54 e :=
  complete_iff check_0292a1a33743_54 e
example : tests check_0292a1a33743_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第六条（节选）　省人民政府生态环境主管部门应当会同清江流域市（州）人民政府建立清江流域水生态环境保护联合协调机制，
会同办理
-/
def check_c29499afb362_6 : Rule := ⟨.joint, "省人民政府生态环境主管部门", "会同清江流域市（州）人民政府", "建立清江流域水生态环境保护联合协调机制"⟩
theorem rule_c29499afb362_6 (e : Evidence) :
    review check_c29499afb362_6 e = .complete ↔ fulfilled check_c29499afb362_6 e :=
  complete_iff check_c29499afb362_6 e
example : tests check_c29499afb362_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第十九条（节选）　向水体排放污染物的企业事业单位和其他生产经营者应当按照国家和省的规定设置、监测、管理排污口，
依指定依据办理
-/
def check_c29499afb362_19 : Rule := ⟨.basis, "向水体排放污染物的企业事业单位和其他生产经营者", "按照国家和省的规定", "设置、监测、管理排污口"⟩
theorem rule_c29499afb362_19 (e : Evidence) :
    review check_c29499afb362_19 e = .complete ↔ fulfilled check_c29499afb362_19 e :=
  complete_iff check_c29499afb362_19 e
example : tests check_c29499afb362_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第四十条（节选）　省人民政府生态环境主管部门应当会同发展改革、水行政等主管部门组织对清江流域内水电站进行生态环境影响评估。
会同办理
-/
def check_c29499afb362_40 : Rule := ⟨.joint, "省人民政府生态环境主管部门", "会同发展改革、水行政等主管部门", "组织对清江流域内水电站进行生态环境影响评估"⟩
theorem rule_c29499afb362_40 (e : Evidence) :
    review check_c29499afb362_40 e = .complete ↔ fulfilled check_c29499afb362_40 e :=
  complete_iff check_c29499afb362_40 e
example : tests check_c29499afb362_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第五十三条（节选）　清江流域县级以上人民政府应当每年向本级人民代表大会或者其常务委员会报告清江流域水生态环境保护情况，
逐年办理
-/
def check_c29499afb362_53 : Rule := ⟨.period, "清江流域县级以上人民政府", "每年", "向本级人民代表大会或者其常务委员会报告清江流域水生态环境保护情况"⟩
theorem rule_c29499afb362_53 (e : Evidence) :
    review check_c29499afb362_53 e = .complete ↔ fulfilled check_c29499afb362_53 e :=
  complete_iff check_c29499afb362_53 e
example : tests check_c29499afb362_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第二十五条（节选）　市（州）、县（市、区）人民政府燃气管理部门应当会同交通运输、公安、应急管理等有关部门制定瓶装燃气送气管理制度，
会同办理
-/
def check_1b1bd60fbc4c_25 : Rule := ⟨.joint, "市（州）、县（市、区）人民政府燃气管理部门", "会同交通运输、公安、应急管理等有关部门", "制定瓶装燃气送气管理制度"⟩
theorem rule_1b1bd60fbc4c_25 (e : Evidence) :
    review check_1b1bd60fbc4c_25 e = .complete ↔ fulfilled check_1b1bd60fbc4c_25 e :=
  complete_iff check_1b1bd60fbc4c_25 e
example : tests check_1b1bd60fbc4c_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第四十四条（节选）　发生燃气安全事故的，燃气经营企业及相关单位应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_1b1bd60fbc4c_44 : Rule := ⟨.time, "发生燃气安全事故的，燃气经营企业及相关单位", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_1b1bd60fbc4c_44 (e : Evidence) :
    review check_1b1bd60fbc4c_44 e = .complete ↔ fulfilled check_1b1bd60fbc4c_44 e :=
  complete_iff check_1b1bd60fbc4c_44 e
example : tests check_1b1bd60fbc4c_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第三十四条（节选）　工作经费的收支情况，应当每年在物业区域内显著位置公布一次，
逐年办理
-/
def check_298c3d502484_34 : Rule := ⟨.period, "工作经费的收支情况，", "每年", "在物业区域内显著位置公布一次"⟩
theorem rule_298c3d502484_34 (e : Evidence) :
    review check_298c3d502484_34 e = .complete ↔ fulfilled check_298c3d502484_34 e :=
  complete_iff check_298c3d502484_34 e
example : tests check_298c3d502484_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第六十一条（节选）　业主专有部分出现危害安全、影响观瞻、妨碍公共利益及其他影响物业正常使用情形时，业主应当及时养护、维修，
及时办理
-/
def check_298c3d502484_61 : Rule := ⟨.time, "业主专有部分出现危害安全、影响观瞻、妨碍公共利益及其他影响物业正常使用情形时，业主", "及时", "养护、维修"⟩
theorem rule_298c3d502484_61 (e : Evidence) :
    review check_298c3d502484_61 e = .complete ↔ fulfilled check_298c3d502484_61 e :=
  complete_iff check_298c3d502484_61 e
example : tests check_298c3d502484_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第四十二条（节选）　重大、特别重大电力设施突发事件发生后，当地人民政府应当立即向上级人民政府报告，
立即办理
-/
def check_1bdfdbe77caf_42 : Rule := ⟨.time, "重大、特别重大电力设施突发事件发生后，当地人民政府", "立即", "向上级人民政府报告"⟩
theorem rule_1bdfdbe77caf_42 (e : Evidence) :
    review check_1bdfdbe77caf_42 e = .complete ↔ fulfilled check_1bdfdbe77caf_42 e :=
  complete_iff check_1bdfdbe77caf_42 e
example : tests check_1bdfdbe77caf_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第二十一条（节选）　住宅小区电梯需要重大修理、改造、更新的，电梯使用管理单位、业主委员会等应当及时组织落实所需资金。
及时办理
-/
def check_12ea15f0c5c4_21 : Rule := ⟨.time, "住宅小区电梯需要重大修理、改造、更新的，电梯使用管理单位、业主委员会等", "及时", "组织落实所需资金"⟩
theorem rule_12ea15f0c5c4_21 (e : Evidence) :
    review check_12ea15f0c5c4_21 e = .complete ↔ fulfilled check_12ea15f0c5c4_21 e :=
  complete_iff check_12ea15f0c5c4_21 e
example : tests check_12ea15f0c5c4_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第三十六条（节选）　畜禽产品生产者发现其生产的畜禽产品不安全，应当立即停止生产，
立即办理
-/
def check_84aaa05e14de_36 : Rule := ⟨.time, "畜禽产品生产者发现其生产的畜禽产品不安全，", "立即", "停止生产"⟩
theorem rule_84aaa05e14de_36 (e : Evidence) :
    review check_84aaa05e14de_36 e = .complete ↔ fulfilled check_84aaa05e14de_36 e :=
  complete_iff check_84aaa05e14de_36 e
example : tests check_84aaa05e14de_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第二十一条（节选）　利用财政性资金设立的科学技术计划项目所形成的科技成果，项目承担者依法取得的知识产权应当及时转化运用。
及时办理
-/
def check_770b46c47394_21 : Rule := ⟨.time, "利用财政性资金设立的科学技术计划项目所形成的科技成果，项目承担者依法取得的知识产权", "及时", "转化运用"⟩
theorem rule_770b46c47394_21 (e : Evidence) :
    review check_770b46c47394_21 e = .complete ↔ fulfilled check_770b46c47394_21 e :=
  complete_iff check_770b46c47394_21 e
example : tests check_770b46c47394_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第二十六条（节选）　考古调查、勘探、发掘的结果，应当如实报告国务院文物行政部门和省人民政府文物行政部门，
如实提供
-/
def check_a11a0060db5d_26 : Rule := ⟨.truthful, "考古调查、勘探、发掘的结果，", "如实", "报告国务院文物行政部门和省人民政府文物行政部门"⟩
theorem rule_a11a0060db5d_26 (e : Evidence) :
    review check_a11a0060db5d_26 e = .complete ↔ fulfilled check_a11a0060db5d_26 e :=
  complete_iff check_a11a0060db5d_26 e
example : tests check_a11a0060db5d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第三十七条（节选）　信用主体向省信用信息中心申请删除其表彰奖励、志愿服务和慈善捐赠等信息的，省信用信息中心应当及时删除并归档管理。
及时办理
-/
def check_6b9207781be9_37 : Rule := ⟨.time, "信用主体向省信用信息中心申请删除其表彰奖励、志愿服务和慈善捐赠等信息的，省信用信息中心", "及时", "删除并归档管理"⟩
theorem rule_6b9207781be9_37 (e : Evidence) :
    review check_6b9207781be9_37 e = .complete ↔ fulfilled check_6b9207781be9_37 e :=
  complete_iff check_6b9207781be9_37 e
example : tests check_6b9207781be9_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第十八条（节选）　省人民政府人力资源和社会保障部门应当会同农业农村、林业主管部门完善种业人才职称评价标准，
会同办理
-/
def check_359a14a5b043_18 : Rule := ⟨.joint, "省人民政府人力资源和社会保障部门", "会同农业农村、林业主管部门", "完善种业人才职称评价标准"⟩
theorem rule_359a14a5b043_18 (e : Evidence) :
    review check_359a14a5b043_18 e = .complete ↔ fulfilled check_359a14a5b043_18 e :=
  complete_iff check_359a14a5b043_18 e
example : tests check_359a14a5b043_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第十五条（节选）　发生自然灾害、事故灾难、公共卫生事件等突发事件时，县级以上红十字会应当及时启动应急预案，
及时办理
-/
def check_0bf31ff8f023_15 : Rule := ⟨.time, "发生自然灾害、事故灾难、公共卫生事件等突发事件时，县级以上红十字会", "及时", "启动应急预案"⟩
theorem rule_0bf31ff8f023_15 (e : Evidence) :
    review check_0bf31ff8f023_15 e = .complete ↔ fulfilled check_0bf31ff8f023_15 e :=
  complete_iff check_0bf31ff8f023_15 e
example : tests check_0bf31ff8f023_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第十六条（节选）　相关信息应当及时向社会公布，
及时办理
-/
def check_0bf31ff8f023_16 : Rule := ⟨.time, "相关信息", "及时", "向社会公布"⟩
theorem rule_0bf31ff8f023_16 (e : Evidence) :
    review check_0bf31ff8f023_16 e = .complete ↔ fulfilled check_0bf31ff8f023_16 e :=
  complete_iff check_0bf31ff8f023_16 e
example : tests check_0bf31ff8f023_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第二十二条（节选）　接受捐赠目录应当及时报同级人民政府。
及时办理
-/
def check_0bf31ff8f023_22 : Rule := ⟨.time, "接受捐赠目录", "及时", "报同级人民政府"⟩
theorem rule_0bf31ff8f023_22 (e : Evidence) :
    review check_0bf31ff8f023_22 e = .complete ↔ fulfilled check_0bf31ff8f023_22 e :=
  complete_iff check_0bf31ff8f023_22 e
example : tests check_0bf31ff8f023_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第二十五条（节选）　红十字会应当及时聘请依法设立的独立第三方机构，
及时办理
-/
def check_0bf31ff8f023_25 : Rule := ⟨.time, "红十字会", "及时", "聘请依法设立的独立第三方机构"⟩
theorem rule_0bf31ff8f023_25 (e : Evidence) :
    review check_0bf31ff8f023_25 e = .complete ↔ fulfilled check_0bf31ff8f023_25 e :=
  complete_iff check_0bf31ff8f023_25 e
example : tests check_0bf31ff8f023_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
