import Std

/- 《呼和浩特市烟花爆竹安全管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市烟花爆竹安全管理条例»

/- 原文
第一条　为了加强烟花爆竹安全管理，预防爆炸、火灾等事故发生，防治环境污染，保障公共安全和人身、财产安全，营造文明、和谐、健康的社会风尚，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的环境与社会风尚。防治环境污染及营造文明和谐健康的社会风尚均列入目的 -/
def art1CivicPurposes (pollutionPrevention civicCulture : Bool) : Bool :=
  pollutionPrevention && civicCulture

theorem art1NeedsSocialPurpose (pollutionPrevention : Bool) :
    art1CivicPurposes pollutionPrevention false = false := by
  cases pollutionPrevention <;> decide

example : art1CivicPurposes true true = true := by decide
example : art1CivicPurposes false true = false := by decide

/- 原文
第四条　市、旗县区人民政府应当加强对烟花爆竹安全管理工作的领导，建立健全协调机制，所需经费列入本级财政预算。
-/

/- 本级财政预算。所需经费应列入本级财政预算 -/
def art4BudgetCovers (required appropriatedAtSameLevel : Nat) : Bool :=
  decide (required ≤ appropriatedAtSameLevel)

theorem art4BudgetShortfall (required appropriatedAtSameLevel : Nat)
    (shortfall : appropriatedAtSameLevel < required) :
    art4BudgetCovers required appropriatedAtSameLevel = false := by
  exact decide_eq_false (Nat.not_le_of_lt shortfall)

example : art4BudgetCovers 10 10 = true := by decide
example : art4BudgetCovers 10 9 = false := by decide

/- 原文
第七条　任何单位和个人有权对违法生产、经营、运输、储存、燃放烟花爆竹的行为进行举报，有关机关接到举报后应当及时处理并向举报人反馈，对举报人的信息应当予以保密。
-/

/- 机关接报后的程序。机关接到举报后及时处理、向举报人反馈并保护举报人信息 -/
def art7ReportResponse (received timely feedback confidential : Bool) : Bool :=
  !received || (timely && feedback && confidential)

theorem art7FeedbackRequired (timely confidential : Bool) :
    art7ReportResponse true timely false confidential = false := by
  cases timely <;> cases confidential <;> decide

example : art7ReportResponse true true true true = true := by decide
example : art7ReportResponse true true true false = false := by decide

/- 原文
第二十条　市、旗县区人民政府可以根据实际情况确定禁止燃放烟花爆竹的时段和区域，并可以根据本行政区域的实际情况予以调整。
土默特左旗、托克托县、和林格尔县、清水河县、武川县禁止燃放的时段和区域由旗县人民政府确定，并及时向市人民政府报告。
新城区、回民区、玉泉区、赛罕区禁止燃放的时段和区域可以由市人民政府确定。重大庆典活动或者春节等传统节日期间，经市人民政府确定，可以在指定的时段和区域内燃放烟花爆竹。
确定和调整禁止燃放时段和区域应当向社会公布。
-/

/- 末款的向社会公布义务。确定或调整相关安排均须向社会公布 -/
def art20PublicationSatisfied (determined adjusted published : Bool) : Bool :=
  !(determined || adjusted) || published

theorem art20AdjustmentRequiresPublication (determined : Bool) :
    art20PublicationSatisfied determined true false = false := by
  cases determined <;> decide

example : art20PublicationSatisfied true false true = true := by decide
example : art20PublicationSatisfied true false false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市烟花爆竹安全管理条例»
