import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十条（节选）　科研项目可能产生专利的，项目主管部门应当与项目承担单位就专利成果的研究开发目标及验收标准进行约定。
分句条件义务
-/
def check_5516b293877e_10 : Branch := ⟨.d, "科研项目可能产生专利的", "项目主管部门", "与项目承担单位就专利成果的研究开发目标及验收标准进行约定", ""⟩
theorem rule_5516b293877e_10 (e) :
    evaluate check_5516b293877e_10 e = .opposed ↔ Violated check_5516b293877e_10 e :=
  conflict_iff _ _
example : tests check_5516b293877e_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第三十条（节选）　经调解达成协议的，专利管理部门应当制作调解书；
分句条件义务
-/
def check_5516b293877e_30 : Branch := ⟨.d, "经调解达成协议的", "专利管理部门", "制作调解书", ""⟩
theorem rule_5516b293877e_30 (e) :
    evaluate check_5516b293877e_30 e = .opposed ↔ Violated check_5516b293877e_30 e :=
  conflict_iff _ _
example : tests check_5516b293877e_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第三十二条（节选）　有关单位或者个人应当协助调查并提供有关证据材料，不得拒绝、阻挠。
义务与禁止
-/
def check_5516b293877e_32 : Branch := ⟨.db, "", "有关单位或者个人", "协助调查并提供有关证据材料", "拒绝、阻挠"⟩
theorem rule_5516b293877e_32 (e) :
    evaluate check_5516b293877e_32 e = .opposed ↔ Violated check_5516b293877e_32 e :=
  conflict_iff _ _
example : tests check_5516b293877e_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第三十七条（节选）　利用广播、电视、报刊、网络等媒介发布涉及专利的广告的，应当向广告审查机关和广告经营者、发布者提供专利有效证明文件，并对广告内容的真实性负责。
条件下的两项义务
-/
def check_5516b293877e_37 : Branch := ⟨.dd, "利用广播、电视、报刊、网络等媒介发布涉及专利的广告的", "", "向广告审查机关和广告经营者、发布者提供专利有效证明文件", "对广告内容的真实性负责"⟩
theorem rule_5516b293877e_37 (e) :
    evaluate check_5516b293877e_37 e = .opposed ↔ Violated check_5516b293877e_37 e :=
  conflict_iff _ _
example : tests check_5516b293877e_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第十三条（节选）　合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的，应当征求上一级人民政府中医药主管部门的意见，并报省人民政府中医药主管部门备案。
条件下的两项义务
-/
def check_b4d0975baf0a_13 : Branch := ⟨.dd, "合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的", "", "征求上一级人民政府中医药主管部门的意见", "报省人民政府中医药主管部门备案"⟩
theorem rule_b4d0975baf0a_13 (e) :
    evaluate check_b4d0975baf0a_13 e = .opposed ↔ Violated check_b4d0975baf0a_13 e :=
  conflict_iff _ _
example : tests check_b4d0975baf0a_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第十八条（节选）　采用现代科学技术方法的，应当有利于保持和发挥中医药特色和优势。
分句条件义务
-/
def check_b4d0975baf0a_18 : Branch := ⟨.d, "采用现代科学技术方法的", "", "有利于保持和发挥中医药特色和优势", ""⟩
theorem rule_b4d0975baf0a_18 (e) :
    evaluate check_b4d0975baf0a_18 e = .opposed ↔ Violated check_b4d0975baf0a_18 e :=
  conflict_iff _ _
example : tests check_b4d0975baf0a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第十九条（节选）　自行实施义务教育的，应当按照国家规定将招生情况、办学条件、师资和经费保障、课程设置、教学计划等，报所在地县级人民政府教育行政部门批准。
分句条件义务
-/
def check_ff0a24b463c4_19 : Branch := ⟨.d, "自行实施义务教育的", "", "按照国家规定将招生情况、办学条件、师资和经费保障、课程设置、教学计划等，报所在地县级人民政府教育行政部门批准", ""⟩
theorem rule_ff0a24b463c4_19 (e) :
    evaluate check_ff0a24b463c4_19 e = .opposed ↔ Violated check_ff0a24b463c4_19 e :=
  conflict_iff _ _
example : tests check_ff0a24b463c4_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十五条（节选）　学校应当严格执行国家和省规定的收费项目及标准，不得以任何名义和理由自行设定收费项目或者提高收费标准。
义务与禁止
-/
def check_ff0a24b463c4_35 : Branch := ⟨.db, "", "学校", "严格执行国家和省规定的收费项目及标准", "以任何名义和理由自行设定收费项目或者提高收费标准"⟩
theorem rule_ff0a24b463c4_35 (e) :
    evaluate check_ff0a24b463c4_35 e = .opposed ↔ Violated check_ff0a24b463c4_35 e :=
  conflict_iff _ _
example : tests check_ff0a24b463c4_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第四十二条（节选）　经培训仍不能胜任教育教学工作的，应当调离教学岗位。
分句条件义务
-/
def check_ff0a24b463c4_42 : Branch := ⟨.d, "经培训仍不能胜任教育教学工作的", "", "调离教学岗位", ""⟩
theorem rule_ff0a24b463c4_42 (e) :
    evaluate check_ff0a24b463c4_42 e = .opposed ↔ Violated check_ff0a24b463c4_42 e :=
  conflict_iff _ _
example : tests check_ff0a24b463c4_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第四十九条（节选）　发现不符合素质教育要求的，应当及时纠正。
分句条件义务
-/
def check_ff0a24b463c4_49 : Branch := ⟨.d, "发现不符合素质教育要求的", "", "及时纠正", ""⟩
theorem rule_ff0a24b463c4_49 (e) :
    evaluate check_ff0a24b463c4_49 e = .opposed ↔ Violated check_ff0a24b463c4_49 e :=
  conflict_iff _ _
example : tests check_ff0a24b463c4_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十五条（节选）　任何组织和个人不得挪用、侵占、截留义务教育经费，不得向学校非法收取或者摊派费用。
两项禁止
-/
def check_ff0a24b463c4_55 : Branch := ⟨.bb, "", "任何组织和个人", "挪用、侵占、截留义务教育经费", "向学校非法收取或者摊派费用"⟩
theorem rule_ff0a24b463c4_55 (e) :
    evaluate check_ff0a24b463c4_55 e = .opposed ↔ Violated check_ff0a24b463c4_55 e :=
  conflict_iff _ _
example : tests check_ff0a24b463c4_55 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第十九条（节选）　乡镇人民代表大会代表因工作变动不宜继续担任代表的，应当辞去代表职务；
分句条件义务
-/
def check_520d7301fdcd_19 : Branch := ⟨.d, "乡镇人民代表大会代表因工作变动不宜继续担任代表的", "", "辞去代表职务", ""⟩
theorem rule_520d7301fdcd_19 (e) :
    evaluate check_520d7301fdcd_19 e = .opposed ↔ Violated check_520d7301fdcd_19 e :=
  conflict_iff _ _
example : tests check_520d7301fdcd_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十一条（节选）　涉及多个行政管理部门的，应当征求相关部门的意见。
分句条件义务
-/
def check_52bf21deac90_21 : Branch := ⟨.d, "涉及多个行政管理部门的", "", "征求相关部门的意见", ""⟩
theorem rule_52bf21deac90_21 (e) :
    evaluate check_52bf21deac90_21 e = .opposed ↔ Violated check_52bf21deac90_21 e :=
  conflict_iff _ _
example : tests check_52bf21deac90_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_52bf21deac90_34 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_52bf21deac90_34 (e) :
    evaluate check_52bf21deac90_34 e = .opposed ↔ Violated check_52bf21deac90_34 e :=
  conflict_iff _ _
example : tests check_52bf21deac90_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十八条（节选）　在会议期间不能列席会议的，应当向代表团请假。
分句条件义务
-/
def check_84590a6880d3_18 : Branch := ⟨.d, "在会议期间不能列席会议的", "", "向代表团请假", ""⟩
theorem rule_84590a6880d3_18 (e) :
    evaluate check_84590a6880d3_18 e = .opposed ↔ Violated check_84590a6880d3_18 e :=
  conflict_iff _ _
example : tests check_84590a6880d3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第六十七条（节选）　需要延长发言时间的，应当经会议主持人同意。
分句条件义务
-/
def check_84590a6880d3_67 : Branch := ⟨.d, "需要延长发言时间的", "", "经会议主持人同意", ""⟩
theorem rule_84590a6880d3_67 (e) :
    evaluate check_84590a6880d3_67 e = .opposed ↔ Violated check_84590a6880d3_67 e :=
  conflict_iff _ _
example : tests check_84590a6880d3_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第十一条（节选）　履行出资人职责的机构应当确保出资到位，不得干预企业的日常经营管理活动。
义务与禁止
-/
def check_1607f82761db_11 : Branch := ⟨.db, "", "履行出资人职责的机构", "确保出资到位", "干预企业的日常经营管理活动"⟩
theorem rule_1607f82761db_11 (e) :
    evaluate check_1607f82761db_11 e = .opposed ↔ Violated check_1607f82761db_11 e :=
  conflict_iff _ _
example : tests check_1607f82761db_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第二十八条（节选）　国家出资企业重大事项涉及政府公共管理审批事项的，应当先报经政府或者政府有关部门审批；
分句条件义务
-/
def check_1607f82761db_28 : Branch := ⟨.d, "国家出资企业重大事项涉及政府公共管理审批事项的", "", "先报经政府或者政府有关部门审批", ""⟩
theorem rule_1607f82761db_28 (e) :
    evaluate check_1607f82761db_28 e = .opposed ↔ Violated check_1607f82761db_28 e :=
  conflict_iff _ _
example : tests check_1607f82761db_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十一条（节选）　履行决策程序时，履行出资人职责的机构委派的董事、股东代表应当按照委派机构的指示发表意见，行使表决权。
分句条件义务
-/
def check_1607f82761db_31 : Branch := ⟨.d, "履行决策程序时", "履行出资人职责的机构委派的董事、股东代表", "按照委派机构的指示发表意见，行使表决权", ""⟩
theorem rule_1607f82761db_31 (e) :
    evaluate check_1607f82761db_31 e = .opposed ↔ Violated check_1607f82761db_31 e :=
  conflict_iff _ _
