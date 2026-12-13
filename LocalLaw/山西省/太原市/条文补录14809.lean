import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第三十六条（节选）　本办法经山西省人民代表大会常务委员会批准后施行。
经准许或通过后的事项时序
-/
def check_4a7065597de8_36 : Rule :=
  ⟨"本办法经山西省人民代表大会常务委员会批准后", .positive, "施行"⟩
theorem rule_4a7065597de8_36 (e : Evidence) :
    review check_4a7065597de8_36 e = .inOrder ↔ e.scope check_4a7065597de8_36.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4a7065597de8_36.before = .yes ∧ requiredOutcome check_4a7065597de8_36 e = .yes ∧
      e.secondRecorded check_4a7065597de8_36.next = .yes ∧ ∃ i j, e.position check_4a7065597de8_36.before = some i ∧
        e.position check_4a7065597de8_36.next = some j ∧ i < j :=
  order_iff check_4a7065597de8_36 e
example : tests check_4a7065597de8_36 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第二十五条（节选）　本办法经山西省人民代表大会常务委员会批准后公布施行。
经准许或通过后的事项时序
-/
def check_8a78364c442b_25 : Rule :=
  ⟨"本办法经山西省人民代表大会常务委员会批准后", .positive, "公布施行"⟩
theorem rule_8a78364c442b_25 (e : Evidence) :
    review check_8a78364c442b_25 e = .inOrder ↔ e.scope check_8a78364c442b_25.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8a78364c442b_25.before = .yes ∧ requiredOutcome check_8a78364c442b_25 e = .yes ∧
      e.secondRecorded check_8a78364c442b_25.next = .yes ∧ ∃ i j, e.position check_8a78364c442b_25.before = some i ∧
        e.position check_8a78364c442b_25.next = some j ∧ i < j :=
  order_iff check_8a78364c442b_25 e
example : tests check_8a78364c442b_25 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第二十四条（节选）　本条例经山西省人民代表大会常务委员会批准后公布施行。
经准许或通过后的事项时序
-/
def check_86a89776543f_24 : Rule :=
  ⟨"本条例经山西省人民代表大会常务委员会批准后", .positive, "公布施行"⟩
theorem rule_86a89776543f_24 (e : Evidence) :
    review check_86a89776543f_24 e = .inOrder ↔ e.scope check_86a89776543f_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_86a89776543f_24.before = .yes ∧ requiredOutcome check_86a89776543f_24 e = .yes ∧
      e.secondRecorded check_86a89776543f_24.next = .yes ∧ ∃ i j, e.position check_86a89776543f_24.before = some i ∧
        e.position check_86a89776543f_24.next = some j ∧ i < j :=
  order_iff check_86a89776543f_24 e
example : tests check_86a89776543f_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
