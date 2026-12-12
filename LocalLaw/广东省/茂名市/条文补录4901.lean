import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十七条（节选）　街道办事处应当设置误时投放点，为误时投放的居民提供方便。误时投放的居民应当按照规定将生活垃圾分类投放到指定的误时投放点。
两项义务分句核对
-/
def check_c7d9b1925f80_17 : Rule :=
  ⟨⟨"街道办事处", .must, "设置误时投放点，为误时投放的居民提供方便"⟩, ⟨"误时投放的居民", .must, "按照规定将生活垃圾分类投放到指定的误时投放点"⟩⟩
theorem rule_c7d9b1925f80_17 (e : Evidence) :
    review check_c7d9b1925f80_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c7d9b1925f80_17.first = .yes ∧ e.happened true check_c7d9b1925f80_17.first = desired .must) ∧
      (e.applies false check_c7d9b1925f80_17.second = .yes ∧ e.happened false check_c7d9b1925f80_17.second = desired .must) :=
  both_iff check_c7d9b1925f80_17 e
example : tests check_c7d9b1925f80_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第二十二条（节选）　市人民政府、高州市人民政府应当在水库保护区所在镇建立污水收集管网和污水集中处理设施，保障和监督其正常运营。水库保护区所在镇人民政府应当负责污水收集管网和污水集中处理设施日常运营。
两项义务分句核对
-/
def check_a7ad57ee3bcb_22 : Rule :=
  ⟨⟨"市人民政府、高州市人民政府", .must, "在水库保护区所在镇建立污水收集管网和污水集中处理设施，保障和监督其正常运营"⟩, ⟨"水库保护区所在镇人民政府", .must, "负责污水收集管网和污水集中处理设施日常运营"⟩⟩
theorem rule_a7ad57ee3bcb_22 (e : Evidence) :
    review check_a7ad57ee3bcb_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a7ad57ee3bcb_22.first = .yes ∧ e.happened true check_a7ad57ee3bcb_22.first = desired .must) ∧
      (e.applies false check_a7ad57ee3bcb_22.second = .yes ∧ e.happened false check_a7ad57ee3bcb_22.second = desired .must) :=
  both_iff check_a7ad57ee3bcb_22 e
example : tests check_a7ad57ee3bcb_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
