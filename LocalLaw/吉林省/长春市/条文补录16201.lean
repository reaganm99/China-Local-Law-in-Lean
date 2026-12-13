import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第四条（节选）　市伊通河管理机构按照市人民政府规定的职责，负责伊通河城区段的日常管理工作；
分句明示机构与承办事项
-/
def check_e9fe6c53d35b_4 : Rule :=
  ⟨"市伊通河管理机构", "按照市人民政府规定的职责，负责伊通河城区段的日常管理工作", .responsible⟩
theorem rule_e9fe6c53d35b_4 (e : Evidence) :
    review check_e9fe6c53d35b_4 e = finding check_e9fe6c53d35b_4.role true ↔ e.sameCase = true ∧
    e.identity check_e9fe6c53d35b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e9fe6c53d35b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e9fe6c53d35b_4.office check_e9fe6c53d35b_4.remit = .yes :=
  seen_iff check_e9fe6c53d35b_4 e
example : tests check_e9fe6c53d35b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第七十六条（节选）　配合有关部门依法打击已经取得养老服务营业执照，但存在严重危害社会公共利益的违法行为。
分句明示机构与承办事项
-/
def check_1f7058b70cb9_76 : Rule :=
  ⟨"配合有关部门", "依法打击已经取得养老服务营业执照，但存在严重危害社会公共利益的违法行为", .responsible⟩
theorem rule_1f7058b70cb9_76 (e : Evidence) :
    review check_1f7058b70cb9_76 e = finding check_1f7058b70cb9_76.role true ↔ e.sameCase = true ∧
    e.identity check_1f7058b70cb9_76.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f7058b70cb9_76.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f7058b70cb9_76.office check_1f7058b70cb9_76.remit = .yes :=
  seen_iff check_1f7058b70cb9_76 e
example : tests check_1f7058b70cb9_76 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十七条（节选）　国有企业、事业单位依照本条例规定对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年工资总额限制、不纳入工资总额基数。
分句明示机构与承办事项
-/
def check_61cff7ee9619_27 : Rule :=
  ⟨"国有企业、事业单位", "依照本条例规定对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年工资总额限制、不纳入工资总额基数", .responsible⟩
theorem rule_61cff7ee9619_27 (e : Evidence) :
    review check_61cff7ee9619_27 e = finding check_61cff7ee9619_27.role true ↔ e.sameCase = true ∧
    e.identity check_61cff7ee9619_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_61cff7ee9619_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_61cff7ee9619_27.office check_61cff7ee9619_27.remit = .yes :=
  seen_iff check_61cff7ee9619_27 e
example : tests check_61cff7ee9619_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十条（节选）　市、县（市）区卫生计生部门主管本辖区精神卫生工作，负责制定精神卫生工作的规划、规范、技术标准；
分句明示机构与承办事项
-/
def check_8107e6000256_10 : Rule :=
  ⟨"市、县（市）区卫生计生部门", "主管本辖区精神卫生工作，负责制定精神卫生工作的规划、规范、技术标准", .responsible⟩
theorem rule_8107e6000256_10 (e : Evidence) :
    review check_8107e6000256_10 e = finding check_8107e6000256_10.role true ↔ e.sameCase = true ∧
    e.identity check_8107e6000256_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8107e6000256_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8107e6000256_10.office check_8107e6000256_10.remit = .yes :=
  seen_iff check_8107e6000256_10 e
example : tests check_8107e6000256_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
