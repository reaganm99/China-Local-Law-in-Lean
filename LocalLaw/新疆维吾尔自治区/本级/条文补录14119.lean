import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二十六条（节选）　向自治区人民代表大会提出的法规案，在自治区人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议审议后，作出提请自治区人民代表大会审议的决定。
前一环节结束后的事项时序
-/
def check_f9fdba8a2601_26 : Rule :=
  ⟨"向自治区人民代表大会提出的法规案，在自治区人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议审议后", .done, "，作出提请自治区人民代表大会审议的决定"⟩
theorem rule_f9fdba8a2601_26 (e : Evidence) :
    review check_f9fdba8a2601_26 e = .inOrder ↔ e.scope check_f9fdba8a2601_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f9fdba8a2601_26.before = .yes ∧ requiredOutcome check_f9fdba8a2601_26 e = .yes ∧
      e.secondRecorded check_f9fdba8a2601_26.next = .yes ∧ ∃ i j, e.position check_f9fdba8a2601_26.before = some i ∧
        e.position check_f9fdba8a2601_26.next = some j ∧ i < j :=
  order_iff check_f9fdba8a2601_26 e
example : tests check_f9fdba8a2601_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十九条（节选）　农村公路建设项目法人应当按照档案管理有关规定，收集、整理、保存工程资料，建立工程档案，在项目验收合格后移交县（市、区）人民政府交通运输主管部门。
经准许或通过后的事项时序
-/
def check_2cee74f49287_19 : Rule :=
  ⟨"农村公路建设项目法人应当按照档案管理有关规定，收集、整理、保存工程资料，建立工程档案，在项目验收合格后", .positive, "移交县（市、区）人民政府交通运输主管部门"⟩
theorem rule_2cee74f49287_19 (e : Evidence) :
    review check_2cee74f49287_19 e = .inOrder ↔ e.scope check_2cee74f49287_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2cee74f49287_19.before = .yes ∧ requiredOutcome check_2cee74f49287_19 e = .yes ∧
      e.secondRecorded check_2cee74f49287_19.next = .yes ∧ ∃ i j, e.position check_2cee74f49287_19.before = some i ∧
        e.position check_2cee74f49287_19.next = some j ∧ i < j :=
  order_iff check_2cee74f49287_19 e
example : tests check_2cee74f49287_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第十三条（节选）　坎儿井保护名录由坎儿井所在地州、市（地）人民政府水行政主管部门会同文物行政等相关部门组织编制，报请自治区水行政主管部门、文物行政部门批准后向社会公布。
经准许或通过后的事项时序
-/
def check_b4af8d981ad3_13 : Rule :=
  ⟨"坎儿井保护名录由坎儿井所在地州、市（地）人民政府水行政主管部门会同文物行政等相关部门组织编制，报请自治区水行政主管部门、文物行政部门批准后", .positive, "向社会公布"⟩
theorem rule_b4af8d981ad3_13 (e : Evidence) :
    review check_b4af8d981ad3_13 e = .inOrder ↔ e.scope check_b4af8d981ad3_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b4af8d981ad3_13.before = .yes ∧ requiredOutcome check_b4af8d981ad3_13 e = .yes ∧
      e.secondRecorded check_b4af8d981ad3_13.next = .yes ∧ ∃ i j, e.position check_b4af8d981ad3_13.before = some i ∧
        e.position check_b4af8d981ad3_13.next = some j ∧ i < j :=
  order_iff check_b4af8d981ad3_13 e
example : tests check_b4af8d981ad3_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十三条（节选）　宗教活动场所符合法人条件的，经所在地宗教团体同意，并报县级人民政府宗教事务部门审查同意后，向同级人民政府民政部门申请办理法人登记。
经准许或通过后的事项时序
-/
def check_bffa01816302_23 : Rule :=
  ⟨"宗教活动场所符合法人条件的，经所在地宗教团体同意，并报县级人民政府宗教事务部门审查同意后", .positive, "，向同级人民政府民政部门申请办理法人登记"⟩
theorem rule_bffa01816302_23 (e : Evidence) :
    review check_bffa01816302_23 e = .inOrder ↔ e.scope check_bffa01816302_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_bffa01816302_23.before = .yes ∧ requiredOutcome check_bffa01816302_23 e = .yes ∧
      e.secondRecorded check_bffa01816302_23.next = .yes ∧ ∃ i j, e.position check_bffa01816302_23.before = some i ∧
        e.position check_bffa01816302_23.next = some j ∧ i < j :=
  order_iff check_bffa01816302_23 e
example : tests check_bffa01816302_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第九条（节选）　县级以上人民政府水行政主管部门应当会同同级人民政府有关部门，依据自治区水土流失调查结果，提出划定本行政区域水土流失重点预防区和重点治理区的方案，经本级人民政府批准后予以公告。
经准许或通过后的事项时序
-/
def check_8e3612cdba1d_9 : Rule :=
  ⟨"县级以上人民政府水行政主管部门应当会同同级人民政府有关部门，依据自治区水土流失调查结果，提出划定本行政区域水土流失重点预防区和重点治理区的方案，经本级人民政府批准后", .positive, "予以公告"⟩
theorem rule_8e3612cdba1d_9 (e : Evidence) :
    review check_8e3612cdba1d_9 e = .inOrder ↔ e.scope check_8e3612cdba1d_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8e3612cdba1d_9.before = .yes ∧ requiredOutcome check_8e3612cdba1d_9 e = .yes ∧
      e.secondRecorded check_8e3612cdba1d_9.next = .yes ∧ ∃ i j, e.position check_8e3612cdba1d_9.before = some i ∧
        e.position check_8e3612cdba1d_9.next = some j ∧ i < j :=
  order_iff check_8e3612cdba1d_9 e
example : tests check_8e3612cdba1d_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十五条（节选）　确需改变用途的，按照本条例第二十四条第一款第八项表决程序，经业主大会同意后，依法办理相关手续。
经准许或通过后的事项时序
-/
def check_4ff48313a194_65 : Rule :=
  ⟨"确需改变用途的，按照本条例第二十四条第一款第八项表决程序，经业主大会同意后", .positive, "，依法办理相关手续"⟩
theorem rule_4ff48313a194_65 (e : Evidence) :
    review check_4ff48313a194_65 e = .inOrder ↔ e.scope check_4ff48313a194_65.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4ff48313a194_65.before = .yes ∧ requiredOutcome check_4ff48313a194_65 e = .yes ∧
      e.secondRecorded check_4ff48313a194_65.next = .yes ∧ ∃ i j, e.position check_4ff48313a194_65.before = some i ∧
        e.position check_4ff48313a194_65.next = some j ∧ i < j :=
  order_iff check_4ff48313a194_65 e
example : tests check_4ff48313a194_65 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
