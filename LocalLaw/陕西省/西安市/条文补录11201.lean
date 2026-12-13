import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第五十条（节选）　管理中心可以根据本条例制定住房公积金缴存、提取、使用等实施细则，经西安住房公积金管理委员会审核，报市人民政府批准并向社会公布后执行。
前一环节结束后的事项时序
-/
def check_aa3fb0c3dd9d_50 : Rule :=
  ⟨"管理中心可以根据本条例制定住房公积金缴存、提取、使用等实施细则，经西安住房公积金管理委员会审核，报市人民政府批准并向社会公布后", .done, "执行"⟩
theorem rule_aa3fb0c3dd9d_50 (e : Evidence) :
    review check_aa3fb0c3dd9d_50 e = .inOrder ↔ e.scope check_aa3fb0c3dd9d_50.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_aa3fb0c3dd9d_50.before = .yes ∧ requiredOutcome check_aa3fb0c3dd9d_50 e = .yes ∧
      e.secondRecorded check_aa3fb0c3dd9d_50.next = .yes ∧ ∃ i j, e.position check_aa3fb0c3dd9d_50.before = some i ∧
        e.position check_aa3fb0c3dd9d_50.next = some j ∧ i < j :=
  order_iff check_aa3fb0c3dd9d_50 e
example : tests check_aa3fb0c3dd9d_50 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第二十八条（节选）　因城市基础设施建设确需迁移、改建综合管廊的，经市、区县人民政府依职权批准后，依法办理相关手续。
经准许或通过后的事项时序
-/
def check_917b78c19c03_28 : Rule :=
  ⟨"因城市基础设施建设确需迁移、改建综合管廊的，经市、区县人民政府依职权批准后", .positive, "，依法办理相关手续"⟩
theorem rule_917b78c19c03_28 (e : Evidence) :
    review check_917b78c19c03_28 e = .inOrder ↔ e.scope check_917b78c19c03_28.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_917b78c19c03_28.before = .yes ∧ requiredOutcome check_917b78c19c03_28 e = .yes ∧
      e.secondRecorded check_917b78c19c03_28.next = .yes ∧ ∃ i j, e.position check_917b78c19c03_28.before = some i ∧
        e.position check_917b78c19c03_28.next = some j ∧ i < j :=
  order_iff check_917b78c19c03_28 e
example : tests check_917b78c19c03_28 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十三条（节选）　转租合同生效后，转租人按照合同约定，享有出租人的权利，承担出租人的义务，并继续履行原租赁合同约定的承租人的义务。
前一环节结束后的事项时序
-/
def check_43c3ff0b4ddb_33 : Rule :=
  ⟨"转租合同生效后", .done, "，转租人按照合同约定，享有出租人的权利，承担出租人的义务，并继续履行原租赁合同约定的承租人的义务"⟩
theorem rule_43c3ff0b4ddb_33 (e : Evidence) :
    review check_43c3ff0b4ddb_33 e = .inOrder ↔ e.scope check_43c3ff0b4ddb_33.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_43c3ff0b4ddb_33.before = .yes ∧ requiredOutcome check_43c3ff0b4ddb_33 e = .yes ∧
      e.secondRecorded check_43c3ff0b4ddb_33.next = .yes ∧ ∃ i j, e.position check_43c3ff0b4ddb_33.before = some i ∧
        e.position check_43c3ff0b4ddb_33.next = some j ∧ i < j :=
  order_iff check_43c3ff0b4ddb_33 e
example : tests check_43c3ff0b4ddb_33 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第四十七条（节选）　区县生态环境主管部门、农业部门依据法律法规制定的畜禽禁养区划定方案，经市生态环境主管部门、农业农村部门技术审核后，报请同级人民政府批准并向社会公布。
前一环节结束后的事项时序
-/
def check_13c7196527c7_47 : Rule :=
  ⟨"区县生态环境主管部门、农业部门依据法律法规制定的畜禽禁养区划定方案，经市生态环境主管部门、农业农村部门技术审核后", .done, "，报请同级人民政府批准并向社会公布"⟩
theorem rule_13c7196527c7_47 (e : Evidence) :
    review check_13c7196527c7_47 e = .inOrder ↔ e.scope check_13c7196527c7_47.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_13c7196527c7_47.before = .yes ∧ requiredOutcome check_13c7196527c7_47 e = .yes ∧
      e.secondRecorded check_13c7196527c7_47.next = .yes ∧ ∃ i j, e.position check_13c7196527c7_47.before = some i ∧
        e.position check_13c7196527c7_47.next = some j ∧ i < j :=
  order_iff check_13c7196527c7_47 e
example : tests check_13c7196527c7_47 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
