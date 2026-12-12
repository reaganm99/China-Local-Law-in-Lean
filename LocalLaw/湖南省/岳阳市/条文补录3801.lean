import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第三条（节选）　保护区的保护、管理和利用应当遵循生态优先、科学规划、绿色发展、公众参与的原则。
原则适用核对
-/
def check_6c24c17b7428_3 : Rule := ⟨"保护区的保护、管理和利用", none, .principle, "生态优先、科学规划、绿色发展、公众参与的原则",
    "生态优先、科学规划、绿色发展、公众参与的原则", [], none⟩
theorem rule_6c24c17b7428_3 (e : Evidence) :
    review check_6c24c17b7428_3 e = .unmet ↔ gap check_6c24c17b7428_3 e :=
  gap_iff check_6c24c17b7428_3 e
example : tests check_6c24c17b7428_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第四条（节选）　山体水体保护应当坚持保护优先、科学规划、永续利用、公众参与、损害担责的原则。
原则适用核对
-/
def check_0a46cba3cfdc_4 : Rule := ⟨"山体水体保护", none, .principle, "保护优先、科学规划、永续利用、公众参与、损害担责的原则",
    "保护优先、科学规划、永续利用、公众参与、损害担责的原则", [], none⟩
theorem rule_0a46cba3cfdc_4 (e : Evidence) :
    review check_0a46cba3cfdc_4 e = .unmet ↔ gap check_0a46cba3cfdc_4 e :=
  gap_iff check_0a46cba3cfdc_4 e
example : tests check_0a46cba3cfdc_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
