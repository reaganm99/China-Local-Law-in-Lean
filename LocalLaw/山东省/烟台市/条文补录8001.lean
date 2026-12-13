import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第三十四条（节选）　法律、法规对水质安全另有规定的，适用其规定。
另有规定援引核对
-/
def check_331ac3496683_34 : Rule :=
  ⟨"", "法律、法规对水质安全另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_331ac3496683_34 (e : Evidence) :
    review check_331ac3496683_34 e = branch check_331ac3496683_34 ↔ matched check_331ac3496683_34 e :=
  branch_iff check_331ac3496683_34 e
example : tests check_331ac3496683_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第二条（节选）　法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_a3518b1c0700_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_a3518b1c0700_2 (e : Evidence) :
    review check_a3518b1c0700_2 e = branch check_a3518b1c0700_2 ↔ matched check_a3518b1c0700_2 e :=
  branch_iff check_a3518b1c0700_2 e
example : tests check_a3518b1c0700_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第十六条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_80597f13aeed_16 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_80597f13aeed_16 (e : Evidence) :
    review check_80597f13aeed_16 e = branch check_80597f13aeed_16 ↔ matched check_80597f13aeed_16 e :=
  branch_iff check_80597f13aeed_16 e
example : tests check_80597f13aeed_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
