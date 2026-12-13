import Std

/- 《长治市国家湿地公园保护条例》
长治市人民代表大会常务委员会 · 索引公布日 2022-04-11，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
-/

namespace LocalLaw.«山西省».«长治市».«长治市国家湿地公园保护条例»

/- 原文
第十条　国家湿地公园应当划定保育区。根据自然条件和管理需要，可划分恢复重建区、合理利用区，实行分区管理。
保育区除开展保护、监测、科学研究等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动。恢复重建区应当开展培育和恢复湿地的相关活动。合理利用区应当开展以生态展示、科普教育为主的宣教活动，可开展不损害湿地生态系统功能的生态体验及管理服务等活动。
-/

/- 第二款合理利用区规定。生态体验及管理服务适用合理利用区规定时，要求不损害湿地生态系统功能 -/
def permitsReasonableUseActivity (reasonableUseZone experience managementService harmsFunction : Bool) : Prop :=
  reasonableUseZone = true ∧ (experience = true ∨ managementService = true) ∧ harmsFunction = false

theorem reasonableUseRequiresNoEcosystemHarm {experience service harm}
    (h : permitsReasonableUseActivity true experience service harm) :
    harm = false :=
  h.2.2

example : permitsReasonableUseActivity true false true false := by
  unfold permitsReasonableUseActivity
  decide

example : ¬ permitsReasonableUseActivity true true false true := by
  unfold permitsReasonableUseActivity
  decide

/- 原文
第十五条　除国家另有规定外，国家湿地公园内禁止下列行为：
（一）开（围）垦、填埋或者排干湿地；
（二）截断湿地水源；
（三）挖沙、采矿；
（四）倾倒有毒有害物质、废弃物、垃圾；
（五）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等任何不符合主体功能定位的建设项目和开发活动；
（六）破坏野生动物栖息地和迁徙通道、鱼类洄游通道，滥采滥捕野生动植物；
（七）引入外来物种；
（八）擅自放牧、捕捞、取土、取水、排污、放生；
（九）其他破坏湿地及其生态功能的活动。
-/

/- 总括例外及第一、二项。建模垦填排干或截断水源的列举行为，以及国家另有规定时的例外 -/
def prohibitedWetlandAlteration (insidePark reclamation landfill draining interruptsWater nationalException : Bool) : Prop :=
  insidePark = true ∧
    (reclamation = true ∨ landfill = true ∨ draining = true ∨ interruptsWater = true) ∧
    nationalException = false

theorem wetlandWaterInterruptionProhibited {reclamation landfill draining exception : Bool}
    (noException : exception = false) :
    prohibitedWetlandAlteration true reclamation landfill draining true exception :=
  ⟨rfl, Or.inr (Or.inr (Or.inr rfl)), noException⟩

example : prohibitedWetlandAlteration true false true false false false := by
  unfold prohibitedWetlandAlteration
  decide

example : ¬ prohibitedWetlandAlteration true false false false true true := by
  unfold prohibitedWetlandAlteration
  decide

end LocalLaw.«山西省».«长治市».«长治市国家湿地公园保护条例»
