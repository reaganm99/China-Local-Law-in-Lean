import Std

/- 《宁夏回族自治区农业机械化促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-09-27
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区农业机械化促进条例»

/- 原文
第二十六条　县级以上人民政府应当安排农机购置补贴专项资金，对农民和农业生产经营组织购买国家和自治区支持推广的具有先进性适用性的农业机械给予补贴。
-/

/- 农机购置补贴对象。农民或农业生产经营组织购买国家和自治区支持推广的先进适用农机，属于本条补贴对象。 -/
def purchaseSubsidyEligible (farmer operator nationalSupport regionalSupport advanced applicable : Bool) : Bool :=
  (farmer || operator) && nationalSupport && regionalSupport && advanced && applicable

theorem purchaseSubsidyRequiresBothSupports (farmer operator nationalSupport regionalSupport advanced applicable : Bool)
    (eligible : purchaseSubsidyEligible farmer operator nationalSupport regionalSupport advanced applicable = true) :
    nationalSupport = true ∧ regionalSupport = true := by
  simp [purchaseSubsidyEligible, Bool.and_eq_true] at eligible
  exact ⟨eligible.1.1.1.2, eligible.1.1.2⟩

example : purchaseSubsidyEligible false true true true true true = true := by decide
example : purchaseSubsidyEligible true false true false true true = false := by decide

/- 原文
第二十七条　国家投资购置的大中型农业机械变卖、报废，应当按规定报批。变卖、报废所得的资金应当用于购买、更新农业机械及其设备，不得挪用。
农村集体经济组织所有的大中型农业机械变卖、报废所得资金的使用，应当经农村集体经济组织全体成员或者成员代表会集体决定。
-/

/- 农村集体所有大中型农机处置所得的使用。使用变卖或报废所得资金，应经全体成员或者成员代表会集体决定。 -/
def collectiveProceedsUseApproved (allMembers representativeMeeting : Bool) : Bool :=
  allMembers || representativeMeeting

theorem collectiveProceedsRequireDecision (allMembers representativeMeeting : Bool)
    (approved : collectiveProceedsUseApproved allMembers representativeMeeting = true) :
    allMembers = true ∨ representativeMeeting = true := by
  simpa [collectiveProceedsUseApproved, Bool.or_eq_true] using approved

example : collectiveProceedsUseApproved false true = true := by decide
example : collectiveProceedsUseApproved false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区农业机械化促进条例»
