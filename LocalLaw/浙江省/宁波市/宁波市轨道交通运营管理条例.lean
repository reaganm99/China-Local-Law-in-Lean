import Std

/-
《宁波市轨道交通运营管理条例》 · 2020年6月29日市人大常委会通过修正决定，7月31日省人大常委会批准
https://www.nbrd.gov.cn/art/2021/10/9/art_1229578104_28178.html
-/

namespace LocalLaw.«宁波市».«轨道交通»

/- 原文 · 第二十一条
第二十一条　对运行中发生设备设施故障而影响轨道交通运营的，运营单位应当及时排除。暂时无法恢复运行的，应当及时组织乘客换乘或者疏散，并向市交通运输主管部门报告。
轨道交通因设备设施故障不能正常运行十五分钟以上的，运营单位应当免收票款或者向乘客退还票款。乘客可以要求运营单位书面出具延误证明。
-/

/- 第二十一条第二款首句。equipmentStop 表示设备设施故障已经导致不能正常运行，
seconds 为该状态持续的完整秒数。只检验免收或退还票款这一项义务的触发条件。
不满足本款不能排除其他依据下的退票，也不能据此判定实际退票方式。 -/
def fareRelief (equipmentStop : Prop) (seconds : Nat) : Prop :=
  equipmentStop ∧ 15 * 60 ≤ seconds

theorem waiverBoundary (seconds : Nat) :
    (¬ fareRelief True seconds ∧ fareRelief True (seconds + 1)) ↔ seconds = 899 := by
  simp only [fareRelief, true_and]
  omega

theorem stillEligible (fault : Prop) (s t : Nat)
    (h : fareRelief fault s) (le : s ≤ t) : fareRelief fault t :=
  ⟨h.1, Nat.le_trans h.2 le⟩

example : ¬ fareRelief True 899 ∧ fareRelief True 900 := by simp [fareRelief]
example : ¬ fareRelief False 1000 := by simp [fareRelief]

/- 原文 · 第二十三条
第二十三条　运营单位应当建立投诉受理、建议收集制度，公开投诉、建议受理方式，方便乘客投诉、建议。
运营单位对乘客投诉应当及时予以答复，需要调查的，运营单位应当自受理投诉之日起五日内予以答复。对运营单位未作出答复或者对答复有异议的，乘客可以向运营管理机构申诉。
运营管理机构应当自受理乘客申诉之日起十日内作出答复。
-/

/- 第二十三条第二、三款。第一种限于需要调查的投诉，第二种限于已受理的申诉。
分别从各自起点按适用计日规则获得天数，未将两段期限拼成统一的十五日期限。 -/
def investigatedReply (days : Nat) : Prop := days ≤ 5
def appealReply (days : Nat) : Prop := days ≤ 10

theorem differentWindows (days : Nat) :
    (¬ investigatedReply days ∧ appealReply days) ↔ 6 ≤ days ∧ days ≤ 10 := by
  unfold investigatedReply appealReply
  omega

example : ¬ investigatedReply 6 ∧ appealReply 6 := by simp [investigatedReply, appealReply]

end LocalLaw.«宁波市».«轨道交通»
