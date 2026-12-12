import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第三条（节选）　本市公园事业发展应当坚持党委领导、政府主导、社会参与、统一规划、规范建设、科学管理、服务公众的原则。
原则适用核对
-/
def check_e469d20e0ef2_3 : Rule := ⟨"本市公园事业发展", none, .principle, "党委领导、政府主导、社会参与、统一规划、规范建设、科学管理、服务公众的原则",
    "党委领导、政府主导、社会参与、统一规划、规范建设、科学管理、服务公众的原则", [], none⟩
theorem rule_e469d20e0ef2_3 (e : Evidence) :
    review check_e469d20e0ef2_3 e = .unmet ↔ gap check_e469d20e0ef2_3 e :=
  gap_iff check_e469d20e0ef2_3 e
example : tests check_e469d20e0ef2_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第九条（节选）　有关单位和个人应当依照本条例规定，做好责任区内的城市市容和环境卫生工作。
依规办理核对
-/
def check_36b59f62c8a6_9 : Rule := ⟨"有关单位和个人", none, .applyRule, "本条例规定",
    "本条例规定", [], some "做好责任区内的城市市容和环境卫生工作"⟩
theorem rule_36b59f62c8a6_9 (e : Evidence) :
    review check_36b59f62c8a6_9 e = .unmet ↔ gap check_36b59f62c8a6_9 e :=
  gap_iff check_36b59f62c8a6_9 e
example : tests check_36b59f62c8a6_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
