import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十条（节选）　除法律、行政法规和国务院规定的以及财政部批准的政府性基金、附加外，任何单位不得强迫企业为基金出资。
禁止分支的明文例外
-/
def check_e2af3ded93f5_10 : Rule :=
  ⟨"除法律、行政法规和国务院规定的以及财政部批准的政府性基金、附加外，任何单位不得强迫企业为基金出资。", "任何单位不得强迫企业为基金出资", "法律、行政法规和国务院规定的以及财政部批准的政府性基金、附加", .ban⟩
theorem rule_e2af3ded93f5_10 (e : Evidence) :
    (review check_e2af3ded93f5_10 e = .setAside ↔ e.generalCase check_e2af3ded93f5_10.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_e2af3ded93f5_10.exception = .yes) ∧
    (e.generalCase check_e2af3ded93f5_10.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_e2af3ded93f5_10.exception = .no → review check_e2af3ded93f5_10 e = active check_e2af3ded93f5_10 e) :=
  ⟨exception_iff check_e2af3ded93f5_10 e, ordinary check_e2af3ded93f5_10 e⟩
example : tests check_e2af3ded93f5_10 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第二十三条（节选）　航道建设、养护产生的疏浚砂（含土、卵石等），除项目自用外，由区县（自治县）人民政府综合利用、统一处置，不得由企业或者个人自行销售。
禁止分支的明文例外
-/
def check_01b1d183b832_23 : Rule :=
  ⟨"航道建设、养护产生的疏浚砂（含土、卵石等），除项目自用外，由区县（自治县）人民政府综合利用、统一处置，不得由企业或者个人自行销售。", "由区县（自治县）人民政府综合利用、统一处置，不得由企业或者个人自行销售", "项目自用", .ban⟩
theorem rule_01b1d183b832_23 (e : Evidence) :
    (review check_01b1d183b832_23 e = .setAside ↔ e.generalCase check_01b1d183b832_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_01b1d183b832_23.exception = .yes) ∧
    (e.generalCase check_01b1d183b832_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_01b1d183b832_23.exception = .no → review check_01b1d183b832_23 e = active check_01b1d183b832_23 e) :=
  ⟨exception_iff check_01b1d183b832_23 e, ordinary check_01b1d183b832_23 e⟩
example : tests check_01b1d183b832_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第六条（节选）　议事协调机构、临时机构，未经法律、法规授权的企业事业单位，不得制定规范性文件，法律、法规和国家有关规定另有规定的除外。
禁止分支的明文例外
-/
def check_4b078fa4f571_6 : Rule :=
  ⟨"议事协调机构、临时机构，未经法律、法规授权的企业事业单位，不得制定规范性文件，法律、法规和国家有关规定另有规定的除外。", "议事协调机构、临时机构，未经法律、法规授权的企业事业单位，不得制定规范性文件", "法律、法规和国家有关规定另有规定的", .ban⟩
theorem rule_4b078fa4f571_6 (e : Evidence) :
    (review check_4b078fa4f571_6 e = .setAside ↔ e.generalCase check_4b078fa4f571_6.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_4b078fa4f571_6.exception = .yes) ∧
    (e.generalCase check_4b078fa4f571_6.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_4b078fa4f571_6.exception = .no → review check_4b078fa4f571_6 e = active check_4b078fa4f571_6 e) :=
  ⟨exception_iff check_4b078fa4f571_6 e, ordinary check_4b078fa4f571_6 e⟩
example : tests check_4b078fa4f571_6 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
