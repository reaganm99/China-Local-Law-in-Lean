import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第二十条（节选）　发现井盖、沟盖等设施丢失、破损或者移位时，应当立即设立警示标志、护栏或者采取其他临时安全防护措施，
立即办理
-/
def check_00aef399f7f7_20 : Rule := ⟨.time, "发现井盖、沟盖等设施丢失、破损或者移位时，", "立即", "设立警示标志、护栏或者采取其他临时安全防护措施"⟩
theorem rule_00aef399f7f7_20 (e : Evidence) :
    review check_00aef399f7f7_20 e = .complete ↔ fulfilled check_00aef399f7f7_20 e :=
  complete_iff check_00aef399f7f7_20 e
example : tests check_00aef399f7f7_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第二十四条（节选）　栽培、整修草木等作业留下的渣土、枝叶等，作业单位应当及时清理完毕。
及时办理
-/
def check_00aef399f7f7_24 : Rule := ⟨.time, "栽培、整修草木等作业留下的渣土、枝叶等，作业单位", "及时", "清理完毕"⟩
theorem rule_00aef399f7f7_24 (e : Evidence) :
    review check_00aef399f7f7_24 e = .complete ↔ fulfilled check_00aef399f7f7_24 e :=
  complete_iff check_00aef399f7f7_24 e
example : tests check_00aef399f7f7_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第三十一条（节选）　公共厕所应当免费对外开放。
免费办理
-/
def check_00aef399f7f7_31 : Rule := ⟨.free, "公共厕所", "免费", "对外开放"⟩
theorem rule_00aef399f7f7_31 (e : Evidence) :
    review check_00aef399f7f7_31 e = .complete ↔ fulfilled check_00aef399f7f7_31 e :=
  complete_iff check_00aef399f7f7_31 e
example : tests check_00aef399f7f7_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第三十三条（节选）　停工场地应当及时整理并作必要的覆盖。
及时办理
-/
def check_00aef399f7f7_33 : Rule := ⟨.time, "停工场地", "及时", "整理并作必要的覆盖"⟩
theorem rule_00aef399f7f7_33 (e : Evidence) :
    review check_00aef399f7f7_33 e = .complete ↔ fulfilled check_00aef399f7f7_33 e :=
  complete_iff check_00aef399f7f7_33 e
example : tests check_00aef399f7f7_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第二十六条（节选）　城镇排水主管部门应当按照国家有关规定建立排涝风险评估制度和灾害后评估制度，
依指定依据办理
-/
def check_a17d194bf51c_26 : Rule := ⟨.basis, "城镇排水主管部门", "按照国家有关规定", "建立排涝风险评估制度和灾害后评估制度"⟩
theorem rule_a17d194bf51c_26 (e : Evidence) :
    review check_a17d194bf51c_26 e = .complete ↔ fulfilled check_a17d194bf51c_26 e :=
  complete_iff check_a17d194bf51c_26 e
example : tests check_a17d194bf51c_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三十四条（节选）　向城镇公共排水与污水处理设施排放污水的单位和个人应当按照有关规定缴纳污水处理费。
依指定依据办理
-/
def check_a17d194bf51c_34 : Rule := ⟨.basis, "向城镇公共排水与污水处理设施排放污水的单位和个人", "按照有关规定", "缴纳污水处理费"⟩
theorem rule_a17d194bf51c_34 (e : Evidence) :
    review check_a17d194bf51c_34 e = .complete ↔ fulfilled check_a17d194bf51c_34 e :=
  complete_iff check_a17d194bf51c_34 e
example : tests check_a17d194bf51c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三十八条（节选）　发生安全事故或者突发事件后，城镇公共排水与污水处理设施维护运营单位应当立即启动本单位应急预案，
立即办理
-/
def check_a17d194bf51c_38 : Rule := ⟨.time, "发生安全事故或者突发事件后，城镇公共排水与污水处理设施维护运营单位", "立即", "启动本单位应急预案"⟩
theorem rule_a17d194bf51c_38 (e : Evidence) :
    review check_a17d194bf51c_38 e = .complete ↔ fulfilled check_a17d194bf51c_38 e :=
  complete_iff check_a17d194bf51c_38 e
