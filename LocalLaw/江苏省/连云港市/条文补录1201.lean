import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第二十一条（节选）　东海水晶地理标志产品产地范围内的生产者使用专用标志，应当按照国家规定向市场监督管理部门提出申请，
依指定依据办理
-/
def check_8bf48785989b_21 : Rule := ⟨.basis, "东海水晶地理标志产品产地范围内的生产者使用专用标志，", "按照国家规定", "向市场监督管理部门提出申请"⟩
theorem rule_8bf48785989b_21 (e : Evidence) :
    review check_8bf48785989b_21 e = .complete ↔ fulfilled check_8bf48785989b_21 e :=
  complete_iff check_8bf48785989b_21 e
example : tests check_8bf48785989b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第四十八条（节选）　东海县人大常委会应当每年听取和审议东海县人民政府东海水晶产业发展专项工作报告。
逐年办理
-/
def check_8bf48785989b_48 : Rule := ⟨.period, "东海县人大常委会", "每年", "听取和审议东海县人民政府东海水晶产业发展专项工作报告"⟩
theorem rule_8bf48785989b_48 (e : Evidence) :
    review check_8bf48785989b_48 e = .complete ↔ fulfilled check_8bf48785989b_48 e :=
  complete_iff check_8bf48785989b_48 e
example : tests check_8bf48785989b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第十七条（节选）　畜禽养殖专业户、畜禽散养户应当及时对畜禽粪便、污水等进行收集、贮存、清运，
及时办理
-/
def check_93087593f13e_17 : Rule := ⟨.time, "畜禽养殖专业户、畜禽散养户", "及时", "对畜禽粪便、污水等进行收集、贮存、清运"⟩
theorem rule_93087593f13e_17 (e : Evidence) :
    review check_93087593f13e_17 e = .complete ↔ fulfilled check_93087593f13e_17 e :=
  complete_iff check_93087593f13e_17 e
example : tests check_93087593f13e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第五十三条（节选）　市、县（区）人民政府应当定期向同级人民代表大会常务委员会报告优化营商环境工作。
周期办理
-/
def check_ee3cb8939a94_53 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向同级人民代表大会常务委员会报告优化营商环境工作"⟩
theorem rule_ee3cb8939a94_53 (e : Evidence) :
    review check_ee3cb8939a94_53 e = .complete ↔ fulfilled check_ee3cb8939a94_53 e :=
  complete_iff check_ee3cb8939a94_53 e
example : tests check_ee3cb8939a94_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第二十九条（节选）　设立营利性和非营利性养老机构，应当按照法律、法规的规定办理相应的登记及备案手续。
依指定依据办理
-/
def check_fa42ff21b7f9_29 : Rule := ⟨.basis, "设立营利性和非营利性养老机构，", "按照法律、法规的规定", "办理相应的登记及备案手续"⟩
theorem rule_fa42ff21b7f9_29 (e : Evidence) :
    review check_fa42ff21b7f9_29 e = .complete ↔ fulfilled check_fa42ff21b7f9_29 e :=
  complete_iff check_fa42ff21b7f9_29 e
example : tests check_fa42ff21b7f9_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七十五条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的市有关国家机关应当及时对地方性法规进行清理，
及时办理
-/
def check_f3d48d5c2350_75 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的市有关国家机关", "及时", "对地方性法规进行清理"⟩
theorem rule_f3d48d5c2350_75 (e : Evidence) :
    review check_f3d48d5c2350_75 e = .complete ↔ fulfilled check_f3d48d5c2350_75 e :=
  complete_iff check_f3d48d5c2350_75 e
example : tests check_f3d48d5c2350_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二十九条（节选）　户外广告设施、户外招牌设施出现损毁、污染，所有人、管理人或者其他责任人应当及时修复、更换、清洗或者拆除。
及时办理
-/
def check_0159163edfa0_29 : Rule := ⟨.time, "户外广告设施、户外招牌设施出现损毁、污染，所有人、管理人或者其他责任人", "及时", "修复、更换、清洗或者拆除"⟩
theorem rule_0159163edfa0_29 (e : Evidence) :
    review check_0159163edfa0_29 e = .complete ↔ fulfilled check_0159163edfa0_29 e :=
  complete_iff check_0159163edfa0_29 e
