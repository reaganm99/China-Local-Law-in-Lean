import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第二十八条（节选）　市人民政府法制工作机构应当及时跟踪了解市人民政府各部门落实立法计划的情况，
及时办理
-/
def check_11d725c005da_28 : Rule := ⟨.time, "市人民政府法制工作机构", "及时", "跟踪了解市人民政府各部门落实立法计划的情况"⟩
theorem rule_11d725c005da_28 (e : Evidence) :
    review check_11d725c005da_28 e = .complete ↔ fulfilled check_11d725c005da_28 e :=
  complete_iff check_11d725c005da_28 e
example : tests check_11d725c005da_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第七十六条（节选）　地方性法规公布后，法规文本以及草案的说明、修改情况的汇报、审议结果的报告等，应当及时在常务委员会公报、市人民代表大会常务委员会网站、市人民政府网站以及《大庆日报》等媒体上刊载。
及时办理
-/
def check_11d725c005da_76 : Rule := ⟨.time, "地方性法规公布后，法规文本以及草案的说明、修改情况的汇报、审议结果的报告等，", "及时", "在常务委员会公报、市人民代表大会常务委员会网站、市人民政府网站以及《大庆日报》等媒体上刊载"⟩
theorem rule_11d725c005da_76 (e : Evidence) :
    review check_11d725c005da_76 e = .complete ↔ fulfilled check_11d725c005da_76 e :=
  complete_iff check_11d725c005da_76 e
example : tests check_11d725c005da_76 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第九条（节选）　市人民政府及其有关部门编制涉及安肇新河流域治理与保护等规划、标准，应当书面征求绥化市人民政府及其有关部门的意见。
书面方式
-/
def check_f29a83a2fd30_9 : Rule := ⟨.written, "市人民政府及其有关部门编制涉及安肇新河流域治理与保护等规划、标准，", "书面", "征求绥化市人民政府及其有关部门的意见"⟩
theorem rule_f29a83a2fd30_9 (e : Evidence) :
    review check_f29a83a2fd30_9 e = .complete ↔ fulfilled check_f29a83a2fd30_9 e :=
  complete_iff check_f29a83a2fd30_9 e
example : tests check_f29a83a2fd30_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第十三条（节选）　市、县（区）人民政府及其有关部门对绥化市同级人民政府及其有关部门书面提出的协助执法请求，应当及时办理并书面告知办理结果。
及时办理
-/
def check_f29a83a2fd30_13 : Rule := ⟨.time, "市、县（区）人民政府及其有关部门对绥化市同级人民政府及其有关部门书面提出的协助执法请求，", "及时", "办理并书面告知办理结果"⟩
theorem rule_f29a83a2fd30_13 (e : Evidence) :
    review check_f29a83a2fd30_13 e = .complete ↔ fulfilled check_f29a83a2fd30_13 e :=
  complete_iff check_f29a83a2fd30_13 e
example : tests check_f29a83a2fd30_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二十三条（节选）　市、县（区）人民政府城镇排水与污水处理主管部门应当定期组织对雨水管网、污水管网进行排查；
周期办理
-/
def check_f29a83a2fd30_23 : Rule := ⟨.period, "市、县（区）人民政府城镇排水与污水处理主管部门", "定期", "组织对雨水管网、污水管网进行排查"⟩
theorem rule_f29a83a2fd30_23 (e : Evidence) :
    review check_f29a83a2fd30_23 e = .complete ↔ fulfilled check_f29a83a2fd30_23 e :=
  complete_iff check_f29a83a2fd30_23 e
example : tests check_f29a83a2fd30_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二十九条（节选）　市、县（区）人民政府应当定期组织对安肇新河流域内的相关水域及沿岸的垃圾进行打捞、清运和无害化处理。
周期办理
-/
def check_f29a83a2fd30_29 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "组织对安肇新河流域内的相关水域及沿岸的垃圾进行打捞、清运和无害化处理"⟩
theorem rule_f29a83a2fd30_29 (e : Evidence) :
    review check_f29a83a2fd30_29 e = .complete ↔ fulfilled check_f29a83a2fd30_29 e :=
  complete_iff check_f29a83a2fd30_29 e
example : tests check_f29a83a2fd30_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第十三条（节选）　确需改变使用性质或者缩小使用范围的，需经原审批机关批准，原审批机关批准后应当及时函告城市管理部门。
及时办理
-/
def check_ca3aba27e2bb_13 : Rule := ⟨.time, "确需改变使用性质或者缩小使用范围的，需经原审批机关批准，原审批机关批准后", "及时", "函告城市管理部门"⟩
theorem rule_ca3aba27e2bb_13 (e : Evidence) :
    review check_ca3aba27e2bb_13 e = .complete ↔ fulfilled check_ca3aba27e2bb_13 e :=
  complete_iff check_ca3aba27e2bb_13 e
example : tests check_ca3aba27e2bb_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
