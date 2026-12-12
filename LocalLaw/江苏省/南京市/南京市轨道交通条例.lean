import Std

/-
《南京市轨道交通条例》 · 2025年2月26日市人大常委会修订，3月27日省人大常委会批准，7月1日起施行
https://www.jsrd.gov.cn/qwfb/d_sjfg/202504/t20250407_1191870.shtml
-/

namespace LocalLaw.«南京市».«轨道交通»

/- 同一次运行事件，faultStop 表示已认定因故障不能正常运行。
seconds 是不能正常运行的完整秒数，不以乘客个人迟到的时间代替。
假定乘客已付票款。证明只涉及这两款触发的义务或权利，不判定其他救济。 -/

/- 原文 · 第四十一条
第四十一条　列车因故延误或者需要调整首末班车时间，应当通过车站、列车广播系统或者媒体等有效手段及时告知乘客和公众。
轨道交通运行过程中发生故障影响运行的，轨道交通经营单位应当组织力量及时排除故障，恢复运行。暂时无法恢复运行的，轨道交通经营单位应当组织乘客疏散和换乘，并及时向市交通运输行政主管部门报告。轨道交通因故障不能正常运行十五分钟以上的，乘客可以要求轨道交通经营单位出具延误证明。
-/

/-- 第四十一条第二款末句所列的要求出具延误证明条件。 -/
def certificate (faultStop : Prop) (seconds : Nat) : Prop :=
  faultStop ∧ 15 * 60 ≤ seconds

theorem certificateBoundary (seconds : Nat) :
    (¬ certificate True seconds ∧ certificate True (seconds + 1)) ↔ seconds = 899 := by
  simp only [certificate, true_and]
  omega

example : certificate True 900 := ⟨trivial, by decide⟩

/- 原文 · 第四十三条
第四十三条　轨道交通经营单位应当合理设置自动售票设施、具备人工售票功能的客服中心。
乘客应当持有效车票或者有效证件乘车，不得无票、持无效车票或者无效证件、冒用他人乘车证件或者持伪造证件乘车，并接受轨道交通经营单位的票务稽查。持单程票的乘客在出站时应当将车票交还。乘客越站乘车的，应当补交超过部分的票款。
轨道交通因故障不能正常运行的，轨道交通经营单位应当按照原票价退还票款。
-/

/-- 第四十三条第三款所列的按原票价退款义务。 -/
def refund (faultStop : Prop) : Prop := faultStop

theorem refundWithoutCertificate (faultStop : Prop) (seconds : Nat) :
    (refund faultStop ∧ ¬ certificate faultStop seconds) ↔ faultStop ∧ seconds < 900 := by
  by_cases h : faultStop <;> simp [refund, certificate, h]

example : refund True ∧ ¬ certificate True 899 := by simp [refund, certificate]

/- 原文 · 第六十三条
第六十三条　违反本条例第四十三条第二款规定，乘客无票、持无效车票或者无效证件乘车的，轨道交通经营单位可以按照乘客实际乘车站点补收票款，乘客无法证实起始站点的，可以按照线网最高票价补收票款；乘客冒用他人乘车证件乘坐列车的，轨道交通经营单位可以加收线网最高票价二倍以上十倍以下票款；乘客持伪造证件乘坐列车的，轨道交通经营单位应当向公安机关报告，并可以加收线网最高票价五倍以上十倍以下票款。
乘客有冒用他人证件、使用伪造证件乘车和其他逃票行为三次以上的，逃票信息可以依法计入个人信用记录。
-/

/- 第六十三条第一款。只比较自愿选择行使加收权时的加收幅度，金额单位为分。
不含一般补收票款与伪造证件分支中另有的报告义务。 -/
def borrowed (fare extra : Nat) : Prop := 2 * fare ≤ extra ∧ extra ≤ 10 * fare
def forged (fare extra : Nat) : Prop := 5 * fare ≤ extra ∧ extra ≤ 10 * fare

theorem commonSurcharge (fare extra : Nat) :
    (borrowed fare extra ∧ forged fare extra) ↔ 5 * fare ≤ extra ∧ extra ≤ 10 * fare := by
  unfold borrowed forged
  omega

example : borrowed 800 1600 ∧ ¬ forged 800 1600 := by simp [borrowed, forged]

end LocalLaw.«南京市».«轨道交通»
