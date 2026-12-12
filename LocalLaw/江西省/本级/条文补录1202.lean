import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第六十六条（节选）　探矿权人、采矿权人应当如实填报统计资料，
如实提供
-/
def check_bf45389dc0e3_66 : Rule := ⟨.truthful, "探矿权人、采矿权人", "如实", "填报统计资料"⟩
theorem rule_bf45389dc0e3_66 (e : Evidence) :
    review check_bf45389dc0e3_66 e = .complete ↔ fulfilled check_bf45389dc0e3_66 e :=
  complete_iff check_bf45389dc0e3_66 e
example : tests check_bf45389dc0e3_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第六十八条（节选）　探矿权、采矿权人应当如实报告有关情况，
如实提供
-/
def check_bf45389dc0e3_68 : Rule := ⟨.truthful, "探矿权、采矿权人", "如实", "报告有关情况"⟩
theorem rule_bf45389dc0e3_68 (e : Evidence) :
    review check_bf45389dc0e3_68 e = .complete ↔ fulfilled check_bf45389dc0e3_68 e :=
  complete_iff check_bf45389dc0e3_68 e
example : tests check_bf45389dc0e3_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第三十四条（节选）　省税务机关应当会同省政务数据主管等有关部门编制涉税涉费信息共享目录，
会同办理
-/
def check_10edd4804f41_34 : Rule := ⟨.joint, "省税务机关", "会同省政务数据主管等有关部门", "编制涉税涉费信息共享目录"⟩
theorem rule_10edd4804f41_34 (e : Evidence) :
    review check_10edd4804f41_34 e = .complete ↔ fulfilled check_10edd4804f41_34 e :=
  complete_iff check_10edd4804f41_34 e
example : tests check_10edd4804f41_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第三十九条（节选）　其他有关国家机关和依法具有管理公共事务职能的单位在履行职责过程中发现税收违法行为的，应当及时告知税务机关，
及时办理
-/
def check_10edd4804f41_39 : Rule := ⟨.time, "其他有关国家机关和依法具有管理公共事务职能的单位在履行职责过程中发现税收违法行为的，", "及时", "告知税务机关"⟩
theorem rule_10edd4804f41_39 (e : Evidence) :
    review check_10edd4804f41_39 e = .complete ↔ fulfilled check_10edd4804f41_39 e :=
  complete_iff check_10edd4804f41_39 e
example : tests check_10edd4804f41_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第三十一条（节选）　突发事件应急处置工作结束后，履行统一领导职责的人民政府应当立即组织对突发事件造成的影响和损失进行调查评估，
立即办理
-/
def check_1732def05704_31 : Rule := ⟨.time, "突发事件应急处置工作结束后，履行统一领导职责的人民政府", "立即", "组织对突发事件造成的影响和损失进行调查评估"⟩
theorem rule_1732def05704_31 (e : Evidence) :
    review check_1732def05704_31 e = .complete ↔ fulfilled check_1732def05704_31 e :=
  complete_iff check_1732def05704_31 e
example : tests check_1732def05704_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十二条（节选）　在国家制定相应的法律或者行政法规后，地方性法规与法律或者行政法规的规定相抵触的，应当及时进行修改或者废止。
及时办理
-/
def check_797d3d25c0f4_12 : Rule := ⟨.time, "在国家制定相应的法律或者行政法规后，地方性法规与法律或者行政法规的规定相抵触的，", "及时", "进行修改或者废止"⟩
theorem rule_797d3d25c0f4_12 (e : Evidence) :
    review check_797d3d25c0f4_12 e = .complete ↔ fulfilled check_797d3d25c0f4_12 e :=
  complete_iff check_797d3d25c0f4_12 e
example : tests check_797d3d25c0f4_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十三条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的部门应当及时对地方性法规进行检查，
及时办理
-/
def check_797d3d25c0f4_73 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的部门", "及时", "对地方性法规进行检查"⟩
theorem rule_797d3d25c0f4_73 (e : Evidence) :
    review check_797d3d25c0f4_73 e = .complete ↔ fulfilled check_797d3d25c0f4_73 e :=
  complete_iff check_797d3d25c0f4_73 e
