import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_ed2baa808c77_5 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_ed2baa808c77_5 (e : Evidence) :
    review check_ed2baa808c77_5 e = branch check_ed2baa808c77_5 ↔ matched check_ed2baa808c77_5 e :=
  branch_iff check_ed2baa808c77_5 e
example : tests check_ed2baa808c77_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文节选
第十一条（节选）　法律、法规对联网有规定的，从其规定；
另有规定援引核对
-/
def check_47f443314003_11 : Rule :=
  ⟨"", "法律、法规对联网有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_47f443314003_11 (e : Evidence) :
    review check_47f443314003_11 e = branch check_47f443314003_11 ↔ matched check_47f443314003_11 e :=
  branch_iff check_47f443314003_11 e
example : tests check_47f443314003_11 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_df2181ab4a52_19 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_df2181ab4a52_19 (e : Evidence) :
    review check_df2181ab4a52_19 e = branch check_df2181ab4a52_19 ↔ matched check_df2181ab4a52_19 e :=
  branch_iff check_df2181ab4a52_19 e
example : tests check_df2181ab4a52_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
