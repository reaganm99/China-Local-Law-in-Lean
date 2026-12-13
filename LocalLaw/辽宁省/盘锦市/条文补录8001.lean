import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第二条（节选）　港澳台居民、华侨和外国人的殡葬活动及其管理，国家和省另有规定的从其规定。
另有规定援引核对
-/
def check_dad7e0fe9aa0_2 : Rule :=
  ⟨"港澳台居民、华侨和外国人的殡葬活动及其管理，", "国家和省另有规定", "的从其规定", .stateProvince, [], true⟩
theorem rule_dad7e0fe9aa0_2 (e : Evidence) :
    review check_dad7e0fe9aa0_2 e = branch check_dad7e0fe9aa0_2 ↔ matched check_dad7e0fe9aa0_2 e :=
  branch_iff check_dad7e0fe9aa0_2 e
example : tests check_dad7e0fe9aa0_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第二十三条（节选）　凡在本市行政区域内死亡的人员，遗体应当在本地殡仪馆火化，禁止土葬，国家另有规定的除外。
另有规定例外核对
-/
def check_dad7e0fe9aa0_23 : Rule :=
  ⟨"凡在本市行政区域内死亡的人员，遗体应当在本地殡仪馆火化，禁止土葬，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_dad7e0fe9aa0_23 (e : Evidence) :
    review check_dad7e0fe9aa0_23 e = branch check_dad7e0fe9aa0_23 ↔ matched check_dad7e0fe9aa0_23 e :=
  branch_iff check_dad7e0fe9aa0_23 e
example : tests check_dad7e0fe9aa0_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_5f91d40d7d95_34 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_5f91d40d7d95_34 (e : Evidence) :
    review check_5f91d40d7d95_34 e = branch check_5f91d40d7d95_34 ↔ matched check_5f91d40d7d95_34 e :=
  branch_iff check_5f91d40d7d95_34 e
example : tests check_5f91d40d7d95_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第三十七条（节选）　违反本条例规定的其他行为,法律、法规已有处罚规定的,从其规定。
另有规定援引核对
-/
def check_53638b5fc022_37 : Rule :=
  ⟨"违反本条例规定的其他行为,", "法律、法规已有处罚规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_53638b5fc022_37 (e : Evidence) :
    review check_53638b5fc022_37 e = branch check_53638b5fc022_37 ↔ matched check_53638b5fc022_37 e :=
  branch_iff check_53638b5fc022_37 e
example : tests check_53638b5fc022_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
