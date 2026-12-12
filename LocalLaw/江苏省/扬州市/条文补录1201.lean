import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文节选
第五条（节选）　劝阻、制止无效的，应当立即向消防救援机构、公安派出所或者乡镇人民政府、街道办事处报告，
立即办理
-/
def check_66d0d0cc69d0_5 : Rule := ⟨.time, "劝阻、制止无效的，", "立即", "向消防救援机构、公安派出所或者乡镇人民政府、街道办事处报告"⟩
theorem rule_66d0d0cc69d0_5 (e : Evidence) :
    review check_66d0d0cc69d0_5 e = .complete ↔ fulfilled check_66d0d0cc69d0_5 e :=
  complete_iff check_66d0d0cc69d0_5 e
example : tests check_66d0d0cc69d0_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第四十一条（节选）　发生电梯事故、存在严重事故隐患未及时消除或者存在其他安全管理问题的，市场监督管理部门应当及时约谈有关单位主要负责人，
及时办理
-/
def check_a3a0b2eb69ac_41 : Rule := ⟨.time, "发生电梯事故、存在严重事故隐患未及时消除或者存在其他安全管理问题的，市场监督管理部门", "及时", "约谈有关单位主要负责人"⟩
theorem rule_a3a0b2eb69ac_41 (e : Evidence) :
    review check_a3a0b2eb69ac_41 e = .complete ↔ fulfilled check_a3a0b2eb69ac_41 e :=
  complete_iff check_a3a0b2eb69ac_41 e
example : tests check_a3a0b2eb69ac_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十六条（节选）　国家机关、村（居）委员会、密切接触儿童的单位及其工作人员，在工作中发现儿童身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等有关部门报告。
立即办理
-/
def check_f52c6c48e12c_26 : Rule := ⟨.time, "国家机关、村（居）委员会、密切接触儿童的单位及其工作人员，在工作中发现儿童身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育等有关部门报告"⟩
theorem rule_f52c6c48e12c_26 (e : Evidence) :
    review check_f52c6c48e12c_26 e = .complete ↔ fulfilled check_f52c6c48e12c_26 e :=
  complete_iff check_f52c6c48e12c_26 e
example : tests check_f52c6c48e12c_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第二十六条（节选）　公园管护单位发现水体污染、水位异常，应当立即向生态环境保护、水利部门报告，
立即办理
-/
def check_8f2a63b7cb35_26 : Rule := ⟨.time, "公园管护单位发现水体污染、水位异常，", "立即", "向生态环境保护、水利部门报告"⟩
theorem rule_8f2a63b7cb35_26 (e : Evidence) :
    review check_8f2a63b7cb35_26 e = .complete ↔ fulfilled check_8f2a63b7cb35_26 e :=
  complete_iff check_8f2a63b7cb35_26 e
example : tests check_8f2a63b7cb35_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第六条（节选）　市、县（市）人民政府商务部门应当会同相关部门编制农贸市场建设专项规划，
会同办理
-/
def check_033bdbfc7ceb_6 : Rule := ⟨.joint, "市、县（市）人民政府商务部门", "会同相关部门", "编制农贸市场建设专项规划"⟩
theorem rule_033bdbfc7ceb_6 (e : Evidence) :
    review check_033bdbfc7ceb_6 e = .complete ↔ fulfilled check_033bdbfc7ceb_6 e :=
  complete_iff check_033bdbfc7ceb_6 e
example : tests check_033bdbfc7ceb_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第二十八条（节选）　有关部门对受理的与农贸市场有关的投诉或者举报应当及时调查处理。
及时办理
-/
def check_033bdbfc7ceb_28 : Rule := ⟨.time, "有关部门对受理的与农贸市场有关的投诉或者举报", "及时", "调查处理"⟩
theorem rule_033bdbfc7ceb_28 (e : Evidence) :
    review check_033bdbfc7ceb_28 e = .complete ↔ fulfilled check_033bdbfc7ceb_28 e :=
  complete_iff check_033bdbfc7ceb_28 e
example : tests check_033bdbfc7ceb_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十三条（节选）　地方性法规施行后相关上位法制定、修改或者废止的，法规规定的市有关主管机关应当及时对地方性法规进行清理，
及时办理
-/
def check_3416fc61315e_73 : Rule := ⟨.time, "地方性法规施行后相关上位法制定、修改或者废止的，法规规定的市有关主管机关", "及时", "对地方性法规进行清理"⟩
theorem rule_3416fc61315e_73 (e : Evidence) :
    review check_3416fc61315e_73 e = .complete ↔ fulfilled check_3416fc61315e_73 e :=
  complete_iff check_3416fc61315e_73 e
