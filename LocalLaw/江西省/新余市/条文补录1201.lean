import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第六条（节选）　市、县（区）人民政府水行政主管部门应当会同有关部门编制城市供水专项规划、农村供水发展规划，
会同办理
-/
def check_869dfc596e89_6 : Rule := ⟨.joint, "市、县（区）人民政府水行政主管部门", "会同有关部门", "编制城市供水专项规划、农村供水发展规划"⟩
theorem rule_869dfc596e89_6 (e : Evidence) :
    review check_869dfc596e89_6 e = .complete ↔ fulfilled check_869dfc596e89_6 e :=
  complete_iff check_869dfc596e89_6 e
example : tests check_869dfc596e89_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第九条（节选）　发现因环境污染或者其他突发事件造成供水水源水质污染的，应当及时启动应急预案，
及时办理
-/
def check_869dfc596e89_9 : Rule := ⟨.time, "发现因环境污染或者其他突发事件造成供水水源水质污染的，", "及时", "启动应急预案"⟩
theorem rule_869dfc596e89_9 (e : Evidence) :
    review check_869dfc596e89_9 e = .complete ↔ fulfilled check_869dfc596e89_9 e :=
  complete_iff check_869dfc596e89_9 e
example : tests check_869dfc596e89_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第十二条（节选）　市、县（区）人民政府水行政主管部门应当会同有关部门划定城乡供水设施的安全保护范围，
会同办理
-/
def check_869dfc596e89_12 : Rule := ⟨.joint, "市、县（区）人民政府水行政主管部门", "会同有关部门", "划定城乡供水设施的安全保护范围"⟩
theorem rule_869dfc596e89_12 (e : Evidence) :
    review check_869dfc596e89_12 e = .complete ↔ fulfilled check_869dfc596e89_12 e :=
  complete_iff check_869dfc596e89_12 e
example : tests check_869dfc596e89_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第二十八条（节选）　有关单位对投诉、举报事项应当及时处理并反馈，
及时办理
-/
def check_433548f44201_28 : Rule := ⟨.time, "有关单位对投诉、举报事项", "及时", "处理并反馈"⟩
theorem rule_433548f44201_28 (e : Evidence) :
    review check_433548f44201_28 e = .complete ↔ fulfilled check_433548f44201_28 e :=
  complete_iff check_433548f44201_28 e
example : tests check_433548f44201_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第十四条（节选）　负责畜禽养殖废弃物综合利用和无害化处理的第三方处理机构应当及时对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运，
及时办理
-/
def check_bbfb52fcf1b7_14 : Rule := ⟨.time, "负责畜禽养殖废弃物综合利用和无害化处理的第三方处理机构", "及时", "对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运"⟩
theorem rule_bbfb52fcf1b7_14 (e : Evidence) :
    review check_bbfb52fcf1b7_14 e = .complete ↔ fulfilled check_bbfb52fcf1b7_14 e :=
  complete_iff check_bbfb52fcf1b7_14 e
example : tests check_bbfb52fcf1b7_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第五十八条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的部门应当及时对地方性法规进行检查，
及时办理
-/
def check_f74f5f7998ea_58 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的部门", "及时", "对地方性法规进行检查"⟩
theorem rule_f74f5f7998ea_58 (e : Evidence) :
    review check_f74f5f7998ea_58 e = .complete ↔ fulfilled check_f74f5f7998ea_58 e :=
  complete_iff check_f74f5f7998ea_58 e
example : tests check_f74f5f7998ea_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
