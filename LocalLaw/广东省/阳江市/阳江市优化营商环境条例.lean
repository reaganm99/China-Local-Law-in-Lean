import Std

/- 《阳江市优化营商环境条例》
阳江市人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市优化营商环境条例»

/- 原文
第三条　本市主动融入粤港澳大湾区建设，加强与粤港澳大湾区相关城市的交流合作，推动市场规则衔接和政务服务协作，更好承接大湾区辐射、打造西海岸重要支点，优化开放合作环境。发挥广东自由贸易试验区联动发展区和中国（阳江）跨境电子商务综合试验区等作用。
-/

/- 融入粤港澳大湾区的合作事项。加强与大湾区相关城市交流合作，推进市场规则衔接和政务服务协作。 -/
def cooperationMeasuresCovered (cityExchange ruleAlignment serviceCooperation : Bool) : Bool :=
  cityExchange && ruleAlignment && serviceCooperation

theorem cooperation_needs_rule_alignment (exchange serviceCooperation : Bool) :
    cooperationMeasuresCovered exchange false serviceCooperation = false := by
  cases exchange <;> cases serviceCooperation <;> decide

example : cooperationMeasuresCovered true true true = true := by decide
example : cooperationMeasuresCovered false true true = false := by decide

/- 原文
第二十条　创新智慧政务服务方式，依托全市一体化政务服务平台，推动政务服务从网上可办向全程网办、好办易办转变。
实行同一政务服务事项受理条件、服务对象、办理流程、申请材料、法定办结时限、办理结果等要素在全市范围内统一，实现同一政务服务事项无差别受理、同标准办理。
对关联性强、办理量大、办理时间相对集中的需要多部门或者跨层级办理的事项，采取申请表单多表合一、线上一网申请、材料一次提交的方式，实现集成办理。
-/

/- 第三款集成办理对象。事项关联性强、办理量大、办理时间相对集中并需多部门或跨层级办理时，采取集成办理。 -/
def integratedProcessingApplies (related largeVolume concentrated multipleDepartments crossLevel : Bool) :
    Bool :=
  related && largeVolume && concentrated && (multipleDepartments || crossLevel)

theorem cross_level_integrates :
    integratedProcessingApplies true true true false true = true := by decide

example : integratedProcessingApplies true true true true false = true := by decide
example : integratedProcessingApplies true true false true true = false := by decide

/- 原文
第三十条　市、县（市、区）人民政府及有关部门应当按照鼓励创新原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，依法建立统一的市场管理容错机制，留足行业发展空间，引导健康规范发展。坚持处罚与教育相结合，鼓励行政机关建立与企业和群众常态化沟通机制。
市人民政府应当建立市场主体轻微违法违规经营行为免予行政处罚和行政强制清单，对违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚；对违法行为情节轻微或者社会危害较小的，可以不实施行政强制。对违法行为依法需要采取行政强制措施或者给予行政处罚的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
-/

/- 第二款轻微违法不予处罚。违法行为轻微、及时改正、未造成危害后果三项齐备时，适用本款不予行政处罚规则。 -/
def minorViolationNonPenaltyApplies (minor correctedInTime harmfulConsequence : Bool) : Bool :=
  minor && correctedInTime && !harmfulConsequence

theorem harm_blocks_this_exemption (minor correctedInTime : Bool) :
    minorViolationNonPenaltyApplies minor correctedInTime true = false := by
  cases minor <;> cases correctedInTime <;> decide

example : minorViolationNonPenaltyApplies true true false = true := by decide
example : minorViolationNonPenaltyApplies true false false = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市优化营商环境条例»
