import Std

/- 《苏州国家历史文化名城保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2017-12-15，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州国家历史文化名城保护条例»

/- 原文
第十二条　任何单位和个人都有保护苏州国家历史文化名城的义务，有权对破坏苏州国家历史文化名城保护的各类违法行为进行劝阻、举报和控告。
对在苏州国家历史文化名城保护工作中做出突出贡献的单位和个人，市、姑苏区人民政府应当予以表彰、奖励。
-/

/- 第二款表彰奖励。保护工作中作出突出贡献的单位或个人，由市和姑苏区人民政府予以表彰、奖励 -/
inductive HeritageGovernment where
  | municipal | gusuDistrict | other
  deriving DecidableEq

inductive Contributor where
  | organization | individual | other
  deriving DecidableEq

def owesHeritageAward (government : HeritageGovernment) (contributor : Contributor)
    (inProtectionWork outstandingContribution : Bool) : Bool :=
  (government == .municipal || government == .gusuDistrict) &&
    (contributor == .organization || contributor == .individual) &&
    inProtectionWork && outstandingContribution

theorem bothGovernmentsAwardContributingIndividuals :
    owesHeritageAward .municipal .individual true true = true ∧
      owesHeritageAward .gusuDistrict .individual true true = true := by decide

example : owesHeritageAward .gusuDistrict .organization true true = true := by decide
example : owesHeritageAward .municipal .organization true false = false := by decide
example : owesHeritageAward .other .individual true true = false := by decide

/- 原文
第二十八条　法律、法规对各类保护对象的保护责任人及其保护责任已有规定的，从其规定。
传统民居的保护责任人为所有权人。所有权人下落不明或者权属不清的，由实际使用人或者管理人承担保护责任。所有权人可以与实际使用人或者管理人约定保护责任，但不得以此为由免除各自的保护责任。
传统民居的实际使用人应当合法、安全使用传统民居，并配合所有权人对传统民居进行安全检查和修缮。
-/

/- 第一、二款传统民居的法定保护责任。优先适用已有法律法规。无既有规定时通常由所有权人承担，所有权人下落不明或权属不清时由实际使用人或者管理人承担。责任约定不能免除各自依法承担的责任 -/
inductive HeritageDuty where
  | governedElsewhere | owner | userOrManager
  deriving DecidableEq

def traditionalResidenceDuty (existingRule ownerMissing unclearTitle
    _hasAllocationAgreement : Bool) : HeritageDuty :=
  if existingRule then .governedElsewhere
  else if ownerMissing || unclearTitle then .userOrManager
  else .owner

theorem agreementDoesNotReleaseActualUserWithUnclearTitle (ownerMissing : Bool) :
    traditionalResidenceDuty false ownerMissing true true = .userOrManager := by
  cases ownerMissing <;> decide

example : traditionalResidenceDuty false true false false = .userOrManager := by decide
example : traditionalResidenceDuty false false false true = .owner := by decide
example : traditionalResidenceDuty true true true true = .governedElsewhere := by decide

end LocalLaw.«江苏省».«苏州市».«苏州国家历史文化名城保护条例»
