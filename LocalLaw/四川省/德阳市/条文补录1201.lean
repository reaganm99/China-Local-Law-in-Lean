import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第十三条（节选）　制定立法规划和年度立法计划，应当向社会公开征集立法选题和立法建议。
社会公开
-/
def check_bf0f55f0c6b3_13 : Rule := ⟨.publicNotice, "制定立法规划和年度立法计划，", "向社会", "公开征集立法选题和立法建议"⟩
theorem rule_bf0f55f0c6b3_13 (e : Evidence) :
    review check_bf0f55f0c6b3_13 e = .complete ↔ fulfilled check_bf0f55f0c6b3_13 e :=
  complete_iff check_bf0f55f0c6b3_13 e
example : tests check_bf0f55f0c6b3_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十四条（节选）　地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，应当及时在德阳市人民代表大会常务委员会公报、德阳人大网以及德阳日报上刊载。
及时办理
-/
def check_bf0f55f0c6b3_64 : Rule := ⟨.time, "地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，", "及时", "在德阳市人民代表大会常务委员会公报、德阳人大网以及德阳日报上刊载"⟩
theorem rule_bf0f55f0c6b3_64 (e : Evidence) :
    review check_bf0f55f0c6b3_64 e = .complete ↔ fulfilled check_bf0f55f0c6b3_64 e :=
  complete_iff check_bf0f55f0c6b3_64 e
example : tests check_bf0f55f0c6b3_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第四十二条（节选）　市和区（市、县）人民政府有关部门应当及时听取、分析研判市场主体的反映和诉求，
及时办理
-/
def check_493a3e7989c6_42 : Rule := ⟨.time, "市和区（市、县）人民政府有关部门", "及时", "听取、分析研判市场主体的反映和诉求"⟩
theorem rule_493a3e7989c6_42 (e : Evidence) :
    review check_493a3e7989c6_42 e = .complete ↔ fulfilled check_493a3e7989c6_42 e :=
  complete_iff check_493a3e7989c6_42 e
example : tests check_493a3e7989c6_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三十三条（节选）　从事畜禽养殖活动的，应当及时对畜禽粪便和尸体进行收集、清运和无害化处置，
及时办理
-/
def check_2f28138581ab_33 : Rule := ⟨.time, "从事畜禽养殖活动的，", "及时", "对畜禽粪便和尸体进行收集、清运和无害化处置"⟩
theorem rule_2f28138581ab_33 (e : Evidence) :
    review check_2f28138581ab_33 e = .complete ↔ fulfilled check_2f28138581ab_33 e :=
  complete_iff check_2f28138581ab_33 e
example : tests check_2f28138581ab_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第二十三条（节选）　共有部分收益应当及时纳入业主共有资金管理，
及时办理
-/
def check_aaa98b92eee5_23 : Rule := ⟨.time, "共有部分收益", "及时", "纳入业主共有资金管理"⟩
theorem rule_aaa98b92eee5_23 (e : Evidence) :
    review check_aaa98b92eee5_23 e = .complete ↔ fulfilled check_aaa98b92eee5_23 e :=
  complete_iff check_aaa98b92eee5_23 e
example : tests check_aaa98b92eee5_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第十二条（节选）　市、县（市、区）人民政府文化主管部门应当定期对保护单位、代表性传承人履行职责和义务情况进行检查、评估、考核，
周期办理
-/
def check_2ce8be850ce8_12 : Rule := ⟨.period, "市、县（市、区）人民政府文化主管部门", "定期", "对保护单位、代表性传承人履行职责和义务情况进行检查、评估、考核"⟩
theorem rule_2ce8be850ce8_12 (e : Evidence) :
    review check_2ce8be850ce8_12 e = .complete ↔ fulfilled check_2ce8be850ce8_12 e :=
  complete_iff check_2ce8be850ce8_12 e
example : tests check_2ce8be850ce8_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
