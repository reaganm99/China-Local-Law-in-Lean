import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第二十七条（节选）　企业事业单位和其他生产经营者，在污染物排放达标的基础上，通过采取技术改造等措施，减少重点水污染物排放的，以及按照产业结构和城乡规划布局调整的要求关闭、搬迁、转产的，市、县（区）人民政府应当依法在财政、价格、信贷、政府采购等方面予以支持。
触发事实下的义务记录
-/
def check_04302eb74247_27 : Rule :=
  ⟨"企业事业单位和其他生产经营者，在污染物排放达标的基础上，通过采取技术改造等措施，减少重点水污染物排放的，以及按照产业结构和城乡规划布局调整的要求关闭、搬迁、转产的", "市、县（区）人民政府", "依法在财政、价格、信贷、政府采购等方面予以支持", .condition, .duty⟩
theorem rule_04302eb74247_27 (e : Evidence) :
    review check_04302eb74247_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_04302eb74247_27.condition = .yes ∧
      e.sameSubject check_04302eb74247_27.subject = .yes ∧ stageFact check_04302eb74247_27 e = .yes ∧
      e.occurrence check_04302eb74247_27.action = .yes :=
  positive_iff check_04302eb74247_27 e
example : tests check_04302eb74247_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
