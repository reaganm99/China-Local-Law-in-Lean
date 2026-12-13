import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三条（节选）　企业工会应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持组织起来、切实维权的工作方针，坚持以职工为本、主动依法科学维权的维权观，促进完善社会主义劳动法律，维护职工的经济、政治、文化和社会权利，参与协调劳动关系和社会利益关系，推动构建和谐劳动关系。
机构身份与应办事项记录
-/
def check_12f2dd1ceadb_3 : Rule :=
  ⟨"企业工会", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持组织起来、切实维权的工作方针，坚持以职工为本、主动依法科学维权的维权观，促进完善社会主义劳动法律，维护职工的经济、政治、文化和社会权利，参与协调劳动关系和社会利益关系，推动构建和谐劳动关系", .duty⟩
theorem rule_12f2dd1ceadb_3 (e : Evidence) :
    review check_12f2dd1ceadb_3 e = finding check_12f2dd1ceadb_3.role true ↔ e.sameCase = true ∧
    e.identity check_12f2dd1ceadb_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12f2dd1ceadb_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12f2dd1ceadb_3.office check_12f2dd1ceadb_3.remit = .yes :=
  seen_iff check_12f2dd1ceadb_3 e
example : tests check_12f2dd1ceadb_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第五十三条（节选）　未达到国家或者本省大气环境质量标准的城市人民政府应当按照国家和本省大气污染防治目标要求及区域大气环境质量状况，制定大气环境质量限期达标规划，向社会公开，并报省人民政府生态环境主管部门备案。
机构身份与应办事项记录
-/
def check_22c0a992b1de_53 : Rule :=
  ⟨"未达到国家或者本省大气环境质量标准的城市人民政府", "按照国家和本省大气污染防治目标要求及区域大气环境质量状况，制定大气环境质量限期达标规划，向社会公开，并报省人民政府生态环境主管部门备案", .duty⟩
theorem rule_22c0a992b1de_53 (e : Evidence) :
    review check_22c0a992b1de_53 e = finding check_22c0a992b1de_53.role true ↔ e.sameCase = true ∧
    e.identity check_22c0a992b1de_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_22c0a992b1de_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_22c0a992b1de_53.office check_22c0a992b1de_53.remit = .yes :=
  seen_iff check_22c0a992b1de_53 e
example : tests check_22c0a992b1de_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
