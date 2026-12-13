import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第六条（节选）　应当立卷归档的文件材料，由文件材料形成部门收集立卷，按规定向本单位档案工作机构或者档案工作人员移交，实行集中统一管理，任何部门和个人不得拒绝归档或者将其据为己有。
分句前提与独立义务核查
-/
def check_1ee9238dac74_6 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "立卷归档的文件材料", .duty⟩
theorem rule_1ee9238dac74_6 (e : Evidence) :
    review check_1ee9238dac74_6 e = outcome check_1ee9238dac74_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee9238dac74_6.context = .yes ∧ e.party check_1ee9238dac74_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee9238dac74_6.action = .yes ∧ qualification check_1ee9238dac74_6 e = .yes :=
  review_iff check_1ee9238dac74_6 e
example : tests check_1ee9238dac74_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
