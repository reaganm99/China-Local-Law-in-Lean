import Std

/-!
《扬州市城市书房条例》 · 2022年8月30日通过，2022年9月29日江苏省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191660.shtml

第26条第二款　因故变更城市书房开放时间、暂停部分服务或暂停开放，应当取得主管部门同意并提前公告。

三类变动以独立事实表示，可同时发生。主管部门指市、县（市）文化行政主管部门。
输入的公告事实要求已提前向社会公告，不推定具体提前天数。本例只检查第二款。
-/

namespace LocalLaw.«江苏省».«扬州市».«城市书房»

/- 原文 · 第二十六条（全文）
第二十六条　城市书房应当按照公示的开放时间免费开放。城市书房内人员数量达到额定人数时，应当采取合理的限流措施。
城市书房因故变更开放时间、暂停部分服务或者暂停开放的，应当经市、县（市）文化行政主管部门同意，并提前向社会公告。
-/
structure Change where
  hours : Bool
  someServices : Bool
  closed : Bool

def affected (c : Change) : Prop :=
  c.hours = true ∨ c.someServices = true ∨ c.closed = true

def meets (c : Change) (consent notice : Bool) : Prop :=
  affected c → consent = true ∧ notice = true

theorem change_iff (c : Change) (consent notice : Bool) (h : affected c) :
    ¬ meets c consent notice ↔ consent = false ∨ notice = false := by
  cases consent <;> cases notice <;> simp [meets, h]

example : ¬ meets ⟨false, true, false⟩ true false := by
  simp [meets, affected]
example : ¬ meets ⟨true, false, false⟩ false true := by
  simp [meets, affected]
example : meets ⟨false, false, true⟩ true true := by
  simp [meets]

end LocalLaw.«江苏省».«扬州市».«城市书房»
