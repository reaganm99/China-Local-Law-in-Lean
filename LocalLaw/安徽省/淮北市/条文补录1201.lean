import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第五十一条（节选）　对涉及违法建设的设计、施工、监理等单位及其直接责任人员，市、县人民政府城乡规划主管部门、城市管理综合执法部门应当及时通报市、县人民政府建设行政主管部门处理。
及时办理
-/
def check_8f1c9dab5d9a_51 : Rule := ⟨.time, "对涉及违法建设的设计、施工、监理等单位及其直接责任人员，市、县人民政府城乡规划主管部门、城市管理综合执法部门", "及时", "通报市、县人民政府建设行政主管部门处理"⟩
theorem rule_8f1c9dab5d9a_51 (e : Evidence) :
    review check_8f1c9dab5d9a_51 e = .complete ↔ fulfilled check_8f1c9dab5d9a_51 e :=
  complete_iff check_8f1c9dab5d9a_51 e
example : tests check_8f1c9dab5d9a_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第三十条（节选）　因公共排水设施抢修或者特殊维护作业确需暂停排水的，城镇排水主管部门应当及时告知沿线排水户，
及时办理
-/
def check_2a9b5e9f7e0f_30 : Rule := ⟨.time, "因公共排水设施抢修或者特殊维护作业确需暂停排水的，城镇排水主管部门", "及时", "告知沿线排水户"⟩
theorem rule_2a9b5e9f7e0f_30 (e : Evidence) :
    review check_2a9b5e9f7e0f_30 e = .complete ↔ fulfilled check_2a9b5e9f7e0f_30 e :=
  complete_iff check_2a9b5e9f7e0f_30 e
example : tests check_2a9b5e9f7e0f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第三十一条（节选）　排水户因发生事故或者其他突发事件，排放的污水可能危及排水设施安全运行的，应当立即采取措施消除危害，
立即办理
-/
def check_2a9b5e9f7e0f_31 : Rule := ⟨.time, "排水户因发生事故或者其他突发事件，排放的污水可能危及排水设施安全运行的，", "立即", "采取措施消除危害"⟩
theorem rule_2a9b5e9f7e0f_31 (e : Evidence) :
    review check_2a9b5e9f7e0f_31 e = .complete ↔ fulfilled check_2a9b5e9f7e0f_31 e :=
  complete_iff check_2a9b5e9f7e0f_31 e
example : tests check_2a9b5e9f7e0f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第七条（节选）　市、县人民政府民政部门应当会同自然资源和规划部门编制养老服务设施专项规划。
会同办理
-/
def check_3ac151d1dd43_7 : Rule := ⟨.joint, "市、县人民政府民政部门", "会同自然资源和规划部门", "编制养老服务设施专项规划"⟩
theorem rule_3ac151d1dd43_7 (e : Evidence) :
    review check_3ac151d1dd43_7 e = .complete ↔ fulfilled check_3ac151d1dd43_7 e :=
  complete_iff check_3ac151d1dd43_7 e
example : tests check_3ac151d1dd43_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第二十三条（节选）　民政部门应当会同志愿服务工作有关部门建立为老志愿服务激励制度。
会同办理
-/
def check_3ac151d1dd43_23 : Rule := ⟨.joint, "民政部门", "会同志愿服务工作有关部门", "建立为老志愿服务激励制度"⟩
theorem rule_3ac151d1dd43_23 (e : Evidence) :
    review check_3ac151d1dd43_23 e = .complete ↔ fulfilled check_3ac151d1dd43_23 e :=
  complete_iff check_3ac151d1dd43_23 e
example : tests check_3ac151d1dd43_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十四条（节选）　住房和城乡建设行政主管部门依法对建筑装饰装修工程进行监督检查,对发现的建筑装饰装修违法行为，应当及时按程序移交城市管理（行政执法）部门处理。
及时办理
-/
def check_0ce9a52758d8_24 : Rule := ⟨.time, "住房和城乡建设行政主管部门依法对建筑装饰装修工程进行监督检查,对发现的建筑装饰装修违法行为，", "及时", "按程序移交城市管理（行政执法）部门处理"⟩
theorem rule_0ce9a52758d8_24 (e : Evidence) :
    review check_0ce9a52758d8_24 e = .complete ↔ fulfilled check_0ce9a52758d8_24 e :=
  complete_iff check_0ce9a52758d8_24 e
