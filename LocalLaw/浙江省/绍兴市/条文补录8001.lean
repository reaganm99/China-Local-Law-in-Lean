import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第三条（节选）　市人民代表大会及其常务委员会可以依法对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_1d643f0b43b8_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以依法对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规，", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_1d643f0b43b8_3 (e : Evidence) :
    review check_1d643f0b43b8_3 e = branch check_1d643f0b43b8_3 ↔ matched check_1d643f0b43b8_3 e :=
  branch_iff check_1d643f0b43b8_3 e
example : tests check_1d643f0b43b8_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
