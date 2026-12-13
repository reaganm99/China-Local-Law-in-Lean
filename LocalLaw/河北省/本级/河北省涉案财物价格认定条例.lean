import Std

/- 《河北省涉案财物价格认定条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
-/

namespace LocalLaw.«河北省».«本级».«河北省涉案财物价格认定条例»

/- 原文
第十条　价格认定实行分级管理，由提出机关向本行政区域内同级人民政府价格主管部门提出价格认定申请。
对重大、疑难的价格认定事项，价格主管部门与提出机关协商一致，并征得上一级人民政府价格主管部门同意后，提出机关可以向上一级人民政府价格主管部门提出价格认定申请。
-/

/- 同级申请及上一级申请。同级申请应向本行政区域内同级价格主管部门提出；重大或疑难事项向上一级申请须经价格主管部门与提出机关协商一致，并征得上一级主管部门同意。 -/
inductive PriceApplicationRoute where
  | sameLevel | nextHigherLevel

def priceApplicationAllowed (route : PriceApplicationRoute)
    (withinArea major difficult agreed higherConsent : Bool) : Bool :=
  match route with
  | .sameLevel => withinArea
  | .nextHigherLevel => (major || difficult) && agreed && higherConsent

theorem higherApplicationRequiresConsent (area major difficult agreed : Bool) :
    priceApplicationAllowed .nextHigherLevel area major difficult agreed false = false := by
  simp [priceApplicationAllowed]

example : priceApplicationAllowed .nextHigherLevel true false true true true = true := by decide
example : priceApplicationAllowed .nextHigherLevel true true false true false = false := by decide
example : priceApplicationAllowed .sameLevel false true true true true = false := by decide

/- 原文
第二十八条　价格认定事项当事人对价格认定结论或者复核决定有异议的，可以自收到价格认定结论书或者复核决定之日起，由本人或者其委托代理人，在提出机关或者有关机关规定时限内向其提出复核申请，并提供相关理由和依据，由提出机关或者有关机关按照规定提出复核。
-/

/- 当事人向机关申请复核。收到价格认定结论书或复核决定且有异议的当事人，可由本人或委托代理人在有关机关规定时限内向该机关申请复核，提供理由和依据。 -/
inductive ReviewFiler where
  | party | entrustedAgent | other

def priceReviewRequest (filer : ReviewFiler)
    (received disputed timely correctOffice reasons basis : Bool) : Bool :=
  let authorized := match filer with
    | .party | .entrustedAgent => true
    | .other => false
  authorized && received && disputed && timely && correctOffice && reasons && basis

theorem priceReviewNeedsReasonsAndBasis (filer : ReviewFiler)
    (reasons basis : Bool) (missing : reasons = false ∨ basis = false) :
    priceReviewRequest filer true true true true reasons basis = false := by
  rcases missing with h | h <;> simp [priceReviewRequest, h]

example : priceReviewRequest .entrustedAgent true true true true true true = true := by decide
example : priceReviewRequest .other true true true true true true = false := by decide
example : priceReviewRequest .party true true false true true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省涉案财物价格认定条例»
