import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第二十一条（节选）　对新建、扩建的民办中小学校、幼儿园，市、县（市）人民政府应当按照公益事业用地及建设的有关规定给予优惠。
依指定依据办理
-/
def check_913ff38b5243_21 : Rule := ⟨.basis, "对新建、扩建的民办中小学校、幼儿园，市、县（市）人民政府", "按照公益事业用地及建设的有关规定", "给予优惠"⟩
theorem rule_913ff38b5243_21 (e : Evidence) :
    review check_913ff38b5243_21 e = .complete ↔ fulfilled check_913ff38b5243_21 e :=
  complete_iff check_913ff38b5243_21 e
example : tests check_913ff38b5243_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第十一条（节选）　学校应当定期对学生进行安全和自护自救知识的教育，
周期办理
-/
def check_77ce52110c66_11 : Rule := ⟨.period, "学校", "定期", "对学生进行安全和自护自救知识的教育"⟩
theorem rule_77ce52110c66_11 (e : Evidence) :
    review check_77ce52110c66_11 e = .complete ↔ fulfilled check_77ce52110c66_11 e :=
  complete_iff check_77ce52110c66_11 e
example : tests check_77ce52110c66_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第十七条（节选）　属于重大伤害事故的，应当立即报告县(市、区)教育行政部门，
立即办理
-/
def check_77ce52110c66_17 : Rule := ⟨.time, "属于重大伤害事故的，", "立即", "报告县(市、区)教育行政部门"⟩
theorem rule_77ce52110c66_17 (e : Evidence) :
    review check_77ce52110c66_17 e = .complete ↔ fulfilled check_77ce52110c66_17 e :=
  complete_iff check_77ce52110c66_17 e
example : tests check_77ce52110c66_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第三十三条（节选）　对因违反学校纪律或者规章制度，造成事故的学生，学校应当按照学籍管理的规定给予相应的处理。
依指定依据办理
-/
def check_77ce52110c66_33 : Rule := ⟨.basis, "对因违反学校纪律或者规章制度，造成事故的学生，学校", "按照学籍管理的规定", "给予相应的处理"⟩
theorem rule_77ce52110c66_33 (e : Evidence) :
    review check_77ce52110c66_33 e = .complete ↔ fulfilled check_77ce52110c66_33 e :=
  complete_iff check_77ce52110c66_33 e
example : tests check_77ce52110c66_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第十三条（节选）　作出的决议、决定，应当及时向社会公布。
及时办理
-/
def check_65b9e3a65d68_13 : Rule := ⟨.time, "作出的决议、决定，", "及时", "向社会公布"⟩
theorem rule_65b9e3a65d68_13 (e : Evidence) :
    review check_65b9e3a65d68_13 e = .complete ↔ fulfilled check_65b9e3a65d68_13 e :=
  complete_iff check_65b9e3a65d68_13 e
example : tests check_65b9e3a65d68_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第十一条（节选）　市、县（市）区人民政府应当定期举办全民健身运动会、残疾人运动会以及老年人健身大会等赛事和活动。
周期办理
-/
def check_4e84499d2e10_11 : Rule := ⟨.period, "市、县（市）区人民政府", "定期", "举办全民健身运动会、残疾人运动会以及老年人健身大会等赛事和活动"⟩
theorem rule_4e84499d2e10_11 (e : Evidence) :
    review check_4e84499d2e10_11 e = .complete ↔ fulfilled check_4e84499d2e10_11 e :=
  complete_iff check_4e84499d2e10_11 e
example : tests check_4e84499d2e10_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十五条（节选）　市、县（市）区体育主管部门应当定期组织开展国民体质监测活动，
周期办理
-/
def check_4e84499d2e10_35 : Rule := ⟨.period, "市、县（市）区体育主管部门", "定期", "组织开展国民体质监测活动"⟩
theorem rule_4e84499d2e10_35 (e : Evidence) :
    review check_4e84499d2e10_35 e = .complete ↔ fulfilled check_4e84499d2e10_35 e :=
  complete_iff check_4e84499d2e10_35 e
example : tests check_4e84499d2e10_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第十五条（节选）　检测通过后，建设单位应当会同公安机关组织验收，
会同办理
-/
def check_e87cadd6622b_15 : Rule := ⟨.joint, "检测通过后，建设单位", "会同公安机关", "组织验收"⟩
theorem rule_e87cadd6622b_15 (e : Evidence) :
    review check_e87cadd6622b_15 e = .complete ↔ fulfilled check_e87cadd6622b_15 e :=
  complete_iff check_e87cadd6622b_15 e
