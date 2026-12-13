import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第二条（节选）　本条例适用于本市行政区域内住宅物业管理活动，法律法规另有规定的从其规定。
另有规定援引核对
-/
def check_d79d5dd38fd4_2 : Rule :=
  ⟨"本条例适用于本市行政区域内住宅物业管理活动，", "法律法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_d79d5dd38fd4_2 (e : Evidence) :
    review check_d79d5dd38fd4_2 e = branch check_d79d5dd38fd4_2 ↔ matched check_d79d5dd38fd4_2 e :=
  branch_iff check_d79d5dd38fd4_2 e
example : tests check_d79d5dd38fd4_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二十八条（节选）　法律法规另有规定的，从其规定。
另有规定援引核对
-/
def check_72e00d8bb50e_28 : Rule :=
  ⟨"", "法律法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_72e00d8bb50e_28 (e : Evidence) :
    review check_72e00d8bb50e_28 e = branch check_72e00d8bb50e_28 ↔ matched check_72e00d8bb50e_28 e :=
  branch_iff check_72e00d8bb50e_28 e
example : tests check_72e00d8bb50e_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第二十条（节选）　法律法规另有规定的，从其规定。
另有规定援引核对
-/
def check_e9b4d559a1b3_20 : Rule :=
  ⟨"", "法律法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_e9b4d559a1b3_20 (e : Evidence) :
    review check_e9b4d559a1b3_20 e = branch check_e9b4d559a1b3_20 ↔ matched check_e9b4d559a1b3_20 e :=
  branch_iff check_e9b4d559a1b3_20 e
example : tests check_e9b4d559a1b3_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
