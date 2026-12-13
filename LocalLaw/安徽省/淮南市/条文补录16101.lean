import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第三十四条（节选）　教职员工未按本条例履行职责，对发生学生人身伤害事故负有责任的，由所在学校或者教育行政部门视情节轻重给予批评教育、行政处分或者解聘。
分句明示条件·完整前件与指定办理分支
-/
def check_328fb01f80c8_34 : Rule :=
  ⟨"教职员工未按本条例履行职责，对发生学生人身伤害事故负有责任的", "由所在学校或者教育行政部门视情节轻重给予批评教育、行政处分或者解聘", .assignment⟩
theorem rule_328fb01f80c8_34 (e : Evidence) :
    applyRule check_328fb01f80c8_34 e = result check_328fb01f80c8_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_328fb01f80c8_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_328fb01f80c8_34.response = .yes :=
  triggered_iff check_328fb01f80c8_34 e
example : tests check_328fb01f80c8_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第三十六条（节选）　学生人身伤害事故当事人以及其他有关人员，在事故处理过程中，扰乱学校正常教育教学秩序，或者侵犯学校、教职员工、学生合法权益，违反治安管理规定的，由公安机关依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_328fb01f80c8_36 : Rule :=
  ⟨"学生人身伤害事故当事人以及其他有关人员，在事故处理过程中，扰乱学校正常教育教学秩序，或者侵犯学校、教职员工、学生合法权益，违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_328fb01f80c8_36 (e : Evidence) :
    applyRule check_328fb01f80c8_36 e = result check_328fb01f80c8_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_328fb01f80c8_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_328fb01f80c8_36.response = .yes :=
  triggered_iff check_328fb01f80c8_36 e
example : tests check_328fb01f80c8_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十六条（节选）　中小学校、幼儿园需要停办、分立、合并、置换、搬迁的，分别由市、县（区）教育行政主管部门会同城乡规划和国土资源等行政主管部门提出方案，报市、县（区）人民政府批准。
分句明示条件·完整前件与指定办理分支
-/
def check_1ac784f9fbd1_16 : Rule :=
  ⟨"中小学校、幼儿园需要停办、分立、合并、置换、搬迁的", "分别由市、县（区）教育行政主管部门会同城乡规划和国土资源等行政主管部门提出方案，报市、县（区）人民政府批准", .assignment⟩
theorem rule_1ac784f9fbd1_16 (e : Evidence) :
    applyRule check_1ac784f9fbd1_16 e = result check_1ac784f9fbd1_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ac784f9fbd1_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ac784f9fbd1_16.response = .yes :=
  triggered_iff check_1ac784f9fbd1_16 e
example : tests check_1ac784f9fbd1_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第三十五条（节选）　违反本条例规定，申请保障性住房的家庭以隐瞒或者虚报人口、户籍、收入（资产）和住房等状况的方式作假的，由市房地产行政主管部门驳回其申请或者取消其轮候资格；
分句明示条件·完整前件与指定办理分支
-/
def check_9e2aeb89dcff_35 : Rule :=
  ⟨"违反本条例规定，申请保障性住房的家庭以隐瞒或者虚报人口、户籍、收入（资产）和住房等状况的方式作假的", "由市房地产行政主管部门驳回其申请或者取消其轮候资格", .assignment⟩
theorem rule_9e2aeb89dcff_35 (e : Evidence) :
    applyRule check_9e2aeb89dcff_35 e = result check_9e2aeb89dcff_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e2aeb89dcff_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e2aeb89dcff_35.response = .yes :=
  triggered_iff check_9e2aeb89dcff_35 e
example : tests check_9e2aeb89dcff_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
