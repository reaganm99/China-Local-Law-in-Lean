import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第十八条（节选）　保障对象享受最低生活保障待遇的期限为一年，本办法另有规定的除外。
另有规定例外核对
-/
def check_1ae0a8d58382_18 : Rule :=
  ⟨"保障对象享受最低生活保障待遇的期限为一年，", "本办法另有规定", "的除外", .current, [], false⟩
theorem rule_1ae0a8d58382_18 (e : Evidence) :
    review check_1ae0a8d58382_18 e = branch check_1ae0a8d58382_18 ↔ matched check_1ae0a8d58382_18 e :=
  branch_iff check_1ae0a8d58382_18 e
example : tests check_1ae0a8d58382_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第三条（节选）　法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_f2cb1e6fbf80_3 : Rule :=
  ⟨"", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_f2cb1e6fbf80_3 (e : Evidence) :
    review check_f2cb1e6fbf80_3 e = branch check_f2cb1e6fbf80_3 ↔ matched check_f2cb1e6fbf80_3 e :=
  branch_iff check_f2cb1e6fbf80_3 e
example : tests check_f2cb1e6fbf80_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
