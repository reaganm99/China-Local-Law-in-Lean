import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_1df13cb0f7ea_40 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_1df13cb0f7ea_40 (e : Evidence) :
    review check_1df13cb0f7ea_40 e = branch check_1df13cb0f7ea_40 ↔ matched check_1df13cb0f7ea_40 e :=
  branch_iff check_1df13cb0f7ea_40 e
example : tests check_1df13cb0f7ea_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_8a2ee72a6d2a_31 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_8a2ee72a6d2a_31 (e : Evidence) :
    review check_8a2ee72a6d2a_31 e = branch check_8a2ee72a6d2a_31 ↔ matched check_8a2ee72a6d2a_31 e :=
  branch_iff check_8a2ee72a6d2a_31 e
example : tests check_8a2ee72a6d2a_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b5f1390bb0a3_30 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b5f1390bb0a3_30 (e : Evidence) :
    review check_b5f1390bb0a3_30 e = branch check_b5f1390bb0a3_30 ↔ matched check_b5f1390bb0a3_30 e :=
  branch_iff check_b5f1390bb0a3_30 e
example : tests check_b5f1390bb0a3_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b3860ac16f17_20 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b3860ac16f17_20 (e : Evidence) :
    review check_b3860ac16f17_20 e = branch check_b3860ac16f17_20 ↔ matched check_b3860ac16f17_20 e :=
  branch_iff check_b3860ac16f17_20 e
example : tests check_b3860ac16f17_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第十四条（节选）　禁止在机动车上使用影响交通安全的光电设备、高音喇叭、大功率音响，或者安装遮阳（雨）伞（蓬）及其固定支架等装置，法律法规另有规定的除外。
另有规定例外核对
-/
def check_5d7f81370d13_14 : Rule :=
  ⟨"禁止在机动车上使用影响交通安全的光电设备、高音喇叭、大功率音响，或者安装遮阳（雨）伞（蓬）及其固定支架等装置，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_5d7f81370d13_14 (e : Evidence) :
    review check_5d7f81370d13_14 e = branch check_5d7f81370d13_14 ↔ matched check_5d7f81370d13_14 e :=
  branch_iff check_5d7f81370d13_14 e
example : tests check_5d7f81370d13_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_5d7f81370d13_62 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_5d7f81370d13_62 (e : Evidence) :
    review check_5d7f81370d13_62 e = branch check_5d7f81370d13_62 ↔ matched check_5d7f81370d13_62 e :=
  branch_iff check_5d7f81370d13_62 e
example : tests check_5d7f81370d13_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
