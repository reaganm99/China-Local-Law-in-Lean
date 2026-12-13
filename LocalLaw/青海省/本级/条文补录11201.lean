import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十七条（节选）　报请批准的地方性法规和自治条例、单行条例，一般经常务委员会会议一次审议后即交付表决。
前一环节结束后的事项时序
-/
def check_e847b4816944_57 : Rule :=
  ⟨"报请批准的地方性法规和自治条例、单行条例，一般经常务委员会会议一次审议后", .done, "即交付表决"⟩
theorem rule_e847b4816944_57 (e : Evidence) :
    review check_e847b4816944_57 e = .inOrder ↔ e.scope check_e847b4816944_57.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e847b4816944_57.before = .yes ∧ requiredOutcome check_e847b4816944_57 e = .yes ∧
      e.secondRecorded check_e847b4816944_57.next = .yes ∧ ∃ i j, e.position check_e847b4816944_57.before = some i ∧
        e.position check_e847b4816944_57.next = some j ∧ i < j :=
  order_iff check_e847b4816944_57 e
example : tests check_e847b4816944_57 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第十九条（节选）　村民小组的设立、撤销、范围调整，由村民委员会召集相关村民小组会议讨论决定后提出，经征求乡、民族乡、镇人民政府意见，由村民会议或者村民代表会议表决通过，报县（市、区）人民政府民政主管部门备案。
前一环节结束后的事项时序
-/
def check_655de84c6799_19 : Rule :=
  ⟨"村民小组的设立、撤销、范围调整，由村民委员会召集相关村民小组会议讨论决定后", .done, "提出，经征求乡、民族乡、镇人民政府意见，由村民会议或者村民代表会议表决通过，报县（市、区）人民政府民政主管部门备案"⟩
theorem rule_655de84c6799_19 (e : Evidence) :
    review check_655de84c6799_19 e = .inOrder ↔ e.scope check_655de84c6799_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_655de84c6799_19.before = .yes ∧ requiredOutcome check_655de84c6799_19 e = .yes ∧
      e.secondRecorded check_655de84c6799_19.next = .yes ∧ ∃ i j, e.position check_655de84c6799_19.before = some i ∧
        e.position check_655de84c6799_19.next = some j ∧ i < j :=
  order_iff check_655de84c6799_19 e
example : tests check_655de84c6799_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十条（节选）　市、县人民政府住房和城乡建设主管部门会同发展改革、自然资源、生态环境等主管部门，组织编制本行政区域内高原美丽城镇建设规划，经同级人民政府批准，并报同级人民代表大会常务委员会和上一级人民政府备案后公布实施。
前一环节结束后的事项时序
-/
def check_c25e3eea7ada_10 : Rule :=
  ⟨"市、县人民政府住房和城乡建设主管部门会同发展改革、自然资源、生态环境等主管部门，组织编制本行政区域内高原美丽城镇建设规划，经同级人民政府批准，并报同级人民代表大会常务委员会和上一级人民政府备案后", .done, "公布实施"⟩
theorem rule_c25e3eea7ada_10 (e : Evidence) :
    review check_c25e3eea7ada_10 e = .inOrder ↔ e.scope check_c25e3eea7ada_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c25e3eea7ada_10.before = .yes ∧ requiredOutcome check_c25e3eea7ada_10 e = .yes ∧
      e.secondRecorded check_c25e3eea7ada_10.next = .yes ∧ ∃ i j, e.position check_c25e3eea7ada_10.before = some i ∧
        e.position check_c25e3eea7ada_10.next = some j ∧ i < j :=
  order_iff check_c25e3eea7ada_10 e
set_option maxRecDepth 4096 in
example : tests check_c25e3eea7ada_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