example : tests check_1607f82761db_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第九条（节选）　对企业实施行政事业性收费时，实施机关工作人员应当出示物价部门颁发的收费许可证及收费依据，并出具省财政部门统一印制的行政事业性收费票据。
条件下的两项义务
-/
def check_26ab622a738a_9 : Branch := ⟨.dd, "对企业实施行政事业性收费时", "实施机关工作人员", "出示物价部门颁发的收费许可证及收费依据", "出具省财政部门统一印制的行政事业性收费票据"⟩
theorem rule_26ab622a738a_9 (e) :
    evaluate check_26ab622a738a_9 e = .opposed ↔ Violated check_26ab622a738a_9 e :=
  conflict_iff _ _
example : tests check_26ab622a738a_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十二条（节选）　对企业实施行政处罚时，实施机关工作人员应当出示行政执法证件及处罚依据，并符合《中华人民共和国行政处罚法》和相关法律法规规定的程序；
条件下的两项义务
-/
def check_26ab622a738a_12 : Branch := ⟨.dd, "对企业实施行政处罚时", "实施机关工作人员", "出示行政执法证件及处罚依据", "符合《中华人民共和国行政处罚法》和相关法律法规规定的程序"⟩
theorem rule_26ab622a738a_12 (e) :
    evaluate check_26ab622a738a_12 e = .opposed ↔ Violated check_26ab622a738a_12 e :=
  conflict_iff _ _
example : tests check_26ab622a738a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十四条（节选）　行政机关对企业进行检查时，执法人员应当出具检查通知书，并出示行政执法证件。
条件下的两项义务
-/
def check_26ab622a738a_14 : Branch := ⟨.dd, "行政机关对企业进行检查时", "执法人员", "出具检查通知书", "出示行政执法证件"⟩
theorem rule_26ab622a738a_14 (e) :
    evaluate check_26ab622a738a_14 e = .opposed ↔ Violated check_26ab622a738a_14 e :=
  conflict_iff _ _
example : tests check_26ab622a738a_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十六条（节选）　社会中介机构应当严格执行国家和省物价部门制定的价格政策，不得擅自提高收费标准。
义务与禁止
-/
def check_26ab622a738a_16 : Branch := ⟨.db, "", "社会中介机构", "严格执行国家和省物价部门制定的价格政策", "擅自提高收费标准"⟩
theorem rule_26ab622a738a_16 (e) :
    evaluate check_26ab622a738a_16 e = .opposed ↔ Violated check_26ab622a738a_16 e :=
  conflict_iff _ _
example : tests check_26ab622a738a_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第三十八条（节选）　各级人民政府及有关部门应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_fccf89162cd6_38 : Branch := ⟨.db, "", "各级人民政府及有关部门", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_fccf89162cd6_38 (e) :
    evaluate check_fccf89162cd6_38 e = .opposed ↔ Violated check_fccf89162cd6_38 e :=
  conflict_iff _ _
example : tests check_fccf89162cd6_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第五十三条（节选）　需要企业经营者协助调查的，应当依法保障其合法的人身、财产等权益，避免或者减少对涉案企业正常生产、经营活动的影响。
分句条件义务
-/
def check_fccf89162cd6_53 : Branch := ⟨.d, "需要企业经营者协助调查的", "", "依法保障其合法的人身、财产等权益，避免或者减少对涉案企业正常生产、经营活动的影响", ""⟩
theorem rule_fccf89162cd6_53 (e) :
    evaluate check_fccf89162cd6_53 e = .opposed ↔ Violated check_fccf89162cd6_53 e :=
  conflict_iff _ _
example : tests check_fccf89162cd6_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第二十二条（节选）　发现不符合茶叶质量安全标准的，应当要求销售者立即停止销售，并向所在地县级人民政府农业农村、市场监督管理等部门报告。
条件下的两项义务
-/
def check_77bfe32ea24e_22 : Branch := ⟨.dd, "发现不符合茶叶质量安全标准的", "", "要求销售者立即停止销售", "向所在地县级人民政府农业农村、市场监督管理等部门报告"⟩
theorem rule_77bfe32ea24e_22 (e) :
    evaluate check_77bfe32ea24e_22 e = .opposed ↔ Violated check_77bfe32ea24e_22 e :=
  conflict_iff _ _
example : tests check_77bfe32ea24e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第三十条（节选）　项目确定下达后，项目单位应当严格组织实施，不得随意变更。
条件下的义务与禁止
-/
def check_c07c8100ec8d_30 : Branch := ⟨.db, "项目确定下达后", "项目单位", "严格组织实施", "随意变更"⟩
theorem rule_c07c8100ec8d_30 (e) :
    evaluate check_c07c8100ec8d_30 e = .opposed ↔ Violated check_c07c8100ec8d_30 e :=
  conflict_iff _ _
example : tests check_c07c8100ec8d_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第十三条（节选）　信息化工程项目竣工后，应当提供专业技术机构的技术验收测试报告，并按照国家和省有关规定进行验收；
条件下的两项义务
-/
def check_fc111b2819ed_13 : Branch := ⟨.dd, "信息化工程项目竣工后", "", "提供专业技术机构的技术验收测试报告", "按照国家和省有关规定进行验收"⟩
theorem rule_fc111b2819ed_13 (e) :
    evaluate check_fc111b2819ed_13 e = .opposed ↔ Violated check_fc111b2819ed_13 e :=
  conflict_iff _ _
example : tests check_fc111b2819ed_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第八条（节选）　确需收费的，应当报价格主管部门按照补偿运营成本原则核定收费项目和标准。
分句条件义务
-/
def check_f89ec83c9176_8 : Branch := ⟨.d, "确需收费的", "", "报价格主管部门按照补偿运营成本原则核定收费项目和标准", ""⟩
theorem rule_f89ec83c9176_8 (e) :
    evaluate check_f89ec83c9176_8 e = .opposed ↔ Violated check_f89ec83c9176_8 e :=
  conflict_iff _ _
example : tests check_f89ec83c9176_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第十六条（节选）　可能造成交通拥堵的，应当会同公安机关交通管理部门制定疏导预案。
分句条件义务
-/
def check_90ef4a6a5fc5_16 : Branch := ⟨.d, "可能造成交通拥堵的", "", "会同公安机关交通管理部门制定疏导预案", ""⟩
theorem rule_90ef4a6a5fc5_16 (e) :
    evaluate check_90ef4a6a5fc5_16 e = .opposed ↔ Violated check_90ef4a6a5fc5_16 e :=
  conflict_iff _ _
example : tests check_90ef4a6a5fc5_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第二十一条（节选）　编制城乡规划或者审批建设用地涉及公路建筑控制区边界外缘邻近区域的，应当征求公路管理机构的意见，并注明建筑物、构筑物与公路的控制距离。
条件下的两项义务
-/
def check_90ef4a6a5fc5_21 : Branch := ⟨.dd, "编制城乡规划或者审批建设用地涉及公路建筑控制区边界外缘邻近区域的", "", "征求公路管理机构的意见", "注明建筑物、构筑物与公路的控制距离"⟩
theorem rule_90ef4a6a5fc5_21 (e) :
    evaluate check_90ef4a6a5fc5_21 e = .opposed ↔ Violated check_90ef4a6a5fc5_21 e :=
  conflict_iff _ _
example : tests check_90ef4a6a5fc5_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第三十条（节选）　货运经营者应当对所属货运车辆驾驶人进行依法装载和安全知识的培训，不得指使、强令货运车辆驾驶人违法超限运输货物。
义务与禁止
-/
def check_90ef4a6a5fc5_30 : Branch := ⟨.db, "", "货运经营者", "对所属货运车辆驾驶人进行依法装载和安全知识的培训", "指使、强令货运车辆驾驶人违法超限运输货物"⟩
theorem rule_90ef4a6a5fc5_30 (e) :
    evaluate check_90ef4a6a5fc5_30 e = .opposed ↔ Violated check_90ef4a6a5fc5_30 e :=
  conflict_iff _ _
example : tests check_90ef4a6a5fc5_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第四十二条（节选）　有关单位和个人应当配合，不得阻挠。
义务与禁止
-/
def check_90ef4a6a5fc5_42 : Branch := ⟨.db, "", "有关单位和个人", "配合", "阻挠"⟩
theorem rule_90ef4a6a5fc5_42 (e) :
    evaluate check_90ef4a6a5fc5_42 e = .opposed ↔ Violated check_90ef4a6a5fc5_42 e :=
  conflict_iff _ _
example : tests check_90ef4a6a5fc5_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第十三条（节选）　已建成的城镇居住区无养老服务设施或者养老服务设施未达到规划要求和建设标准的，所在地县级人民政府应当通过新建、改建、购置、置换、租赁等方式，按照国家和本省规定的标准就近补齐。
分句条件义务
-/
def check_1fe3565e0c3c_13 : Branch := ⟨.d, "已建成的城镇居住区无养老服务设施或者养老服务设施未达到规划要求和建设标准的", "所在地县级人民政府", "通过新建、改建、购置、置换、租赁等方式，按照国家和本省规定的标准就近补齐", ""⟩
theorem rule_1fe3565e0c3c_13 (e) :
    evaluate check_1fe3565e0c3c_13 e = .opposed ↔ Violated check_1fe3565e0c3c_13 e :=
  conflict_iff _ _
example : tests check_1fe3565e0c3c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第十九条（节选）　经法定程序批准改变或者拆除的，应当按照不低于原有规模和标准就近建设或者置换；
分句条件义务
-/
def check_1fe3565e0c3c_19 : Branch := ⟨.d, "经法定程序批准改变或者拆除的", "", "按照不低于原有规模和标准就近建设或者置换", ""⟩
theorem rule_1fe3565e0c3c_19 (e) :
    evaluate check_1fe3565e0c3c_19 e = .opposed ↔ Violated check_1fe3565e0c3c_19 e :=
  conflict_iff _ _