example : tests check_e87cadd6622b_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十五条（节选）　公园内不规范、污损、丢失的标志标牌应当及时更换或者补设。
及时办理
-/
def check_136b1c01fea5_25 : Rule := ⟨.time, "公园内不规范、污损、丢失的标志标牌", "及时", "更换或者补设"⟩
theorem rule_136b1c01fea5_25 (e : Evidence) :
    review check_136b1c01fea5_25 e = .complete ↔ fulfilled check_136b1c01fea5_25 e :=
  complete_iff check_136b1c01fea5_25 e
example : tests check_136b1c01fea5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十六条（节选）　公园内的各类设备、设施应当定期维护检查，
周期办理
-/
def check_136b1c01fea5_26 : Rule := ⟨.period, "公园内的各类设备、设施", "定期", "维护检查"⟩
theorem rule_136b1c01fea5_26 (e : Evidence) :
    review check_136b1c01fea5_26 e = .complete ↔ fulfilled check_136b1c01fea5_26 e :=
  complete_iff check_136b1c01fea5_26 e
example : tests check_136b1c01fea5_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第十一条（节选）　对符合条件的养犬申请人，县（市）区人民政府综合执法部门应当及时办理登记手续，
及时办理
-/
def check_16373920787c_11 : Rule := ⟨.time, "对符合条件的养犬申请人，县（市）区人民政府综合执法部门", "及时", "办理登记手续"⟩
theorem rule_16373920787c_11 (e : Evidence) :
    review check_16373920787c_11 e = .complete ↔ fulfilled check_16373920787c_11 e :=
  complete_iff check_16373920787c_11 e
example : tests check_16373920787c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第十八条（节选）　任何单位和个人发现疑似狂犬病、其他严重人畜共患传染性疫病或者死亡原因不明的犬只，应当及时向县（市）区人民政府综合执法部门、动物卫生监督机构、疾病预防控制部门报告。
及时办理
-/
def check_16373920787c_18 : Rule := ⟨.time, "任何单位和个人发现疑似狂犬病、其他严重人畜共患传染性疫病或者死亡原因不明的犬只，", "及时", "向县（市）区人民政府综合执法部门、动物卫生监督机构、疾病预防控制部门报告"⟩
theorem rule_16373920787c_18 (e : Evidence) :
    review check_16373920787c_18 e = .complete ↔ fulfilled check_16373920787c_18 e :=
  complete_iff check_16373920787c_18 e
example : tests check_16373920787c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第九条（节选）　市、县（区、市）人民政府应当每年从城市维护管理经费、城市园林绿化专项资金中划出一定额度的资金用于古树名木的保护管理。
逐年办理
-/
def check_43ae04c9d50b_9 : Rule := ⟨.period, "市、县（区、市）人民政府", "每年", "从城市维护管理经费、城市园林绿化专项资金中划出一定额度的资金用于古树名木的保护管理"⟩
theorem rule_43ae04c9d50b_9 (e : Evidence) :
    review check_43ae04c9d50b_9 e = .complete ↔ fulfilled check_43ae04c9d50b_9 e :=
  complete_iff check_43ae04c9d50b_9 e
example : tests check_43ae04c9d50b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十五条（节选）　生态环境主管部门和其他负有噪声污染防治监督管理职责的部门，对排放噪声的单位或者场所进行现场检查，被检查者应当如实反映情况，
如实提供
-/
def check_7ce56fcc2d7c_15 : Rule := ⟨.truthful, "生态环境主管部门和其他负有噪声污染防治监督管理职责的部门，对排放噪声的单位或者场所进行现场检查，被检查者", "如实", "反映情况"⟩
theorem rule_7ce56fcc2d7c_15 (e : Evidence) :
    review check_7ce56fcc2d7c_15 e = .complete ↔ fulfilled check_7ce56fcc2d7c_15 e :=
  complete_iff check_7ce56fcc2d7c_15 e
