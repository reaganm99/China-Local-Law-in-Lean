import Std

/- 《新疆维吾尔自治区未成年人保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-06-02，施行日 2022-06-02
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区未成年人保护条例»

/- 原文
第十五条　学校应当全面落实国家和自治区有关减轻义务教育阶段学生过重学业负担的规定， 按照课程方案和课程标准开展教育教学活动，合理安排未成年学生在校作息时间，保证未成年学生有休息、参加文娱活动的时间，保证未成年学生每天在校期间体育锻炼活动时间不少于一小时。
-/

/- 未成年学生在校作息保障。在校作息应保障休息、参加文娱活动的时间，以及每日在校体育锻炼不少于一小时。 -/
def schoolScheduleCompliant (restTime recreationTime : Bool)
    (dailyExerciseMinutes : Nat) : Prop :=
  restTime = true ∧ recreationTime = true ∧ 60 ≤ dailyExerciseMinutes

theorem exerciseBelowMinimum (restTime recreationTime : Bool) (minutes : Nat)
    (shortfall : minutes < 60) :
    ¬ schoolScheduleCompliant restTime recreationTime minutes :=
  fun compliant => (Nat.not_le_of_gt shortfall) compliant.2.2

example : schoolScheduleCompliant true true 60 := by
  unfold schoolScheduleCompliant
  decide
example : ¬ schoolScheduleCompliant true true 59 :=
  exerciseBelowMinimum true true 59 (by decide)

/- 原文
第五十条　公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的，应当向该单位提出建议。被建议单位应当在收到建议后一个月内作出书面回复。被建议单位逾期不整改或者整改不到位的，公安机关、人民检察院、人民法院和司法行政部门可以将相关情况通报被建议单位的上级机关、行政主管部门或者行业自律组织等，并报告同级未成年人保护机构，督促整改。
-/

/- 收到保护职责整改建议后的回复。被建议单位自收到建议后一个月内须作出书面回复。用参数表示回复是否落在按实际收件日期确定的一个月内。 -/
def recommendationReplyCompliant (written withinOneMonth : Bool) : Prop :=
  written = true ∧ withinOneMonth = true

theorem lateWrittenReplyInsufficient :
    ¬ recommendationReplyCompliant true false :=
  fun compliant => Bool.noConfusion compliant.2

example : recommendationReplyCompliant true true := ⟨rfl, rfl⟩
example : ¬ recommendationReplyCompliant false true := by
  unfold recommendationReplyCompliant
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区未成年人保护条例»