example : tests check_1fe3565e0c3c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第二十八条（节选）　经提醒后仍不履行赡养、扶养以及探望义务的，应当协助老年人依法维护合法权益。
分句条件义务
-/
def check_1fe3565e0c3c_28 : Branch := ⟨.d, "经提醒后仍不履行赡养、扶养以及探望义务的", "", "协助老年人依法维护合法权益", ""⟩
theorem rule_1fe3565e0c3c_28 (e) :
    evaluate check_1fe3565e0c3c_28 e = .opposed ↔ Violated check_1fe3565e0c3c_28 e :=
  conflict_iff _ _
example : tests check_1fe3565e0c3c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十四条（节选）　未经批准，任何单位和公民不得使用军用输油、输水管道和输电线路。
分句条件禁止
-/
def check_bed2130fce79_24 : Branch := ⟨.b, "未经批准", "任何单位和公民", "使用军用输油、输水管道和输电线路", ""⟩
theorem rule_bed2130fce79_24 (e) :
    evaluate check_bed2130fce79_24 e = .opposed ↔ Violated check_bed2130fce79_24 e :=
  conflict_iff _ _
example : tests check_bed2130fce79_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二十四条（节选）　未经检验或者检验不合格的，不得继续使用。
分句条件禁止
-/
def check_8b7b746f2e6a_24 : Branch := ⟨.b, "未经检验或者检验不合格的", "", "继续使用", ""⟩
theorem rule_8b7b746f2e6a_24 (e) :
    evaluate check_8b7b746f2e6a_24 e = .opposed ↔ Violated check_8b7b746f2e6a_24 e :=
  conflict_iff _ _
example : tests check_8b7b746f2e6a_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第十六条（节选）　在其他农业用地修建处置、堆存固体废弃物场地的，必须符合国家生态环境保护标准，并征得当地农业农村行政主管部门同意。
条件下的两项义务
-/
def check_aefc36a52986_16 : Branch := ⟨.dd, "在其他农业用地修建处置、堆存固体废弃物场地的", "", "符合国家生态环境保护标准", "征得当地农业农村行政主管部门同意"⟩
theorem rule_aefc36a52986_16 (e) :
    evaluate check_aefc36a52986_16 e = .opposed ↔ Violated check_aefc36a52986_16 e :=
  conflict_iff _ _
example : tests check_aefc36a52986_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第十八条（节选）　申请涉及农业生态环境保护的农业新技术和农用化学新产品鉴定的，应当提供农业生态环境影响评价资料；
分句条件义务
-/
def check_aefc36a52986_18 : Branch := ⟨.d, "申请涉及农业生态环境保护的农业新技术和农用化学新产品鉴定的", "", "提供农业生态环境影响评价资料", ""⟩
theorem rule_aefc36a52986_18 (e) :
    evaluate check_aefc36a52986_18 e = .opposed ↔ Violated check_aefc36a52986_18 e :=
  conflict_iff _ _
example : tests check_aefc36a52986_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第二十条（节选）　生态环境行政主管部门审批生态环境影响报告书时，应当征求同级野生植物行政主管部门的意见。
分句条件义务
-/
def check_aefc36a52986_20 : Branch := ⟨.d, "生态环境行政主管部门审批生态环境影响报告书时", "", "征求同级野生植物行政主管部门的意见", ""⟩
theorem rule_aefc36a52986_20 (e) :
    evaluate check_aefc36a52986_20 e = .opposed ↔ Violated check_aefc36a52986_20 e :=
  conflict_iff _ _
example : tests check_aefc36a52986_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第二十三条（节选）　不具备配备条件的，应当委托具有专业技术知识的人员进行农产品质量安全指导。
分句条件义务
-/
def check_c543ab12af9d_23 : Branch := ⟨.d, "不具备配备条件的", "", "委托具有专业技术知识的人员进行农产品质量安全指导", ""⟩
theorem rule_c543ab12af9d_23 (e) :
    evaluate check_c543ab12af9d_23 e = .opposed ↔ Violated check_c543ab12af9d_23 e :=
  conflict_iff _ _
example : tests check_c543ab12af9d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三十一条（节选）　收购的农产品混装或者分装后销售的，应当按照规定重新开具承诺达标合格证。
分句条件义务
-/
def check_c543ab12af9d_31 : Branch := ⟨.d, "收购的农产品混装或者分装后销售的", "", "按照规定重新开具承诺达标合格证", ""⟩
theorem rule_c543ab12af9d_31 (e) :
    evaluate check_c543ab12af9d_31 e = .opposed ↔ Violated check_c543ab12af9d_31 e :=
  conflict_iff _ _
example : tests check_c543ab12af9d_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三十二条（节选）　发现不符合农产品质量安全标准的，应当立即停止销售，并报告所在地市场监督管理部门。
条件下的两项义务
-/
def check_c543ab12af9d_32 : Branch := ⟨.dd, "发现不符合农产品质量安全标准的", "", "立即停止销售", "报告所在地市场监督管理部门"⟩
theorem rule_c543ab12af9d_32 (e) :
    evaluate check_c543ab12af9d_32 e = .opposed ↔ Violated check_c543ab12af9d_32 e :=
  conflict_iff _ _
example : tests check_c543ab12af9d_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第二十六条（节选）　确需行驶的，必须经县级人民政府交通主管部门批准，并按照要求采取有效的防护措施；
条件下的两项义务
-/
def check_d1ff492bedb4_26 : Branch := ⟨.dd, "确需行驶的", "", "经县级人民政府交通主管部门批准", "按照要求采取有效的防护措施"⟩
theorem rule_d1ff492bedb4_26 (e) :
    evaluate check_d1ff492bedb4_26 e = .opposed ↔ Violated check_d1ff492bedb4_26 e :=
  conflict_iff _ _
example : tests check_d1ff492bedb4_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第二十四条（节选）　销售此类产品的，应当按照规定查验设备和产品的生产许可证和编号。
分句条件义务
-/
def check_93db01053232_24 : Branch := ⟨.d, "销售此类产品的", "", "按照规定查验设备和产品的生产许可证和编号", ""⟩
theorem rule_93db01053232_24 (e) :
    evaluate check_93db01053232_24 e = .opposed ↔ Violated check_93db01053232_24 e :=
  conflict_iff _ _
example : tests check_93db01053232_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第二十三条（节选）　集体经济组织不得以村民会议决议、村规民约或者其他任何方式损害本集体经济组织成员的土地承包经营权，不得作出有差别或者歧视性待遇的决定。
两项禁止
-/
def check_5f82e110aae9_23 : Branch := ⟨.bb, "", "集体经济组织", "以村民会议决议、村规民约或者其他任何方式损害本集体经济组织成员的土地承包经营权", "作出有差别或者歧视性待遇的决定"⟩
theorem rule_5f82e110aae9_23 (e) :
    evaluate check_5f82e110aae9_23 e = .opposed ↔ Violated check_5f82e110aae9_23 e :=
  conflict_iff _ _
example : tests check_5f82e110aae9_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第五十四条（节选）　协商、调解、仲裁、诉讼期间，双方当事人不得影响对方的正常生产；
分句条件禁止
-/
def check_5f82e110aae9_54 : Branch := ⟨.b, "协商、调解、仲裁、诉讼期间", "双方当事人", "影响对方的正常生产", ""⟩
theorem rule_5f82e110aae9_54 (e) :
    evaluate check_5f82e110aae9_54 e = .opposed ↔ Violated check_5f82e110aae9_54 e :=
  conflict_iff _ _
example : tests check_5f82e110aae9_54 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第二十三条（节选）　不能返还的，应当折价赔偿；
分句条件义务
-/
def check_bf2ee9bb75b2_23 : Branch := ⟨.d, "不能返还的", "", "折价赔偿", ""⟩
theorem rule_bf2ee9bb75b2_23 (e) :
    evaluate check_bf2ee9bb75b2_23 e = .opposed ↔ Violated check_bf2ee9bb75b2_23 e :=
  conflict_iff _ _
example : tests check_bf2ee9bb75b2_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第二十五条（节选）　拖欠集体资金的，应当限期归还；
分句条件义务
-/
def check_bf2ee9bb75b2_25 : Branch := ⟨.d, "拖欠集体资金的", "", "限期归还", ""⟩
theorem rule_bf2ee9bb75b2_25 (e) :
    evaluate check_bf2ee9bb75b2_25 e = .opposed ↔ Violated check_bf2ee9bb75b2_25 e :=
  conflict_iff _ _
example : tests check_bf2ee9bb75b2_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十二条（节选）　收款结算时，必须出具由省农民负担主管部门监制的内部结算凭证；
分句条件义务
-/
def check_b9f8042eab38_12 : Branch := ⟨.d, "收款结算时", "", "出具由省农民负担主管部门监制的内部结算凭证", ""⟩
theorem rule_b9f8042eab38_12 (e) :
    evaluate check_b9f8042eab38_12 e = .opposed ↔ Violated check_b9f8042eab38_12 e :=
  conflict_iff _ _
example : tests check_b9f8042eab38_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十九条（节选）　任何部门和单位不得强制或者变相强制农民、村集体经济组织以及农民专业合作经济组织提供赞助、资助和捐献财物，不得要求农民出钱、出物、出工开展各类检查评比和达标升级活动。
两项禁止
-/
def check_b9f8042eab38_19 : Branch := ⟨.bb, "", "任何部门和单位", "强制或者变相强制农民、村集体经济组织以及农民专业合作经济组织提供赞助、资助和捐献财物", "要求农民出钱、出物、出工开展各类检查评比和达标升级活动"⟩
theorem rule_b9f8042eab38_19 (e) :
    evaluate check_b9f8042eab38_19 e = .opposed ↔ Violated check_b9f8042eab38_19 e :=
  conflict_iff _ _
