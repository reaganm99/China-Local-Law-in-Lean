import Std

/-
《无锡市轨道交通条例》 · 2020年8月27日市人大常委会通过修正决定，9月25日省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191547.shtml
-/

namespace LocalLaw.«无锡市».«轨道交通»

/- 原文 · 第三十七条
第三十七条　轨道交通发生故障或者发现存在影响轨道交通运营安全的隐患时，轨道交通经营单位应当采取相应措施，排除障碍、恢复安全运营。
无法及时恢复安全运营的，轨道交通经营单位应当组织乘客疏散和换乘，并向社会公布，同时报告市交通运输部门。乘客有权持有效乘车票证要求轨道交通经营单位按照原票价退还票款。
-/

/- 第三十七条。按第二款接续第一款两类起因的读法建模。
hazard 限于已发现的影响运营安全的隐患。cannotResume 表示无法及时恢复安全运营，
不擅自给“及时”设置分钟数。只讨论持有效票证要求按原票价退款的权利。 -/
def refundRequest (fault hazard cannotResume validTicket : Prop) : Prop :=
  (fault ∨ hazard) ∧ cannotResume ∧ validTicket

theorem hazardWithoutFault (fault hazard cannotResume validTicket : Prop) (h : ¬ fault) :
    refundRequest fault hazard cannotResume validTicket ↔ hazard ∧ cannotResume ∧ validTicket := by
  simp [refundRequest, h]

example : refundRequest False True True True := by simp [refundRequest]

/- 原文 · 第三十八条
第三十八条　轨道交通经营单位应当建立乘客投诉受理制度，及时受理乘客投诉。对受理的乘客投诉，轨道交通经营单位应当在七个工作日内处理完毕，并将处理结果告知乘客。
轨道交通运营主管部门应当建立乘客投诉受理处理制度，及时受理乘客投诉。对乘客投诉自受理之日起十五个工作日内，应当将处理结果告知乘客。
-/

/- 第三十八条。分别以各自受理为起点，工作日天数由外部日历和计日规则提供。
只比较经营单位处理投诉和主管部门告知处理结果的时限，不合并为一个期限。 -/
def operatorWindow (workDays : Nat) : Prop := workDays ≤ 7
def regulatorWindow (workDays : Nat) : Prop := workDays ≤ 15

theorem replyWindows (days : Nat) :
    (¬ operatorWindow days ∧ regulatorWindow days) ↔ 8 ≤ days ∧ days ≤ 15 := by
  unfold operatorWindow regulatorWindow
  omega

example : ¬ operatorWindow 8 ∧ regulatorWindow 8 := by simp [operatorWindow, regulatorWindow]

end LocalLaw.«无锡市».«轨道交通»