example : tests check_a17d194bf51c_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第四十四条（节选）　在农村地区从事生产加工、旅游、餐饮、提供住宿服务等经营活动的，应当按照有关规定建设沉淀池、隔油池、残渣过滤池等污水预处理设施并维持设施正常运行，
依指定依据办理
-/
def check_a17d194bf51c_44 : Rule := ⟨.basis, "在农村地区从事生产加工、旅游、餐饮、提供住宿服务等经营活动的，", "按照有关规定", "建设沉淀池、隔油池、残渣过滤池等污水预处理设施并维持设施正常运行"⟩
theorem rule_a17d194bf51c_44 (e : Evidence) :
    review check_a17d194bf51c_44 e = .complete ↔ fulfilled check_a17d194bf51c_44 e :=
  complete_iff check_a17d194bf51c_44 e
example : tests check_a17d194bf51c_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第十条（节选）　县（市、区）人民政府城镇排水主管部门应当会同气象主管机构组织制定暴雨强度公式，
会同办理
-/
def check_a3bfdf7b4694_10 : Rule := ⟨.joint, "县（市、区）人民政府城镇排水主管部门", "会同气象主管机构", "组织制定暴雨强度公式"⟩
theorem rule_a3bfdf7b4694_10 (e : Evidence) :
    review check_a3bfdf7b4694_10 e = .complete ↔ fulfilled check_a3bfdf7b4694_10 e :=
  complete_iff check_a3bfdf7b4694_10 e
example : tests check_a3bfdf7b4694_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第十一条（节选）　各级人民政府及有关部门应当定期组织对存在致灾风险的河道、桥梁、地质灾害隐患点、削坡建房风险点、水利工程设施、排水管网、低洼易涝点、在建工程、旅游景区、应急避难场所、学校、养老院等进行检查，
周期办理
-/
def check_a3bfdf7b4694_11 : Rule := ⟨.period, "各级人民政府及有关部门", "定期", "组织对存在致灾风险的河道、桥梁、地质灾害隐患点、削坡建房风险点、水利工程设施、排水管网、低洼易涝点、在建工程、旅游景区、应急避难场所、学校、养老院等进行检查"⟩
theorem rule_a3bfdf7b4694_11 (e : Evidence) :
    review check_a3bfdf7b4694_11 e = .complete ↔ fulfilled check_a3bfdf7b4694_11 e :=
  complete_iff check_a3bfdf7b4694_11 e
example : tests check_a3bfdf7b4694_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十条（节选）　气象主管机构所属的气象台站应当及时向本级人民政府报告预警级别、影响区域、降雨量预测等信息，
及时办理
-/
def check_a3bfdf7b4694_20 : Rule := ⟨.time, "气象主管机构所属的气象台站", "及时", "向本级人民政府报告预警级别、影响区域、降雨量预测等信息"⟩
theorem rule_a3bfdf7b4694_20 (e : Evidence) :
    review check_a3bfdf7b4694_20 e = .complete ↔ fulfilled check_a3bfdf7b4694_20 e :=
  complete_iff check_a3bfdf7b4694_20 e
example : tests check_a3bfdf7b4694_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十八条（节选）　灾害发生地人民政府及有关部门应当及时组织开展灾情核查、群众安置和制作灾后复工复产技术指导手册等工作，
及时办理
-/
def check_a3bfdf7b4694_28 : Rule := ⟨.time, "灾害发生地人民政府及有关部门", "及时", "组织开展灾情核查、群众安置和制作灾后复工复产技术指导手册等工作"⟩
theorem rule_a3bfdf7b4694_28 (e : Evidence) :
    review check_a3bfdf7b4694_28 e = .complete ↔ fulfilled check_a3bfdf7b4694_28 e :=
  complete_iff check_a3bfdf7b4694_28 e
