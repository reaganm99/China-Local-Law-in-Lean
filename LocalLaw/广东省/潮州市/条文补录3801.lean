import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第三条（节选）　凤凰山区域生态环境保护应当遵循保护优先、综合治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_fcdadaa00a97_3 : Rule := ⟨"凤凰山区域生态环境保护", none, .principle, "保护优先、综合治理、公众参与、损害担责的原则",
    "保护优先、综合治理、公众参与、损害担责的原则", [], none⟩
theorem rule_fcdadaa00a97_3 (e : Evidence) :
    review check_fcdadaa00a97_3 e = .unmet ↔ gap check_fcdadaa00a97_3 e :=
  gap_iff check_fcdadaa00a97_3 e
example : tests check_fcdadaa00a97_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第四条（节选）　红色文化资源保护利用应当遵循保护为主、属地管理、科学规划、合理利用的原则。
原则适用核对
-/
def check_c27a8ab3f674_4 : Rule := ⟨"红色文化资源保护利用", none, .principle, "保护为主、属地管理、科学规划、合理利用的原则",
    "保护为主、属地管理、科学规划、合理利用的原则", [], none⟩
theorem rule_c27a8ab3f674_4 (e : Evidence) :
    review check_c27a8ab3f674_4 e = .unmet ↔ gap check_c27a8ab3f674_4 e :=
  gap_iff check_c27a8ab3f674_4 e
example : tests check_c27a8ab3f674_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第三条（节选）　韩江流域水环境保护应当坚持政府主导、社会参与、保护优先、综合治理、生态补偿的原则。
原则适用核对
-/
def check_2c098f55f5e7_3 : Rule := ⟨"韩江流域水环境保护", none, .principle, "政府主导、社会参与、保护优先、综合治理、生态补偿的原则",
    "政府主导、社会参与、保护优先、综合治理、生态补偿的原则", [], none⟩
theorem rule_2c098f55f5e7_3 (e : Evidence) :
    review check_2c098f55f5e7_3 e = .unmet ↔ gap check_2c098f55f5e7_3 e :=
  gap_iff check_2c098f55f5e7_3 e
example : tests check_2c098f55f5e7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第三条（节选）　黄冈河流域水环境保护应当坚持政府主导、社会参与、保护优先、综合治理、生态补偿、污染担责的原则。
原则适用核对
-/
def check_e2c06bf84c40_3 : Rule := ⟨"黄冈河流域水环境保护", none, .principle, "政府主导、社会参与、保护优先、综合治理、生态补偿、污染担责的原则",
    "政府主导、社会参与、保护优先、综合治理、生态补偿、污染担责的原则", [], none⟩
theorem rule_e2c06bf84c40_3 (e : Evidence) :
    review check_e2c06bf84c40_3 e = .unmet ↔ gap check_e2c06bf84c40_3 e :=
  gap_iff check_e2c06bf84c40_3 e
example : tests check_e2c06bf84c40_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
