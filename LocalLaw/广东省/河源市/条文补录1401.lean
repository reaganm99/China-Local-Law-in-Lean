import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第三条（节选）　农业气候资源保护和开发利用应当坚持统筹规划、因地制宜、保护优先、合理开发、科学利用的原则。
并列原则核对
-/
def check_efb98bcf45d6_3 : Rule := ⟨.principles, "农业气候资源保护和开发利用", "坚持", "统筹规划", ["因地制宜", "保护优先", "合理开发", "科学利用"]⟩
theorem rule_efb98bcf45d6_3 (e : Evidence) :
    review check_efb98bcf45d6_3 e = .unmet ↔ gap check_efb98bcf45d6_3 e :=
  gap_iff check_efb98bcf45d6_3 e
example : tests check_efb98bcf45d6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第二十四条（节选）　农村生活垃圾转运站的选址应当符合国土空间规划、城乡生活垃圾处理专项规划的要求，
规划方案核对
-/
def check_c1ef0ed3419a_24 : Rule := ⟨.planning, "农村生活垃圾转运站的选址", "符合", "国土空间规划、城乡生活垃圾处理专项规划的要求", []⟩
theorem rule_c1ef0ed3419a_24 (e : Evidence) :
    review check_c1ef0ed3419a_24 e = .unmet ↔ gap check_c1ef0ed3419a_24 e :=
  gap_iff check_c1ef0ed3419a_24 e
example : tests check_c1ef0ed3419a_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第十八条（节选）　恐龙化石的收藏应当符合有关法律法规规定，
规定要求核对
-/
def check_ba3344b437b2_18 : Rule := ⟨.provisions, "恐龙化石的收藏", "符合", "有关法律法规规定", []⟩
theorem rule_ba3344b437b2_18 (e : Evidence) :
    review check_ba3344b437b2_18 e = .unmet ↔ gap check_ba3344b437b2_18 e :=
  gap_iff check_ba3344b437b2_18 e
example : tests check_ba3344b437b2_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第十一条（节选）　本市电网建设应当符合有关规划要求，
规划方案核对
-/
def check_b7c49c099cb0_11 : Rule := ⟨.planning, "本市电网建设", "符合", "有关规划要求", []⟩
theorem rule_b7c49c099cb0_11 (e : Evidence) :
    review check_b7c49c099cb0_11 e = .unmet ↔ gap check_b7c49c099cb0_11 e :=
  gap_iff check_b7c49c099cb0_11 e
example : tests check_b7c49c099cb0_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第十五条（节选）　配电房、开关站的选址、设计、建设和验收应当符合国家有关防火、防雷、抗震、防洪排涝等安全防护的规定，
规定要求核对
-/
def check_b7c49c099cb0_15 : Rule := ⟨.provisions, "配电房、开关站的选址、设计、建设和验收", "符合", "国家有关防火、防雷、抗震、防洪排涝等安全防护的规定", []⟩
theorem rule_b7c49c099cb0_15 (e : Evidence) :
    review check_b7c49c099cb0_15 e = .unmet ↔ gap check_b7c49c099cb0_15 e :=
  gap_iff check_b7c49c099cb0_15 e
example : tests check_b7c49c099cb0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
