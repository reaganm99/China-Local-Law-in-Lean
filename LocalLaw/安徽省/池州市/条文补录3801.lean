import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三条（节选）　物业管理应当遵循党建引领、业主自治、社区治理、专业服务、依法监管相结合的原则。
原则适用核对
-/
def check_d5f2004d02a6_3 : Rule := ⟨"物业管理", none, .principle, "党建引领、业主自治、社区治理、专业服务、依法监管相结合的原则",
    "党建引领、业主自治、社区治理、专业服务、依法监管相结合的原则", [], none⟩
theorem rule_d5f2004d02a6_3 (e : Evidence) :
    review check_d5f2004d02a6_3 e = .unmet ↔ gap check_d5f2004d02a6_3 e :=
  gap_iff check_d5f2004d02a6_3 e
example : tests check_d5f2004d02a6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第四条（节选）　古建筑保护应当遵循科学规划、有效保护、合理利用、长期传承、社会参与的原则。
原则适用核对
-/
def check_d8df5b731ae0_4 : Rule := ⟨"古建筑保护", none, .principle, "科学规划、有效保护、合理利用、长期传承、社会参与的原则",
    "科学规划、有效保护、合理利用、长期传承、社会参与的原则", [], none⟩
theorem rule_d8df5b731ae0_4 (e : Evidence) :
    review check_d8df5b731ae0_4 e = .unmet ↔ gap check_d8df5b731ae0_4 e :=
  gap_iff check_d8df5b731ae0_4 e
example : tests check_d8df5b731ae0_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第三条（节选）　旅游垃圾管理应当遵循政府推动、社会参与、属地管理、城乡统筹的原则。
原则适用核对
-/
def check_258bd5866c6b_3 : Rule := ⟨"旅游垃圾管理", none, .principle, "政府推动、社会参与、属地管理、城乡统筹的原则",
    "政府推动、社会参与、属地管理、城乡统筹的原则", [], none⟩
theorem rule_258bd5866c6b_3 (e : Evidence) :
    review check_258bd5866c6b_3 e = .unmet ↔ gap check_258bd5866c6b_3 e :=
  gap_iff check_258bd5866c6b_3 e
example : tests check_258bd5866c6b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第三条（节选）　松材线虫病防治应当遵循属地管理、预防为主、精准施策、综合治理的原则。
原则适用核对
-/
def check_18ad8f5e61a1_3 : Rule := ⟨"松材线虫病防治", none, .principle, "属地管理、预防为主、精准施策、综合治理的原则",
    "属地管理、预防为主、精准施策、综合治理的原则", [], none⟩
theorem rule_18ad8f5e61a1_3 (e : Evidence) :
    review check_18ad8f5e61a1_3 e = .unmet ↔ gap check_18ad8f5e61a1_3 e :=
  gap_iff check_18ad8f5e61a1_3 e
example : tests check_18ad8f5e61a1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第三条（节选）　海绵城市建设和管理应当遵循生态优先、自然循环、因地制宜、规划引领、政府引导、社会参与的原则。
原则适用核对
-/
def check_6f9b970f7a58_3 : Rule := ⟨"海绵城市建设和管理", none, .principle, "生态优先、自然循环、因地制宜、规划引领、政府引导、社会参与的原则",
    "生态优先、自然循环、因地制宜、规划引领、政府引导、社会参与的原则", [], none⟩
theorem rule_6f9b970f7a58_3 (e : Evidence) :
    review check_6f9b970f7a58_3 e = .unmet ↔ gap check_6f9b970f7a58_3 e :=
  gap_iff check_6f9b970f7a58_3 e
example : tests check_6f9b970f7a58_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