example : tests check_b9f8042eab38_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第二十二条（节选）　化肥、农药、兽药、农膜、种子等农业生产资料的销售列入政府定价目录的，必须严格按照规定执行；
分句条件义务
-/
def check_b9f8042eab38_22 : Branch := ⟨.d, "化肥、农药、兽药、农膜、种子等农业生产资料的销售列入政府定价目录的", "", "严格按照规定执行", ""⟩
theorem rule_b9f8042eab38_22 (e) :
    evaluate check_b9f8042eab38_22 e = .opposed ↔ Violated check_b9f8042eab38_22 e :=
  conflict_iff _ _
example : tests check_b9f8042eab38_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第十一条（节选）　劳动和社会保障行政部门在实施专项检查或者年度检查前，应当制定检查方案；
分句条件义务
-/
def check_09dc49391441_11 : Branch := ⟨.d, "劳动和社会保障行政部门在实施专项检查或者年度检查前", "", "制定检查方案", ""⟩
theorem rule_09dc49391441_11 (e) :
    evaluate check_09dc49391441_11 e = .opposed ↔ Violated check_09dc49391441_11 e :=
  conflict_iff _ _
example : tests check_09dc49391441_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第十三条（节选）　涉嫌犯罪的，应当移送司法机关处理。
分句条件义务
-/
def check_09dc49391441_13 : Branch := ⟨.d, "涉嫌犯罪的", "", "移送司法机关处理", ""⟩
theorem rule_09dc49391441_13 (e) :
    evaluate check_09dc49391441_13 e = .opposed ↔ Violated check_09dc49391441_13 e :=
  conflict_iff _ _
example : tests check_09dc49391441_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第十四条（节选）　劳动和社会保障行政部门在作出行政处罚决定之前，应当告知当事人作出行政处罚决定的事实、理由及依据，并告知当事人依法享有的权利。
条件下的两项义务
-/
def check_09dc49391441_14 : Branch := ⟨.dd, "劳动和社会保障行政部门在作出行政处罚决定之前", "", "告知当事人作出行政处罚决定的事实、理由及依据", "告知当事人依法享有的权利"⟩
theorem rule_09dc49391441_14 (e) :
    evaluate check_09dc49391441_14 e = .opposed ↔ Violated check_09dc49391441_14 e :=
  conflict_iff _ _
example : tests check_09dc49391441_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第十六条（节选）　被检查单位应当给予协助，不得阻挠。
义务与禁止
-/
def check_09dc49391441_16 : Branch := ⟨.db, "", "被检查单位", "给予协助", "阻挠"⟩
theorem rule_09dc49391441_16 (e) :
    evaluate check_09dc49391441_16 e = .opposed ↔ Violated check_09dc49391441_16 e :=
  conflict_iff _ _
example : tests check_09dc49391441_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十二条（节选）　因公共利益需要征收或者征用华侨房屋及其他不动产的，应当依照法定程序进行，并依法给予补偿。
条件下的两项义务
-/
def check_e4b29cf23f13_12 : Branch := ⟨.dd, "因公共利益需要征收或者征用华侨房屋及其他不动产的", "", "依照法定程序进行", "依法给予补偿"⟩
theorem rule_e4b29cf23f13_12 (e) :
    evaluate check_e4b29cf23f13_12 e = .opposed ↔ Violated check_e4b29cf23f13_12 e :=
  conflict_iff _ _
example : tests check_e4b29cf23f13_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十三条（节选）　因公共利益需要迁移华侨祖墓的，应当依法给予合理补偿；
分句条件义务
-/
def check_e4b29cf23f13_13 : Branch := ⟨.d, "因公共利益需要迁移华侨祖墓的", "", "依法给予合理补偿", ""⟩
theorem rule_e4b29cf23f13_13 (e) :
    evaluate check_e4b29cf23f13_13 e = .opposed ↔ Violated check_e4b29cf23f13_13 e :=
  conflict_iff _ _
example : tests check_e4b29cf23f13_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第十八条（节选）　幼儿园、学校、村（居）民委员会、医疗机构、救助管理机构、社会工作服务机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的，应当及时向公安机关报案，并提供保护和帮助。
条件下的两项义务
-/
def check_6a402c77fa88_18 : Branch := ⟨.dd, "幼儿园、学校、村（居）民委员会、医疗机构、救助管理机构、社会工作服务机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的", "", "及时向公安机关报案", "提供保护和帮助"⟩
theorem rule_6a402c77fa88_18 (e) :
    evaluate check_6a402c77fa88_18 e = .opposed ↔ Violated check_6a402c77fa88_18 e :=
  conflict_iff _ _
example : tests check_6a402c77fa88_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三十九条（节选）　加害人违反人身安全保护令的，有关部门或者机构应当依法纳入社会信用信息平台，实行失信联合惩戒。
分句条件义务
-/
def check_6a402c77fa88_39 : Branch := ⟨.d, "加害人违反人身安全保护令的", "有关部门或者机构", "依法纳入社会信用信息平台，实行失信联合惩戒", ""⟩
theorem rule_6a402c77fa88_39 (e) :
    evaluate check_6a402c77fa88_39 e = .opposed ↔ Violated check_6a402c77fa88_39 e :=
  conflict_iff _ _
example : tests check_6a402c77fa88_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第二十三条（节选）　在诉讼活动中需要进行司法鉴定的，公安机关、人民检察院、人民法院等办案机关应当根据鉴定事项对专业技术的要求，从司法行政部门统一编制并公告的名册中选择和委托司法鉴定机构。
分句条件义务
-/
def check_8d9affa2c75a_23 : Branch := ⟨.d, "在诉讼活动中需要进行司法鉴定的", "公安机关、人民检察院、人民法院等办案机关", "根据鉴定事项对专业技术的要求，从司法行政部门统一编制并公告的名册中选择和委托司法鉴定机构", ""⟩
theorem rule_8d9affa2c75a_23 (e) :
    evaluate check_8d9affa2c75a_23 e = .opposed ↔ Violated check_8d9affa2c75a_23 e :=
  conflict_iff _ _
example : tests check_8d9affa2c75a_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第三十七条（节选）　司法鉴定机构和司法鉴定人完成鉴定后，应当按照有关规定制作司法鉴定意见书，并送交委托人。
条件下的两项义务
-/
def check_8d9affa2c75a_37 : Branch := ⟨.dd, "司法鉴定机构和司法鉴定人完成鉴定后", "", "按照有关规定制作司法鉴定意见书", "送交委托人"⟩
theorem rule_8d9affa2c75a_37 (e) :
    evaluate check_8d9affa2c75a_37 e = .opposed ↔ Violated check_8d9affa2c75a_37 e :=
  conflict_iff _ _
example : tests check_8d9affa2c75a_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第二十八条（节选）　存在较大意见分歧的，应当进行沟通研究。
分句条件义务
-/
def check_062169a98956_28 : Branch := ⟨.d, "存在较大意见分歧的", "", "进行沟通研究", ""⟩
theorem rule_062169a98956_28 (e) :
    evaluate check_062169a98956_28 e = .opposed ↔ Violated check_062169a98956_28 e :=
  conflict_iff _ _
example : tests check_062169a98956_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第九条（节选）　抵押登记事项发生变更、注销的，应当到原登记部门办理变更、注销登记。
分句条件义务
-/
def check_9334f90994ee_9 : Branch := ⟨.d, "抵押登记事项发生变更、注销的", "", "到原登记部门办理变更、注销登记", ""⟩
theorem rule_9334f90994ee_9 (e) :
    evaluate check_9334f90994ee_9 e = .opposed ↔ Violated check_9334f90994ee_9 e :=
  conflict_iff _ _
example : tests check_9334f90994ee_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十五条（节选）　格式条款提供者未提出异议的，应当在接到修改通知之日起十五日内作出修改，并将修改后的格式条款报市场监督管理部门备案。
条件下的两项义务
-/
def check_9334f90994ee_15 : Branch := ⟨.dd, "格式条款提供者未提出异议的", "", "在接到修改通知之日起十五日内作出修改", "将修改后的格式条款报市场监督管理部门备案"⟩
theorem rule_9334f90994ee_15 (e) :
    evaluate check_9334f90994ee_15 e = .opposed ↔ Violated check_9334f90994ee_15 e :=
  conflict_iff _ _
example : tests check_9334f90994ee_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十八条（节选）　市场监督管理部门和其他有关行政主管部门对合同违法行为进行查处时，应当出示行政执法证件；
分句条件义务
-/
def check_9334f90994ee_18 : Branch := ⟨.d, "市场监督管理部门和其他有关行政主管部门对合同违法行为进行查处时", "", "出示行政执法证件", ""⟩
theorem rule_9334f90994ee_18 (e) :
    evaluate check_9334f90994ee_18 e = .opposed ↔ Violated check_9334f90994ee_18 e :=
  conflict_iff _ _
example : tests check_9334f90994ee_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第十七条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当缴纳耕地开垦费。
分句条件义务
-/
def check_4631bcea6ac5_17 : Branch := ⟨.d, "没有条件开垦或者开垦的耕地不符合要求的", "", "缴纳耕地开垦费", ""⟩
theorem rule_4631bcea6ac5_17 (e) :
    evaluate check_4631bcea6ac5_17 e = .opposed ↔ Violated check_4631bcea6ac5_17 e :=
  conflict_iff _ _
example : tests check_4631bcea6ac5_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第三十八条（节选）　已经建成的，应当限期关闭拆除。
分句条件义务
-/
def check_b306c911ce54_38 : Branch := ⟨.d, "已经建成的", "", "限期关闭拆除", ""⟩
theorem rule_b306c911ce54_38 (e) :
    evaluate check_b306c911ce54_38 e = .opposed ↔ Violated check_b306c911ce54_38 e :=
  conflict_iff _ _
example : tests check_b306c911ce54_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第四十七条（节选）　作为居住、公共管理与服务、商业服务用地使用的，应当按照规定进行土壤环境质量状况评估，评估结果向社会公开。
分句条件义务
-/
def check_b306c911ce54_47 : Branch := ⟨.d, "作为居住、公共管理与服务、商业服务用地使用的", "", "按照规定进行土壤环境质量状况评估，评估结果向社会公开", ""⟩
theorem rule_b306c911ce54_47 (e) :
    evaluate check_b306c911ce54_47 e = .opposed ↔ Violated check_b306c911ce54_47 e :=
  conflict_iff _ _
