import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第六条（节选）　负有保护管理古城职责的部门，接到举报后，应当依法及时查处。
事后履责分支核对
-/
def check_a385226236e7_6 : Rule := ⟨"负有保护管理古城职责的部门，接到举报后", .after, "", .duty, "依法及时查处"⟩
theorem rule_a385226236e7_6 (e : Evidence) :
    favorable (review check_a385226236e7_6 e) ↔ supported check_a385226236e7_6 e :=
  review_iff check_a385226236e7_6 e
example : tests check_a385226236e7_6 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第二十二条（节选）　在其他区域进行露天烧烤经营的，应当使用无烟烧烤炉或者油烟净化设施，保持城市市容和环境卫生的整洁。
条件履责分支核对
-/
def check_a6c9aa1e22f1_22 : Rule := ⟨"在其他区域进行露天烧烤经营的", .caseFact, "", .duty, "使用无烟烧烤炉或者油烟净化设施，保持城市市容和环境卫生的整洁"⟩
theorem rule_a6c9aa1e22f1_22 (e : Evidence) :
    favorable (review check_a6c9aa1e22f1_22 e) ↔ supported check_a6c9aa1e22f1_22 e :=
  review_iff check_a6c9aa1e22f1_22 e
example : tests check_a6c9aa1e22f1_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十二条（节选）　非国有的淮海战役不可移动红色物质资源有损毁危险，保护责任人不具备修缮能力的，市、县（市、区）人民政府应当给予帮助。
条件履责分支核对
-/
def check_797cf8e6ff6f_22 : Rule := ⟨"非国有的淮海战役不可移动红色物质资源有损毁危险，保护责任人不具备修缮能力的", .caseFact, "市、县（市、区）人民政府", .duty, "给予帮助"⟩
theorem rule_797cf8e6ff6f_22 (e : Evidence) :
    favorable (review check_797cf8e6ff6f_22 e) ↔ supported check_797cf8e6ff6f_22 e :=
  review_iff check_797cf8e6ff6f_22 e
example : tests check_797cf8e6ff6f_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