example : tests check_7ce56fcc2d7c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第四十二条（节选）　防盗报警装置失控的，所有人、使用人应当及时采取措施，
及时办理
-/
def check_7ce56fcc2d7c_42 : Rule := ⟨.time, "防盗报警装置失控的，所有人、使用人", "及时", "采取措施"⟩
theorem rule_7ce56fcc2d7c_42 (e : Evidence) :
    review check_7ce56fcc2d7c_42 e = .complete ↔ fulfilled check_7ce56fcc2d7c_42 e :=
  complete_iff check_7ce56fcc2d7c_42 e
example : tests check_7ce56fcc2d7c_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第十九条（节选）　建设单位在地下管线工程施工中发现资料未标注的管线，应当立即停止施工并告知规划主管部门。
立即办理
-/
def check_42b2fb308f78_19 : Rule := ⟨.time, "建设单位在地下管线工程施工中发现资料未标注的管线，", "立即", "停止施工并告知规划主管部门"⟩
theorem rule_42b2fb308f78_19 (e : Evidence) :
    review check_42b2fb308f78_19 e = .complete ↔ fulfilled check_42b2fb308f78_19 e :=
  complete_iff check_42b2fb308f78_19 e
example : tests check_42b2fb308f78_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二十一条（节选）　市、县（市）城市供水节水主管部门应当定期对城市供水企业进行评估考核。
周期办理
-/
def check_148f56f02fb0_21 : Rule := ⟨.period, "市、县（市）城市供水节水主管部门", "定期", "对城市供水企业进行评估考核"⟩
theorem rule_148f56f02fb0_21 (e : Evidence) :
    review check_148f56f02fb0_21 e = .complete ↔ fulfilled check_148f56f02fb0_21 e :=
  complete_iff check_148f56f02fb0_21 e
example : tests check_148f56f02fb0_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第十三条（节选）　出租汽车驾驶员发现乘客遗失在车内的物品，应当及时归还失主，
及时办理
-/
def check_c8cff48f3701_13 : Rule := ⟨.time, "出租汽车驾驶员发现乘客遗失在车内的物品，", "及时", "归还失主"⟩
theorem rule_c8cff48f3701_13 (e : Evidence) :
    review check_c8cff48f3701_13 e = .complete ↔ fulfilled check_c8cff48f3701_13 e :=
  complete_iff check_c8cff48f3701_13 e
example : tests check_c8cff48f3701_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十一条（节选）　市、县（市）城市更新主管部门应当会同相关部门组织编制城市更新专项规划，
会同办理
-/
def check_919a965d6b6f_11 : Rule := ⟨.joint, "市、县（市）城市更新主管部门", "会同相关部门", "组织编制城市更新专项规划"⟩
theorem rule_919a965d6b6f_11 (e : Evidence) :
    review check_919a965d6b6f_11 e = .complete ↔ fulfilled check_919a965d6b6f_11 e :=
  complete_iff check_919a965d6b6f_11 e
example : tests check_919a965d6b6f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第二十五条（节选）　县（市）区人民政府城市更新主管部门和乡（镇）人民政府、街道办事处应当定期开展老旧小区实施更新的前期研究及引导工作。
周期办理
-/
def check_919a965d6b6f_25 : Rule := ⟨.period, "县（市）区人民政府城市更新主管部门和乡（镇）人民政府、街道办事处", "定期", "开展老旧小区实施更新的前期研究及引导工作"⟩
theorem rule_919a965d6b6f_25 (e : Evidence) :
    review check_919a965d6b6f_25 e = .complete ↔ fulfilled check_919a965d6b6f_25 e :=
  complete_iff check_919a965d6b6f_25 e
example : tests check_919a965d6b6f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第四十条（节选）　市政设施发生故障或者险情的，养护、维修责任单位或者产权单位应当及时组织抢修、排险，
及时办理
-/
def check_bf4c1a855f11_40 : Rule := ⟨.time, "市政设施发生故障或者险情的，养护、维修责任单位或者产权单位", "及时", "组织抢修、排险"⟩
theorem rule_bf4c1a855f11_40 (e : Evidence) :
    review check_bf4c1a855f11_40 e = .complete ↔ fulfilled check_bf4c1a855f11_40 e :=
  complete_iff check_bf4c1a855f11_40 e
