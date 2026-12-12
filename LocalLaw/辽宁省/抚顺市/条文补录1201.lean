import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第十二条（节选）　经营者对所从事的体育经营项目必须按照价格管理规定实行明码标价，
依指定依据办理
-/
def check_cb23beb2c0ac_12 : Rule := ⟨.basis, "经营者对所从事的体育经营项目", "按照价格管理规定", "实行明码标价"⟩
theorem rule_cb23beb2c0ac_12 (e : Evidence) :
    review check_cb23beb2c0ac_12 e = .complete ↔ fulfilled check_cb23beb2c0ac_12 e :=
  complete_iff check_cb23beb2c0ac_12 e
example : tests check_cb23beb2c0ac_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第二十条（节选）　接到举报必须及时调查处理，
及时办理
-/
def check_cb23beb2c0ac_20 : Rule := ⟨.time, "接到举报", "及时", "调查处理"⟩
theorem rule_cb23beb2c0ac_20 (e : Evidence) :
    review check_cb23beb2c0ac_20 e = .complete ↔ fulfilled check_cb23beb2c0ac_20 e :=
  complete_iff check_cb23beb2c0ac_20 e
example : tests check_cb23beb2c0ac_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第二十八条（节选）　市旅游行政管理部门应当定期向社会公布旅行社受行政处罚及有效投诉等相关信用信息。
周期办理
-/
def check_81282ad65c31_28 : Rule := ⟨.period, "市旅游行政管理部门", "定期", "向社会公布旅行社受行政处罚及有效投诉等相关信用信息"⟩
theorem rule_81282ad65c31_28 (e : Evidence) :
    review check_81282ad65c31_28 e = .complete ↔ fulfilled check_81282ad65c31_28 e :=
  complete_iff check_81282ad65c31_28 e
example : tests check_81282ad65c31_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第七条（节选）　市、县（区）人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告噪声污染状况和噪声污染防治目标完成情况，
逐年办理
-/
def check_eddb072bf372_7 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告噪声污染状况和噪声污染防治目标完成情况"⟩
theorem rule_eddb072bf372_7 (e : Evidence) :
    review check_eddb072bf372_7 e = .complete ↔ fulfilled check_eddb072bf372_7 e :=
  complete_iff check_eddb072bf372_7 e
example : tests check_eddb072bf372_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第十四条（节选）　生态环境主管部门和其他负有噪声污染防治监督管理职责的部门，对排放噪声的单位或者场所进行现场检查时，被检查者应当如实反映情况，
如实提供
-/
def check_eddb072bf372_14 : Rule := ⟨.truthful, "生态环境主管部门和其他负有噪声污染防治监督管理职责的部门，对排放噪声的单位或者场所进行现场检查时，被检查者", "如实", "反映情况"⟩
theorem rule_eddb072bf372_14 (e : Evidence) :
    review check_eddb072bf372_14 e = .complete ↔ fulfilled check_eddb072bf372_14 e :=
  complete_iff check_eddb072bf372_14 e
example : tests check_eddb072bf372_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第三十条（节选）　遇有突发事件发生，应当立即启动应急预案，
立即办理
-/
def check_80292d0d0b18_30 : Rule := ⟨.time, "遇有突发事件发生，", "立即", "启动应急预案"⟩
theorem rule_80292d0d0b18_30 (e : Evidence) :
    review check_80292d0d0b18_30 e = .complete ↔ fulfilled check_80292d0d0b18_30 e :=
  complete_iff check_80292d0d0b18_30 e
example : tests check_80292d0d0b18_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第三十九条（节选）　住宅用户室内供热设施发生漏水等故障，对公共安全和其他住户的利益造成严重影响时，供热单位应当立即采取应急措施，
立即办理
-/
def check_8169b94bbb00_39 : Rule := ⟨.time, "住宅用户室内供热设施发生漏水等故障，对公共安全和其他住户的利益造成严重影响时，供热单位", "立即", "采取应急措施"⟩
theorem rule_8169b94bbb00_39 (e : Evidence) :
    review check_8169b94bbb00_39 e = .complete ↔ fulfilled check_8169b94bbb00_39 e :=
  complete_iff check_8169b94bbb00_39 e
example : tests check_8169b94bbb00_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第十条（节选）　城市公共汽车客运场站等服务设施的日常管理单位应当按照有关标准和规定对场站等服务设施进行日常管理，
依指定依据办理
-/
def check_3b5b6e0a5ba0_10 : Rule := ⟨.basis, "城市公共汽车客运场站等服务设施的日常管理单位", "按照有关标准和规定", "对场站等服务设施进行日常管理"⟩
theorem rule_3b5b6e0a5ba0_10 (e : Evidence) :
    review check_3b5b6e0a5ba0_10 e = .complete ↔ fulfilled check_3b5b6e0a5ba0_10 e :=
  complete_iff check_3b5b6e0a5ba0_10 e