example : tests check_0159163edfa0_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第三十五条（节选）　停工场地应当及时整理并作必要的覆盖。
及时办理
-/
def check_0159163edfa0_35 : Rule := ⟨.time, "停工场地", "及时", "整理并作必要的覆盖"⟩
theorem rule_0159163edfa0_35 (e : Evidence) :
    review check_0159163edfa0_35 e = .complete ↔ fulfilled check_0159163edfa0_35 e :=
  complete_iff check_0159163edfa0_35 e
example : tests check_0159163edfa0_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十五条（节选）　财政行政部门和税务机关应当及时落实国家促进残疾人就业的税收优惠政策。
及时办理
-/
def check_7040f54ed273_25 : Rule := ⟨.time, "财政行政部门和税务机关", "及时", "落实国家促进残疾人就业的税收优惠政策"⟩
theorem rule_7040f54ed273_25 (e : Evidence) :
    review check_7040f54ed273_25 e = .complete ↔ fulfilled check_7040f54ed273_25 e :=
  complete_iff check_7040f54ed273_25 e
example : tests check_7040f54ed273_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第十八条（节选）　市、县（区）总河长应当定期组织召开本级河长和下一级总河长会议，
周期办理
-/
def check_57a5cf561ff8_18 : Rule := ⟨.period, "市、县（区）总河长", "定期", "组织召开本级河长和下一级总河长会议"⟩
theorem rule_57a5cf561ff8_18 (e : Evidence) :
    review check_57a5cf561ff8_18 e = .complete ↔ fulfilled check_57a5cf561ff8_18 e :=
  complete_iff check_57a5cf561ff8_18 e
example : tests check_57a5cf561ff8_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三十七条（节选）　下一级总河长应当每年向上一级总河长报告履行责任河湖治理管护职责情况；
逐年办理
-/
def check_57a5cf561ff8_37 : Rule := ⟨.period, "下一级总河长", "每年", "向上一级总河长报告履行责任河湖治理管护职责情况"⟩
theorem rule_57a5cf561ff8_37 (e : Evidence) :
    review check_57a5cf561ff8_37 e = .complete ↔ fulfilled check_57a5cf561ff8_37 e :=
  complete_iff check_57a5cf561ff8_37 e
example : tests check_57a5cf561ff8_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三十八条（节选）　市、县（区）人民政府应当定期向本级人民代表大会常务委员会报告河湖管理保护工作。
周期办理
-/
def check_57a5cf561ff8_38 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向本级人民代表大会常务委员会报告河湖管理保护工作"⟩
theorem rule_57a5cf561ff8_38 (e : Evidence) :
    review check_57a5cf561ff8_38 e = .complete ↔ fulfilled check_57a5cf561ff8_38 e :=
  complete_iff check_57a5cf561ff8_38 e
example : tests check_57a5cf561ff8_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十二条（节选）　森林防灭火任务较重的地区应当按照有关规定建立森林专职消防队（站）。
依指定依据办理
-/
def check_e341f0e8bb79_12 : Rule := ⟨.basis, "森林防灭火任务较重的地区", "按照有关规定", "建立森林专职消防队（站）"⟩
theorem rule_e341f0e8bb79_12 (e : Evidence) :
    review check_e341f0e8bb79_12 e = .complete ↔ fulfilled check_e341f0e8bb79_12 e :=
  complete_iff check_e341f0e8bb79_12 e
example : tests check_e341f0e8bb79_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十五条（节选）　消防救援机构在灭火救援、熟悉演练中，发现市政消火栓缺失或者无法正常使用的，应当及时告知供水管理部门。
及时办理
-/
def check_e341f0e8bb79_15 : Rule := ⟨.time, "消防救援机构在灭火救援、熟悉演练中，发现市政消火栓缺失或者无法正常使用的，", "及时", "告知供水管理部门"⟩
theorem rule_e341f0e8bb79_15 (e : Evidence) :
    review check_e341f0e8bb79_15 e = .complete ↔ fulfilled check_e341f0e8bb79_15 e :=
  complete_iff check_e341f0e8bb79_15 e