example : tests check_a3bfdf7b4694_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第二十八条（节选）　建设单位或者个人应当按照乡村建设规划许可证的规定进行建设，
依指定依据办理
-/
def check_598401ebae92_28 : Rule := ⟨.basis, "建设单位或者个人", "按照乡村建设规划许可证的规定", "进行建设"⟩
theorem rule_598401ebae92_28 (e : Evidence) :
    review check_598401ebae92_28 e = .complete ↔ fulfilled check_598401ebae92_28 e :=
  complete_iff check_598401ebae92_28 e
example : tests check_598401ebae92_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十二条（节选）　县（市、区）人民政府环境卫生主管部门应当向社会发布体积较大的废弃物品的投放指引，
社会公开
-/
def check_00da94801d25_12 : Rule := ⟨.publicNotice, "县（市、区）人民政府环境卫生主管部门", "向社会", "发布体积较大的废弃物品的投放指引"⟩
theorem rule_00da94801d25_12 (e : Evidence) :
    review check_00da94801d25_12 e = .complete ↔ fulfilled check_00da94801d25_12 e :=
  complete_iff check_00da94801d25_12 e
example : tests check_00da94801d25_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十六条（节选）　可回收物和有害垃圾应当定期定点或者预约收集、运输，
周期办理
-/
def check_00da94801d25_16 : Rule := ⟨.period, "可回收物和有害垃圾", "定期", "定点或者预约收集、运输"⟩
theorem rule_00da94801d25_16 (e : Evidence) :
    review check_00da94801d25_16 e = .complete ↔ fulfilled check_00da94801d25_16 e :=
  complete_iff check_00da94801d25_16 e
example : tests check_00da94801d25_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照有关规定对在畜禽养殖污染防治工作中做出显著成绩的单位和个人给予表彰和奖励。
依指定依据办理
-/
def check_212ff0d5ddb7_10 : Rule := ⟨.basis, "市、县（市、区）人民政府", "按照有关规定", "对在畜禽养殖污染防治工作中做出显著成绩的单位和个人给予表彰和奖励"⟩
theorem rule_212ff0d5ddb7_10 (e : Evidence) :
    review check_212ff0d5ddb7_10 e = .complete ↔ fulfilled check_212ff0d5ddb7_10 e :=
  complete_iff check_212ff0d5ddb7_10 e
example : tests check_212ff0d5ddb7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第二十七条（节选）　被检查单位和个人应当如实反映情况，
如实提供
-/
def check_212ff0d5ddb7_27 : Rule := ⟨.truthful, "被检查单位和个人", "如实", "反映情况"⟩
theorem rule_212ff0d5ddb7_27 (e : Evidence) :
    review check_212ff0d5ddb7_27 e = .complete ↔ fulfilled check_212ff0d5ddb7_27 e :=
  complete_iff check_212ff0d5ddb7_27 e
example : tests check_212ff0d5ddb7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十七条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_4f588c050059_17 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_4f588c050059_17 (e : Evidence) :
    review check_4f588c050059_17 e = .complete ↔ fulfilled check_4f588c050059_17 e :=
  complete_iff check_4f588c050059_17 e
example : tests check_4f588c050059_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第十九条（节选）　市、郁南县气象主管机构应当会同农业农村主管部门指导郁南无核黄皮种植者做好气象灾害防御工作，
会同办理
-/
def check_1f38f23d24cc_19 : Rule := ⟨.joint, "市、郁南县气象主管机构", "会同农业农村主管部门", "指导郁南无核黄皮种植者做好气象灾害防御工作"⟩
theorem rule_1f38f23d24cc_19 (e : Evidence) :
    review check_1f38f23d24cc_19 e = .complete ↔ fulfilled check_1f38f23d24cc_19 e :=
  complete_iff check_1f38f23d24cc_19 e
example : tests check_1f38f23d24cc_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
