import Std

/-
《杭州市城市轨道交通管理条例》 · 2018年10月30日市人大常委会通过，11月30日省人大常委会批准，2019年3月1日起施行
https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=67161
-/

namespace LocalLaw.«杭州市».«轨道交通»

/- 原文 · 第三十七条
第三十七条　乘客应当购票或者持有效证件乘车，并接受城市轨道交通运营单位查验。乘客超程乘车的，应当补交超过部分的票款。乘客无票、持无效车票、冒用他人乘车证件或者持伪造证件乘车的，运营单位可以按照线网单程最高票价补收票款。
以冒用他人证件、使用伪造证件或者其他方式逃票三次（含）以上的，逃票信息按照规定纳入市公共信用信息系统。
-/

/- 第三十七条第一款，限于超程乘车。已由适用票价规则确定应付总额和已付金额，
单位为分。假设超出部分按两者之差计算。其他无票、无效票等情形另行判断。 -/
def extra (due paid : Nat) : Nat := due - paid

theorem paidPlusDifference (due paid : Nat) (h : paid ≤ due) :
    paid + extra due paid = due := by
  unfold extra
  omega

example : extra 600 400 = 200 := by decide

/- 原文 · 第三十八条
第三十八条　设施设备发生故障影响城市轨道交通正常运营的，城市轨道交通运营单位应当及时予以排除；暂时无法恢复运营的，应当及时组织乘客换乘或者疏散，并向市交通运输主管部门报告。
-/

/- 第三十八条后半段。假设设施设备故障已经影响正常运营，且暂时无法恢复。
transfer、evacuate 表示及时组织换乘或疏散，report 表示向市交通运输主管部门报告。
不判断运营能否恢复，以及是否履行前半段排除故障的要求。 -/
def responded (transfer evacuate report : Prop) : Prop :=
  (transfer ∨ evacuate) ∧ report

theorem responseFailure (transfer evacuate report : Prop) :
    ¬ responded transfer evacuate report ↔ (¬ transfer ∧ ¬ evacuate) ∨ ¬ report := by
  unfold responded
  by_cases h : report <;> simp [h]

example : ¬ responded True False False := by simp [responded]
example : ¬ responded False False True := by simp [responded]

end LocalLaw.«杭州市».«轨道交通»
