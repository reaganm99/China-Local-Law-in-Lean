import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十四条（节选）　修改风景区详细规划，由风景区管委会会同市规划主管部门提出修改意见，报市人民政府同意后，向法定编制部门提出修改建议，并报原审批机关批准。
经准许或通过后的事项时序
-/
def check_423e666bec29_14 : Rule :=
  ⟨"修改风景区详细规划，由风景区管委会会同市规划主管部门提出修改意见，报市人民政府同意后", .positive, "，向法定编制部门提出修改建议，并报原审批机关批准"⟩
theorem rule_423e666bec29_14 (e : Evidence) :
    review check_423e666bec29_14 e = .inOrder ↔ e.scope check_423e666bec29_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_423e666bec29_14.before = .yes ∧ requiredOutcome check_423e666bec29_14 e = .yes ∧
      e.secondRecorded check_423e666bec29_14.next = .yes ∧ ∃ i j, e.position check_423e666bec29_14.before = some i ∧
        e.position check_423e666bec29_14.next = some j ∧ i < j :=
  order_iff check_423e666bec29_14 e
example : tests check_423e666bec29_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第二十一条（节选）　承办单位在议案、建议办理工作完成后，依法将有关资料立卷归档。
前一环节结束后的事项时序
-/
def check_17f5b6d06518_21 : Rule :=
  ⟨"承办单位在议案、建议办理工作完成后", .done, "，依法将有关资料立卷归档"⟩
theorem rule_17f5b6d06518_21 (e : Evidence) :
    review check_17f5b6d06518_21 e = .inOrder ↔ e.scope check_17f5b6d06518_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_17f5b6d06518_21.before = .yes ∧ requiredOutcome check_17f5b6d06518_21 e = .yes ∧
      e.secondRecorded check_17f5b6d06518_21.next = .yes ∧ ∃ i j, e.position check_17f5b6d06518_21.before = some i ∧
        e.position check_17f5b6d06518_21.next = some j ∧ i < j :=
  order_iff check_17f5b6d06518_21 e
example : tests check_17f5b6d06518_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十九条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本办法第四章第二节规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_e5f148387d01_19 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本办法第四章第二节规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_e5f148387d01_19 (e : Evidence) :
    review check_e5f148387d01_19 e = .inOrder ↔ e.scope check_e5f148387d01_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e5f148387d01_19.before = .yes ∧ requiredOutcome check_e5f148387d01_19 e = .yes ∧
      e.secondRecorded check_e5f148387d01_19.next = .yes ∧ ∃ i j, e.position check_e5f148387d01_19.before = some i ∧
        e.position check_e5f148387d01_19.next = some j ∧ i < j :=
  order_iff check_e5f148387d01_19 e
example : tests check_e5f148387d01_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第七条（节选）　成立宗教团体，应当按照国务院《社会团体登记管理条例》的规定，经市人民政府宗教事务部门审核同意后，向民政部门申请登记。
经准许或通过后的事项时序
-/
def check_95f689ff31a6_7 : Rule :=
  ⟨"成立宗教团体，应当按照国务院《社会团体登记管理条例》的规定，经市人民政府宗教事务部门审核同意后", .positive, "，向民政部门申请登记"⟩
theorem rule_95f689ff31a6_7 (e : Evidence) :
    review check_95f689ff31a6_7 e = .inOrder ↔ e.scope check_95f689ff31a6_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_95f689ff31a6_7.before = .yes ∧ requiredOutcome check_95f689ff31a6_7 e = .yes ∧
      e.secondRecorded check_95f689ff31a6_7.next = .yes ∧ ∃ i j, e.position check_95f689ff31a6_7.before = some i ∧
        e.position check_95f689ff31a6_7.next = some j ∧ i < j :=
  order_iff check_95f689ff31a6_7 e
example : tests check_95f689ff31a6_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第十三条（节选）　（四）从事图书报刊的出版、批发和音像制品的出版、复录、发行的单位，报市新闻出版行政管理部门审核同意后，按国家、省规定的权限审批。
经准许或通过后的事项时序
-/
def check_1ec5836c191b_13 : Rule :=
  ⟨"（四）从事图书报刊的出版、批发和音像制品的出版、复录、发行的单位，报市新闻出版行政管理部门审核同意后", .positive, "，按国家、省规定的权限审批"⟩
theorem rule_1ec5836c191b_13 (e : Evidence) :
    review check_1ec5836c191b_13 e = .inOrder ↔ e.scope check_1ec5836c191b_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1ec5836c191b_13.before = .yes ∧ requiredOutcome check_1ec5836c191b_13 e = .yes ∧
      e.secondRecorded check_1ec5836c191b_13.next = .yes ∧ ∃ i j, e.position check_1ec5836c191b_13.before = some i ∧
        e.position check_1ec5836c191b_13.next = some j ∧ i < j :=
  order_iff check_1ec5836c191b_13 e
example : tests check_1ec5836c191b_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十二条（节选）　各级各类档案馆根据国家关于档案馆收集档案范围的有关规定，制定本馆收集档案范围细则和工作方案，经上级档案行政管理部门同意后施行。
经准许或通过后的事项时序
-/
def check_2b7db9dc2ddb_12 : Rule :=
  ⟨"各级各类档案馆根据国家关于档案馆收集档案范围的有关规定，制定本馆收集档案范围细则和工作方案，经上级档案行政管理部门同意后", .positive, "施行"⟩
theorem rule_2b7db9dc2ddb_12 (e : Evidence) :
    review check_2b7db9dc2ddb_12 e = .inOrder ↔ e.scope check_2b7db9dc2ddb_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2b7db9dc2ddb_12.before = .yes ∧ requiredOutcome check_2b7db9dc2ddb_12 e = .yes ∧
      e.secondRecorded check_2b7db9dc2ddb_12.next = .yes ∧ ∃ i j, e.position check_2b7db9dc2ddb_12.before = some i ∧
        e.position check_2b7db9dc2ddb_12.next = some j ∧ i < j :=
  order_iff check_2b7db9dc2ddb_12 e
example : tests check_2b7db9dc2ddb_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十七条（节选）　在开发区内兴办企业、事业单位，须向开发区管委会提出申请，经审核批准后，依法办理工商、税务登记等手续。
经准许或通过后的事项时序
-/
def check_159c8e3f5e67_17 : Rule :=
  ⟨"在开发区内兴办企业、事业单位，须向开发区管委会提出申请，经审核批准后", .positive, "，依法办理工商、税务登记等手续"⟩
theorem rule_159c8e3f5e67_17 (e : Evidence) :
    review check_159c8e3f5e67_17 e = .inOrder ↔ e.scope check_159c8e3f5e67_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_159c8e3f5e67_17.before = .yes ∧ requiredOutcome check_159c8e3f5e67_17 e = .yes ∧
      e.secondRecorded check_159c8e3f5e67_17.next = .yes ∧ ∃ i j, e.position check_159c8e3f5e67_17.before = some i ∧
        e.position check_159c8e3f5e67_17.next = some j ∧ i < j :=
  order_iff check_159c8e3f5e67_17 e
example : tests check_159c8e3f5e67_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