example : tests check_b306c911ce54_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第七条（节选）　未经批准，任何组织和个人不得设立地方金融组织，不得从事或者变相从事地方金融业务活动。
条件下的两项禁止
-/
def check_4f44de9d7fdf_7 : Branch := ⟨.bb, "未经批准", "任何组织和个人", "设立地方金融组织", "从事或者变相从事地方金融业务活动"⟩
theorem rule_4f44de9d7fdf_7 (e) :
    evaluate check_4f44de9d7fdf_7 e = .opposed ↔ Violated check_4f44de9d7fdf_7 e :=
  conflict_iff _ _
example : tests check_4f44de9d7fdf_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十四条（节选）　地方金融组织的重大风险隐患无法消除或者不具备正常经营能力的，省地方金融监督管理部门应当依法注销其经营许可，并进行公示。
条件下的两项义务
-/
def check_4f44de9d7fdf_34 : Branch := ⟨.dd, "地方金融组织的重大风险隐患无法消除或者不具备正常经营能力的", "省地方金融监督管理部门", "依法注销其经营许可", "进行公示"⟩
theorem rule_4f44de9d7fdf_34 (e) :
    evaluate check_4f44de9d7fdf_34 e = .opposed ↔ Violated check_4f44de9d7fdf_34 e :=
  conflict_iff _ _
example : tests check_4f44de9d7fdf_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第八条（节选）　在地质灾害易发区内或者存在地质灾害隐患的地区进行工程项目建设的，必须由具备国家规定的资质条件的单位进行地质灾害危险性评估。
分句条件义务
-/
def check_0c3a3bae48f9_8 : Branch := ⟨.d, "在地质灾害易发区内或者存在地质灾害隐患的地区进行工程项目建设的", "", "由具备国家规定的资质条件的单位进行地质灾害危险性评估", ""⟩
theorem rule_0c3a3bae48f9_8 (e) :
    evaluate check_0c3a3bae48f9_8 e = .opposed ↔ Violated check_0c3a3bae48f9_8 e :=
  conflict_iff _ _
example : tests check_0c3a3bae48f9_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第十四条（节选）　地质灾害发生后，县级以上自然资源主管部门应当立即组织具有地质灾害防治工程勘查资质的单位对其形成原因进行勘查界定，并邀请有关专家论证后认定治理责任。
条件下的两项义务
-/
def check_0c3a3bae48f9_14 : Branch := ⟨.dd, "地质灾害发生后", "县级以上自然资源主管部门", "立即组织具有地质灾害防治工程勘查资质的单位对其形成原因进行勘查界定", "邀请有关专家论证后认定治理责任"⟩
theorem rule_0c3a3bae48f9_14 (e) :
    evaluate check_0c3a3bae48f9_14 e = .opposed ↔ Violated check_0c3a3bae48f9_14 e :=
  conflict_iff _ _
example : tests check_0c3a3bae48f9_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第五条（节选）　确需修改的，应当依照法定程序和权限进行。
分句条件义务
-/
def check_8182a9dcd187_5 : Branch := ⟨.d, "确需修改的", "", "依照法定程序和权限进行", ""⟩
theorem rule_8182a9dcd187_5 (e) :
    evaluate check_8182a9dcd187_5 e = .opposed ↔ Violated check_8182a9dcd187_5 e :=
  conflict_iff _ _
example : tests check_8182a9dcd187_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十五条（节选）　确需改变的，应当先按照程序修改城市、镇总体规划。
分句条件义务
-/
def check_8182a9dcd187_15 : Branch := ⟨.d, "确需改变的", "", "先按照程序修改城市、镇总体规划", ""⟩
theorem rule_8182a9dcd187_15 (e) :
    evaluate check_8182a9dcd187_15 e = .opposed ↔ Violated check_8182a9dcd187_15 e :=
  conflict_iff _ _
example : tests check_8182a9dcd187_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第二十五条（节选）　城镇体系规划、城市总体规划、镇总体规划修改前，组织编制机关应当向原审批机关报告；
分句条件义务
-/
def check_8182a9dcd187_25 : Branch := ⟨.d, "城镇体系规划、城市总体规划、镇总体规划修改前", "组织编制机关", "向原审批机关报告", ""⟩
theorem rule_8182a9dcd187_25 (e) :
    evaluate check_8182a9dcd187_25 e = .opposed ↔ Violated check_8182a9dcd187_25 e :=
  conflict_iff _ _
example : tests check_8182a9dcd187_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第三十四条（节选）　任何单位和个人不得侵占、损坏或者擅自拆除、迁移、封闭环境卫生设施，不得擅自改变公共环境卫生设施的使用性质。
两项禁止
-/
def check_9cd7a1ce2d4c_34 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏或者擅自拆除、迁移、封闭环境卫生设施", "擅自改变公共环境卫生设施的使用性质"⟩
theorem rule_9cd7a1ce2d4c_34 (e) :
    evaluate check_9cd7a1ce2d4c_34 e = .opposed ↔ Violated check_9cd7a1ce2d4c_34 e :=
  conflict_iff _ _
example : tests check_9cd7a1ce2d4c_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第九条（节选）　新区开发、旧城改造时，应当将供水、节水设施建设纳入主体工程设计方案，同时设计、同时施工、同时投产使用。
分句条件义务
-/
def check_8d89cff50cae_9 : Branch := ⟨.d, "新区开发、旧城改造时", "", "将供水、节水设施建设纳入主体工程设计方案，同时设计、同时施工、同时投产使用", ""⟩
theorem rule_8d89cff50cae_9 (e) :
    evaluate check_8d89cff50cae_9 e = .opposed ↔ Violated check_8d89cff50cae_9 e :=
  conflict_iff _ _
example : tests check_8d89cff50cae_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第二十三条（节选）　施工时，建设单位应当确保供水设施安全。
分句条件义务
-/
def check_8d89cff50cae_23 : Branch := ⟨.d, "施工时", "建设单位", "确保供水设施安全", ""⟩
theorem rule_8d89cff50cae_23 (e) :
    evaluate check_8d89cff50cae_23 e = .opposed ↔ Violated check_8d89cff50cae_23 e :=
  conflict_iff _ _
example : tests check_8d89cff50cae_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第五十三条（节选）　不能密闭的，应当科学设置高于堆放物高度的严密围挡，并采取相应的覆盖、喷淋等防风抑尘措施和相关安全措施。
条件下的两项义务
-/
def check_5be3f7717b57_53 : Branch := ⟨.dd, "不能密闭的", "", "科学设置高于堆放物高度的严密围挡", "采取相应的覆盖、喷淋等防风抑尘措施和相关安全措施"⟩
theorem rule_5be3f7717b57_53 (e) :
    evaluate check_5be3f7717b57_53 e = .opposed ↔ Violated check_5be3f7717b57_53 e :=
  conflict_iff _ _
example : tests check_5be3f7717b57_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第七十一条（节选）　可能发生重污染天气时，应当及时向本级人民政府报告。
分句条件义务
-/
def check_5be3f7717b57_71 : Branch := ⟨.d, "可能发生重污染天气时", "", "及时向本级人民政府报告", ""⟩
theorem rule_5be3f7717b57_71 (e) :
    evaluate check_5be3f7717b57_71 e = .opposed ↔ Violated check_5be3f7717b57_71 e :=
  conflict_iff _ _
example : tests check_5be3f7717b57_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第十二条（节选）　确需调整的，应当按照原编制、论证、报批、公布程序进行。
分句条件义务
-/
def check_a4ed74d30762_12 : Branch := ⟨.d, "确需调整的", "", "按照原编制、论证、报批、公布程序进行", ""⟩
theorem rule_a4ed74d30762_12 (e) :
    evaluate check_a4ed74d30762_12 e = .opposed ↔ Violated check_a4ed74d30762_12 e :=
  conflict_iff _ _
example : tests check_a4ed74d30762_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第二十四条（节选）　因国家和省人民政府批准的基础设施建设项目确需征收、占用的，应当依法办理审核、审批手续，按照国家和省公益林林地的征收标准征收森林植被恢复费。
分句条件义务
-/
def check_a4ed74d30762_24 : Branch := ⟨.d, "因国家和省人民政府批准的基础设施建设项目确需征收、占用的", "", "依法办理审核、审批手续，按照国家和省公益林林地的征收标准征收森林植被恢复费", ""⟩
theorem rule_a4ed74d30762_24 (e) :
    evaluate check_a4ed74d30762_24 e = .opposed ↔ Violated check_a4ed74d30762_24 e :=
  conflict_iff _ _
example : tests check_a4ed74d30762_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第十三条（节选）　已建学校存在重大安全隐患的，应当采取措施予以消除；
分句条件义务
-/
def check_baff3bd55a11_13 : Branch := ⟨.d, "已建学校存在重大安全隐患的", "", "采取措施予以消除", ""⟩
theorem rule_baff3bd55a11_13 (e) :
    evaluate check_baff3bd55a11_13 e = .opposed ↔ Violated check_baff3bd55a11_13 e :=
  conflict_iff _ _
example : tests check_baff3bd55a11_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第二十七条（节选）　未经检测或者检测不合格的，不得交付使用。
分句条件禁止
-/
def check_baff3bd55a11_27 : Branch := ⟨.b, "未经检测或者检测不合格的", "", "交付使用", ""⟩
theorem rule_baff3bd55a11_27 (e) :
    evaluate check_baff3bd55a11_27 e = .opposed ↔ Violated check_baff3bd55a11_27 e :=
  conflict_iff _ _
example : tests check_baff3bd55a11_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十四条（节选）　出现可能影响社会稳定、扰乱社会秩序的虚假信息的，应当及时澄清。
分句条件义务
-/
def check_baff3bd55a11_44 : Branch := ⟨.d, "出现可能影响社会稳定、扰乱社会秩序的虚假信息的", "", "及时澄清", ""⟩
theorem rule_baff3bd55a11_44 (e) :
    evaluate check_baff3bd55a11_44 e = .opposed ↔ Violated check_baff3bd55a11_44 e :=
  conflict_iff _ _
