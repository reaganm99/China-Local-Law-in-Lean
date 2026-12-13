import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第十九条（节选）　井冈山风景名胜区内建设项目的选址方案，应当经井冈山管理局审核后，报省人民政府林业主管部门核准。
前一环节结束后的事项时序
-/
def check_764ab554921e_19 : Rule :=
  ⟨"井冈山风景名胜区内建设项目的选址方案，应当经井冈山管理局审核后", .done, "，报省人民政府林业主管部门核准"⟩
theorem rule_764ab554921e_19 (e : Evidence) :
    review check_764ab554921e_19 e = .inOrder ↔ e.scope check_764ab554921e_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_764ab554921e_19.before = .yes ∧ requiredOutcome check_764ab554921e_19 e = .yes ∧
      e.secondRecorded check_764ab554921e_19.next = .yes ∧ ∃ i j, e.position check_764ab554921e_19.before = some i ∧
        e.position check_764ab554921e_19.next = some j ∧ i < j :=
  order_iff check_764ab554921e_19 e
example : tests check_764ab554921e_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十六条（节选）　常务委员会全体会议听取关于议案的说明、审议报告以及其他有关情况的报告后，召开分组会议或者联组会议进行审议。
前一环节结束后的事项时序
-/
def check_5b9d75f7c1e4_16 : Rule :=
  ⟨"常务委员会全体会议听取关于议案的说明、审议报告以及其他有关情况的报告后", .done, "，召开分组会议或者联组会议进行审议"⟩
theorem rule_5b9d75f7c1e4_16 (e : Evidence) :
    review check_5b9d75f7c1e4_16 e = .inOrder ↔ e.scope check_5b9d75f7c1e4_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5b9d75f7c1e4_16.before = .yes ∧ requiredOutcome check_5b9d75f7c1e4_16 e = .yes ∧
      e.secondRecorded check_5b9d75f7c1e4_16.next = .yes ∧ ∃ i j, e.position check_5b9d75f7c1e4_16.before = some i ∧
        e.position check_5b9d75f7c1e4_16.next = some j ∧ i < j :=
  order_iff check_5b9d75f7c1e4_16 e
example : tests check_5b9d75f7c1e4_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第十三条（节选）　林权确定后，由县级以上人民政府发给权属证书。
前一环节结束后的事项时序
-/
def check_2928b3afe208_13 : Rule :=
  ⟨"林权确定后", .done, "，由县级以上人民政府发给权属证书"⟩
theorem rule_2928b3afe208_13 (e : Evidence) :
    review check_2928b3afe208_13 e = .inOrder ↔ e.scope check_2928b3afe208_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2928b3afe208_13.before = .yes ∧ requiredOutcome check_2928b3afe208_13 e = .yes ∧
      e.secondRecorded check_2928b3afe208_13.next = .yes ∧ ∃ i j, e.position check_2928b3afe208_13.before = some i ∧
        e.position check_2928b3afe208_13.next = some j ∧ i < j :=
  order_iff check_2928b3afe208_13 e
example : tests check_2928b3afe208_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第十九条（节选）　城市的控制性详细规划经本级人民政府批准后，报本级人民代表大会常务委员会和上一级人民政府备案。
经准许或通过后的事项时序
-/
def check_466bca7dd46a_19 : Rule :=
  ⟨"城市的控制性详细规划经本级人民政府批准后", .positive, "，报本级人民代表大会常务委员会和上一级人民政府备案"⟩
theorem rule_466bca7dd46a_19 (e : Evidence) :
    review check_466bca7dd46a_19 e = .inOrder ↔ e.scope check_466bca7dd46a_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_466bca7dd46a_19.before = .yes ∧ requiredOutcome check_466bca7dd46a_19 e = .yes ∧
      e.secondRecorded check_466bca7dd46a_19.next = .yes ∧ ∃ i j, e.position check_466bca7dd46a_19.before = some i ∧
        e.position check_466bca7dd46a_19.next = some j ∧ i < j :=
  order_iff check_466bca7dd46a_19 e
example : tests check_466bca7dd46a_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第十七条（节选）　从事水产苗种生产的单位和个人，应当依照有关水产苗种管理的法律、法规的规定，向有管辖权的县级以上人民政府渔业主管部门申请领取水产苗种生产许可证，经批准后方可从事生产。
经准许或通过后的事项时序
-/
def check_1aa3b7c3a431_17 : Rule :=
  ⟨"从事水产苗种生产的单位和个人，应当依照有关水产苗种管理的法律、法规的规定，向有管辖权的县级以上人民政府渔业主管部门申请领取水产苗种生产许可证，经批准后", .positive, "方可从事生产"⟩
theorem rule_1aa3b7c3a431_17 (e : Evidence) :
    review check_1aa3b7c3a431_17 e = .inOrder ↔ e.scope check_1aa3b7c3a431_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1aa3b7c3a431_17.before = .yes ∧ requiredOutcome check_1aa3b7c3a431_17 e = .yes ∧
      e.secondRecorded check_1aa3b7c3a431_17.next = .yes ∧ ∃ i j, e.position check_1aa3b7c3a431_17.before = some i ∧
        e.position check_1aa3b7c3a431_17.next = some j ∧ i < j :=
  order_iff check_1aa3b7c3a431_17 e
example : tests check_1aa3b7c3a431_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第十一条（节选）　渡口的收费标准，由经营单位或个人提出，经主管部门审核后，依照物价管理权限报请批准。
前一环节结束后的事项时序
-/
def check_d7b5c707d80f_11 : Rule :=
  ⟨"渡口的收费标准，由经营单位或个人提出，经主管部门审核后", .done, "，依照物价管理权限报请批准"⟩
theorem rule_d7b5c707d80f_11 (e : Evidence) :
    review check_d7b5c707d80f_11 e = .inOrder ↔ e.scope check_d7b5c707d80f_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d7b5c707d80f_11.before = .yes ∧ requiredOutcome check_d7b5c707d80f_11 e = .yes ∧
      e.secondRecorded check_d7b5c707d80f_11.next = .yes ∧ ∃ i j, e.position check_d7b5c707d80f_11.before = some i ∧
        e.position check_d7b5c707d80f_11.next = some j ∧ i < j :=
  order_iff check_d7b5c707d80f_11 e
example : tests check_d7b5c707d80f_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十四条（节选）　设区的市的人民代表大会及其常务委员会制定、修改、废止、解释地方性法规应当报省人民代表大会常务委员会批准后施行。
经准许或通过后的事项时序
-/
def check_797d3d25c0f4_14 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定、修改、废止、解释地方性法规应当报省人民代表大会常务委员会批准后", .positive, "施行"⟩
theorem rule_797d3d25c0f4_14 (e : Evidence) :
    review check_797d3d25c0f4_14 e = .inOrder ↔ e.scope check_797d3d25c0f4_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_797d3d25c0f4_14.before = .yes ∧ requiredOutcome check_797d3d25c0f4_14 e = .yes ∧
      e.secondRecorded check_797d3d25c0f4_14.next = .yes ∧ ∃ i j, e.position check_797d3d25c0f4_14.before = some i ∧
        e.position check_797d3d25c0f4_14.next = some j ∧ i < j :=
  order_iff check_797d3d25c0f4_14 e
example : tests check_797d3d25c0f4_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
