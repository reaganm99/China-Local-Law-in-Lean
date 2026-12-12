import Std

/- 《镇江香醋保护条例》
镇江市人民代表大会常务委员会 · 索引公布日 2016-08-09
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江香醋保护条例»

/- 原文
第十三条　符合镇江香醋国家标准的生产者，取得镇江香醋集体商标使用权后，应当在其产品上标注该集体商标，取得镇江香醋地理标志产品专用标志使用权后，应当在其产品上标注该专用标志。
前款生产者应当同时在其产品上标明生产厂厂名、厂址。
-/

/- 符合镇江香醋国家标准的生产者的产品标注。集体商标和专用标志分别由各自使用权触发，并核查厂名与厂址。 -/
def vinegarLabelsCompliant (nationalStandard trademarkRight indicationRight
    trademark indication factoryName factoryAddress : Bool) : Bool :=
  !nationalStandard ||
    ((!trademarkRight || trademark) && (!indicationRight || indication) &&
      (!(trademarkRight || indicationRight) || (factoryName && factoryAddress)))

theorem dualMarkRightsRequireFourLabels (trademark indication factoryName factoryAddress : Bool) :
    vinegarLabelsCompliant true true true trademark indication factoryName factoryAddress =
      (trademark && indication && (factoryName && factoryAddress)) := by rfl

example : vinegarLabelsCompliant true true false true false true true = true := by decide
example : vinegarLabelsCompliant true true true true true true false = false := by decide

/- 原文
第二十七条　违反本条例第八条规定的，由食品药品监督管理部门责令停止生产，没收违法所得和违法生产的食品，并处违法生产的食品货值金额等值以上三倍以下的罚款；情节严重的，由有关部门依法吊销营业执照。
-/

/- 违反第八条的罚款金额及附加处理。罚款按违法生产食品货值计算，情节严重时另由有关部门依法吊销营业执照。 -/
def vinegarPenaltyCompliant (articleEightViolation serious stopped proceedsConfiscated
    foodConfiscated licenseRevoked : Bool) (goodsValue fine : Nat) : Bool :=
  !articleEightViolation ||
    (stopped && proceedsConfiscated && foodConfiscated &&
      decide (goodsValue ≤ fine ∧ fine ≤ 3 * goodsValue) &&
      (!serious || licenseRevoked))

theorem seriousViolationRequiresRevocation (goodsValue fine : Nat) :
    vinegarPenaltyCompliant true true true true true false goodsValue fine = false := by
  simp [vinegarPenaltyCompliant]

example : vinegarPenaltyCompliant true true true true true true 100 300 = true := by decide
example : vinegarPenaltyCompliant true false true true true false 100 301 = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江香醋保护条例»