example : tests check_3416fc61315e_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第二十条（节选）　民政部门应当会同相关部门建立养老志愿服务时间储蓄等激励制度。
会同办理
-/
def check_4c8ef561e37f_20 : Rule := ⟨.joint, "民政部门", "会同相关部门", "建立养老志愿服务时间储蓄等激励制度"⟩
theorem rule_4c8ef561e37f_20 (e : Evidence) :
    review check_4c8ef561e37f_20 e = .complete ↔ fulfilled check_4c8ef561e37f_20 e :=
  complete_iff check_4c8ef561e37f_20 e
example : tests check_4c8ef561e37f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第二十八条（节选）　编制和调整道路停车泊位施划方案应当向社会公开征集意见，
社会公开
-/
def check_0512061ac914_28 : Rule := ⟨.publicNotice, "编制和调整道路停车泊位施划方案", "向社会", "公开征集意见"⟩
theorem rule_0512061ac914_28 (e : Evidence) :
    review check_0512061ac914_28 e = .complete ↔ fulfilled check_0512061ac914_28 e :=
  complete_iff check_0512061ac914_28 e
example : tests check_0512061ac914_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第二十六条（节选）　依据重污染天气的预警等级，市、县（市、区）人民政府应当及时启动应对预案。
及时办理
-/
def check_6a78c034ec17_26 : Rule := ⟨.time, "依据重污染天气的预警等级，市、县（市、区）人民政府", "及时", "启动应对预案"⟩
theorem rule_6a78c034ec17_26 (e : Evidence) :
    review check_6a78c034ec17_26 e = .complete ↔ fulfilled check_6a78c034ec17_26 e :=
  complete_iff check_6a78c034ec17_26 e
example : tests check_6a78c034ec17_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三十一条（节选）　12345政府服务热线应当及时接受市民反映的不文明现象和文明城市创建难点、焦点问题，
及时办理
-/
def check_8833c3937c2f_31 : Rule := ⟨.time, "12345政府服务热线", "及时", "接受市民反映的不文明现象和文明城市创建难点、焦点问题"⟩
theorem rule_8833c3937c2f_31 (e : Evidence) :
    review check_8833c3937c2f_31 e = .complete ↔ fulfilled check_8833c3937c2f_31 e :=
  complete_iff check_8833c3937c2f_31 e
example : tests check_8833c3937c2f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四十条（节选）　旅游主管部门应当会同有关部门制定旅游志愿服务规范，
会同办理
-/
def check_b96a6069c042_40 : Rule := ⟨.joint, "旅游主管部门", "会同有关部门", "制定旅游志愿服务规范"⟩
theorem rule_b96a6069c042_40 (e : Evidence) :
    review check_b96a6069c042_40 e = .complete ↔ fulfilled check_b96a6069c042_40 e :=
  complete_iff check_b96a6069c042_40 e
example : tests check_b96a6069c042_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二十条（节选）　市、县（市、区）水行政主管部门应当会同有关部门编制区域防洪规划、治涝规划，
会同办理
-/
def check_dbd6dfd775c8_20 : Rule := ⟨.joint, "市、县（市、区）水行政主管部门", "会同有关部门", "编制区域防洪规划、治涝规划"⟩
theorem rule_dbd6dfd775c8_20 (e : Evidence) :
    review check_dbd6dfd775c8_20 e = .complete ↔ fulfilled check_dbd6dfd775c8_20 e :=
  complete_iff check_dbd6dfd775c8_20 e
example : tests check_dbd6dfd775c8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第四十二条（节选）　城市管理部门应当向社会公布举报电话。
社会公开
-/
def check_de53272b50a8_42 : Rule := ⟨.publicNotice, "城市管理部门", "向社会", "公布举报电话"⟩
theorem rule_de53272b50a8_42 (e : Evidence) :
    review check_de53272b50a8_42 e = .complete ↔ fulfilled check_de53272b50a8_42 e :=
  complete_iff check_de53272b50a8_42 e
example : tests check_de53272b50a8_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第十六条（节选）　市民政部门应当会同卫生健康、医疗保障等部门制定老年人能力综合评估管理办法。
会同办理
-/
def check_cf29c02bb1a5_16 : Rule := ⟨.joint, "市民政部门", "会同卫生健康、医疗保障等部门", "制定老年人能力综合评估管理办法"⟩
theorem rule_cf29c02bb1a5_16 (e : Evidence) :
    review check_cf29c02bb1a5_16 e = .complete ↔ fulfilled check_cf29c02bb1a5_16 e :=
  complete_iff check_cf29c02bb1a5_16 e
example : tests check_cf29c02bb1a5_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十三条（节选）　风景名胜区内用于游览观光经营服务的交通工具和设施应当定期检查和维护。
周期办理
-/
def check_d20a6d265fb1_33 : Rule := ⟨.period, "风景名胜区内用于游览观光经营服务的交通工具和设施", "定期", "检查和维护"⟩
theorem rule_d20a6d265fb1_33 (e : Evidence) :
    review check_d20a6d265fb1_33 e = .complete ↔ fulfilled check_d20a6d265fb1_33 e :=
  complete_iff check_d20a6d265fb1_33 e
example : tests check_d20a6d265fb1_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