example : tests check_bf4c1a855f11_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十二条（节选）　志愿服务组织应当如实记录开展志愿服务的相关信息，
如实提供
-/
def check_ce6b0e3ee5d8_12 : Rule := ⟨.truthful, "志愿服务组织", "如实", "记录开展志愿服务的相关信息"⟩
theorem rule_ce6b0e3ee5d8_12 (e : Evidence) :
    review check_ce6b0e3ee5d8_12 e = .complete ↔ fulfilled check_ce6b0e3ee5d8_12 e :=
  complete_iff check_ce6b0e3ee5d8_12 e
example : tests check_ce6b0e3ee5d8_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第二十五条（节选）　户外广告设施和户外广告内容中的图案、文字显示不全或者出现破损、污迹、褪色、变形等情况时，户外广告设置者应当及时予以维修、更新。
及时办理
-/
def check_eb1a1ed4a351_25 : Rule := ⟨.time, "户外广告设施和户外广告内容中的图案、文字显示不全或者出现破损、污迹、褪色、变形等情况时，户外广告设置者", "及时", "予以维修、更新"⟩
theorem rule_eb1a1ed4a351_25 (e : Evidence) :
    review check_eb1a1ed4a351_25 e = .complete ↔ fulfilled check_eb1a1ed4a351_25 e :=
  complete_iff check_eb1a1ed4a351_25 e
example : tests check_eb1a1ed4a351_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第二十六条（节选）　遇有大风、暴雨或者其他恶劣天气预警时，户外广告设置者应当及时采取安全防范措施；
及时办理
-/
def check_eb1a1ed4a351_26 : Rule := ⟨.time, "遇有大风、暴雨或者其他恶劣天气预警时，户外广告设置者", "及时", "采取安全防范措施"⟩
theorem rule_eb1a1ed4a351_26 (e : Evidence) :
    review check_eb1a1ed4a351_26 e = .complete ↔ fulfilled check_eb1a1ed4a351_26 e :=
  complete_iff check_eb1a1ed4a351_26 e
example : tests check_eb1a1ed4a351_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第三十五条（节选）　对于户外广告设施设置管理中遇到的重要事项，城市管理、工商、规划、建设、园林、交通运输、公安、气象等相关部门，应当及时会商、处理。
及时办理
-/
def check_eb1a1ed4a351_35 : Rule := ⟨.time, "对于户外广告设施设置管理中遇到的重要事项，城市管理、工商、规划、建设、园林、交通运输、公安、气象等相关部门，", "及时", "会商、处理"⟩
theorem rule_eb1a1ed4a351_35 (e : Evidence) :
    review check_eb1a1ed4a351_35 e = .complete ↔ fulfilled check_eb1a1ed4a351_35 e :=
  complete_iff check_eb1a1ed4a351_35 e
example : tests check_eb1a1ed4a351_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十四条（节选）　各类政务服务机构、机场、车站、医疗卫生机构、大型商场、风景名胜区等公共场所应当按照有关规定配备独立的母婴室，
依指定依据办理
-/
def check_c8cd96b0ebe2_24 : Rule := ⟨.basis, "各类政务服务机构、机场、车站、医疗卫生机构、大型商场、风景名胜区等公共场所", "按照有关规定", "配备独立的母婴室"⟩
theorem rule_c8cd96b0ebe2_24 (e : Evidence) :
    review check_c8cd96b0ebe2_24 e = .complete ↔ fulfilled check_c8cd96b0ebe2_24 e :=
  complete_iff check_c8cd96b0ebe2_24 e
example : tests check_c8cd96b0ebe2_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第六条（节选）　市旅游主管部门应当会同市自然资源主管部门编制旅游总体规划和旅游发展规划，
会同办理
-/
def check_1f28022bcdd8_6 : Rule := ⟨.joint, "市旅游主管部门", "会同市自然资源主管部门", "编制旅游总体规划和旅游发展规划"⟩
theorem rule_1f28022bcdd8_6 (e : Evidence) :
    review check_1f28022bcdd8_6 e = .complete ↔ fulfilled check_1f28022bcdd8_6 e :=
  complete_iff check_1f28022bcdd8_6 e
example : tests check_1f28022bcdd8_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第二十六条（节选）　受理机构接到投诉，应当及时进行处理或者移交有关部门处理，
及时办理
-/
def check_1f28022bcdd8_26 : Rule := ⟨.time, "受理机构接到投诉，", "及时", "进行处理或者移交有关部门处理"⟩
theorem rule_1f28022bcdd8_26 (e : Evidence) :
    review check_1f28022bcdd8_26 e = .complete ↔ fulfilled check_1f28022bcdd8_26 e :=
  complete_iff check_1f28022bcdd8_26 e
