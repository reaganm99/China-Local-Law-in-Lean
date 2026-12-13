import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_30107d6f4044_49 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_30107d6f4044_49 (e : Evidence) :
    review check_30107d6f4044_49 e = branch check_30107d6f4044_49 ↔ matched check_30107d6f4044_49 e :=
  branch_iff check_30107d6f4044_49 e
example : tests check_30107d6f4044_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十八条（节选）　违反本条例规定的不文明行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_b9227ab85a19_28 : Rule :=
  ⟨"违反本条例规定的不文明行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_b9227ab85a19_28 (e : Evidence) :
    review check_b9227ab85a19_28 e = branch check_b9227ab85a19_28 ↔ matched check_b9227ab85a19_28 e :=
  branch_iff check_b9227ab85a19_28 e
example : tests check_b9227ab85a19_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_472b7fc01d59_32 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_472b7fc01d59_32 (e : Evidence) :
    review check_472b7fc01d59_32 e = branch check_472b7fc01d59_32 ↔ matched check_472b7fc01d59_32 e :=
  branch_iff check_472b7fc01d59_32 e
example : tests check_472b7fc01d59_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第二十七条（节选）　决定解聘的，应当提前六十日书面通知物业服务人，合同对通知期限另有约定的除外。
另有约定例外核对
-/
def check_a9ee6ca36ba4_27 : Rule :=
  ⟨"决定解聘的，应当提前六十日书面通知物业服务人，", "合同对通知期限另有约定", "的除外", .agreement, [], false⟩
theorem rule_a9ee6ca36ba4_27 (e : Evidence) :
    review check_a9ee6ca36ba4_27 e = branch check_a9ee6ca36ba4_27 ↔ matched check_a9ee6ca36ba4_27 e :=
  branch_iff check_a9ee6ca36ba4_27 e
example : tests check_a9ee6ca36ba4_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第四十条（节选）　违反本条例的行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a9ee6ca36ba4_40 : Rule :=
  ⟨"违反本条例的行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_a9ee6ca36ba4_40 (e : Evidence) :
    review check_a9ee6ca36ba4_40 e = branch check_a9ee6ca36ba4_40 ↔ matched check_a9ee6ca36ba4_40 e :=
  branch_iff check_a9ee6ca36ba4_40 e
example : tests check_a9ee6ca36ba4_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a55d12502045_37 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_a55d12502045_37 (e : Evidence) :
    review check_a55d12502045_37 e = branch check_a55d12502045_37 ↔ matched check_a55d12502045_37 e :=
  branch_iff check_a55d12502045_37 e
example : tests check_a55d12502045_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
