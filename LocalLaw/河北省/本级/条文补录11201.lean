import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第四十四条（节选）　省高级人民法院、省人民检察院和省司法行政部门可以参照本条例规定的原则，就辅警的额度、招聘、使用、管理和保障等，另行制定具体办法，经省人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_b4cb86695b0f_44 : Rule :=
  ⟨"省高级人民法院、省人民检察院和省司法行政部门可以参照本条例规定的原则，就辅警的额度、招聘、使用、管理和保障等，另行制定具体办法，经省人民政府批准后", .positive, "实施"⟩
theorem rule_b4cb86695b0f_44 (e : Evidence) :
    review check_b4cb86695b0f_44 e = .inOrder ↔ e.scope check_b4cb86695b0f_44.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b4cb86695b0f_44.before = .yes ∧ requiredOutcome check_b4cb86695b0f_44 e = .yes ∧
      e.secondRecorded check_b4cb86695b0f_44.next = .yes ∧ ∃ i j, e.position check_b4cb86695b0f_44.before = some i ∧
        e.position check_b4cb86695b0f_44.next = some j ∧ i < j :=
  order_iff check_b4cb86695b0f_44 e
example : tests check_b4cb86695b0f_44 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第二十三条（节选）　省人民代表大会主席团审议通过审查结果报告后，印发会议，并将关于年度计划、发展规划的决议草案提请省人民代表大会全体会议表决。
前一环节结束后的事项时序
-/
def check_d0deee9a156b_23 : Rule :=
  ⟨"省人民代表大会主席团审议通过审查结果报告后", .done, "，印发会议，并将关于年度计划、发展规划的决议草案提请省人民代表大会全体会议表决"⟩
theorem rule_d0deee9a156b_23 (e : Evidence) :
    review check_d0deee9a156b_23 e = .inOrder ↔ e.scope check_d0deee9a156b_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d0deee9a156b_23.before = .yes ∧ requiredOutcome check_d0deee9a156b_23 e = .yes ∧
      e.secondRecorded check_d0deee9a156b_23.next = .yes ∧ ∃ i j, e.position check_d0deee9a156b_23.before = some i ∧
        e.position check_d0deee9a156b_23.next = some j ∧ i < j :=
  order_iff check_d0deee9a156b_23 e
example : tests check_d0deee9a156b_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七条（节选）　设区的市的地方性法规须报省人民代表大会常务委员会批准后施行。
经准许或通过后的事项时序
-/
def check_acb76ce5812d_7 : Rule :=
  ⟨"设区的市的地方性法规须报省人民代表大会常务委员会批准后", .positive, "施行"⟩
theorem rule_acb76ce5812d_7 (e : Evidence) :
    review check_acb76ce5812d_7 e = .inOrder ↔ e.scope check_acb76ce5812d_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_acb76ce5812d_7.before = .yes ∧ requiredOutcome check_acb76ce5812d_7 e = .yes ∧
      e.secondRecorded check_acb76ce5812d_7.next = .yes ∧ ∃ i j, e.position check_acb76ce5812d_7.before = some i ∧
        e.position check_acb76ce5812d_7.next = some j ∧ i < j :=
  order_iff check_acb76ce5812d_7 e
example : tests check_acb76ce5812d_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第六十八条（节选）　设区的市的地方性法规的解释和自治县自治条例、单行条例的解释，报经省人民代表大会常务委员会批准后，分别由报请机关发布公告予以公布。
经准许或通过后的事项时序
-/
def check_acb76ce5812d_68 : Rule :=
  ⟨"设区的市的地方性法规的解释和自治县自治条例、单行条例的解释，报经省人民代表大会常务委员会批准后", .positive, "，分别由报请机关发布公告予以公布"⟩
theorem rule_acb76ce5812d_68 (e : Evidence) :
    review check_acb76ce5812d_68 e = .inOrder ↔ e.scope check_acb76ce5812d_68.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_acb76ce5812d_68.before = .yes ∧ requiredOutcome check_acb76ce5812d_68 e = .yes ∧
      e.secondRecorded check_acb76ce5812d_68.next = .yes ∧ ∃ i j, e.position check_acb76ce5812d_68.before = some i ∧
        e.position check_acb76ce5812d_68.next = some j ∧ i < j :=
  order_iff check_acb76ce5812d_68 e
example : tests check_acb76ce5812d_68 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十一条（节选）　在文物保护单位的建设控制地带内进行工程建设，其建设工程设计方案应当根据文物保护单位的级别，经相应的文物主管部门审查同意后，报本级人民政府城乡规划主管部门审批。
经准许或通过后的事项时序
-/
def check_0713ee63705a_31 : Rule :=
  ⟨"在文物保护单位的建设控制地带内进行工程建设，其建设工程设计方案应当根据文物保护单位的级别，经相应的文物主管部门审查同意后", .positive, "，报本级人民政府城乡规划主管部门审批"⟩