example : tests check_baff3bd55a11_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第三十四条（节选）　构成重大危险源的，应当设立气体防护站（组）。
分句条件义务
-/
def check_aada10e7d458_34 : Branch := ⟨.d, "构成重大危险源的", "", "设立气体防护站（组）", ""⟩
theorem rule_aada10e7d458_34 (e) :
    evaluate check_aada10e7d458_34 e = .opposed ↔ Violated check_aada10e7d458_34 e :=
  conflict_iff _ _
example : tests check_aada10e7d458_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第三十九条（节选）　委托管理的，受委托人应当按照规定和约定承担安全生产管理责任。
分句条件义务
-/
def check_aada10e7d458_39 : Branch := ⟨.d, "委托管理的", "受委托人", "按照规定和约定承担安全生产管理责任", ""⟩
theorem rule_aada10e7d458_39 (e) :
    evaluate check_aada10e7d458_39 e = .opposed ↔ Violated check_aada10e7d458_39 e :=
  conflict_iff _ _
example : tests check_aada10e7d458_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）。
两项禁止
-/
def check_eb60720ae008_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）"⟩
theorem rule_eb60720ae008_3 (e) :
    evaluate check_eb60720ae008_3 e = .opposed ↔ Violated check_eb60720ae008_3 e :=
  conflict_iff _ _
example : tests check_eb60720ae008_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第十六条（节选）　学习时间在3个月以下的，应当报县级以上宗教事务部门备案。
分句条件义务
-/
def check_eb60720ae008_16 : Branch := ⟨.d, "学习时间在3个月以下的", "", "报县级以上宗教事务部门备案", ""⟩
theorem rule_eb60720ae008_16 (e) :
    evaluate check_eb60720ae008_16 e = .opposed ↔ Violated check_eb60720ae008_16 e :=
  conflict_iff _ _
example : tests check_eb60720ae008_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第十七条（节选）　相关部门编制规划时，应当听取宗教事务部门的意见。
分句条件义务
-/
def check_eb60720ae008_17 : Branch := ⟨.d, "相关部门编制规划时", "", "听取宗教事务部门的意见", ""⟩
theorem rule_eb60720ae008_17 (e) :
    evaluate check_eb60720ae008_17 e = .opposed ↔ Violated check_eb60720ae008_17 e :=
  conflict_iff _ _
example : tests check_eb60720ae008_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五十二条（节选）　宗教团体、宗教院校、宗教活动场所依法接受境外捐赠金额超过10万元的，应当报县级以上宗教事务部门审批；
分句条件义务
-/
def check_eb60720ae008_52 : Branch := ⟨.d, "宗教团体、宗教院校、宗教活动场所依法接受境外捐赠金额超过10万元的", "", "报县级以上宗教事务部门审批", ""⟩
theorem rule_eb60720ae008_52 (e) :
    evaluate check_eb60720ae008_52 e = .opposed ↔ Violated check_eb60720ae008_52 e :=
  conflict_iff _ _
example : tests check_eb60720ae008_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第五十五条（节选）　制定与中小企业生产经营活动密切相关的政府规章、规范性文件和政策措施前，应当通过采取座谈会、听证会等方式听取中小企业、行业协会、商会的意见。
分句条件义务
-/
def check_d76a19df33c5_55 : Branch := ⟨.d, "制定与中小企业生产经营活动密切相关的政府规章、规范性文件和政策措施前", "", "通过采取座谈会、听证会等方式听取中小企业、行业协会、商会的意见", ""⟩
theorem rule_d76a19df33c5_55 (e) :
    evaluate check_d76a19df33c5_55 e = .opposed ↔ Violated check_d76a19df33c5_55 e :=
  conflict_iff _ _
example : tests check_d76a19df33c5_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第九条（节选）　各单位应当依法建账，不得私设小金库、账外设账。
义务与禁止
-/
def check_b2205d435db5_9 : Branch := ⟨.db, "", "各单位", "依法建账", "私设小金库、账外设账"⟩
theorem rule_b2205d435db5_9 (e) :
    evaluate check_b2205d435db5_9 e = .opposed ↔ Violated check_b2205d435db5_9 e :=
  conflict_iff _ _
example : tests check_b2205d435db5_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十一条（节选）　任何单位和个人不得伪造、变造会计凭证、会计账簿及其他会计资料，不得提供虚假的财务会计报告。
两项禁止
-/
def check_b2205d435db5_11 : Branch := ⟨.bb, "", "任何单位和个人", "伪造、变造会计凭证、会计账簿及其他会计资料", "提供虚假的财务会计报告"⟩
theorem rule_b2205d435db5_11 (e) :
    evaluate check_b2205d435db5_11 e = .opposed ↔ Violated check_b2205d435db5_11 e :=
  conflict_iff _ _
example : tests check_b2205d435db5_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第五条（节选）　采取公开招标的方式实施转化的，有关部门应当按照公平竞争的原则，择优确定项目实施单位。
分句条件义务
-/
def check_3c92c55ac398_5 : Branch := ⟨.d, "采取公开招标的方式实施转化的", "有关部门", "按照公平竞争的原则，择优确定项目实施单位", ""⟩
theorem rule_3c92c55ac398_5 (e) :
    evaluate check_3c92c55ac398_5 e = .opposed ↔ Violated check_3c92c55ac398_5 e :=
  conflict_iff _ _
example : tests check_3c92c55ac398_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十七条（节选）　任何单位和个人不得侵犯农民专业合作社的合法财产，不得违法向农民专业合作社及其成员集资、收费、罚款和摊派。
两项禁止
-/
def check_a62a4bae143c_17 : Branch := ⟨.bb, "", "任何单位和个人", "侵犯农民专业合作社的合法财产", "违法向农民专业合作社及其成员集资、收费、罚款和摊派"⟩
theorem rule_a62a4bae143c_17 (e) :
    evaluate check_a62a4bae143c_17 e = .opposed ↔ Violated check_a62a4bae143c_17 e :=
  conflict_iff _ _
example : tests check_a62a4bae143c_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十二条（节选）　各级人民政府及其有关部门应当为台湾同胞投资企业的产品进入市场提供帮助，不得限制台湾同胞投资企业产品进入本地市场。
义务与禁止
-/
def check_fad502b8d07c_12 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "为台湾同胞投资企业的产品进入市场提供帮助", "限制台湾同胞投资企业产品进入本地市场"⟩
theorem rule_fad502b8d07c_12 (e) :
    evaluate check_fad502b8d07c_12 e = .opposed ↔ Violated check_fad502b8d07c_12 e :=
  conflict_iff _ _
example : tests check_fad502b8d07c_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二十七条（节选）　涉及对台湾同胞依法作出限制人身自由的强制措施决定的，作出决定的机关应当在法定期限内通知该台湾同胞在内地的家属，并及时告知该台湾同胞工作单位所在地的县级以上台湾事务办事机构。
条件下的两项义务
-/
def check_fad502b8d07c_27 : Branch := ⟨.dd, "涉及对台湾同胞依法作出限制人身自由的强制措施决定的", "作出决定的机关", "在法定期限内通知该台湾同胞在内地的家属", "及时告知该台湾同胞工作单位所在地的县级以上台湾事务办事机构"⟩
theorem rule_fad502b8d07c_27 (e) :
    evaluate check_fad502b8d07c_27 e = .opposed ↔ Violated check_fad502b8d07c_27 e :=
  conflict_iff _ _
example : tests check_fad502b8d07c_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第十六条（节选）　年终时，人民政府应当就预算超收收入的使用情况向本级常务委员会提出报告。
分句条件义务
-/
def check_7398f4c8ec8c_16 : Branch := ⟨.d, "年终时", "人民政府", "就预算超收收入的使用情况向本级常务委员会提出报告", ""⟩
theorem rule_7398f4c8ec8c_16 (e) :
    evaluate check_7398f4c8ec8c_16 e = .opposed ↔ Violated check_7398f4c8ec8c_16 e :=
  conflict_iff _ _
example : tests check_7398f4c8ec8c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三十七条（节选）　常务委员会分组审议时，有关机关应当派员到各组听取意见。
分句条件义务
-/
def check_7398f4c8ec8c_37 : Branch := ⟨.d, "常务委员会分组审议时", "有关机关", "派员到各组听取意见", ""⟩
theorem rule_7398f4c8ec8c_37 (e) :
    evaluate check_7398f4c8ec8c_37 e = .opposed ↔ Violated check_7398f4c8ec8c_37 e :=
  conflict_iff _ _
example : tests check_7398f4c8ec8c_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第十二条（节选）　以出让方式取得土地使用权进行房地产开发的，必须按照土地使用权出让合同约定的土地用途、动工开发期限开发土地，并按照出让合同约定的期限完成开发项目建设。
条件下的两项义务
-/
def check_fda55aeaff0f_12 : Branch := ⟨.dd, "以出让方式取得土地使用权进行房地产开发的", "", "按照土地使用权出让合同约定的土地用途、动工开发期限开发土地", "按照出让合同约定的期限完成开发项目建设"⟩
theorem rule_fda55aeaff0f_12 (e) :
    evaluate check_fda55aeaff0f_12 e = .opposed ↔ Violated check_fda55aeaff0f_12 e :=
  conflict_iff _ _
example : tests check_fda55aeaff0f_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第十六条（节选）　医疗机构施行生育手术、特殊检查或者特殊治疗时，应当征得妇女本人同意；
分句条件义务
-/
def check_404c86af48be_16 : Branch := ⟨.d, "医疗机构施行生育手术、特殊检查或者特殊治疗时", "", "征得妇女本人同意", ""⟩
theorem rule_404c86af48be_16 (e) :
    evaluate check_404c86af48be_16 e = .opposed ↔ Violated check_404c86af48be_16 e :=
  conflict_iff _ _