example : tests check_797d3d25c0f4_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第三十二条（节选）　考核鉴定机构应当定期公布考核鉴定的职业、条件、时间等信息，
周期办理
-/
def check_1ca409835cf5_32 : Rule := ⟨.period, "考核鉴定机构", "定期", "公布考核鉴定的职业、条件、时间等信息"⟩
theorem rule_1ca409835cf5_32 (e : Evidence) :
    review check_1ca409835cf5_32 e = .complete ↔ fulfilled check_1ca409835cf5_32 e :=
  complete_iff check_1ca409835cf5_32 e
example : tests check_1ca409835cf5_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第十五条（节选）　行政执法监督机构应当定期组织开展行政执法案卷评查，
周期办理
-/
def check_a6f93a69e05a_15 : Rule := ⟨.period, "行政执法监督机构", "定期", "组织开展行政执法案卷评查"⟩
theorem rule_a6f93a69e05a_15 (e : Evidence) :
    review check_a6f93a69e05a_15 e = .complete ↔ fulfilled check_a6f93a69e05a_15 e :=
  complete_iff check_a6f93a69e05a_15 e
example : tests check_a6f93a69e05a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第七条（节选）　制造计量器具新产品，应当按照国家有关规定进行定型鉴定或者样机试验。
依指定依据办理
-/
def check_43fb2cfbb66b_7 : Rule := ⟨.basis, "制造计量器具新产品，", "按照国家有关规定", "进行定型鉴定或者样机试验"⟩
theorem rule_43fb2cfbb66b_7 (e : Evidence) :
    review check_43fb2cfbb66b_7 e = .complete ↔ fulfilled check_43fb2cfbb66b_7 e :=
  complete_iff check_43fb2cfbb66b_7 e
example : tests check_43fb2cfbb66b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十四条（节选）　法定计量检定机构应当定期将强制检定的计量器具的检定情况向当地市场监督管理部门报告。
周期办理
-/
def check_43fb2cfbb66b_14 : Rule := ⟨.period, "法定计量检定机构", "定期", "将强制检定的计量器具的检定情况向当地市场监督管理部门报告"⟩
theorem rule_43fb2cfbb66b_14 (e : Evidence) :
    review check_43fb2cfbb66b_14 e = .complete ↔ fulfilled check_43fb2cfbb66b_14 e :=
  complete_iff check_43fb2cfbb66b_14 e
example : tests check_43fb2cfbb66b_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十七条（节选）　经依法批准占用灌区内灌溉水源、水利工程设施的，以及占用灌溉农田造成灌排工程报废或者失去部分功能的，应当按照国家有关规定给予补偿。
依指定依据办理
-/
def check_8b6d3b098901_17 : Rule := ⟨.basis, "经依法批准占用灌区内灌溉水源、水利工程设施的，以及占用灌溉农田造成灌排工程报废或者失去部分功能的，", "按照国家有关规定", "给予补偿"⟩
theorem rule_8b6d3b098901_17 (e : Evidence) :
    review check_8b6d3b098901_17 e = .complete ↔ fulfilled check_8b6d3b098901_17 e :=
  complete_iff check_8b6d3b098901_17 e
example : tests check_8b6d3b098901_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第二十二条（节选）　因供水方的原因，无法正常供水，供水方应当及时采取补救措施；
及时办理
-/
def check_8b6d3b098901_22 : Rule := ⟨.time, "因供水方的原因，无法正常供水，供水方", "及时", "采取补救措施"⟩
theorem rule_8b6d3b098901_22 (e : Evidence) :
    review check_8b6d3b098901_22 e = .complete ↔ fulfilled check_8b6d3b098901_22 e :=
  complete_iff check_8b6d3b098901_22 e
example : tests check_8b6d3b098901_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第八条（节选）　县级以上人民政府及其有关部门对在遗体捐献工作中作出突出贡献的单位和个人，应当按照有关规定予以表彰、奖励。
依指定依据办理
-/
def check_81daaf1c6ef2_8 : Rule := ⟨.basis, "县级以上人民政府及其有关部门对在遗体捐献工作中作出突出贡献的单位和个人，", "按照有关规定", "予以表彰、奖励"⟩
theorem rule_81daaf1c6ef2_8 (e : Evidence) :
    review check_81daaf1c6ef2_8 e = .complete ↔ fulfilled check_81daaf1c6ef2_8 e :=
  complete_iff check_81daaf1c6ef2_8 e
