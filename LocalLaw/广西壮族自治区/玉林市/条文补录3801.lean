import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第四条（节选）　传统村落保护应当遵循科学规划、整体保护、合理利用、政府引导、社会参与的原则。
原则适用核对
-/
def check_654e8fc2e62e_4 : Rule := ⟨"传统村落保护", none, .principle, "科学规划、整体保护、合理利用、政府引导、社会参与的原则",
    "科学规划、整体保护、合理利用、政府引导、社会参与的原则", [], none⟩
theorem rule_654e8fc2e62e_4 (e : Evidence) :
    review check_654e8fc2e62e_4 e = .unmet ↔ gap check_654e8fc2e62e_4 e :=
  gap_iff check_654e8fc2e62e_4 e
example : tests check_654e8fc2e62e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第十二条（节选）　开发利用北流河流域的水资源、土地、森林、溶洞、湿地、山岭、滩涂等自然资源，应当符合北流河流域生态环境保护要求。
符合要求核对
-/
def check_2494185dbe1c_12 : Rule := ⟨"开发利用北流河流域的水资源、土地、森林、溶洞、湿地、山岭、滩涂等自然资源，", none, .matchRule, "北流河流域生态环境保护要求",
    "北流河流域生态环境保护要求", [], none⟩
theorem rule_2494185dbe1c_12 (e : Evidence) :
    review check_2494185dbe1c_12 e = .unmet ↔ gap check_2494185dbe1c_12 e :=
  gap_iff check_2494185dbe1c_12 e
example : tests check_2494185dbe1c_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第三十三条（节选）　南流江流域内的产业项目和建设规模应当符合国家和自治区产业政策指导目录和环保准入条件。
符合要求核对
-/
def check_1a77aa2fed82_33 : Rule := ⟨"南流江流域内的产业项目和建设规模", none, .matchRule, "国家和自治区产业政策指导目录和环保准入条件",
    "国家和自治区产业政策指导目录和环保准入条件", [], none⟩
theorem rule_1a77aa2fed82_33 (e : Evidence) :
    review check_1a77aa2fed82_33 e = .unmet ↔ gap check_1a77aa2fed82_33 e :=
  gap_iff check_1a77aa2fed82_33 e
example : tests check_1a77aa2fed82_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第三条（节选）　秸秆露天禁烧和综合利用应当遵循政府主导、社会参与、因地制宜、疏堵结合、标本兼治的原则。
原则适用核对
-/
def check_3d3bfb6d609e_3 : Rule := ⟨"秸秆露天禁烧和综合利用", none, .principle, "政府主导、社会参与、因地制宜、疏堵结合、标本兼治的原则",
    "政府主导、社会参与、因地制宜、疏堵结合、标本兼治的原则", [], none⟩
theorem rule_3d3bfb6d609e_3 (e : Evidence) :
    review check_3d3bfb6d609e_3 e = .unmet ↔ gap check_3d3bfb6d609e_3 e :=
  gap_iff check_3d3bfb6d609e_3 e
example : tests check_3d3bfb6d609e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
