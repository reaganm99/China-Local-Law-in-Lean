import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第十七条（节选）　因国家、省、市重大基础设施项目建设和重大公益性项目建设，确需占用保护山体或者改变山体用途性质的，应当先行调整山体保护规划。
条件履责分支核对
-/
def check_7adbee12c46d_17 : Rule := ⟨"因国家、省、市重大基础设施项目建设和重大公益性项目建设，确需占用保护山体或者改变山体用途性质的", .caseFact, "", .duty, "先行调整山体保护规划"⟩
theorem rule_7adbee12c46d_17 (e : Evidence) :
    favorable (review check_7adbee12c46d_17 e) ↔ supported check_7adbee12c46d_17 e :=
  review_iff check_7adbee12c46d_17 e
example : tests check_7adbee12c46d_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第十五条（节选）　政府有关部门、受委托的服务机构及其工作人员，在社会保障卡一卡通服务管理过程中给持卡人或者其他利害关系人造成经济损失的，应当依法予以赔偿。
条件履责分支核对
-/
def check_60a17cdb9197_15 : Rule := ⟨"政府有关部门、受委托的服务机构及其工作人员，在社会保障卡一卡通服务管理过程中给持卡人或者其他利害关系人造成经济损失的", .caseFact, "", .duty, "依法予以赔偿"⟩
theorem rule_60a17cdb9197_15 (e : Evidence) :
    favorable (review check_60a17cdb9197_15 e) ↔ supported check_60a17cdb9197_15 e :=
  review_iff check_60a17cdb9197_15 e
example : tests check_60a17cdb9197_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