example : tests check_3b5b6e0a5ba0_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第十一条（节选）　损坏严重或者年久失修的公共厕所，产权单位或者管理单位应当及时改造或者重建，
及时办理
-/
def check_06e405dce61d_11 : Rule := ⟨.time, "损坏严重或者年久失修的公共厕所，产权单位或者管理单位", "及时", "改造或者重建"⟩
theorem rule_06e405dce61d_11 (e : Evidence) :
    review check_06e405dce61d_11 e = .complete ↔ fulfilled check_06e405dce61d_11 e :=
  complete_iff check_06e405dce61d_11 e
example : tests check_06e405dce61d_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第二十五条（节选）　垃圾排放后应当及时推平覆盖、定期消杀，
及时办理
-/
def check_06e405dce61d_25 : Rule := ⟨.time, "垃圾排放后", "及时", "推平覆盖、定期消杀"⟩
theorem rule_06e405dce61d_25 (e : Evidence) :
    review check_06e405dce61d_25 e = .complete ↔ fulfilled check_06e405dce61d_25 e :=
  complete_iff check_06e405dce61d_25 e
example : tests check_06e405dce61d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第十九条（节选）　退出营运的客运出租汽车，经营者应当及时拆除计价器、顶灯等专用装置，
及时办理
-/
def check_b84f5c8a54a7_19 : Rule := ⟨.time, "退出营运的客运出租汽车，经营者", "及时", "拆除计价器、顶灯等专用装置"⟩
theorem rule_b84f5c8a54a7_19 (e : Evidence) :
    review check_b84f5c8a54a7_19 e = .complete ↔ fulfilled check_b84f5c8a54a7_19 e :=
  complete_iff check_b84f5c8a54a7_19 e
example : tests check_b84f5c8a54a7_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十条（节选）　政务部门应当及时维护和更新所提供的政务数据，
及时办理
-/
def check_8ba5de0378f8_10 : Rule := ⟨.time, "政务部门", "及时", "维护和更新所提供的政务数据"⟩
theorem rule_8ba5de0378f8_10 (e : Evidence) :
    review check_8ba5de0378f8_10 e = .complete ↔ fulfilled check_8ba5de0378f8_10 e :=
  complete_iff check_8ba5de0378f8_10 e
example : tests check_8ba5de0378f8_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第二十六条（节选）　市网信、大数据管理、公安等部门应当会同其他具有数据安全管理职能的部门建立政务数据资源共享、开放安全管理体系，
会同办理
-/
def check_8ba5de0378f8_26 : Rule := ⟨.joint, "市网信、大数据管理、公安等部门", "会同其他具有数据安全管理职能的部门", "建立政务数据资源共享、开放安全管理体系"⟩
theorem rule_8ba5de0378f8_26 (e : Evidence) :
    review check_8ba5de0378f8_26 e = .complete ↔ fulfilled check_8ba5de0378f8_26 e :=
  complete_iff check_8ba5de0378f8_26 e
example : tests check_8ba5de0378f8_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第二十九条（节选）　符合相关条件的车站、医疗机构、大型商场等公共场所，以及女职工集中的国家机关、企事业单位，应当按照有关规定配备独立的母婴室。
依指定依据办理
-/
def check_87b01219eacf_29 : Rule := ⟨.basis, "符合相关条件的车站、医疗机构、大型商场等公共场所，以及女职工集中的国家机关、企事业单位，", "按照有关规定", "配备独立的母婴室"⟩
theorem rule_87b01219eacf_29 (e : Evidence) :
    review check_87b01219eacf_29 e = .complete ↔ fulfilled check_87b01219eacf_29 e :=
  complete_iff check_87b01219eacf_29 e
example : tests check_87b01219eacf_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第九条（节选）　市、县（区）林业主管部门应当及时对林业有害生物的受害面积、损失程度进行实测查核。
及时办理
-/
def check_6de4a3562e15_9 : Rule := ⟨.time, "市、县（区）林业主管部门", "及时", "对林业有害生物的受害面积、损失程度进行实测查核"⟩
theorem rule_6de4a3562e15_9 (e : Evidence) :
    review check_6de4a3562e15_9 e = .complete ↔ fulfilled check_6de4a3562e15_9 e :=
  complete_iff check_6de4a3562e15_9 e