example : tests check_404c86af48be_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第十九条（节选）　对存在心理健康问题的，应当及时提供帮助。
分句条件义务
-/
def check_404c86af48be_19 : Branch := ⟨.d, "对存在心理健康问题的", "", "及时提供帮助", ""⟩
theorem rule_404c86af48be_19 (e) :
    evaluate check_404c86af48be_19 e = .opposed ↔ Violated check_404c86af48be_19 e :=
  conflict_iff _ _
example : tests check_404c86af48be_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第二十三条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
分句条件义务
-/
def check_404c86af48be_23 : Branch := ⟨.d, "通过查询或者其他方式发现其工作人员具有上述行为的", "", "及时解聘", ""⟩
theorem rule_404c86af48be_23 (e) :
    evaluate check_404c86af48be_23 e = .opposed ↔ Violated check_404c86af48be_23 e :=
  conflict_iff _ _
example : tests check_404c86af48be_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十三条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_404c86af48be_53 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_404c86af48be_53 (e) :
    evaluate check_404c86af48be_53 e = .opposed ↔ Violated check_404c86af48be_53 e :=
  conflict_iff _ _
example : tests check_404c86af48be_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十七条（节选）　有关部门或者单位接到投诉、举报后，应当及时予以处置。
分句条件义务
-/
def check_404c86af48be_57 : Branch := ⟨.d, "有关部门或者单位接到投诉、举报后", "", "及时予以处置", ""⟩
theorem rule_404c86af48be_57 (e) :
    evaluate check_404c86af48be_57 e = .opposed ↔ Violated check_404c86af48be_57 e :=
  conflict_iff _ _
example : tests check_404c86af48be_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十六条（节选）　归侨、侨眷因继承或者接受境外亲友的遗产或者赠与以及处理其在境外的财产需要办理有关手续的，有关部门应当按照国家有关规定及时办理，并提供必要的帮助。
条件下的两项义务
-/
def check_51376753f2ce_26 : Branch := ⟨.dd, "归侨、侨眷因继承或者接受境外亲友的遗产或者赠与以及处理其在境外的财产需要办理有关手续的", "有关部门", "按照国家有关规定及时办理", "提供必要的帮助"⟩
theorem rule_51376753f2ce_26 (e) :
    evaluate check_51376753f2ce_26 e = .opposed ↔ Violated check_51376753f2ce_26 e :=
  conflict_iff _ _
example : tests check_51376753f2ce_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三十一条（节选）　在获得前往国家（地区）的入境签证前，所在单位不得因其申请出境而要求其停职、停薪、离职、免职或者退学，不得自行规定收取保证金、抵押金。
条件下的两项禁止
-/
def check_51376753f2ce_31 : Branch := ⟨.bb, "在获得前往国家（地区）的入境签证前", "所在单位", "因其申请出境而要求其停职、停薪、离职、免职或者退学", "自行规定收取保证金、抵押金"⟩
theorem rule_51376753f2ce_31 (e) :
    evaluate check_51376753f2ce_31 e = .opposed ↔ Violated check_51376753f2ce_31 e :=
  conflict_iff _ _
example : tests check_51376753f2ce_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第七条（节选）　任何单位不得向学校和教师乱摊派，也不得通过学校和教师向学生乱摊派。
两项禁止
-/
def check_db3efb96d407_7 : Branch := ⟨.bb, "", "任何单位", "向学校和教师乱摊派", "通过学校和教师向学生乱摊派"⟩
theorem rule_db3efb96d407_7 (e) :
    evaluate check_db3efb96d407_7 e = .opposed ↔ Violated check_db3efb96d407_7 e :=
  conflict_iff _ _
example : tests check_db3efb96d407_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十四条（节选）　任何部门、单位或者个人不得以任何理由拖欠、挪用教师工资及有关政策规定的补贴，不得以其他实物抵补教师工资。
两项禁止
-/
def check_db3efb96d407_24 : Branch := ⟨.bb, "", "任何部门、单位或者个人", "以任何理由拖欠、挪用教师工资及有关政策规定的补贴", "以其他实物抵补教师工资"⟩
theorem rule_db3efb96d407_24 (e) :
    evaluate check_db3efb96d407_24 e = .opposed ↔ Violated check_db3efb96d407_24 e :=
  conflict_iff _ _
example : tests check_db3efb96d407_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十二条（节选）　变更修缮、抢险加固方案的，必须经原审批机关批准。
分句条件义务
-/
def check_803b2cd5f430_12 : Branch := ⟨.d, "变更修缮、抢险加固方案的", "", "经原审批机关批准", ""⟩
theorem rule_803b2cd5f430_12 (e) :
    evaluate check_803b2cd5f430_12 e = .opposed ↔ Violated check_803b2cd5f430_12 e :=
  conflict_iff _ _
example : tests check_803b2cd5f430_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十一条（节选）　复制、拓印、修复馆藏一级文物的，应当报国务院文物行政部门批准；
分句条件义务
-/
def check_803b2cd5f430_21 : Branch := ⟨.d, "复制、拓印、修复馆藏一级文物的", "", "报国务院文物行政部门批准", ""⟩
theorem rule_803b2cd5f430_21 (e) :
    evaluate check_803b2cd5f430_21 e = .opposed ↔ Violated check_803b2cd5f430_21 e :=
  conflict_iff _ _
example : tests check_803b2cd5f430_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十六条（节选）　在属于文物保护单位的宗教活动场所内焚香、化纸、燃烛、燃灯的，应当在指定地点进行，并设专人管理。
条件下的两项义务
-/
def check_803b2cd5f430_26 : Branch := ⟨.dd, "在属于文物保护单位的宗教活动场所内焚香、化纸、燃烛、燃灯的", "", "在指定地点进行", "设专人管理"⟩
theorem rule_803b2cd5f430_26 (e) :
    evaluate check_803b2cd5f430_26 e = .opposed ↔ Violated check_803b2cd5f430_26 e :=
  conflict_iff _ _
example : tests check_803b2cd5f430_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十条（节选）　父母或者其他监护人应当保证未成年人接受并完成义务教育，不得使正在接受义务教育的未成年人中途辍学。
义务与禁止
-/
def check_e363feb4d1f9_10 : Branch := ⟨.db, "", "父母或者其他监护人", "保证未成年人接受并完成义务教育", "使正在接受义务教育的未成年人中途辍学"⟩
theorem rule_e363feb4d1f9_10 (e) :
    evaluate check_e363feb4d1f9_10 e = .opposed ↔ Violated check_e363feb4d1f9_10 e :=
  conflict_iff _ _
example : tests check_e363feb4d1f9_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十二条（节选）　父母因外出务工或者其他原因不能履行对未成年子女监护职责的，应当委托有监护能力的其他成年人代为监护，并提供生活保障。
条件下的两项义务
-/
def check_e363feb4d1f9_12 : Branch := ⟨.dd, "父母因外出务工或者其他原因不能履行对未成年子女监护职责的", "", "委托有监护能力的其他成年人代为监护", "提供生活保障"⟩
theorem rule_e363feb4d1f9_12 (e) :
    evaluate check_e363feb4d1f9_12 e = .opposed ↔ Violated check_e363feb4d1f9_12 e :=
  conflict_iff _ _
example : tests check_e363feb4d1f9_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第二十四条（节选）　确需组织未成年人参加公益性庆典和外事活动的，应当经县级以上人民政府教育行政部门批准。
分句条件义务
-/
def check_e363feb4d1f9_24 : Branch := ⟨.d, "确需组织未成年人参加公益性庆典和外事活动的", "", "经县级以上人民政府教育行政部门批准", ""⟩
theorem rule_e363feb4d1f9_24 (e) :
    evaluate check_e363feb4d1f9_24 e = .opposed ↔ Violated check_e363feb4d1f9_24 e :=
  conflict_iff _ _
example : tests check_e363feb4d1f9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三十一条（节选）　对难以判明是否成年的，应当要求其出示身份证件。
分句条件义务
-/
def check_e363feb4d1f9_31 : Branch := ⟨.d, "对难以判明是否成年的", "", "要求其出示身份证件", ""⟩
theorem rule_e363feb4d1f9_31 (e) :
    evaluate check_e363feb4d1f9_31 e = .opposed ↔ Violated check_e363feb4d1f9_31 e :=
  conflict_iff _ _
example : tests check_e363feb4d1f9_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三十三条（节选）　对难以判明是否成年的，应当要求其出示身份证件。
分句条件义务
-/
def check_e363feb4d1f9_33 : Branch := ⟨.d, "对难以判明是否成年的", "", "要求其出示身份证件", ""⟩
theorem rule_e363feb4d1f9_33 (e) :
    evaluate check_e363feb4d1f9_33 e = .opposed ↔ Violated check_e363feb4d1f9_33 e :=
  conflict_iff _ _
example : tests check_e363feb4d1f9_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三十八条（节选）　接到保护请求的有关单位和组织应当及时采取救助措施，不得拒绝、推诿。
义务与禁止
-/
def check_e363feb4d1f9_38 : Branch := ⟨.db, "", "接到保护请求的有关单位和组织", "及时采取救助措施", "拒绝、推诿"⟩
theorem rule_e363feb4d1f9_38 (e) :
    evaluate check_e363feb4d1f9_38 e = .opposed ↔ Violated check_e363feb4d1f9_38 e :=
  conflict_iff _ _
example : tests check_e363feb4d1f9_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第十条（节选）　安排农村改水补助经费和城镇自来水工程建设资金时，应当对民族自治地方予以照顾，逐步实现城镇普及自来水；
分句条件义务
-/
def check_b8a9cbb76102_10 : Branch := ⟨.d, "安排农村改水补助经费和城镇自来水工程建设资金时", "", "对民族自治地方予以照顾，逐步实现城镇普及自来水", ""⟩
theorem rule_b8a9cbb76102_10 (e) :
    evaluate check_b8a9cbb76102_10 e = .opposed ↔ Violated check_b8a9cbb76102_10 e :=
  conflict_iff _ _
