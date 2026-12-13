import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第十四条（节选）　除国家规定的易地建设费减免项目外，任何部门或者个人不得批准免缴、减缴易地建设费。
禁止分支的明文例外
-/
def check_d12e171e09d9_14 : Rule :=
  ⟨"除国家规定的易地建设费减免项目外，任何部门或者个人不得批准免缴、减缴易地建设费。", "任何部门或者个人不得批准免缴、减缴易地建设费", "国家规定的易地建设费减免项目", .ban⟩
theorem rule_d12e171e09d9_14 (e : Evidence) :
    (review check_d12e171e09d9_14 e = .setAside ↔ e.generalCase check_d12e171e09d9_14.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d12e171e09d9_14.exception = .yes) ∧
    (e.generalCase check_d12e171e09d9_14.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d12e171e09d9_14.exception = .no → review check_d12e171e09d9_14 e = active check_d12e171e09d9_14 e) :=
  ⟨exception_iff check_d12e171e09d9_14 e, ordinary check_d12e171e09d9_14 e⟩
example : tests check_d12e171e09d9_14 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五十九条（节选）　使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序有不同规定的，可以适用其规定，但违背中华人民共和国的社会公共利益的除外。
选择分支的明文例外
-/
def check_25a91bd07b24_59 : Rule :=
  ⟨"使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序有不同规定的，可以适用其规定，但违背中华人民共和国的社会公共利益的除外。", "使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序有不同规定的，可以适用其规定", "违背中华人民共和国的社会公共利益的", .option⟩
theorem rule_25a91bd07b24_59 (e : Evidence) :
    (review check_25a91bd07b24_59 e = .setAside ↔ e.generalCase check_25a91bd07b24_59.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_25a91bd07b24_59.exception = .yes) ∧
    (e.generalCase check_25a91bd07b24_59.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_25a91bd07b24_59.exception = .no → review check_25a91bd07b24_59 e = active check_25a91bd07b24_59 e) :=
  ⟨exception_iff check_25a91bd07b24_59 e, ordinary check_25a91bd07b24_59 e⟩
example : tests check_25a91bd07b24_59 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二十五条（节选）　除法定专项用途的政府非税收入实行专款专用外，政府非税收入实行收支脱钩管理，不得与征收单位支出挂钩。
禁止分支的明文例外
-/
def check_f9862573d194_25 : Rule :=
  ⟨"除法定专项用途的政府非税收入实行专款专用外，政府非税收入实行收支脱钩管理，不得与征收单位支出挂钩。", "政府非税收入实行收支脱钩管理，不得与征收单位支出挂钩", "法定专项用途的政府非税收入实行专款专用", .ban⟩
theorem rule_f9862573d194_25 (e : Evidence) :
    (review check_f9862573d194_25 e = .setAside ↔ e.generalCase check_f9862573d194_25.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f9862573d194_25.exception = .yes) ∧
    (e.generalCase check_f9862573d194_25.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f9862573d194_25.exception = .no → review check_f9862573d194_25 e = active check_f9862573d194_25 e) :=
  ⟨exception_iff check_f9862573d194_25 e, ordinary check_f9862573d194_25 e⟩
example : tests check_f9862573d194_25 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