example : tests check_6de4a3562e15_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第二十一条（节选）　业主大会和业主委员会工作经费的使用情况应当定期在物业管理区域内公告，
周期办理
-/
def check_59f22f234ef8_21 : Rule := ⟨.period, "业主大会和业主委员会工作经费的使用情况", "定期", "在物业管理区域内公告"⟩
theorem rule_59f22f234ef8_21 (e : Evidence) :
    review check_59f22f234ef8_21 e = .complete ↔ fulfilled check_59f22f234ef8_21 e :=
  complete_iff check_59f22f234ef8_21 e
example : tests check_59f22f234ef8_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四十八条（节选）　物业服务收费实行政府指导价的，市、县（区）价格主管部门应当会同同级物业管理主管部门根据物业服务标准和物价指数变动情况制定收费标准，
会同办理
-/
def check_59f22f234ef8_48 : Rule := ⟨.joint, "物业服务收费实行政府指导价的，市、县（区）价格主管部门", "会同同级物业管理主管部门", "根据物业服务标准和物价指数变动情况制定收费标准"⟩
theorem rule_59f22f234ef8_48 (e : Evidence) :
    review check_59f22f234ef8_48 e = .complete ↔ fulfilled check_59f22f234ef8_48 e :=
  complete_iff check_59f22f234ef8_48 e
example : tests check_59f22f234ef8_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第三条（节选）　工业固体废物、建筑垃圾、绿化作业垃圾、动物尸体、粪便、医疗废物等垃圾，应当按照相关的法律、法规和其他有关规定进行管理，
依指定依据办理
-/
def check_5bd3e7a2b4f3_3 : Rule := ⟨.basis, "工业固体废物、建筑垃圾、绿化作业垃圾、动物尸体、粪便、医疗废物等垃圾，", "按照相关的法律、法规和其他有关规定", "进行管理"⟩
theorem rule_5bd3e7a2b4f3_3 (e : Evidence) :
    review check_5bd3e7a2b4f3_3 e = .complete ↔ fulfilled check_5bd3e7a2b4f3_3 e :=
  complete_iff check_5bd3e7a2b4f3_3 e
example : tests check_5bd3e7a2b4f3_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第十六条（节选）　庭院、驻村单位及个人养殖畜禽的，对畜禽养殖过程中产生的废弃物应当及时清扫并实施堆肥等方式进行资源化处置。
及时办理
-/
def check_5bd3e7a2b4f3_16 : Rule := ⟨.time, "庭院、驻村单位及个人养殖畜禽的，对畜禽养殖过程中产生的废弃物", "及时", "清扫并实施堆肥等方式进行资源化处置"⟩
theorem rule_5bd3e7a2b4f3_16 (e : Evidence) :
    review check_5bd3e7a2b4f3_16 e = .complete ↔ fulfilled check_5bd3e7a2b4f3_16 e :=
  complete_iff check_5bd3e7a2b4f3_16 e
example : tests check_5bd3e7a2b4f3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十三条（节选）　探矿权人在勘查作业后，应当及时清理现场，
及时办理
-/
def check_c77d50ab62f6_13 : Rule := ⟨.time, "探矿权人在勘查作业后，", "及时", "清理现场"⟩
theorem rule_c77d50ab62f6_13 (e : Evidence) :
    review check_c77d50ab62f6_13 e = .complete ↔ fulfilled check_c77d50ab62f6_13 e :=
  complete_iff check_c77d50ab62f6_13 e
example : tests check_c77d50ab62f6_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十七条（节选）　采矿权人应当如实反映情况，
如实提供
-/
def check_c77d50ab62f6_17 : Rule := ⟨.truthful, "采矿权人", "如实", "反映情况"⟩
theorem rule_c77d50ab62f6_17 (e : Evidence) :
    review check_c77d50ab62f6_17 e = .complete ↔ fulfilled check_c77d50ab62f6_17 e :=
  complete_iff check_c77d50ab62f6_17 e
example : tests check_c77d50ab62f6_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第十二条（节选）　市、县财政部门应当按照国家、省和市有关规定确定代收银行，
依指定依据办理
-/
def check_4b58b5f2d0f0_12 : Rule := ⟨.basis, "市、县财政部门", "按照国家、省和市有关规定", "确定代收银行"⟩
theorem rule_4b58b5f2d0f0_12 (e : Evidence) :
    review check_4b58b5f2d0f0_12 e = .complete ↔ fulfilled check_4b58b5f2d0f0_12 e :=
  complete_iff check_4b58b5f2d0f0_12 e
example : tests check_4b58b5f2d0f0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
