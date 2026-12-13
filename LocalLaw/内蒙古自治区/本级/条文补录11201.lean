import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二十七条（节选）　地方性法规案，设区的市人民代表大会及其常务委员会报请批准的地方性法规，鄂伦春自治旗、鄂温克族自治旗、莫力达瓦达斡尔族自治旗报请批准的自治条例和单行条例，由相关工作委员会审查后，经主任会议决定，提请常务委员会会议审议。
前一环节结束后的事项时序
-/
def check_3f6593e7d9cb_27 : Rule :=
  ⟨"地方性法规案，设区的市人民代表大会及其常务委员会报请批准的地方性法规，鄂伦春自治旗、鄂温克族自治旗、莫力达瓦达斡尔族自治旗报请批准的自治条例和单行条例，由相关工作委员会审查后", .done, "，经主任会议决定，提请常务委员会会议审议"⟩
theorem rule_3f6593e7d9cb_27 (e : Evidence) :
    review check_3f6593e7d9cb_27 e = .inOrder ↔ e.scope check_3f6593e7d9cb_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3f6593e7d9cb_27.before = .yes ∧ requiredOutcome check_3f6593e7d9cb_27 e = .yes ∧
      e.secondRecorded check_3f6593e7d9cb_27.next = .yes ∧ ∃ i j, e.position check_3f6593e7d9cb_27.before = some i ∧
        e.position check_3f6593e7d9cb_27.next = some j ∧ i < j :=
  order_iff check_3f6593e7d9cb_27 e
example : tests check_3f6593e7d9cb_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第二十六条（节选）　在宗教活动场所内改建、新建建筑物的，应当经所在地的旗县级以上人民政府宗教事务部门批准后，依法办理规划、建设等手续。
经准许或通过后的事项时序
-/
def check_2e018201071f_26 : Rule :=
  ⟨"在宗教活动场所内改建、新建建筑物的，应当经所在地的旗县级以上人民政府宗教事务部门批准后", .positive, "，依法办理规划、建设等手续"⟩
theorem rule_2e018201071f_26 (e : Evidence) :
    review check_2e018201071f_26 e = .inOrder ↔ e.scope check_2e018201071f_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2e018201071f_26.before = .yes ∧ requiredOutcome check_2e018201071f_26 e = .yes ∧
      e.secondRecorded check_2e018201071f_26.next = .yes ∧ ∃ i j, e.position check_2e018201071f_26.before = some i ∧
        e.position check_2e018201071f_26.next = some j ∧ i < j :=
  order_iff check_2e018201071f_26 e
example : tests check_2e018201071f_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第三条（节选）　嘎查村民委员会的设立、撤销、范围调整，由苏木、乡、民族乡、镇人民政府提出，经嘎查村民会议讨论同意后，报旗县级人民政府批准。
经准许或通过后的事项时序
-/
def check_701d4899eb57_3 : Rule :=
  ⟨"嘎查村民委员会的设立、撤销、范围调整，由苏木、乡、民族乡、镇人民政府提出，经嘎查村民会议讨论同意后", .positive, "，报旗县级人民政府批准"⟩
theorem rule_701d4899eb57_3 (e : Evidence) :
    review check_701d4899eb57_3 e = .inOrder ↔ e.scope check_701d4899eb57_3.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_701d4899eb57_3.before = .yes ∧ requiredOutcome check_701d4899eb57_3 e = .yes ∧
      e.secondRecorded check_701d4899eb57_3.next = .yes ∧ ∃ i j, e.position check_701d4899eb57_3.before = some i ∧
        e.position check_701d4899eb57_3.next = some j ∧ i < j :=
  order_iff check_701d4899eb57_3 e
example : tests check_701d4899eb57_3 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十三条（节选）　常务委员会会议听取专项工作报告后，常务委员会组成人员对专项工作报告要认真进行审议，并提出审议意见。
前一环节结束后的事项时序
-/
def check_875b7914b391_23 : Rule :=
  ⟨"常务委员会会议听取专项工作报告后", .done, "，常务委员会组成人员对专项工作报告要认真进行审议，并提出审议意见"⟩
theorem rule_875b7914b391_23 (e : Evidence) :
    review check_875b7914b391_23 e = .inOrder ↔ e.scope check_875b7914b391_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_875b7914b391_23.before = .yes ∧ requiredOutcome check_875b7914b391_23 e = .yes ∧
      e.secondRecorded check_875b7914b391_23.next = .yes ∧ ∃ i j, e.position check_875b7914b391_23.before = some i ∧
        e.position check_875b7914b391_23.next = some j ∧ i < j :=
  order_iff check_875b7914b391_23 e
example : tests check_875b7914b391_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第二十三条（节选）　经主席团决定列入会议议程的议案，经各代表团审议后，提请大会全体会议表决，作出相应的决定，交有关机关实施。
前一环节结束后的事项时序
-/
def check_b0bcb7d13d80_23 : Rule :=
  ⟨"经主席团决定列入会议议程的议案，经各代表团审议后", .done, "，提请大会全体会议表决，作出相应的决定，交有关机关实施"⟩
theorem rule_b0bcb7d13d80_23 (e : Evidence) :
    review check_b0bcb7d13d80_23 e = .inOrder ↔ e.scope check_b0bcb7d13d80_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b0bcb7d13d80_23.before = .yes ∧ requiredOutcome check_b0bcb7d13d80_23 e = .yes ∧
      e.secondRecorded check_b0bcb7d13d80_23.next = .yes ∧ ∃ i j, e.position check_b0bcb7d13d80_23.before = some i ∧
        e.position check_b0bcb7d13d80_23.next = some j ∧ i < j :=
  order_iff check_b0bcb7d13d80_23 e
example : tests check_b0bcb7d13d80_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第三十三条（节选）　旗县级人民代表大会选举办法草案，经主席团讨论决定，交各代表团审议后，提请大会全体会议通过。
前一环节结束后的事项时序
-/
def check_b0bcb7d13d80_33 : Rule :=
  ⟨"旗县级人民代表大会选举办法草案，经主席团讨论决定，交各代表团审议后", .done, "，提请大会全体会议通过"⟩
theorem rule_b0bcb7d13d80_33 (e : Evidence) :
    review check_b0bcb7d13d80_33 e = .inOrder ↔ e.scope check_b0bcb7d13d80_33.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b0bcb7d13d80_33.before = .yes ∧ requiredOutcome check_b0bcb7d13d80_33 e = .yes ∧
      e.secondRecorded check_b0bcb7d13d80_33.next = .yes ∧ ∃ i j, e.position check_b0bcb7d13d80_33.before = some i ∧
        e.position check_b0bcb7d13d80_33.next = some j ∧ i < j :=
  order_iff check_b0bcb7d13d80_33 e
example : tests check_b0bcb7d13d80_33 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
