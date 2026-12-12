import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第六条（节选）　由政府法制工作机构或者政府有关部门起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_314279e63fed_6 : Rule := ⟨"由政府法制工作机构或者政府有关部门起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_314279e63fed_6 (e : Evidence) :
    favorable (review check_314279e63fed_6 e) ↔ supported check_314279e63fed_6 e :=
  review_iff check_314279e63fed_6 e
example : tests check_314279e63fed_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第十三条（节选）　重大政策和重大工程项目在提请集体讨论决定或者履行报请批准程序时，应当提交健康影响评估结果，并附具对评估意见采纳或者不采纳的说明。
当时履责分支核对
-/
def check_7ec458a6a509_13 : Rule := ⟨"重大政策和重大工程项目在提请集体讨论决定或者履行报请批准程序时", .atEvent, "", .duty, "提交健康影响评估结果，并附具对评估意见采纳或者不采纳的说明"⟩
theorem rule_7ec458a6a509_13 (e : Evidence) :
    favorable (review check_7ec458a6a509_13 e) ↔ supported check_7ec458a6a509_13 e :=
  review_iff check_7ec458a6a509_13 e
example : tests check_7ec458a6a509_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第三十二条（节选）　电梯发生安全事故、存在严重事故隐患未及时消除或者存在其他安全问题的，市场监督管理部门应当约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患。
条件履责分支核对
-/
def check_65c545c4f346_32 : Rule := ⟨"电梯发生安全事故、存在严重事故隐患未及时消除或者存在其他安全问题的", .caseFact, "市场监督管理部门", .duty, "约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患"⟩
theorem rule_65c545c4f346_32 (e : Evidence) :
    favorable (review check_65c545c4f346_32 e) ↔ supported check_65c545c4f346_32 e :=
  review_iff check_65c545c4f346_32 e
example : tests check_65c545c4f346_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
