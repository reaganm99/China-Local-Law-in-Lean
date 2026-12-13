import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_9585e9b28bbf_5 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_9585e9b28bbf_5 (e : Evidence) :
    review check_9585e9b28bbf_5 e = branch check_9585e9b28bbf_5 ↔ matched check_9585e9b28bbf_5 e :=
  branch_iff check_9585e9b28bbf_5 e
example : tests check_9585e9b28bbf_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十一条（节选）　其他保护对象的保护责任人，法律、法规有规定的，适用其规定；
另有规定援引核对
-/
def check_6b0a80e7f27c_11 : Rule :=
  ⟨"其他保护对象的保护责任人，", "法律、法规有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_6b0a80e7f27c_11 (e : Evidence) :
    review check_6b0a80e7f27c_11 e = branch check_6b0a80e7f27c_11 ↔ matched check_6b0a80e7f27c_11 e :=
  branch_iff check_6b0a80e7f27c_11 e
example : tests check_6b0a80e7f27c_11 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