example : tests check_1f28022bcdd8_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十八条（节选）　发现可能存在风险的，应当及时告知提供单位，
及时办理
-/
def check_92b08fe211a7_18 : Rule := ⟨.time, "发现可能存在风险的，", "及时", "告知提供单位"⟩
theorem rule_92b08fe211a7_18 (e : Evidence) :
    review check_92b08fe211a7_18 e = .complete ↔ fulfilled check_92b08fe211a7_18 e :=
  complete_iff check_92b08fe211a7_18 e
example : tests check_92b08fe211a7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第十二条（节选）　生态环境主管部门应当向社会公布机动车排气污染检验机构名称、地址等有关信息。
社会公开
-/
def check_ea280a278b33_12 : Rule := ⟨.publicNotice, "生态环境主管部门", "向社会", "公布机动车排气污染检验机构名称、地址等有关信息"⟩
theorem rule_ea280a278b33_12 (e : Evidence) :
    review check_ea280a278b33_12 e = .complete ↔ fulfilled check_ea280a278b33_12 e :=
  complete_iff check_ea280a278b33_12 e
example : tests check_ea280a278b33_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第九条（节选）　市人民政府住房和城乡建设部门应当会同自然资源、生态环境、水务、林草和园林、城市管理、气象等部门制定海绵城市建设标准图集和技术导则。
会同办理
-/
def check_3d73bede9706_9 : Rule := ⟨.joint, "市人民政府住房和城乡建设部门", "会同自然资源、生态环境、水务、林草和园林、城市管理、气象等部门", "制定海绵城市建设标准图集和技术导则"⟩
theorem rule_3d73bede9706_9 (e : Evidence) :
    review check_3d73bede9706_9 e = .complete ↔ fulfilled check_3d73bede9706_9 e :=
  complete_iff check_3d73bede9706_9 e
example : tests check_3d73bede9706_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第十条（节选）　市、县（市）燃气管理部门应当会同自然资源、发展改革等部门编制本行政区域燃气发展规划，
会同办理
-/
def check_874ad26f884a_10 : Rule := ⟨.joint, "市、县（市）燃气管理部门", "会同自然资源、发展改革等部门", "编制本行政区域燃气发展规划"⟩
theorem rule_874ad26f884a_10 (e : Evidence) :
    review check_874ad26f884a_10 e = .complete ↔ fulfilled check_874ad26f884a_10 e :=
  complete_iff check_874ad26f884a_10 e
example : tests check_874ad26f884a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二十四条（节选）　瓶装燃气经营企业应当定期对燃气用户免费进行安全检查，
周期办理
-/
def check_874ad26f884a_24 : Rule := ⟨.period, "瓶装燃气经营企业", "定期", "对燃气用户免费进行安全检查"⟩
theorem rule_874ad26f884a_24 (e : Evidence) :
    review check_874ad26f884a_24 e = .complete ↔ fulfilled check_874ad26f884a_24 e :=
  complete_iff check_874ad26f884a_24 e
example : tests check_874ad26f884a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第三十八条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营企业，
立即办理
-/
def check_874ad26f884a_38 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营企业"⟩
theorem rule_874ad26f884a_38 (e : Evidence) :
    review check_874ad26f884a_38 e = .complete ↔ fulfilled check_874ad26f884a_38 e :=
  complete_iff check_874ad26f884a_38 e
example : tests check_874ad26f884a_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六十一条（节选）　物业存在安全隐患，危及公共利益以及他人的合法权益时，责任人应当及时维修养护，
及时办理
-/
def check_c722dd296872_61 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益以及他人的合法权益时，责任人", "及时", "维修养护"⟩
theorem rule_c722dd296872_61 (e : Evidence) :
    review check_c722dd296872_61 e = .complete ↔ fulfilled check_c722dd296872_61 e :=
  complete_iff check_c722dd296872_61 e
