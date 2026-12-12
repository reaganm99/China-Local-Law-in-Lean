import Std

/- 《杭州市数字贸易促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-04-07，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市数字贸易促进条例»

/- 原文
第七条　鼓励和支持对标国际国内先进经验和规则，在法治框架内探索促进数字贸易发展的改革创新措施。改革创新措施涉及调整现行法律、法规、规章等有关规定的，依照法定程序经有权机关授权后，可以先行先试。
改革创新出现失误，但是符合国家和省确定的改革方向，决策程序符合法律、法规规定，且勤勉尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，对有关单位和个人不作负面评价。
-/

/- 改革创新失误的评价。以改革方向、程序合规、勤勉、未谋私及三种补救情形之一为条件 -/
def protectedReformError (aligned lawful diligent noPrivateGain recovered removed prevented : Bool) : Bool :=
  aligned && lawful && diligent && noPrivateGain && (recovered || removed || prevented)

theorem preventionSufficesWithOtherConditions :
    protectedReformError true true true true false false true = true := by decide

example : protectedReformError true true true true false true false = true := by decide
example : protectedReformError true true true false false false true = false := by decide

/- 原文
第三十九条　数字贸易有关协会、商会应当遵守法律、法规，按照章程对其成员提供与数字贸易有关的生产、营销、信息、培训等方面的服务，发挥协调和自律作用。
-/

/- 数字贸易协会和商会的成员服务。对遵守法律法规、依章程提供服务及发挥协调和自律作用的要求做合取建模 -/
def fulfillsAssociationDuties (lawful charterService coordination selfRegulation : Bool) : Bool :=
  lawful && charterService && coordination && selfRegulation

theorem memberServiceRequiresCharter
    (lawful charterService coordination selfRegulation : Bool)
    (h : fulfillsAssociationDuties lawful charterService coordination selfRegulation = true) :
    charterService = true := by
  cases charterService <;> simp_all [fulfillsAssociationDuties]

example : fulfillsAssociationDuties true true true true = true := by decide
example : fulfillsAssociationDuties true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市数字贸易促进条例»