example : tests check_81daaf1c6ef2_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第九条（节选）　省红十字会应当向社会公布本省遗体捐献登记机构的名称、地址、联系方式和工作时间。
社会公开
-/
def check_81daaf1c6ef2_9 : Rule := ⟨.publicNotice, "省红十字会", "向社会", "公布本省遗体捐献登记机构的名称、地址、联系方式和工作时间"⟩
theorem rule_81daaf1c6ef2_9 (e : Evidence) :
    review check_81daaf1c6ef2_9 e = .complete ↔ fulfilled check_81daaf1c6ef2_9 e :=
  complete_iff check_81daaf1c6ef2_9 e
example : tests check_81daaf1c6ef2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第二十五条（节选）　邮政企业应当免费办理查询，
免费办理
-/
def check_16f0dc247c9c_25 : Rule := ⟨.free, "邮政企业", "免费", "办理查询"⟩
theorem rule_16f0dc247c9c_25 (e : Evidence) :
    review check_16f0dc247c9c_25 e = .complete ↔ fulfilled check_16f0dc247c9c_25 e :=
  complete_iff check_16f0dc247c9c_25 e
example : tests check_16f0dc247c9c_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第四十九条（节选）　邮政企业、快递企业应当根据国家有关规定向邮政管理部门报告有关统计报表，
依指定依据办理
-/
def check_16f0dc247c9c_49 : Rule := ⟨.basis, "邮政企业、快递企业", "根据国家有关规定", "向邮政管理部门报告有关统计报表"⟩
theorem rule_16f0dc247c9c_49 (e : Evidence) :
    review check_16f0dc247c9c_49 e = .complete ↔ fulfilled check_16f0dc247c9c_49 e :=
  complete_iff check_16f0dc247c9c_49 e
example : tests check_16f0dc247c9c_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十一条（节选）　船舶所有人、经营人或者管理人和港口、码头、水上服务区、砂石装卸站以及船舶相关作业活动单位，应当按照国家和省有关规定配备污染防治设施、设备和器材，
依指定依据办理
-/
def check_9105903affcf_11 : Rule := ⟨.basis, "船舶所有人、经营人或者管理人和港口、码头、水上服务区、砂石装卸站以及船舶相关作业活动单位，", "按照国家和省有关规定", "配备污染防治设施、设备和器材"⟩
theorem rule_9105903affcf_11 (e : Evidence) :
    review check_9105903affcf_11 e = .complete ↔ fulfilled check_9105903affcf_11 e :=
  complete_iff check_9105903affcf_11 e
example : tests check_9105903affcf_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第十五条（节选）　核电站、水库大坝、特大桥梁、发射塔等重大建设工程应当根据国家有关规定设置强震动监测设施。
依指定依据办理
-/
def check_ee0c0e3e8790_15 : Rule := ⟨.basis, "核电站、水库大坝、特大桥梁、发射塔等重大建设工程", "根据国家有关规定", "设置强震动监测设施"⟩
theorem rule_ee0c0e3e8790_15 (e : Evidence) :
    review check_ee0c0e3e8790_15 e = .complete ↔ fulfilled check_ee0c0e3e8790_15 e :=
  complete_iff check_ee0c0e3e8790_15 e
example : tests check_ee0c0e3e8790_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第十九条（节选）　设区的市、县级人民政府负责管理地震工作的部门或者机构，必须及时核实、上报地震异常信息。
及时办理
-/
def check_ee0c0e3e8790_19 : Rule := ⟨.time, "设区的市、县级人民政府负责管理地震工作的部门或者机构，", "及时", "核实、上报地震异常信息"⟩
theorem rule_ee0c0e3e8790_19 (e : Evidence) :
    review check_ee0c0e3e8790_19 e = .complete ↔ fulfilled check_ee0c0e3e8790_19 e :=
  complete_iff check_ee0c0e3e8790_19 e
example : tests check_ee0c0e3e8790_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第三十三条（节选）　新闻媒体应当无偿开展地震灾害预防和应急、自救互救知识的公益宣传。
无偿办理
-/
def check_ee0c0e3e8790_33 : Rule := ⟨.free, "新闻媒体", "无偿", "开展地震灾害预防和应急、自救互救知识的公益宣传"⟩
theorem rule_ee0c0e3e8790_33 (e : Evidence) :
    review check_ee0c0e3e8790_33 e = .complete ↔ fulfilled check_ee0c0e3e8790_33 e :=
  complete_iff check_ee0c0e3e8790_33 e