example : tests check_c722dd296872_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六十六条（节选）　业主委员会或者物业服务企业应当每年公布一次公共收益的收支情况，
逐年办理
-/
def check_c722dd296872_66 : Rule := ⟨.period, "业主委员会或者物业服务企业", "每年", "公布一次公共收益的收支情况"⟩
theorem rule_c722dd296872_66 (e : Evidence) :
    review check_c722dd296872_66 e = .complete ↔ fulfilled check_c722dd296872_66 e :=
  complete_iff check_c722dd296872_66 e
example : tests check_c722dd296872_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第十九条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_2ca310dfe2c6_19 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_2ca310dfe2c6_19 (e : Evidence) :
    review check_2ca310dfe2c6_19 e = .complete ↔ fulfilled check_2ca310dfe2c6_19 e :=
  complete_iff check_2ca310dfe2c6_19 e
example : tests check_2ca310dfe2c6_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第二十九条（节选）　生活垃圾主管部门应当向社会公布再生资源回收经营者和收运服务单位联系方式。
社会公开
-/
def check_2ca310dfe2c6_29 : Rule := ⟨.publicNotice, "生活垃圾主管部门", "向社会", "公布再生资源回收经营者和收运服务单位联系方式"⟩
theorem rule_2ca310dfe2c6_29 (e : Evidence) :
    review check_2ca310dfe2c6_29 e = .complete ↔ fulfilled check_2ca310dfe2c6_29 e :=
  complete_iff check_2ca310dfe2c6_29 e
example : tests check_2ca310dfe2c6_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第二十九条（节选）　发生电梯事故或者困人故障的，使用单位应当立即启动应急专项预案，
立即办理
-/
def check_5d1210f9f77a_29 : Rule := ⟨.time, "发生电梯事故或者困人故障的，使用单位", "立即", "启动应急专项预案"⟩
theorem rule_5d1210f9f77a_29 (e : Evidence) :
    review check_5d1210f9f77a_29 e = .complete ↔ fulfilled check_5d1210f9f77a_29 e :=
  complete_iff check_5d1210f9f77a_29 e
example : tests check_5d1210f9f77a_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第三十条（节选）　市场监督管理部门接到电梯事故或者严重事故隐患报告后，应当立即核实情况，
立即办理
-/
def check_5d1210f9f77a_30 : Rule := ⟨.time, "市场监督管理部门接到电梯事故或者严重事故隐患报告后，", "立即", "核实情况"⟩
theorem rule_5d1210f9f77a_30 (e : Evidence) :
    review check_5d1210f9f77a_30 e = .complete ↔ fulfilled check_5d1210f9f77a_30 e :=
  complete_iff check_5d1210f9f77a_30 e
example : tests check_5d1210f9f77a_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第十三条（节选）　施工单位在施工中发现岩画或者疑似岩画及其他文物，应当立即停止施工，
立即办理
-/
def check_00cc04e32c86_13 : Rule := ⟨.time, "施工单位在施工中发现岩画或者疑似岩画及其他文物，", "立即", "停止施工"⟩
theorem rule_00cc04e32c86_13 (e : Evidence) :
    review check_00cc04e32c86_13 e = .complete ↔ fulfilled check_00cc04e32c86_13 e :=
  complete_iff check_00cc04e32c86_13 e
example : tests check_00cc04e32c86_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第十六条（节选）　银川市紧急救援中心、急救网络医院及其设置的急救站（点）应当定期对救护车进行维护保养，
周期办理
-/
def check_ce036b029e1f_16 : Rule := ⟨.period, "银川市紧急救援中心、急救网络医院及其设置的急救站（点）", "定期", "对救护车进行维护保养"⟩
theorem rule_ce036b029e1f_16 (e : Evidence) :
    review check_ce036b029e1f_16 e = .complete ↔ fulfilled check_ce036b029e1f_16 e :=
  complete_iff check_ce036b029e1f_16 e
example : tests check_ce036b029e1f_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第十四条（节选）　接到家庭暴力投诉的单位或者组织应当及时对家庭暴力当事人进行调解和疏导，
及时办理
-/
def check_ca49136fdf95_14 : Rule := ⟨.time, "接到家庭暴力投诉的单位或者组织", "及时", "对家庭暴力当事人进行调解和疏导"⟩
theorem rule_ca49136fdf95_14 (e : Evidence) :
    review check_ca49136fdf95_14 e = .complete ↔ fulfilled check_ca49136fdf95_14 e :=
  complete_iff check_ca49136fdf95_14 e
example : tests check_ca49136fdf95_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
