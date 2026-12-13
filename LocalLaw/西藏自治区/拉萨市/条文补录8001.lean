import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十六条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_d487ee24f5d7_16 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_d487ee24f5d7_16 (e : Evidence) :
    review check_d487ee24f5d7_16 e = branch check_d487ee24f5d7_16 ↔ matched check_d487ee24f5d7_16 e :=
  branch_iff check_d487ee24f5d7_16 e
example : tests check_d487ee24f5d7_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已作出处罚规定的，按照其规定执行。
另有规定援引核对
-/
def check_debea8418514_18 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已作出处罚规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_debea8418514_18 (e : Evidence) :
    review check_debea8418514_18 e = branch check_debea8418514_18 ↔ matched check_debea8418514_18 e :=
  branch_iff check_debea8418514_18 e
example : tests check_debea8418514_18 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第二十七条（节选）　对违反本条例规定的行为，国家有关法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_aab9b8466081_27 : Rule :=
  ⟨"对违反本条例规定的行为，", "国家有关法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_aab9b8466081_27 (e : Evidence) :
    review check_aab9b8466081_27 e = branch check_aab9b8466081_27 ↔ matched check_aab9b8466081_27 e :=
  branch_iff check_aab9b8466081_27 e
example : tests check_aab9b8466081_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
