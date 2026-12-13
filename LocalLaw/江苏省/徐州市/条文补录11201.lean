import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第二十二条（节选）　实行政府定价、政府指导价停车收费标准由市、县（市）、铜山区、贾汪区价格行政主管部门会同城市管理行政主管部门根据不同区域、不同时段，按照差别收费的原则制定，报本级人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_afc6089e8fc8_22 : Rule :=
  ⟨"实行政府定价、政府指导价停车收费标准由市、县（市）、铜山区、贾汪区价格行政主管部门会同城市管理行政主管部门根据不同区域、不同时段，按照差别收费的原则制定，报本级人民政府批准后", .positive, "实施"⟩
theorem rule_afc6089e8fc8_22 (e : Evidence) :
    review check_afc6089e8fc8_22 e = .inOrder ↔ e.scope check_afc6089e8fc8_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_afc6089e8fc8_22.before = .yes ∧ requiredOutcome check_afc6089e8fc8_22 e = .yes ∧
      e.secondRecorded check_afc6089e8fc8_22.next = .yes ∧ ∃ i j, e.position check_afc6089e8fc8_22.before = some i ∧
        e.position check_afc6089e8fc8_22.next = some j ∧ i < j :=
  order_iff check_afc6089e8fc8_22 e
example : tests check_afc6089e8fc8_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第二十五条（节选）　城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位或者个人向自然资源和规划主管部门申请核发建设用地规划许可证。
前一环节结束后的事项时序
-/
def check_759c76a728db_25 : Rule :=
  ⟨"城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后", .done, "，建设单位或者个人向自然资源和规划主管部门申请核发建设用地规划许可证"⟩
theorem rule_759c76a728db_25 (e : Evidence) :
    review check_759c76a728db_25 e = .inOrder ↔ e.scope check_759c76a728db_25.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_759c76a728db_25.before = .yes ∧ requiredOutcome check_759c76a728db_25 e = .yes ∧
      e.secondRecorded check_759c76a728db_25.next = .yes ∧ ∃ i j, e.position check_759c76a728db_25.before = some i ∧
        e.position check_759c76a728db_25.next = some j ∧ i < j :=
  order_iff check_759c76a728db_25 e
example : tests check_759c76a728db_25 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十三条（节选）　市宣传部门根据专家意见和公示结果，提出淮海战役红色资源建议名录，由市人民政府核定后，向社会公布。
前一环节结束后的事项时序
-/
def check_735915ceab09_13 : Rule :=
  ⟨"市宣传部门根据专家意见和公示结果，提出淮海战役红色资源建议名录，由市人民政府核定后", .done, "，向社会公布"⟩
theorem rule_735915ceab09_13 (e : Evidence) :
    review check_735915ceab09_13 e = .inOrder ↔ e.scope check_735915ceab09_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_735915ceab09_13.before = .yes ∧ requiredOutcome check_735915ceab09_13 e = .yes ∧
      e.secondRecorded check_735915ceab09_13.next = .yes ∧ ∃ i j, e.position check_735915ceab09_13.before = some i ∧
        e.position check_735915ceab09_13.next = some j ∧ i < j :=
  order_iff check_735915ceab09_13 e
example : tests check_735915ceab09_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
