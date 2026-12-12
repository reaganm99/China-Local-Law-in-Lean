import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、规划引领、因地制宜、统筹推进、政府引导、社会参与的原则，
同一记录办理事项核对
-/
def check_1c53010df2f2_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、规划引领、因地制宜、统筹推进、政府引导、社会参与的原则"⟩
theorem rule_1c53010df2f2_3 (e : Evidence) :
    review check_1c53010df2f2_3 e = .matched ↔ backed check_1c53010df2f2_3 e :=
  matched_iff check_1c53010df2f2_3 e
example : tests check_1c53010df2f2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第四条（节选）　流域保护应当遵循生态优先、绿色发展，
同一记录办理事项核对
-/
def check_97c124674c42_4 : Rule :=
  ⟨"流域保护应当", false, .actFollow, "生态优先、绿色发展"⟩
theorem rule_97c124674c42_4 (e : Evidence) :
    review check_97c124674c42_4 e = .matched ↔ backed check_97c124674c42_4 e :=
  matched_iff check_97c124674c42_4 e
example : tests check_97c124674c42_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第九条（节选）　市人民政府应当建立健全流域生态保护补偿机制，
同一记录办理事项核对
-/
def check_97c124674c42_9 : Rule :=
  ⟨"市人民政府应当", false, .actBuildAndImprove, "流域生态保护补偿机制"⟩
theorem rule_97c124674c42_9 (e : Evidence) :
    review check_97c124674c42_9 e = .matched ↔ backed check_97c124674c42_9 e :=
  matched_iff check_97c124674c42_9 e
example : tests check_97c124674c42_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
