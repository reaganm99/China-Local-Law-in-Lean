import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第十八条（节选）　除法律、行政法规另有规定外，城市山体保护范围内原则上不得办理勘查和采矿许可，已批准许可的应当有序退出。
另有规定例外核对
-/
def check_01a0ac92ed24_18 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，城市山体保护范围内原则上不得办理勘查和采矿许可，已批准许可的应当有序退出", .law, [.administrative], false⟩
theorem rule_01a0ac92ed24_18 (e : Evidence) :
    review check_01a0ac92ed24_18 e = branch check_01a0ac92ed24_18 ↔ matched check_01a0ac92ed24_18 e :=
  branch_iff check_01a0ac92ed24_18 e
example : tests check_01a0ac92ed24_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十九条（节选）　违反本条例规定的不文明行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_1a007cf594d0_29 : Rule :=
  ⟨"违反本条例规定的不文明行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_1a007cf594d0_29 (e : Evidence) :
    review check_1a007cf594d0_29 e = branch check_1a007cf594d0_29 ↔ matched check_1a007cf594d0_29 e :=
  branch_iff check_1a007cf594d0_29 e
example : tests check_1a007cf594d0_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_25e421d70eb8_31 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_25e421d70eb8_31 (e : Evidence) :
    review check_25e421d70eb8_31 e = branch check_25e421d70eb8_31 ↔ matched check_25e421d70eb8_31 e :=
  branch_iff check_25e421d70eb8_31 e
example : tests check_25e421d70eb8_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第四十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_1b8a3df69929_44 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_1b8a3df69929_44 (e : Evidence) :
    review check_1b8a3df69929_44 e = branch check_1b8a3df69929_44 ↔ matched check_1b8a3df69929_44 e :=
  branch_iff check_1b8a3df69929_44 e
example : tests check_1b8a3df69929_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
