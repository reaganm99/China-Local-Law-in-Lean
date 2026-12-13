import Std

/- 《重庆市预防未成年人犯罪条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
-/

namespace LocalLaw.«重庆市».«本级».«重庆市预防未成年人犯罪条例»

/- 原文
第十条　本市加强与周边地区预防未成年人犯罪工作的信息资源共享、交流合作，促进区域周边未成年人犯罪预防工作协同发展。
-/

/- 周边协作。与周边地区共享预防未成年人犯罪资源、交流合作以实现协同。 -/
def juvenilePreventionRegionalCooperation (nearbyRegions sharesInformation sharesResources exchangesAndCooperates promotesCoordinatedPrevention : Bool) : Bool :=
  nearbyRegions && sharesInformation && sharesResources && exchangesAndCooperates && promotesCoordinatedPrevention

theorem juvenilePreventionRegionalCooperationIff (nearbyRegions sharesInformation sharesResources exchangesAndCooperates promotesCoordinatedPrevention : Bool) :
    juvenilePreventionRegionalCooperation nearbyRegions sharesInformation sharesResources exchangesAndCooperates promotesCoordinatedPrevention = true ↔ nearbyRegions = true ∧ sharesInformation = true ∧ sharesResources = true ∧ exchangesAndCooperates = true ∧ promotesCoordinatedPrevention = true := by
  simp [juvenilePreventionRegionalCooperation, Bool.and_eq_true, and_assoc]

example : juvenilePreventionRegionalCooperation true true true true true = true := by decide
example : juvenilePreventionRegionalCooperation false true true true true = false := by decide
example : juvenilePreventionRegionalCooperation true false true true true = false := by decide
example : juvenilePreventionRegionalCooperation true true false true true = false := by decide
example : juvenilePreventionRegionalCooperation true true true false true = false := by decide
example : juvenilePreventionRegionalCooperation true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市预防未成年人犯罪条例»
