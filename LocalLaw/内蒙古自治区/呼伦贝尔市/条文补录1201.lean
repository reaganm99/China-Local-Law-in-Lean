import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第十四条（节选）　在保护区内从事科学研究、教学实习、标本采集等活动的单位和个人，应当及时清理活动产生的垃圾，
及时办理
-/
def check_f3c4a32e9515_14 : Rule := ⟨.time, "在保护区内从事科学研究、教学实习、标本采集等活动的单位和个人，", "及时", "清理活动产生的垃圾"⟩
theorem rule_f3c4a32e9515_14 (e : Evidence) :
    review check_f3c4a32e9515_14 e = .complete ↔ fulfilled check_f3c4a32e9515_14 e :=
  complete_iff check_f3c4a32e9515_14 e
example : tests check_f3c4a32e9515_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第十一条（节选）　市、旗（市、区）人民政府以及有关部门、苏木乡镇人民政府和街道办事处对相关投诉和举报，应当及时进行处理。
及时办理
-/
def check_52afc730ab25_11 : Rule := ⟨.time, "市、旗（市、区）人民政府以及有关部门、苏木乡镇人民政府和街道办事处对相关投诉和举报，", "及时", "进行处理"⟩
theorem rule_52afc730ab25_11 (e : Evidence) :
    review check_52afc730ab25_11 e = .complete ↔ fulfilled check_52afc730ab25_11 e :=
  complete_iff check_52afc730ab25_11 e
example : tests check_52afc730ab25_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第二十条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_3802efd37c2e_20 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_3802efd37c2e_20 (e : Evidence) :
    review check_3802efd37c2e_20 e = .complete ↔ fulfilled check_3802efd37c2e_20 e :=
  complete_iff check_3802efd37c2e_20 e
example : tests check_3802efd37c2e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第二十一条（节选）　对疑似患有狂犬病的犬只，养犬人应当立即采取隔离等控制措施，
立即办理
-/
def check_3802efd37c2e_21 : Rule := ⟨.time, "对疑似患有狂犬病的犬只，养犬人", "立即", "采取隔离等控制措施"⟩
theorem rule_3802efd37c2e_21 (e : Evidence) :
    review check_3802efd37c2e_21 e = .complete ↔ fulfilled check_3802efd37c2e_21 e :=
  complete_iff check_3802efd37c2e_21 e
example : tests check_3802efd37c2e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第十五条（节选）　主要街道两侧和景观区域内的建（构）筑物和其他设施的所有者、使用者或者管理者应当定期对建（构）筑物和其他设施进行整修、清洗或者粉刷。
周期办理
-/
def check_9b3e344dd748_15 : Rule := ⟨.period, "主要街道两侧和景观区域内的建（构）筑物和其他设施的所有者、使用者或者管理者", "定期", "对建（构）筑物和其他设施进行整修、清洗或者粉刷"⟩
theorem rule_9b3e344dd748_15 (e : Evidence) :
    review check_9b3e344dd748_15 e = .complete ↔ fulfilled check_9b3e344dd748_15 e :=
  complete_iff check_9b3e344dd748_15 e
example : tests check_9b3e344dd748_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第二十条（节选）　设置单位和个人应当定期维修、更新，
周期办理
-/
def check_9b3e344dd748_20 : Rule := ⟨.period, "设置单位和个人", "定期", "维修、更新"⟩
theorem rule_9b3e344dd748_20 (e : Evidence) :
    review check_9b3e344dd748_20 e = .complete ↔ fulfilled check_9b3e344dd748_20 e :=
  complete_iff check_9b3e344dd748_20 e
example : tests check_9b3e344dd748_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第八条（节选）　市、旗（市、区）人民政府城镇绿化主管部门应当会同自然资源主管部门组织编制本行政区域城镇绿地系统规划，
会同办理
-/
def check_716b915a4f5e_8 : Rule := ⟨.joint, "市、旗（市、区）人民政府城镇绿化主管部门", "会同自然资源主管部门", "组织编制本行政区域城镇绿地系统规划"⟩
theorem rule_716b915a4f5e_8 (e : Evidence) :
    review check_716b915a4f5e_8 e = .complete ↔ fulfilled check_716b915a4f5e_8 e :=
  complete_iff check_716b915a4f5e_8 e
example : tests check_716b915a4f5e_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第二十三条（节选）　畜禽养殖场、养殖小区、屠宰场应当及时对污水、畜禽粪便和尸体等进行收集、贮存、清运、无害化处理和综合利用，
及时办理
-/
def check_41f11edd2e60_23 : Rule := ⟨.time, "畜禽养殖场、养殖小区、屠宰场", "及时", "对污水、畜禽粪便和尸体等进行收集、贮存、清运、无害化处理和综合利用"⟩
theorem rule_41f11edd2e60_23 (e : Evidence) :
    review check_41f11edd2e60_23 e = .complete ↔ fulfilled check_41f11edd2e60_23 e :=
  complete_iff check_41f11edd2e60_23 e
