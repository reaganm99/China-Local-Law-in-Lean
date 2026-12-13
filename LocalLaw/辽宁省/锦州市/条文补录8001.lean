import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_66e50e816a9c_3 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_66e50e816a9c_3 (e : Evidence) :
    review check_66e50e816a9c_3 e = branch check_66e50e816a9c_3 ↔ matched check_66e50e816a9c_3 e :=
  branch_iff check_66e50e816a9c_3 e
example : tests check_66e50e816a9c_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第三条（节选）　法律、法规对自然保护区、风景名胜区、森林公园、湿地公园等管理另有规定的，依照其规定。
另有规定援引核对
-/
def check_d9fef56c45ff_3 : Rule :=
  ⟨"", "法律、法规对自然保护区、风景名胜区、森林公园、湿地公园等管理另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_d9fef56c45ff_3 (e : Evidence) :
    review check_d9fef56c45ff_3 e = branch check_d9fef56c45ff_3 ↔ matched check_d9fef56c45ff_3 e :=
  branch_iff check_d9fef56c45ff_3 e
example : tests check_d9fef56c45ff_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
