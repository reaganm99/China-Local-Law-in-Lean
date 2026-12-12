import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第三条（节选）　品清湖生态环境保护应当遵循保护优先、预防为主、科学规划、陆海统筹、系统治理、合理利用、损害担责的原则。
原则适用核对
-/
def check_413127287423_3 : Rule := ⟨"品清湖生态环境保护", none, .principle, "保护优先、预防为主、科学规划、陆海统筹、系统治理、合理利用、损害担责的原则",
    "保护优先、预防为主、科学规划、陆海统筹、系统治理、合理利用、损害担责的原则", [], none⟩
theorem rule_413127287423_3 (e : Evidence) :
    review check_413127287423_3 e = .unmet ↔ gap check_413127287423_3 e :=
  gap_iff check_413127287423_3 e
example : tests check_413127287423_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第十四条（节选）　设置在城市道路上的各类管线的检查井（含井盖）、箱盖或者城市道路附属设施，应当符合相关养护技术规范。
符合要求核对
-/
def check_a24f30ef88c4_14 : Rule := ⟨"设置在城市道路上的各类管线的检查井（含井盖）、箱盖或者城市道路附属设施，", none, .matchRule, "相关养护技术规范",
    "相关养护技术规范", [], none⟩
theorem rule_a24f30ef88c4_14 (e : Evidence) :
    review check_a24f30ef88c4_14 e = .unmet ↔ gap check_a24f30ef88c4_14 e :=
  gap_iff check_a24f30ef88c4_14 e
example : tests check_a24f30ef88c4_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第四条（节选）　红色资源保护应当遵循保护为主、科学规划、合理利用、加强管理的原则。
原则适用核对
-/
def check_af3e5da15d36_4 : Rule := ⟨"红色资源保护", none, .principle, "保护为主、科学规划、合理利用、加强管理的原则",
    "保护为主、科学规划、合理利用、加强管理的原则", [], none⟩
theorem rule_af3e5da15d36_4 (e : Evidence) :
    review check_af3e5da15d36_4 e = .unmet ↔ gap check_af3e5da15d36_4 e :=
  gap_iff check_af3e5da15d36_4 e
example : tests check_af3e5da15d36_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