example : tests check_0ce9a52758d8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十八条（节选）　属于违法行为的，应当及时予以制止或者报告有关行政机关，
及时办理
-/
def check_b46706248e9c_28 : Rule := ⟨.time, "属于违法行为的，", "及时", "予以制止或者报告有关行政机关"⟩
theorem rule_b46706248e9c_28 (e : Evidence) :
    review check_b46706248e9c_28 e = .complete ↔ fulfilled check_b46706248e9c_28 e :=
  complete_iff check_b46706248e9c_28 e
example : tests check_b46706248e9c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文节选
第十七条（节选）　对投诉、举报事项应当及时处理并反馈。
及时办理
-/
def check_3c05686791a6_17 : Rule := ⟨.time, "对投诉、举报事项", "及时", "处理并反馈"⟩
theorem rule_3c05686791a6_17 (e : Evidence) :
    review check_3c05686791a6_17 e = .complete ↔ fulfilled check_3c05686791a6_17 e :=
  complete_iff check_3c05686791a6_17 e
example : tests check_3c05686791a6_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第二十七条（节选）　市特种设备安全监督管理部门应当向社会公开已经备案的维护保养单位的相关信息。
社会公开
-/
def check_daae9d32e122_27 : Rule := ⟨.publicNotice, "市特种设备安全监督管理部门", "向社会", "公开已经备案的维护保养单位的相关信息"⟩
theorem rule_daae9d32e122_27 (e : Evidence) :
    review check_daae9d32e122_27 e = .complete ↔ fulfilled check_daae9d32e122_27 e :=
  complete_iff check_daae9d32e122_27 e
example : tests check_daae9d32e122_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第四十三条（节选）　发生电梯事故的，电梯使用单位应当立即启动应急专项预案，
立即办理
-/
def check_daae9d32e122_43 : Rule := ⟨.time, "发生电梯事故的，电梯使用单位", "立即", "启动应急专项预案"⟩
theorem rule_daae9d32e122_43 (e : Evidence) :
    review check_daae9d32e122_43 e = .complete ↔ fulfilled check_daae9d32e122_43 e :=
  complete_iff check_daae9d32e122_43 e
example : tests check_daae9d32e122_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第四十五条（节选）　特种设备安全监督管理部门接到电梯事故报告，应当立即赶赴现场，
立即办理
-/
def check_daae9d32e122_45 : Rule := ⟨.time, "特种设备安全监督管理部门接到电梯事故报告，", "立即", "赶赴现场"⟩
theorem rule_daae9d32e122_45 (e : Evidence) :
    review check_daae9d32e122_45 e = .complete ↔ fulfilled check_daae9d32e122_45 e :=
  complete_iff check_daae9d32e122_45 e
example : tests check_daae9d32e122_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第二十八条（节选）　市、县（区）人民政府科学技术行政部门应当会同相关部门按照国家规定，
会同办理
-/
def check_d14acd4ec34f_28 : Rule := ⟨.joint, "市、县（区）人民政府科学技术行政部门", "会同相关部门", "按照国家规定"⟩
theorem rule_d14acd4ec34f_28 (e : Evidence) :
    review check_d14acd4ec34f_28 e = .complete ↔ fulfilled check_d14acd4ec34f_28 e :=
  complete_iff check_d14acd4ec34f_28 e
example : tests check_d14acd4ec34f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第九条（节选）　市、县（区）人民政府绿化行政主管部门应当会同有关部门编制城市绿地系统规划、造林绿化规划，
会同办理
-/
def check_846c0842bf23_9 : Rule := ⟨.joint, "市、县（区）人民政府绿化行政主管部门", "会同有关部门", "编制城市绿地系统规划、造林绿化规划"⟩
theorem rule_846c0842bf23_9 (e : Evidence) :
    review check_846c0842bf23_9 e = .complete ↔ fulfilled check_846c0842bf23_9 e :=
  complete_iff check_846c0842bf23_9 e
example : tests check_846c0842bf23_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第十二条（节选）　市、县（区）人民政府绿化行政主管部门应当会同城乡规划、水务等有关部门对森林公园、湿地公园进行规划，
会同办理
-/
def check_846c0842bf23_12 : Rule := ⟨.joint, "市、县（区）人民政府绿化行政主管部门", "会同城乡规划、水务等有关部门", "对森林公园、湿地公园进行规划"⟩
theorem rule_846c0842bf23_12 (e : Evidence) :
    review check_846c0842bf23_12 e = .complete ↔ fulfilled check_846c0842bf23_12 e :=
  complete_iff check_846c0842bf23_12 e
example : tests check_846c0842bf23_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
