import Std

/- 《河北省计量监督管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
-/

namespace LocalLaw.«河北省».«本级».«河北省计量监督管理条例»

/- 原文
第二十五条　供水、供电、供气和供热的经营者，应当按照用户、消费者使用的计量器具显示的量值进行结算，不得非法转嫁户外管线或者其他设施所造成的损耗。
-/

/- 供水、供电、供气和供热经营者结算。按用户或消费者使用的计量器具显示量值结算，禁止非法转嫁户外管线或其他设施损耗。 -/
def utilitySettlementCompliant (displayed settled : Nat)
    (unlawfulOutdoorLineLossPassThrough unlawfulOtherFacilityLossPassThrough : Bool) : Prop :=
  settled = displayed ∧ unlawfulOutdoorLineLossPassThrough = false ∧
    unlawfulOtherFacilityLossPassThrough = false

theorem utilitySettlementConditions (displayed settled : Nat) (line facility : Bool)
    (h : utilitySettlementCompliant displayed settled line facility) :
    settled = displayed ∧ line = false ∧ facility = false := h

example : utilitySettlementCompliant 87 87 false false := by
  unfold utilitySettlementCompliant
  decide

example : ¬ utilitySettlementCompliant 87 87 false true := by
  unfold utilitySettlementCompliant
  decide

example : ¬ utilitySettlementCompliant 87 90 false false := by
  unfold utilitySettlementCompliant
  decide

/- 原文
第三十三条　计量监督执法人员在检查、抽取样品时，必须严格执行国家有关规定，并妥善保管样品。监督检查结束后，除正常损耗和国家另有规定外，抽取的样品应当退还被检查者，未按规定退还的，责令退还或者照价赔偿。
-/

/- 监督检查结束后的抽样退还及救济。正常损耗和国家另有规定为退还义务的例外，未按规定退还时责令退还或者照价赔偿。 -/
def sampleReturnRequired (normalLoss nationalException : Bool) : Prop :=
  normalLoss = false ∧ nationalException = false

def sampleRemedyCompliant (normalLoss nationalException returned
    returnOrdered compensatedAtValue : Bool) : Prop :=
  sampleReturnRequired normalLoss nationalException → returned = false →
    returnOrdered = true ∨ compensatedAtValue = true

theorem sampleRemedyRequired (returned returnOrdered compensatedAtValue : Bool)
    (h : sampleRemedyCompliant false false returned returnOrdered compensatedAtValue)
    (hMissing : returned = false) :
    returnOrdered = true ∨ compensatedAtValue = true :=
  h ⟨rfl, rfl⟩ hMissing

example : sampleRemedyCompliant false false false false true := by
  unfold sampleRemedyCompliant sampleReturnRequired
  decide

example : ¬ sampleRemedyCompliant false false false false false := by
  unfold sampleRemedyCompliant sampleReturnRequired
  decide

example : sampleRemedyCompliant true false false false false := by
  unfold sampleRemedyCompliant sampleReturnRequired
  decide

end LocalLaw.«河北省».«本级».«河北省计量监督管理条例»
