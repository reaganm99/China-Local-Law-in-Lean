import Std

/- 《黄山市屯溪老街历史文化街区保护条例》
黄山市人民代表大会常务委员会 · 索引公布日 2025-05-28，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市屯溪老街历史文化街区保护条例»

/- 原文
第六条　市人民政府成立屯溪老街保护专家咨询组织，为屯溪老街保护、管理和利用相关重大决策事项提供咨询意见。
-/

/- 市人民政府成立的屯溪老街保护专家咨询组织。专家咨询组织为屯溪老街保护、管理或利用涉及的重大决策事项提供咨询意见。 -/
def withinConsultation (major protection management utilization : Bool) : Bool :=
  major && (protection || management || utilization)

theorem majorUtilizationWithinConsultation (protection management : Bool) :
    withinConsultation true protection management true = true := by
  simp [withinConsultation]

example : withinConsultation true false true false = true := by decide
example : withinConsultation false true false false = false := by decide

/- 原文
第九条　屯溪老街保护范围内禁止实施下列破坏老街传统格局和历史风貌、危害老街安全的行为：
（一）擅自在建筑物外立面增设、拆改门窗；
（二）在建筑物、构筑物等设施上涂污、刻划；
（三）临街搭晾衣物、吊挂以及堆放有碍市容的物品；
（四）擅自占道经营、出店经营；
（五）损坏基础设施、绿化设施；
（六）不按规定停放车辆；
（七）违反规定在室内、疏散通道等区域内为电动车辆充电；
（八）私拉乱接线缆；
（九）违反规定产生噪声、粉尘、油烟、污水等污染环境；
（十）生产、储存爆炸性、易燃性、毒害性、放射性、腐蚀性危险品；
（十一）妨碍消防设施设备正常使用；
（十二）其他危害屯溪老街保护的行为。
-/

/- 屯溪老街保护范围内第（一）至（六）、（九）、（十二）项行为。仅按所列项目判断是否触发本条禁止，活动须发生在保护范围内。各参数表示已经满足对应项目的原文条件。 -/
def prohibitedStreetConduct (inside exterior graffiti displays vending damage parking
    pollution otherHarm : Bool) : Bool :=
  inside && (exterior || graffiti || displays || vending || damage || parking ||
    pollution || otherHarm)

theorem outsideRangeNoListedProhibition (exterior graffiti displays vending damage parking
    pollution otherHarm : Bool) :
    prohibitedStreetConduct false exterior graffiti displays vending damage parking
      pollution otherHarm = false := by
  simp [prohibitedStreetConduct]

example : prohibitedStreetConduct true false true false false false false false false = true := by decide
example : prohibitedStreetConduct true false false false false false false false false = false := by decide

end LocalLaw.«安徽省».«黄山市».«黄山市屯溪老街历史文化街区保护条例»