example : tests check_b8a9cbb76102_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十五条（节选）　生产建设项目竣工验收时，应当对水土保持设施进行专项验收，列明水土保持设施清单。
分句条件义务
-/
def check_278d154d3bcf_15 : Branch := ⟨.d, "生产建设项目竣工验收时", "", "对水土保持设施进行专项验收，列明水土保持设施清单", ""⟩
theorem rule_278d154d3bcf_15 (e) :
    evaluate check_278d154d3bcf_15 e = .opposed ↔ Violated check_278d154d3bcf_15 e :=
  conflict_iff _ _
example : tests check_278d154d3bcf_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十一条（节选）　利用江河、湖泊、水库及人工水道从事种植、养殖、旅游、体育等活动的，应当符合水功能区划的要求，并不得污染水体和影响行洪安全及水工程运行安全。
条件下的义务与禁止
-/
def check_516d8b90dda1_21 : Branch := ⟨.db, "利用江河、湖泊、水库及人工水道从事种植、养殖、旅游、体育等活动的", "", "符合水功能区划的要求", "污染水体和影响行洪安全及水工程运行安全"⟩
theorem rule_516d8b90dda1_21 (e) :
    evaluate check_516d8b90dda1_21 e = .opposed ↔ Violated check_516d8b90dda1_21 e :=
  conflict_iff _ _
example : tests check_516d8b90dda1_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十六条（节选）　水政监督检查人员在依法履行监督检查职责时，应当按照法定程序，出示行政执法证件；
分句条件义务
-/
def check_516d8b90dda1_36 : Branch := ⟨.d, "水政监督检查人员在依法履行监督检查职责时", "", "按照法定程序，出示行政执法证件", ""⟩
theorem rule_516d8b90dda1_36 (e) :
    evaluate check_516d8b90dda1_36 e = .opposed ↔ Violated check_516d8b90dda1_36 e :=
  conflict_iff _ _
example : tests check_516d8b90dda1_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第十七条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_2ebef7767791_17 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_2ebef7767791_17 (e) :
    evaluate check_2ebef7767791_17 e = .opposed ↔ Violated check_2ebef7767791_17 e :=
  conflict_iff _ _
example : tests check_2ebef7767791_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第六条（节选）　矿山建设工程安全设施竣工后，应当由建设单位负责组织验收；
分句条件义务
-/
def check_1b9e4bea41df_6 : Branch := ⟨.d, "矿山建设工程安全设施竣工后", "", "由建设单位负责组织验收", ""⟩
theorem rule_1b9e4bea41df_6 (e) :
    evaluate check_1b9e4bea41df_6 e = .opposed ↔ Violated check_1b9e4bea41df_6 e :=
  conflict_iff _ _
example : tests check_1b9e4bea41df_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第二十五条（节选）　经济困难的老年人申请法律援助的，法律援助机构应当优先、无偿提供法律援助；
分句条件义务
-/
def check_ae7d3f2562ee_25 : Branch := ⟨.d, "经济困难的老年人申请法律援助的", "法律援助机构", "优先、无偿提供法律援助", ""⟩
theorem rule_ae7d3f2562ee_25 (e) :
    evaluate check_ae7d3f2562ee_25 e = .opposed ↔ Violated check_ae7d3f2562ee_25 e :=
  conflict_iff _ _
example : tests check_ae7d3f2562ee_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第二十九条（节选）　老城区和已建居住区无养老服务设施或者现有设施未达到规划和建设标准的，应当通过购置、置换、租赁等方式配备。
分句条件义务
-/
def check_ae7d3f2562ee_29 : Branch := ⟨.d, "老城区和已建居住区无养老服务设施或者现有设施未达到规划和建设标准的", "", "通过购置、置换、租赁等方式配备", ""⟩
theorem rule_ae7d3f2562ee_29 (e) :
    evaluate check_ae7d3f2562ee_29 e = .opposed ↔ Violated check_ae7d3f2562ee_29 e :=
  conflict_iff _ _
example : tests check_ae7d3f2562ee_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第三十二条（节选）　职业学校和职业培训机构的办学条件和办学质量达不到国家规定的办学标准的，教育、劳动和社会保障行政部门应当责令其限期整改；
分句条件义务
-/
def check_f1126cabf11c_32 : Branch := ⟨.d, "职业学校和职业培训机构的办学条件和办学质量达不到国家规定的办学标准的", "教育、劳动和社会保障行政部门", "责令其限期整改", ""⟩
theorem rule_f1126cabf11c_32 (e) :
    evaluate check_f1126cabf11c_32 e = .opposed ↔ Violated check_f1126cabf11c_32 e :=
  conflict_iff _ _
example : tests check_f1126cabf11c_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第二十条（节选）　接到报告后，有关部门或者单位应当先行采取警示和防护措施，并及时治理、消除交通安全隐患。
条件下的两项义务
-/
def check_c95c89e21102_20 : Branch := ⟨.dd, "接到报告后", "有关部门或者单位", "先行采取警示和防护措施", "及时治理、消除交通安全隐患"⟩
theorem rule_c95c89e21102_20 (e) :
    evaluate check_c95c89e21102_20 e = .opposed ↔ Violated check_c95c89e21102_20 e :=
  conflict_iff _ _
example : tests check_c95c89e21102_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十五条（节选）　当事人要求查看记录资料的，公安机关交通管理部门应当免费提供，不得拒绝。
条件下的义务与禁止
-/
def check_c95c89e21102_55 : Branch := ⟨.db, "当事人要求查看记录资料的", "公安机关交通管理部门", "免费提供", "拒绝"⟩
theorem rule_c95c89e21102_55 (e) :
    evaluate check_c95c89e21102_55 e = .opposed ↔ Violated check_c95c89e21102_55 e :=
  conflict_iff _ _
example : tests check_c95c89e21102_55 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十八条（节选）　猎捕非国家重点保护野生动物的，必须取得县级以上野生动物行政主管部门核发的狩猎证，并且服从猎捕量限额管理。
条件下的两项义务
-/
def check_5354f9d80627_18 : Branch := ⟨.dd, "猎捕非国家重点保护野生动物的", "", "取得县级以上野生动物行政主管部门核发的狩猎证", "服从猎捕量限额管理"⟩
theorem rule_5354f9d80627_18 (e) :
    evaluate check_5354f9d80627_18 e = .opposed ↔ Violated check_5354f9d80627_18 e :=
  conflict_iff _ _
example : tests check_5354f9d80627_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第八条（节选）　确因突发事件临时要求举行集会、游行、示威的，其负责人必须立即报告主管机关，并按规定办理申请登记；
条件下的两项义务
-/
def check_f5ce9bba9c43_8 : Branch := ⟨.dd, "确因突发事件临时要求举行集会、游行、示威的", "其负责人", "立即报告主管机关", "按规定办理申请登记"⟩
theorem rule_f5ce9bba9c43_8 (e) :
    evaluate check_f5ce9bba9c43_8 e = .opposed ↔ Violated check_f5ce9bba9c43_8 e :=
  conflict_iff _ _
example : tests check_f5ce9bba9c43_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十八条（节选）　情节严重的，村（居）民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_ab603a8d45d2_48 : Branch := ⟨.d, "情节严重的", "村（居）民委员会", "及时向公安机关报告", ""⟩
theorem rule_ab603a8d45d2_48 (e) :
    evaluate check_ab603a8d45d2_48 e = .opposed ↔ Violated check_ab603a8d45d2_48 e :=
  conflict_iff _ _
example : tests check_ab603a8d45d2_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第十四条（节选）　在制定小城镇规划时，应当将本地区农村劳动力转移就业作为重要内容，同步规划、统筹安排。
分句条件义务
-/
def check_436973e351c5_14 : Branch := ⟨.d, "在制定小城镇规划时", "", "将本地区农村劳动力转移就业作为重要内容，同步规划、统筹安排", ""⟩
theorem rule_436973e351c5_14 (e) :
    evaluate check_436973e351c5_14 e = .opposed ↔ Violated check_436973e351c5_14 e :=
  conflict_iff _ _
example : tests check_436973e351c5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第十八条（节选）　发现重大劳动关系风险隐患的，应当通过同级工会及时向上一级工会报告。
分句条件义务
-/
def check_72726385ed4a_18 : Branch := ⟨.d, "发现重大劳动关系风险隐患的", "", "通过同级工会及时向上一级工会报告", ""⟩
theorem rule_72726385ed4a_18 (e) :
    evaluate check_72726385ed4a_18 e = .opposed ↔ Violated check_72726385ed4a_18 e :=
  conflict_iff _ _
example : tests check_72726385ed4a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第二十四条（节选）　符合立案条件的，应当依法处理，并在办理完成后及时向发出建议书的工会书面反馈调查处理结果。
条件下的两项义务
-/
def check_72726385ed4a_24 : Branch := ⟨.dd, "符合立案条件的", "", "依法处理", "在办理完成后及时向发出建议书的工会书面反馈调查处理结果"⟩
theorem rule_72726385ed4a_24 (e) :
    evaluate check_72726385ed4a_24 e = .opposed ↔ Violated check_72726385ed4a_24 e :=
  conflict_iff _ _
example : tests check_72726385ed4a_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第二十七条（节选）　需要使用工会实施劳动法律监督获取的有关资料的，应当依法提供。
分句条件义务
-/
def check_72726385ed4a_27 : Branch := ⟨.d, "需要使用工会实施劳动法律监督获取的有关资料的", "", "依法提供", ""⟩
theorem rule_72726385ed4a_27 (e) :
    evaluate check_72726385ed4a_27 e = .opposed ↔ Violated check_72726385ed4a_27 e :=
  conflict_iff _ _
example : tests check_72726385ed4a_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十九条（节选）　任何单位和个人不得冲击广播电视播出机构，不得侵占、哄抢、损坏广播电视设施；
两项禁止
-/
def check_361ff688f952_19 : Branch := ⟨.bb, "", "任何单位和个人", "冲击广播电视播出机构", "侵占、哄抢、损坏广播电视设施"⟩
theorem rule_361ff688f952_19 (e) :
    evaluate check_361ff688f952_19 e = .opposed ↔ Violated check_361ff688f952_19 e :=
  conflict_iff _ _
example : tests check_361ff688f952_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
