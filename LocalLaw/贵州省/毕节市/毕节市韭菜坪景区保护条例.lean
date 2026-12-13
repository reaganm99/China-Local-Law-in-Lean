import Std

/- 《毕节市韭菜坪景区保护条例》
毕节市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市韭菜坪景区保护条例»

/- 原文
第十六条　景区经营管理者应当做好下列安全防范工作：
（一）做好标牌标识统一工作，设置标志和路标、安全警示、文明旅游等标牌；
（二）根据景区游客容量，提前规划游览路线，禁止超过允许容量接纳游客和在没有安全保障的区域开展游览活动；
（三）制定并公布景区安全管理制度和突发事件应急预案；
（四）尚未开发的溶洞、石芽等景区景点，应当设立标志，未经批准，禁止进入；
（五）法律、法规规定的其他行为。
-/

/- 景区标牌与游览容量。建模标牌统一及设置一般路标和文明旅游标牌，并建模按容量事先规划游览路线和禁止超额接纳 -/
def meetsOrdinarySignageDuties (unifiedSigns routeSigns civilTourismSigns : Bool) : Bool :=
  unifiedSigns && routeSigns && civilTourismSigns

def meetsCapacityAndPlanning (routePlannedInAdvance : Bool) (visitors permitted : Nat) : Prop :=
  routePlannedInAdvance = true ∧ visitors ≤ permitted

theorem visitors_may_reach_but_not_exceed_capacity (permitted : Nat) :
    meetsCapacityAndPlanning true permitted permitted ∧
      ¬ meetsCapacityAndPlanning true (permitted + 1) permitted := by
  refine ⟨⟨rfl, Nat.le_refl _⟩, ?_⟩
  intro h
  exact Nat.not_succ_le_self permitted h.2

example : meetsCapacityAndPlanning true 10 10 := ⟨rfl, Nat.le_refl _⟩
example : ¬ meetsCapacityAndPlanning true 11 10 := by
  unfold meetsCapacityAndPlanning
  decide

end LocalLaw.«贵州省».«毕节市».«毕节市韭菜坪景区保护条例»
