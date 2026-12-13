import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十六条（节选）　青海湖景区从青海湖湖岸线东至环湖东路以外五十米、西至环湖西路以外五十米、南至109国道以外一百米、北至青藏铁路以外一百米范围内，除沿湖乡镇依据城乡规划建设的项目外，禁止新建、扩建、改建与景区保护无关的永久性建筑物、构筑物。
禁止分支的明文例外
-/
def check_ca7e241896f9_16 : Rule :=
  ⟨"青海湖景区从青海湖湖岸线东至环湖东路以外五十米、西至环湖西路以外五十米、南至109国道以外一百米、北至青藏铁路以外一百米范围内，除沿湖乡镇依据城乡规划建设的项目外，禁止新建、扩建、改建与景区保护无关的永久性建筑物、构筑物。", "禁止新建、扩建、改建与景区保护无关的永久性建筑物、构筑物", "沿湖乡镇依据城乡规划建设的项目", .ban⟩
theorem rule_ca7e241896f9_16 (e : Evidence) :
    (review check_ca7e241896f9_16 e = .setAside ↔ e.generalCase check_ca7e241896f9_16.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ca7e241896f9_16.exception = .yes) ∧
    (e.generalCase check_ca7e241896f9_16.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ca7e241896f9_16.exception = .no → review check_ca7e241896f9_16 e = active check_ca7e241896f9_16 e) :=
  ⟨exception_iff check_ca7e241896f9_16 e, ordinary check_ca7e241896f9_16 e⟩
example : tests check_ca7e241896f9_16 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十一条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公厅应当在会议举行的七日前，将地方性法规草案及其说明发给常务委员会组成人员。
义务分支的明文例外
-/
def check_e847b4816944_31 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公厅应当在会议举行的七日前，将地方性法规草案及其说明发给常务委员会组成人员。", "常务委员会办公厅应当在会议举行的七日前，将地方性法规草案及其说明发给常务委员会组成人员", "特殊情况", .duty⟩
theorem rule_e847b4816944_31 (e : Evidence) :
    (review check_e847b4816944_31 e = .setAside ↔ e.generalCase check_e847b4816944_31.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_e847b4816944_31.exception = .yes) ∧
    (e.generalCase check_e847b4816944_31.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_e847b4816944_31.exception = .no → review check_e847b4816944_31 e = active check_e847b4816944_31 e) :=
  ⟨exception_iff check_e847b4816944_31 e, ordinary check_e847b4816944_31 e⟩
example : tests check_e847b4816944_31 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十条（节选）　列入常务委员会会议议程的地方性法规案、批准地方性法规和自治条例、单行条例等地方立法议案，重大事项的议案和报告等，除特殊情况外，应当在会议举行的七日前发给常务委员会组成人员。
义务分支的明文例外
-/
def check_e2000a668a9f_10 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案、批准地方性法规和自治条例、单行条例等地方立法议案，重大事项的议案和报告等，除特殊情况外，应当在会议举行的七日前发给常务委员会组成人员。", "应当在会议举行的七日前发给常务委员会组成人员", "特殊情况", .duty⟩
theorem rule_e2000a668a9f_10 (e : Evidence) :
    (review check_e2000a668a9f_10 e = .setAside ↔ e.generalCase check_e2000a668a9f_10.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_e2000a668a9f_10.exception = .yes) ∧
    (e.generalCase check_e2000a668a9f_10.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_e2000a668a9f_10.exception = .no → review check_e2000a668a9f_10 e = active check_e2000a668a9f_10 e) :=
  ⟨exception_iff check_e2000a668a9f_10 e, ordinary check_e2000a668a9f_10 e⟩
example : tests check_e2000a668a9f_10 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第四十条（节选）　使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序有不同规定的，可以适用其规定，但违背中华人民共和国社会公共利益的除外。
选择分支的明文例外
-/
def check_d9776e78a871_40 : Rule :=
  ⟨"使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序有不同规定的，可以适用其规定，但违背中华人民共和国社会公共利益的除外。", "使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序有不同规定的，可以适用其规定", "违背中华人民共和国社会公共利益的", .option⟩
theorem rule_d9776e78a871_40 (e : Evidence) :
    (review check_d9776e78a871_40 e = .setAside ↔ e.generalCase check_d9776e78a871_40.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d9776e78a871_40.exception = .yes) ∧
    (e.generalCase check_d9776e78a871_40.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d9776e78a871_40.exception = .no → review check_d9776e78a871_40 e = active check_d9776e78a871_40 e) :=
  ⟨exception_iff check_d9776e78a871_40 e, ordinary check_d9776e78a871_40 e⟩
example : tests check_d9776e78a871_40 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
