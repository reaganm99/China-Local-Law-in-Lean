import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第四条（节选）　四方井水库饮用水水源一级保护区、二级保护区和准保护区范围需要调整的，由市人民政府提出方案，报省人民政府批准后向社会公布。
经准许或通过后的事项时序
-/
def check_8c1344660cc4_4 : Rule :=
  ⟨"四方井水库饮用水水源一级保护区、二级保护区和准保护区范围需要调整的，由市人民政府提出方案，报省人民政府批准后", .positive, "向社会公布"⟩
theorem rule_8c1344660cc4_4 (e : Evidence) :
    review check_8c1344660cc4_4 e = .inOrder ↔ e.scope check_8c1344660cc4_4.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8c1344660cc4_4.before = .yes ∧ requiredOutcome check_8c1344660cc4_4 e = .yes ∧
      e.secondRecorded check_8c1344660cc4_4.next = .yes ∧ ∃ i j, e.position check_8c1344660cc4_4.before = some i ∧
        e.position check_8c1344660cc4_4.next = some j ∧ i < j :=
  order_iff check_8c1344660cc4_4 e
example : tests check_8c1344660cc4_4 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第四十三条（节选）　省人民代表大会常务委员会附修改意见批准的法规，由市人民代表大会常务委员会法制工作机构按照省人民代表大会常务委员会所附修改意见进行修改后，由市人民代表大会常务委员会按照本条例第四十二条的规定予以公布。
前一环节结束后的事项时序
-/
def check_c51bdda93d44_43 : Rule :=
  ⟨"省人民代表大会常务委员会附修改意见批准的法规，由市人民代表大会常务委员会法制工作机构按照省人民代表大会常务委员会所附修改意见进行修改后", .done, "，由市人民代表大会常务委员会按照本条例第四十二条的规定予以公布"⟩
theorem rule_c51bdda93d44_43 (e : Evidence) :
    review check_c51bdda93d44_43 e = .inOrder ↔ e.scope check_c51bdda93d44_43.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c51bdda93d44_43.before = .yes ∧ requiredOutcome check_c51bdda93d44_43 e = .yes ∧
      e.secondRecorded check_c51bdda93d44_43.next = .yes ∧ ∃ i j, e.position check_c51bdda93d44_43.before = some i ∧
        e.position check_c51bdda93d44_43.next = some j ∧ i < j :=
  order_iff check_c51bdda93d44_43 e
example : tests check_c51bdda93d44_43 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
