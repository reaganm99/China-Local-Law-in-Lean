import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第三条（节选）　徽州古城的保护和管理，应当遵循科学规划、保护为主、合理利用、统一管理的原则。
原则适用核对
-/
def check_e00c3f7fa86a_3 : Rule := ⟨"徽州古城的保护和管理，", none, .principle, "科学规划、保护为主、合理利用、统一管理的原则",
    "科学规划、保护为主、合理利用、统一管理的原则", [], none⟩
theorem rule_e00c3f7fa86a_3 (e : Evidence) :
    review check_e00c3f7fa86a_3 e = .unmet ↔ gap check_e00c3f7fa86a_3 e :=
  gap_iff check_e00c3f7fa86a_3 e
example : tests check_e00c3f7fa86a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第四条（节选）　古建筑保护应当遵循保护为主、合理利用、加强管理、社会参与的原则。
原则适用核对
-/
def check_3fbcb742542d_4 : Rule := ⟨"古建筑保护", none, .principle, "保护为主、合理利用、加强管理、社会参与的原则",
    "保护为主、合理利用、加强管理、社会参与的原则", [], none⟩
theorem rule_3fbcb742542d_4 (e : Evidence) :
    review check_3fbcb742542d_4 e = .unmet ↔ gap check_3fbcb742542d_4 e :=
  gap_iff check_3fbcb742542d_4 e
example : tests check_3fbcb742542d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第十一条（节选）　风景区内风景名胜资源的开发利用，或者因保护管理需要建设的工程，应当符合风景区总体规划。
符合要求核对
-/
def check_cd4986b2bce7_11 : Rule := ⟨"风景区内风景名胜资源的开发利用，或者因保护管理需要建设的工程，", none, .matchRule, "风景区总体规划",
    "风景区总体规划", [], none⟩
theorem rule_cd4986b2bce7_11 (e : Evidence) :
    review check_cd4986b2bce7_11 e = .unmet ↔ gap check_cd4986b2bce7_11 e :=
  gap_iff check_cd4986b2bce7_11 e
example : tests check_cd4986b2bce7_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