example : tests check_ee0c0e3e8790_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第三十七条（节选）　交通运输、铁路、电力、通信等单位的值守人员应当按照地震应急预案的规定履行职责。
依指定依据办理
-/
def check_ee0c0e3e8790_37 : Rule := ⟨.basis, "交通运输、铁路、电力、通信等单位的值守人员", "按照地震应急预案的规定", "履行职责"⟩
theorem rule_ee0c0e3e8790_37 (e : Evidence) :
    review check_ee0c0e3e8790_37 e = .complete ↔ fulfilled check_ee0c0e3e8790_37 e :=
  complete_iff check_ee0c0e3e8790_37 e
example : tests check_ee0c0e3e8790_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四十一条（节选）　地震灾害发生后，省地震工作主管部门应当会同有关部门对现场地震灾害损失进行调查、评估，
会同办理
-/
def check_ee0c0e3e8790_41 : Rule := ⟨.joint, "地震灾害发生后，省地震工作主管部门", "会同有关部门", "对现场地震灾害损失进行调查、评估"⟩
theorem rule_ee0c0e3e8790_41 (e : Evidence) :
    review check_ee0c0e3e8790_41 e = .complete ↔ fulfilled check_ee0c0e3e8790_41 e :=
  complete_iff check_ee0c0e3e8790_41 e
example : tests check_ee0c0e3e8790_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四十六条（节选）　列入非物质文化遗产代表性项目名录的传统工艺、制作技艺和艺术表现方法以及其他技艺，属于国家秘密或者商业秘密的，应当按照国家有关法律、法规的规定采取相应的保密措施。
依指定依据办理
-/
def check_116bace29055_46 : Rule := ⟨.basis, "列入非物质文化遗产代表性项目名录的传统工艺、制作技艺和艺术表现方法以及其他技艺，属于国家秘密或者商业秘密的，", "按照国家有关法律、法规的规定", "采取相应的保密措施"⟩
theorem rule_116bace29055_46 (e : Evidence) :
    review check_116bace29055_46 e = .complete ↔ fulfilled check_116bace29055_46 e :=
  complete_iff check_116bace29055_46 e
example : tests check_116bace29055_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十三条（节选）　有关部门编制龙虎山和龟峰风景名胜区及其外围保护地带内的乡（镇）、村庄规划，应当书面征求龙虎山管委会或者龟峰管委会的意见。
书面方式
-/
def check_f49e4e0b1b01_13 : Rule := ⟨.written, "有关部门编制龙虎山和龟峰风景名胜区及其外围保护地带内的乡（镇）、村庄规划，", "书面", "征求龙虎山管委会或者龟峰管委会的意见"⟩
theorem rule_f49e4e0b1b01_13 (e : Evidence) :
    review check_f49e4e0b1b01_13 e = .complete ↔ fulfilled check_f49e4e0b1b01_13 e :=
  complete_iff check_f49e4e0b1b01_13 e
example : tests check_f49e4e0b1b01_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十二条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_f49e4e0b1b01_22 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_f49e4e0b1b01_22 (e : Evidence) :
    review check_f49e4e0b1b01_22 e = .complete ↔ fulfilled check_f49e4e0b1b01_22 e :=
  complete_iff check_f49e4e0b1b01_22 e
example : tests check_f49e4e0b1b01_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第三十条（节选）　龙虎山管委会和龟峰管委会应当会同有关部门加强对风景名胜区内环境卫生和食品卫生的监督管理，
会同办理
-/
def check_f49e4e0b1b01_30 : Rule := ⟨.joint, "龙虎山管委会和龟峰管委会", "会同有关部门", "加强对风景名胜区内环境卫生和食品卫生的监督管理"⟩
theorem rule_f49e4e0b1b01_30 (e : Evidence) :
    review check_f49e4e0b1b01_30 e = .complete ↔ fulfilled check_f49e4e0b1b01_30 e :=
  complete_iff check_f49e4e0b1b01_30 e
example : tests check_f49e4e0b1b01_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三十七条（节选）　省人民政府生态环境主管部门应当定期向社会公布鄱阳湖生态经济区水环境质量监测信息。
周期办理
-/
def check_ec50cc93b5b7_37 : Rule := ⟨.period, "省人民政府生态环境主管部门", "定期", "向社会公布鄱阳湖生态经济区水环境质量监测信息"⟩
theorem rule_ec50cc93b5b7_37 (e : Evidence) :
    review check_ec50cc93b5b7_37 e = .complete ↔ fulfilled check_ec50cc93b5b7_37 e :=
  complete_iff check_ec50cc93b5b7_37 e
example : tests check_ec50cc93b5b7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
