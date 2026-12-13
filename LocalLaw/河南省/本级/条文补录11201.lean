import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第十五条（节选）　林权确定后，由县级以上人民政府发给权属证书。
前一环节结束后的事项时序
-/
def check_cc9f9c34a959_15 : Rule :=
  ⟨"林权确定后", .done, "，由县级以上人民政府发给权属证书"⟩
theorem rule_cc9f9c34a959_15 (e : Evidence) :
    review check_cc9f9c34a959_15 e = .inOrder ↔ e.scope check_cc9f9c34a959_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_cc9f9c34a959_15.before = .yes ∧ requiredOutcome check_cc9f9c34a959_15 e = .yes ∧
      e.secondRecorded check_cc9f9c34a959_15.next = .yes ∧ ∃ i j, e.position check_cc9f9c34a959_15.before = some i ∧
        e.position check_cc9f9c34a959_15.next = some j ∧ i < j :=
  order_iff check_cc9f9c34a959_15 e
example : tests check_cc9f9c34a959_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第十三条（节选）　云台山景区内资源的开发、利用，应当依据云台山景区总体规划，经云台山景区管理委员会审查同意，依法报有关部门批准后方可进行。
经准许或通过后的事项时序
-/
def check_9d14d090eaf7_13 : Rule :=
  ⟨"云台山景区内资源的开发、利用，应当依据云台山景区总体规划，经云台山景区管理委员会审查同意，依法报有关部门批准后", .positive, "方可进行"⟩
theorem rule_9d14d090eaf7_13 (e : Evidence) :
    review check_9d14d090eaf7_13 e = .inOrder ↔ e.scope check_9d14d090eaf7_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_9d14d090eaf7_13.before = .yes ∧ requiredOutcome check_9d14d090eaf7_13 e = .yes ∧
      e.secondRecorded check_9d14d090eaf7_13.next = .yes ∧ ∃ i j, e.position check_9d14d090eaf7_13.before = some i ∧
        e.position check_9d14d090eaf7_13.next = some j ∧ i < j :=
  order_iff check_9d14d090eaf7_13 e
example : tests check_9d14d090eaf7_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十七条（节选）　设区的市的人民代表大会及其常务委员会根据区域协调发展的需要，可以协同制定地方性法规，报省人民代表大会常务委员会批准后，在本行政区域或者有关区域内施行。
经准许或通过后的事项时序
-/
def check_8f72b9c1c125_67 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会根据区域协调发展的需要，可以协同制定地方性法规，报省人民代表大会常务委员会批准后", .positive, "，在本行政区域或者有关区域内施行"⟩
theorem rule_8f72b9c1c125_67 (e : Evidence) :
    review check_8f72b9c1c125_67 e = .inOrder ↔ e.scope check_8f72b9c1c125_67.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8f72b9c1c125_67.before = .yes ∧ requiredOutcome check_8f72b9c1c125_67 e = .yes ∧
      e.secondRecorded check_8f72b9c1c125_67.next = .yes ∧ ∃ i j, e.position check_8f72b9c1c125_67.before = some i ∧
        e.position check_8f72b9c1c125_67.next = some j ∧ i < j :=
  order_iff check_8f72b9c1c125_67 e
example : tests check_8f72b9c1c125_67 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七十二条（节选）　省人民代表大会常务委员会对报请批准的地方性法规，经一次会议审议后即交付表决。
前一环节结束后的事项时序
-/
def check_8f72b9c1c125_72 : Rule :=
  ⟨"省人民代表大会常务委员会对报请批准的地方性法规，经一次会议审议后", .done, "即交付表决"⟩
theorem rule_8f72b9c1c125_72 (e : Evidence) :
    review check_8f72b9c1c125_72 e = .inOrder ↔ e.scope check_8f72b9c1c125_72.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8f72b9c1c125_72.before = .yes ∧ requiredOutcome check_8f72b9c1c125_72 e = .yes ∧
      e.secondRecorded check_8f72b9c1c125_72.next = .yes ∧ ∃ i j, e.position check_8f72b9c1c125_72.before = some i ∧
        e.position check_8f72b9c1c125_72.next = some j ∧ i < j :=
  order_iff check_8f72b9c1c125_72 e
example : tests check_8f72b9c1c125_72 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二十二条（节选）　房地产开发项目竣工，依法验收合格后，方可交付使用。
经准许或通过后的事项时序
-/
def check_05959a896a9e_22 : Rule :=
  ⟨"房地产开发项目竣工，依法验收合格后", .positive, "，方可交付使用"⟩
theorem rule_05959a896a9e_22 (e : Evidence) :
    review check_05959a896a9e_22 e = .inOrder ↔ e.scope check_05959a896a9e_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_05959a896a9e_22.before = .yes ∧ requiredOutcome check_05959a896a9e_22 e = .yes ∧
      e.secondRecorded check_05959a896a9e_22.next = .yes ∧ ∃ i j, e.position check_05959a896a9e_22.before = some i ∧
        e.position check_05959a896a9e_22.next = some j ∧ i < j :=
  order_iff check_05959a896a9e_22 e
example : tests check_05959a896a9e_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十五条（节选）　省外宗教教职人员到本省担任宗教活动场所主要教职的，应当由拟任用该宗教教职人员的宗教活动场所征得所在地宗教团体同意后，报县级人民政府宗教事务部门，由县级人民政府宗教事务部门逐级报省人民政府宗教事务部门备案。
经准许或通过后的事项时序
-/
def check_8ac7202f8442_35 : Rule :=
  ⟨"省外宗教教职人员到本省担任宗教活动场所主要教职的，应当由拟任用该宗教教职人员的宗教活动场所征得所在地宗教团体同意后", .positive, "，报县级人民政府宗教事务部门，由县级人民政府宗教事务部门逐级报省人民政府宗教事务部门备案"⟩
theorem rule_8ac7202f8442_35 (e : Evidence) :
    review check_8ac7202f8442_35 e = .inOrder ↔ e.scope check_8ac7202f8442_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8ac7202f8442_35.before = .yes ∧ requiredOutcome check_8ac7202f8442_35 e = .yes ∧
      e.secondRecorded check_8ac7202f8442_35.next = .yes ∧ ∃ i j, e.position check_8ac7202f8442_35.before = some i ∧
        e.position check_8ac7202f8442_35.next = some j ∧ i < j :=
  order_iff check_8ac7202f8442_35 e
example : tests check_8ac7202f8442_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十八条（节选）　宗教教职人员离任宗教活动场所主要教职的，应当在接受离任财务审查后，按照任职备案程序办理注销备案手续。
前一环节结束后的事项时序
-/
def check_8ac7202f8442_38 : Rule :=
  ⟨"宗教教职人员离任宗教活动场所主要教职的，应当在接受离任财务审查后", .done, "，按照任职备案程序办理注销备案手续"⟩
theorem rule_8ac7202f8442_38 (e : Evidence) :
    review check_8ac7202f8442_38 e = .inOrder ↔ e.scope check_8ac7202f8442_38.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8ac7202f8442_38.before = .yes ∧ requiredOutcome check_8ac7202f8442_38 e = .yes ∧
      e.secondRecorded check_8ac7202f8442_38.next = .yes ∧ ∃ i j, e.position check_8ac7202f8442_38.before = some i ∧
        e.position check_8ac7202f8442_38.next = some j ∧ i < j :=
  order_iff check_8ac7202f8442_38 e
example : tests check_8ac7202f8442_38 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
