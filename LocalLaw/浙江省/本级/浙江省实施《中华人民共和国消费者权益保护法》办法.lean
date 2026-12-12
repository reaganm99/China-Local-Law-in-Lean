import Std

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2017-03-31，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国消费者权益保护法》办法»

/- 原文
第二十九条　按照三包规定由经营者负责修理、更换、退货的商品，经营者应当上门服务或者承担消费者运送商品支付的必要费用。对其中的大件商品，经营者要求消费者运送的，经营者应当承担运输费、误工费、差旅费等合理费用。
前款所称的大件商品目录以及运输费、误工费、差旅费的具体标准，由省工商行政管理部门会同其他有关部门制定。
-/

/- 第一款后句。经营者负三包责任，商品属大件且经营者要求消费者运送时，应承担合理运送相关费用。 -/
def largeItemExpenseRule (operatorResponsible largeItem requiredDelivery : Bool) : Bool :=
  operatorResponsible && largeItem && requiredDelivery

theorem noRequiredDeliveryNoLargeItemExpenseRule (operatorResponsible largeItem : Bool) :
    largeItemExpenseRule operatorResponsible largeItem false = false := by
  cases operatorResponsible <;> cases largeItem <;> rfl

example : largeItemExpenseRule true true true = true := by decide
example : largeItemExpenseRule true false true = false := by decide

/- 原文
第三十条　经营者提供的机动车、计算机、电视机、电冰箱、空调器、洗衣机等耐用商品或者装饰装修等服务，消费者自接受商品或者服务之日起六个月内发现瑕疵，发生争议的，由经营者承担有关瑕疵的举证责任。其中属于国家和省规定的三包商品的，在三包有效期限内由经营者承担有关三包责任的举证责任。
消费者提供的经营者维修过程的录音录像或者照片，以及经营者提供的维修单据，可以作为确定修理次数的证据。
-/

/- 第一款首句。耐用商品或装饰装修等服务自接受之日起六个月内发现瑕疵且发生争议，经营者对瑕疵承担举证责任。 -/
def defectProofBurden (covered disputed : Bool) (elapsedMonths : Nat) : Bool :=
  covered && disputed && decide (elapsedMonths ≤ 6)

theorem defectDisputeWithinSixMonthsTriggersBurden (elapsedMonths : Nat)
    (withinDeadline : elapsedMonths ≤ 6) :
    defectProofBurden true true elapsedMonths = true := by
  simp [defectProofBurden, withinDeadline]

example : defectProofBurden true true 6 = true := by decide
example : defectProofBurden true true 7 = false := by decide
example : defectProofBurden true false 6 = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国消费者权益保护法》办法»