example : tests check_41f11edd2e60_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第十一条（节选）　市、旗（市、区）人民政府以及有关部门、苏木乡镇人民政府和街道办事处对相关投诉和举报，应当及时进行处理。
及时办理
-/
def check_d0747b4b4e1d_11 : Rule := ⟨.time, "市、旗（市、区）人民政府以及有关部门、苏木乡镇人民政府和街道办事处对相关投诉和举报，", "及时", "进行处理"⟩
theorem rule_d0747b4b4e1d_11 (e : Evidence) :
    review check_d0747b4b4e1d_11 e = .complete ↔ fulfilled check_d0747b4b4e1d_11 e :=
  complete_iff check_d0747b4b4e1d_11 e
example : tests check_d0747b4b4e1d_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第八条（节选）　市人民政府林业和草原主管部门对保护樟子松及其生存环境做出显著成绩的组织和个人，应当按照国家和自治区有关规定给予表彰和奖励。
依指定依据办理
-/
def check_4df1c9f4b6f0_8 : Rule := ⟨.basis, "市人民政府林业和草原主管部门对保护樟子松及其生存环境做出显著成绩的组织和个人，", "按照国家和自治区有关规定", "给予表彰和奖励"⟩
theorem rule_4df1c9f4b6f0_8 (e : Evidence) :
    review check_4df1c9f4b6f0_8 e = .complete ↔ fulfilled check_4df1c9f4b6f0_8 e :=
  complete_iff check_4df1c9f4b6f0_8 e
example : tests check_4df1c9f4b6f0_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第二十九条（节选）　市、旗（市、区）人民政府市场监督管理部门应当每年制定安全监督检查计划，
逐年办理
-/
def check_cfd7fc1dd184_29 : Rule := ⟨.period, "市、旗（市、区）人民政府市场监督管理部门", "每年", "制定安全监督检查计划"⟩
theorem rule_cfd7fc1dd184_29 (e : Evidence) :
    review check_cfd7fc1dd184_29 e = .complete ↔ fulfilled check_cfd7fc1dd184_29 e :=
  complete_iff check_cfd7fc1dd184_29 e
example : tests check_cfd7fc1dd184_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十六条（节选）　旗（市、区）人民政府市场监督管理部门在接到电梯事故报告后，应当及时到达现场核实有关情况，
及时办理
-/
def check_cfd7fc1dd184_36 : Rule := ⟨.time, "旗（市、区）人民政府市场监督管理部门在接到电梯事故报告后，", "及时", "到达现场核实有关情况"⟩
theorem rule_cfd7fc1dd184_36 (e : Evidence) :
    review check_cfd7fc1dd184_36 e = .complete ↔ fulfilled check_cfd7fc1dd184_36 e :=
  complete_iff check_cfd7fc1dd184_36 e
example : tests check_cfd7fc1dd184_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第二十二条（节选）　尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后，采矿权人应当按照国家有关环境保护等规定进行封场，
依指定依据办理
-/
def check_9440267c77ff_22 : Rule := ⟨.basis, "尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后，采矿权人", "按照国家有关环境保护等规定", "进行封场"⟩
theorem rule_9440267c77ff_22 (e : Evidence) :
    review check_9440267c77ff_22 e = .complete ↔ fulfilled check_9440267c77ff_22 e :=
  complete_iff check_9440267c77ff_22 e
example : tests check_9440267c77ff_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第二十条（节选）　集中式饮用水水源发生水污染事故或者发生其他可能影响饮用水安全的突发性事件，所在地人民政府及相关部门应当立即启动相应应急预案，
立即办理
-/
def check_0e6a442b04a8_20 : Rule := ⟨.time, "集中式饮用水水源发生水污染事故或者发生其他可能影响饮用水安全的突发性事件，所在地人民政府及相关部门", "立即", "启动相应应急预案"⟩
theorem rule_0e6a442b04a8_20 (e : Evidence) :
    review check_0e6a442b04a8_20 e = .complete ↔ fulfilled check_0e6a442b04a8_20 e :=
  complete_iff check_0e6a442b04a8_20 e
example : tests check_0e6a442b04a8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第二十四条（节选）　集中式饮用水水源保护区内的各级河（湖）长，应当按照有关规定组织领导辖区内集中式饮用水水源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作，
依指定依据办理
-/
def check_0e6a442b04a8_24 : Rule := ⟨.basis, "集中式饮用水水源保护区内的各级河（湖）长，", "按照有关规定", "组织领导辖区内集中式饮用水水源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作"⟩
theorem rule_0e6a442b04a8_24 (e : Evidence) :
    review check_0e6a442b04a8_24 e = .complete ↔ fulfilled check_0e6a442b04a8_24 e :=
  complete_iff check_0e6a442b04a8_24 e
example : tests check_0e6a442b04a8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第二十三条（节选）　市级、旗（市、区）级非物质文化遗产代表性传承人应当每年向同级文化主管部门提交传承情况报告。
逐年办理
-/
def check_091e3df74af0_23 : Rule := ⟨.period, "市级、旗（市、区）级非物质文化遗产代表性传承人", "每年", "向同级文化主管部门提交传承情况报告"⟩
theorem rule_091e3df74af0_23 (e : Evidence) :
    review check_091e3df74af0_23 e = .complete ↔ fulfilled check_091e3df74af0_23 e :=
  complete_iff check_091e3df74af0_23 e
example : tests check_091e3df74af0_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