theorem rule_0713ee63705a_31 (e : Evidence) :
    review check_0713ee63705a_31 e = .inOrder ↔ e.scope check_0713ee63705a_31.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0713ee63705a_31.before = .yes ∧ requiredOutcome check_0713ee63705a_31 e = .yes ∧
      e.secondRecorded check_0713ee63705a_31.next = .yes ∧ ∃ i j, e.position check_0713ee63705a_31.before = some i ∧
        e.position check_0713ee63705a_31.next = some j ∧ i < j :=
  order_iff check_0713ee63705a_31 e
example : tests check_0713ee63705a_31 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第十条（节选）　划定的基本农田保护区，经省人民政府组织土地行政主管部门和农业行政主管部门验收确认后，由县级人民政府设立保护标志，并在保护区所在地的乡（镇）、村予以公告，由县级人民政府土地行政主管部门建立档案，抄送同级农业行政主管部门。
前一环节结束后的事项时序
-/
def check_701435618c7e_10 : Rule :=
  ⟨"划定的基本农田保护区，经省人民政府组织土地行政主管部门和农业行政主管部门验收确认后", .done, "，由县级人民政府设立保护标志，并在保护区所在地的乡（镇）、村予以公告，由县级人民政府土地行政主管部门建立档案，抄送同级农业行政主管部门"⟩
theorem rule_701435618c7e_10 (e : Evidence) :
    review check_701435618c7e_10 e = .inOrder ↔ e.scope check_701435618c7e_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_701435618c7e_10.before = .yes ∧ requiredOutcome check_701435618c7e_10 e = .yes ∧
      e.secondRecorded check_701435618c7e_10.next = .yes ∧ ∃ i j, e.position check_701435618c7e_10.before = some i ∧
        e.position check_701435618c7e_10.next = some j ∧ i < j :=
  order_iff check_701435618c7e_10 e
example : tests check_701435618c7e_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第六条（节选）　村民委员会的设立、撤销、范围调整，由乡、民族乡、镇的人民政府提出，经村民会议讨论同意后，报县、自治县、不设区的市、市辖区的人民政府批准。
经准许或通过后的事项时序
-/
def check_63a381afcc3f_6 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，由乡、民族乡、镇的人民政府提出，经村民会议讨论同意后", .positive, "，报县、自治县、不设区的市、市辖区的人民政府批准"⟩
theorem rule_63a381afcc3f_6 (e : Evidence) :
    review check_63a381afcc3f_6 e = .inOrder ↔ e.scope check_63a381afcc3f_6.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_63a381afcc3f_6.before = .yes ∧ requiredOutcome check_63a381afcc3f_6 e = .yes ∧
      e.secondRecorded check_63a381afcc3f_6.next = .yes ∧ ∃ i j, e.position check_63a381afcc3f_6.before = some i ∧
        e.position check_63a381afcc3f_6.next = some j ∧ i < j :=
  order_iff check_63a381afcc3f_6 e
example : tests check_63a381afcc3f_6 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十条（节选）　采用选民自我推荐的方式产生候选人的，由具备候选人基本条件的选民在选举日十日前，向村民选举委员会提出书面申请和履行职责设想，经村民选举委员会审查同意后，报乡级村民委员会换届选举领导机构备案。
经准许或通过后的事项时序
-/
def check_861609c9625e_20 : Rule :=
  ⟨"采用选民自我推荐的方式产生候选人的，由具备候选人基本条件的选民在选举日十日前，向村民选举委员会提出书面申请和履行职责设想，经村民选举委员会审查同意后", .positive, "，报乡级村民委员会换届选举领导机构备案"⟩
theorem rule_861609c9625e_20 (e : Evidence) :
    review check_861609c9625e_20 e = .inOrder ↔ e.scope check_861609c9625e_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_861609c9625e_20.before = .yes ∧ requiredOutcome check_861609c9625e_20 e = .yes ∧
      e.secondRecorded check_861609c9625e_20.next = .yes ∧ ∃ i j, e.position check_861609c9625e_20.before = some i ∧
        e.position check_861609c9625e_20.next = some j ∧ i < j :=
  order_iff check_861609c9625e_20 e
example : tests check_861609c9625e_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第十七条（节选）　从事水产苗种生产的单位和个人必须向生产所在地县级以上人民政府渔业行政主管部门申请水产苗种生产许可证，经批准后方可从事生产。
经准许或通过后的事项时序
-/
def check_02a90266dee8_17 : Rule :=
  ⟨"从事水产苗种生产的单位和个人必须向生产所在地县级以上人民政府渔业行政主管部门申请水产苗种生产许可证，经批准后", .positive, "方可从事生产"⟩
theorem rule_02a90266dee8_17 (e : Evidence) :
    review check_02a90266dee8_17 e = .inOrder ↔ e.scope check_02a90266dee8_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_02a90266dee8_17.before = .yes ∧ requiredOutcome check_02a90266dee8_17 e = .yes ∧
      e.secondRecorded check_02a90266dee8_17.next = .yes ∧ ∃ i j, e.position check_02a90266dee8_17.before = some i ∧
        e.position check_02a90266dee8_17.next = some j ∧ i < j :=
  order_iff check_02a90266dee8_17 e
example : tests check_02a90266dee8_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
