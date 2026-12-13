import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第九条（节选）　除法律另有规定外，招标投标、政府采购等公共资源交易不得有限制或者排斥民营经济组织的行为。
另有规定例外核对
-/
def check_f29c50d73e8b_9 : Rule :=
  ⟨"除", "法律另有规定", "外，招标投标、政府采购等公共资源交易不得有限制或者排斥民营经济组织的行为", .law, [], false⟩
theorem rule_f29c50d73e8b_9 (e : Evidence) :
    review check_f29c50d73e8b_9 e = branch check_f29c50d73e8b_9 ↔ matched check_f29c50d73e8b_9 e :=
  branch_iff check_f29c50d73e8b_9 e
example : tests check_f29c50d73e8b_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第十三条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_f29c50d73e8b_13 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_f29c50d73e8b_13 (e : Evidence) :
    review check_f29c50d73e8b_13 e = branch check_f29c50d73e8b_13 ↔ matched check_f29c50d73e8b_13 e :=
  branch_iff check_f29c50d73e8b_13 e
example : tests check_f29c50d73e8b_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第三十九条（节选）　违反本条例第二章规定的不文明行为，法律、法规、规章已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_1af973c245bb_39 : Rule :=
  ⟨"违反本条例第二章规定的不文明行为，", "法律、法规、规章已有处罚规定", "的，从其规定", .law, [.regulation, .rules], true⟩
theorem rule_1af973c245bb_39 (e : Evidence) :
    review check_1af973c245bb_39 e = branch check_1af973c245bb_39 ↔ matched check_1af973c245bb_39 e :=
  branch_iff check_1af973c245bb_39 e
example : tests check_1af973c245bb_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
