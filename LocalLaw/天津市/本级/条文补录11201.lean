import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十九条（节选）　经预告登记的商品房首次登记后，购房人可以直接申请房屋所有权转移登记。
前一环节结束后的事项时序
-/
def check_33d26e8efb13_59 : Rule :=
  ⟨"经预告登记的商品房首次登记后", .done, "，购房人可以直接申请房屋所有权转移登记"⟩
theorem rule_33d26e8efb13_59 (e : Evidence) :
    review check_33d26e8efb13_59 e = .inOrder ↔ e.scope check_33d26e8efb13_59.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_33d26e8efb13_59.before = .yes ∧ requiredOutcome check_33d26e8efb13_59 e = .yes ∧
      e.secondRecorded check_33d26e8efb13_59.next = .yes ∧ ∃ i j, e.position check_33d26e8efb13_59.before = some i ∧
        e.position check_33d26e8efb13_59.next = some j ∧ i < j :=
  order_iff check_33d26e8efb13_59 e
example : tests check_33d26e8efb13_59 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第二十四条（节选）　承办单位答复代表建议、批评和意见，应当按照统一格式行文，经单位负责人签发后，以书面形式答复。
前一环节结束后的事项时序
-/
def check_6d1388a5ca37_24 : Rule :=
  ⟨"承办单位答复代表建议、批评和意见，应当按照统一格式行文，经单位负责人签发后", .done, "，以书面形式答复"⟩
theorem rule_6d1388a5ca37_24 (e : Evidence) :
    review check_6d1388a5ca37_24 e = .inOrder ↔ e.scope check_6d1388a5ca37_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6d1388a5ca37_24.before = .yes ∧ requiredOutcome check_6d1388a5ca37_24 e = .yes ∧
      e.secondRecorded check_6d1388a5ca37_24.next = .yes ∧ ∃ i j, e.position check_6d1388a5ca37_24.before = some i ∧
        e.position check_6d1388a5ca37_24.next = some j ∧ i < j :=
  order_iff check_6d1388a5ca37_24 e
example : tests check_6d1388a5ca37_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十四条（节选）　有关专门委员会进行审议后，向市人民代表大会常务委员会提出审议结果报告。
前一环节结束后的事项时序
-/
def check_afc2181346ad_34 : Rule :=
  ⟨"有关专门委员会进行审议后", .done, "，向市人民代表大会常务委员会提出审议结果报告"⟩
theorem rule_afc2181346ad_34 (e : Evidence) :
    review check_afc2181346ad_34 e = .inOrder ↔ e.scope check_afc2181346ad_34.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_afc2181346ad_34.before = .yes ∧ requiredOutcome check_afc2181346ad_34 e = .yes ∧
      e.secondRecorded check_afc2181346ad_34.next = .yes ∧ ∃ i j, e.position check_afc2181346ad_34.before = some i ∧
        e.position check_afc2181346ad_34.next = some j ∧ i < j :=
  order_iff check_afc2181346ad_34 e
example : tests check_afc2181346ad_34 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第七条（节选）　市和区县商务行政管理部门根据国民经济和社会发展规划以及商业发展的实际需要，编制本区域商业发展专项规划，经同级人民政府批准后组织实施，并向社会公布。
经准许或通过后的事项时序
-/
def check_40171d116b14_7 : Rule :=
  ⟨"市和区县商务行政管理部门根据国民经济和社会发展规划以及商业发展的实际需要，编制本区域商业发展专项规划，经同级人民政府批准后", .positive, "组织实施，并向社会公布"⟩
theorem rule_40171d116b14_7 (e : Evidence) :
    review check_40171d116b14_7 e = .inOrder ↔ e.scope check_40171d116b14_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_40171d116b14_7.before = .yes ∧ requiredOutcome check_40171d116b14_7 e = .yes ∧
      e.secondRecorded check_40171d116b14_7.next = .yes ∧ ∃ i j, e.position check_40171d116b14_7.before = some i ∧
        e.position check_40171d116b14_7.next = some j ∧ i < j :=
  order_iff check_40171d116b14_7 e
example : tests check_40171d116b14_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第十四条（节选）　乡、镇、街道办事处行政区划名称的命名，按照行政区划审批权限和程序办理后，向市地名主管部门备案。
前一环节结束后的事项时序
-/
def check_1deeda4d6617_14 : Rule :=
  ⟨"乡、镇、街道办事处行政区划名称的命名，按照行政区划审批权限和程序办理后", .done, "，向市地名主管部门备案"⟩
theorem rule_1deeda4d6617_14 (e : Evidence) :
    review check_1deeda4d6617_14 e = .inOrder ↔ e.scope check_1deeda4d6617_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1deeda4d6617_14.before = .yes ∧ requiredOutcome check_1deeda4d6617_14 e = .yes ∧
      e.secondRecorded check_1deeda4d6617_14.next = .yes ∧ ∃ i j, e.position check_1deeda4d6617_14.before = some i ∧
        e.position check_1deeda4d6617_14.next = some j ∧ i < j :=
  order_iff check_1deeda4d6617_14 e
example : tests check_1deeda4d6617_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二十二条（节选）　建设地源热泵工程需要凿井的单位和个人，应当向水行政主管部门提出申请，经批准后方可施工。
经准许或通过后的事项时序
-/
def check_47bcc89184c6_22 : Rule :=
  ⟨"建设地源热泵工程需要凿井的单位和个人，应当向水行政主管部门提出申请，经批准后", .positive, "方可施工"⟩
theorem rule_47bcc89184c6_22 (e : Evidence) :
    review check_47bcc89184c6_22 e = .inOrder ↔ e.scope check_47bcc89184c6_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_47bcc89184c6_22.before = .yes ∧ requiredOutcome check_47bcc89184c6_22 e = .yes ∧
      e.secondRecorded check_47bcc89184c6_22.next = .yes ∧ ∃ i j, e.position check_47bcc89184c6_22.before = some i ∧
        e.position check_47bcc89184c6_22.next = some j ∧ i < j :=
  order_iff check_47bcc89184c6_22 e
example : tests check_47bcc89184c6_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第七条（节选）　由国务院农业行政主管部门登记的肥料产品，按规定需要初审的，经市农业行政主管部门审核后，报国务院农业行政主管部门审批。
前一环节结束后的事项时序
-/
def check_f226822ee1b4_7 : Rule :=
  ⟨"由国务院农业行政主管部门登记的肥料产品，按规定需要初审的，经市农业行政主管部门审核后", .done, "，报国务院农业行政主管部门审批"⟩
theorem rule_f226822ee1b4_7 (e : Evidence) :
    review check_f226822ee1b4_7 e = .inOrder ↔ e.scope check_f226822ee1b4_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f226822ee1b4_7.before = .yes ∧ requiredOutcome check_f226822ee1b4_7 e = .yes ∧
      e.secondRecorded check_f226822ee1b4_7.next = .yes ∧ ∃ i j, e.position check_f226822ee1b4_7.before = some i ∧
        e.position check_f226822ee1b4_7.next = some j ∧ i < j :=
  order_iff check_f226822ee1b4_7 e
example : tests check_f226822ee1b4_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
