import Std

/-
《西安市公共汽车客运条例》 · 2024年8月14日市人大常委会通过修改决定，9月27日省人大常委会批准，10月30日公布第二次修正文本
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
-/

namespace LocalLaw.«西安市».«公交投诉»

/- 原文 · 第六十条
第六十条　交通运输主管部门和运营企业应当建立投诉受理制度，公布受理方式。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理结果告知投诉、举报人。对不属于职责范围内的事项，及时移送有关部门，并将移交情况告知投诉、举报人。
-/

/- 只考虑属于本单位职责且已受理的事项。起点是接到投诉或举报之日。
lag 和 afterAcceptance 分别为接到至受理、受理至告知所用的工作日，
由外部按同一日历和计日规则拆分，分界日不重复计入。未判断调查处理是否及时。 -/
def withinNoticeLimit (lag afterAcceptance : Nat) : Prop :=
  lag + afterAcceptance ≤ 10

theorem remainingWindow (lag afterAcceptance : Nat) (h : lag ≤ 10) :
    withinNoticeLimit lag afterAcceptance ↔ afterAcceptance ≤ 10 - lag := by
  unfold withinNoticeLimit
  omega

example : withinNoticeLimit 3 7 ∧ ¬ withinNoticeLimit 3 8 := by
  simp [withinNoticeLimit]

end LocalLaw.«西安市».«公交投诉»
