import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第六条（节选）　市、县（区）人民政府应当坚持以科技创新为引领，加快构建现代化产业体系，着力推动工业陶瓷（电瓷）、烟花鞭炮等传统产业转型升级，培育壮大新材料、智能制造、绿色食品、电子信息细分领域等新兴产业，布局增材制造、新型储能、功能食品和低空经济等未来产业，促进科技创新与产业创新深度融合，推动产业智能化、绿色化、融合化。
机构身份与应办事项记录
-/
def check_4d6c492a59f3_6 : Rule :=
  ⟨"市、县（区）人民政府", "坚持以科技创新为引领，加快构建现代化产业体系，着力推动工业陶瓷（电瓷）、烟花鞭炮等传统产业转型升级，培育壮大新材料、智能制造、绿色食品、电子信息细分领域等新兴产业，布局增材制造、新型储能、功能食品和低空经济等未来产业，促进科技创新与产业创新深度融合，推动产业智能化、绿色化、融合化", .duty⟩
theorem rule_4d6c492a59f3_6 (e : Evidence) :
    review check_4d6c492a59f3_6 e = finding check_4d6c492a59f3_6.role true ↔ e.sameCase = true ∧
    e.identity check_4d6c492a59f3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d6c492a59f3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d6c492a59f3_6.office check_4d6c492a59f3_6.remit = .yes :=
  seen_iff check_4d6c492a59f3_6 e
example : tests check_4d6c492a59f3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第五条（节选）　市人民代表大会及其常务委员会负责对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
机构身份与职责记录
-/
def check_918c4982f5e0_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用", .responsible⟩
theorem rule_918c4982f5e0_5 (e : Evidence) :
    review check_918c4982f5e0_5 e = finding check_918c4982f5e0_5.role true ↔ e.sameCase = true ∧
    e.identity check_918c4982f5e0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_918c4982f5e0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_918c4982f5e0_5.office check_918c4982f5e0_5.remit = .yes :=
  seen_iff check_918c4982f5e0_5 e
example : tests check_918c4982f5e0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
