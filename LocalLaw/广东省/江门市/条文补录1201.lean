import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第二十四条（节选）　发现属于其他部门负责查处的违法行为的，应当及时通报、移交有关材料并形成记录备查，
及时办理
-/
def check_acdd724711be_24 : Rule := ⟨.time, "发现属于其他部门负责查处的违法行为的，", "及时", "通报、移交有关材料并形成记录备查"⟩
theorem rule_acdd724711be_24 (e : Evidence) :
    review check_acdd724711be_24 e = .complete ↔ fulfilled check_acdd724711be_24 e :=
  complete_iff check_acdd724711be_24 e
example : tests check_acdd724711be_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第十九条（节选）　所有人或者管理人应当定期检查城市道路、公共广场以及其他公共场所设置的各种井盖、沟盖，
周期办理
-/
def check_d5a316941c3b_19 : Rule := ⟨.period, "所有人或者管理人", "定期", "检查城市道路、公共广场以及其他公共场所设置的各种井盖、沟盖"⟩
theorem rule_d5a316941c3b_19 (e : Evidence) :
    review check_d5a316941c3b_19 e = .complete ↔ fulfilled check_d5a316941c3b_19 e :=
  complete_iff check_d5a316941c3b_19 e
example : tests check_d5a316941c3b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第七条（节选）　市、区人民政府应当每年向本级人民代表大会常务委员会报告山体保护工作情况，
逐年办理
-/
def check_9579775e6cac_7 : Rule := ⟨.period, "市、区人民政府", "每年", "向本级人民代表大会常务委员会报告山体保护工作情况"⟩
theorem rule_9579775e6cac_7 (e : Evidence) :
    review check_9579775e6cac_7 e = .complete ↔ fulfilled check_9579775e6cac_7 e :=
  complete_iff check_9579775e6cac_7 e
example : tests check_9579775e6cac_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第三十四条（节选）　招牌污渍明显、缺笔少划、残旧破损的，设置人应当及时修复、更换。
及时办理
-/
def check_4b2525276af1_34 : Rule := ⟨.time, "招牌污渍明显、缺笔少划、残旧破损的，设置人", "及时", "修复、更换"⟩
theorem rule_4b2525276af1_34 (e : Evidence) :
    review check_4b2525276af1_34 e = .complete ↔ fulfilled check_4b2525276af1_34 e :=
  complete_iff check_4b2525276af1_34 e
example : tests check_4b2525276af1_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第十五条（节选）　建（构）筑物拆除后的待建工地应当及时移交建设工程施工单位；
及时办理
-/
def check_03891d383d89_15 : Rule := ⟨.time, "建（构）筑物拆除后的待建工地", "及时", "移交建设工程施工单位"⟩
theorem rule_03891d383d89_15 (e : Evidence) :
    review check_03891d383d89_15 e = .complete ↔ fulfilled check_03891d383d89_15 e :=
  complete_iff check_03891d383d89_15 e
example : tests check_03891d383d89_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第二十条（节选）　负责道路养护和保洁作业的单位应当及时清扫道路遗撒物，
及时办理
-/
def check_03891d383d89_20 : Rule := ⟨.time, "负责道路养护和保洁作业的单位", "及时", "清扫道路遗撒物"⟩
theorem rule_03891d383d89_20 (e : Evidence) :
    review check_03891d383d89_20 e = .complete ↔ fulfilled check_03891d383d89_20 e :=
  complete_iff check_03891d383d89_20 e
example : tests check_03891d383d89_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十六条（节选）　大型群众性活动、大型水上水下活动、远洋渔业作业的组织者或者承办者应当及时获取气象预报和气象灾害预警信息，
及时办理
-/
def check_253c90111840_16 : Rule := ⟨.time, "大型群众性活动、大型水上水下活动、远洋渔业作业的组织者或者承办者", "及时", "获取气象预报和气象灾害预警信息"⟩
theorem rule_253c90111840_16 (e : Evidence) :
    review check_253c90111840_16 e = .complete ↔ fulfilled check_253c90111840_16 e :=
  complete_iff check_253c90111840_16 e
example : tests check_253c90111840_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第二十二条（节选）　相关部门在日常监督检查工作中，发现雷电防护装置检测报告不具有对应检测标识的，应当及时通报给气象主管机构。
及时办理
-/
def check_253c90111840_22 : Rule := ⟨.time, "相关部门在日常监督检查工作中，发现雷电防护装置检测报告不具有对应检测标识的，", "及时", "通报给气象主管机构"⟩
theorem rule_253c90111840_22 (e : Evidence) :
    review check_253c90111840_22 e = .complete ↔ fulfilled check_253c90111840_22 e :=
  complete_iff check_253c90111840_22 e
example : tests check_253c90111840_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第二十七条（节选）　气象主管机构所属气象台站应当及时向社会发布灾害性天气警报和气象灾害预警信号，
及时办理
-/
def check_253c90111840_27 : Rule := ⟨.time, "气象主管机构所属气象台站", "及时", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_253c90111840_27 (e : Evidence) :
    review check_253c90111840_27 e = .complete ↔ fulfilled check_253c90111840_27 e :=
  complete_iff check_253c90111840_27 e
example : tests check_253c90111840_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十二条（节选）　气象灾害预警信号更新或者解除时，气象主管机构所属气象台站应当及时向社会公布并通知相关部门和单位。
及时办理
-/
def check_253c90111840_32 : Rule := ⟨.time, "气象灾害预警信号更新或者解除时，气象主管机构所属气象台站", "及时", "向社会公布并通知相关部门和单位"⟩
theorem rule_253c90111840_32 (e : Evidence) :
    review check_253c90111840_32 e = .complete ↔ fulfilled check_253c90111840_32 e :=
  complete_iff check_253c90111840_32 e
example : tests check_253c90111840_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