example : tests check_e341f0e8bb79_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十六条（节选）　市、县（区）人民政府应当按照国家和省有关规定落实国家综合性消防救援队伍人员和政府专职消防员在职业荣誉、生活待遇、社会优待、退出安置等方面的优待保障政策。
依指定依据办理
-/
def check_e341f0e8bb79_16 : Rule := ⟨.basis, "市、县（区）人民政府", "按照国家和省有关规定", "落实国家综合性消防救援队伍人员和政府专职消防员在职业荣誉、生活待遇、社会优待、退出安置等方面的优待保障政策"⟩
theorem rule_e341f0e8bb79_16 (e : Evidence) :
    review check_e341f0e8bb79_16 e = .complete ↔ fulfilled check_e341f0e8bb79_16 e :=
  complete_iff check_e341f0e8bb79_16 e
example : tests check_e341f0e8bb79_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十四条（节选）　因发生污染事故或者其他突发事件，造成或者可能造成滨海湿地污染的，有关单位、个人应当立即采取必要的处置措施，
立即办理
-/
def check_d34e704fd617_34 : Rule := ⟨.time, "因发生污染事故或者其他突发事件，造成或者可能造成滨海湿地污染的，有关单位、个人", "立即", "采取必要的处置措施"⟩
theorem rule_d34e704fd617_34 (e : Evidence) :
    review check_d34e704fd617_34 e = .complete ↔ fulfilled check_d34e704fd617_34 e :=
  complete_iff check_d34e704fd617_34 e
example : tests check_d34e704fd617_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十七条（节选）　市、县（区）人民政府相关主管部门应当定期向社会发布滨海湿地面积、岸线、水质、生物多样性等滨海湿地状况的监测结果。
周期办理
-/
def check_d34e704fd617_37 : Rule := ⟨.period, "市、县（区）人民政府相关主管部门", "定期", "向社会发布滨海湿地面积、岸线、水质、生物多样性等滨海湿地状况的监测结果"⟩
theorem rule_d34e704fd617_37 (e : Evidence) :
    review check_d34e704fd617_37 e = .complete ↔ fulfilled check_d34e704fd617_37 e :=
  complete_iff check_d34e704fd617_37 e
example : tests check_d34e704fd617_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第十六条（节选）　生活垃圾处理收费标准应当及时向社会公布。
及时办理
-/
def check_27144837d422_16 : Rule := ⟨.time, "生活垃圾处理收费标准", "及时", "向社会公布"⟩
theorem rule_27144837d422_16 (e : Evidence) :
    review check_27144837d422_16 e = .complete ↔ fulfilled check_27144837d422_16 e :=
  complete_iff check_27144837d422_16 e
example : tests check_27144837d422_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十三条（节选）　经评估不符合国家和省有关标准且不能保证供水安全的集中式饮用水源地，市、县（区）人民政府应当立即组织整改；
立即办理
-/
def check_52b7c05a78a8_13 : Rule := ⟨.time, "经评估不符合国家和省有关标准且不能保证供水安全的集中式饮用水源地，市、县（区）人民政府", "立即", "组织整改"⟩
theorem rule_52b7c05a78a8_13 (e : Evidence) :
    review check_52b7c05a78a8_13 e = .complete ↔ fulfilled check_52b7c05a78a8_13 e :=
  complete_iff check_52b7c05a78a8_13 e
example : tests check_52b7c05a78a8_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三十二条（节选）　在发生水污染事故影响正常供水时，当地人民政府和相关部门应当立即启动应急预案，
立即办理
-/
def check_52b7c05a78a8_32 : Rule := ⟨.time, "在发生水污染事故影响正常供水时，当地人民政府和相关部门", "立即", "启动应急预案"⟩
theorem rule_52b7c05a78a8_32 (e : Evidence) :
    review check_52b7c05a78a8_32 e = .complete ↔ fulfilled check_52b7c05a78a8_32 e :=
  complete_iff check_52b7c05a78a8_32 e
example : tests check_52b7c05a78a8_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第四十一条（节选）　被检查单位应当如实反映情况，
如实提供
-/
def check_52b7c05a78a8_41 : Rule := ⟨.truthful, "被检查单位", "如实", "反映情况"⟩
theorem rule_52b7c05a78a8_41 (e : Evidence) :
    review check_52b7c05a78a8_41 e = .complete ↔ fulfilled check_52b7c05a78a8_41 e :=
  complete_iff check_52b7c05a78a8_41 e
example : tests check_52b7c05a78a8_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
