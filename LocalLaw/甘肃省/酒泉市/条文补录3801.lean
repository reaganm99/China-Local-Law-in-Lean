import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第三条（节选）　城市绿化应当坚持生态优先、科学规划、因地制宜、建管并重、公众参与的原则。
原则适用核对
-/
def check_bd3a2edd12a5_3 : Rule := ⟨"城市绿化", none, .principle, "生态优先、科学规划、因地制宜、建管并重、公众参与的原则",
    "生态优先、科学规划、因地制宜、建管并重、公众参与的原则", [], none⟩
theorem rule_bd3a2edd12a5_3 (e : Evidence) :
    review check_bd3a2edd12a5_3 e = .unmet ↔ gap check_bd3a2edd12a5_3 e :=
  gap_iff check_bd3a2edd12a5_3 e
example : tests check_bd3a2edd12a5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第三条（节选）　在锁阳城遗址内从事文物保护、生产生活、参观游览等活动，应当遵守本条例。
遵守执行核对
-/
def check_a9636c9b0856_3 : Rule := ⟨"在锁阳城遗址内从事文物保护、生产生活、参观游览等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a9636c9b0856_3 (e : Evidence) :
    review check_a9636c9b0856_3 e = .unmet ↔ gap check_a9636c9b0856_3 e :=
  gap_iff check_a9636c9b0856_3 e
example : tests check_a9636c9b0856_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
