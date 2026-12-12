import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第四条（节选）　机动车停车管理应当坚持科学规划、合理供给、建管并重、集约发展、智能引导、共治共享的原则。
原则适用核对
-/
def check_892e1d1ea7c3_4 : Rule := ⟨"机动车停车管理", none, .principle, "科学规划、合理供给、建管并重、集约发展、智能引导、共治共享的原则",
    "科学规划、合理供给、建管并重、集约发展、智能引导、共治共享的原则", [], none⟩
theorem rule_892e1d1ea7c3_4 (e : Evidence) :
    review check_892e1d1ea7c3_4 e = .unmet ↔ gap check_892e1d1ea7c3_4 e :=
  gap_iff check_892e1d1ea7c3_4 e
example : tests check_892e1d1ea7c3_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三条（节选）　柳江流域生态环境保护应当坚持政府主导、社会参与、保护优先、预防为主、防治结合、综合治理、生态补偿、损害担责的原则。
原则适用核对
-/
def check_ced97e37df00_3 : Rule := ⟨"柳江流域生态环境保护", none, .principle, "政府主导、社会参与、保护优先、预防为主、防治结合、综合治理、生态补偿、损害担责的原则",
    "政府主导、社会参与、保护优先、预防为主、防治结合、综合治理、生态补偿、损害担责的原则", [], none⟩
theorem rule_ced97e37df00_3 (e : Evidence) :
    review check_ced97e37df00_3 e = .unmet ↔ gap check_ced97e37df00_3 e :=
  gap_iff check_ced97e37df00_3 e
example : tests check_ced97e37df00_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第二十条（节选）　柳江流域生态环境保护范围内的产业项目和建设规模应当符合国家和自治区产业政策指导目录和环保准入条件。
符合要求核对
-/
def check_ced97e37df00_20 : Rule := ⟨"柳江流域生态环境保护范围内的产业项目和建设规模", none, .matchRule, "国家和自治区产业政策指导目录和环保准入条件",
    "国家和自治区产业政策指导目录和环保准入条件", [], none⟩
theorem rule_ced97e37df00_20 (e : Evidence) :
    review check_ced97e37df00_20 e = .unmet ↔ gap check_ced97e37df00_20 e :=
  gap_iff check_ced97e37df00_20 e
example : tests check_ced97e37df00_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第三条（节选）　职业教育产教融合应当坚持政府主导、行业指导、校企为主、社会参与的原则。
原则适用核对
-/
def check_e7f245f3fbe7_3 : Rule := ⟨"职业教育产教融合", none, .principle, "政府主导、行业指导、校企为主、社会参与的原则",
    "政府主导、行业指导、校企为主、社会参与的原则", [], none⟩
theorem rule_e7f245f3fbe7_3 (e : Evidence) :
    review check_e7f245f3fbe7_3 e = .unmet ↔ gap check_e7f245f3fbe7_3 e :=
  gap_iff check_e7f245f3fbe7_3 e
example : tests check_e7f245f3fbe7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
