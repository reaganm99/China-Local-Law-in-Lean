import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第三条（节选）　市人民代表大会及其常务委员会依法可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_e412f7978218_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会依法可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_e412f7978218_3 (e : Evidence) :
    review check_e412f7978218_3 e = branch check_e412f7978218_3 ↔ matched check_e412f7978218_3 e :=
  branch_iff check_e412f7978218_3 e
example : tests check_e412f7978218_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第十五条（节选）　合同另有约定的，从其约定。
另有约定援引核对
-/
def check_3a127ea42977_15 : Rule :=
  ⟨"", "合同另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_3a127ea42977_15 (e : Evidence) :
    review check_3a127ea42977_15 e = branch check_3a127ea42977_15 ↔ matched check_3a127ea42977_15 e :=
  branch_iff check_3a127ea42977_15 e
example : tests check_3a127ea42977_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
