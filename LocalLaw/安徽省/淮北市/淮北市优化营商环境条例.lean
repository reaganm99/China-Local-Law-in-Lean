import Std

/- 《淮北市优化营商环境条例》
淮北市人民代表大会常务委员会 · 索引公布日 2022-07-30，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市优化营商环境条例»

/- 原文
第十三条　市、县（区）人民政府应当健全惠企政策直达机制，依托一网惠企等平台，按照谁制定、谁落实的原则，合理设置并公开申请条件，简化申报手续，实现政策动态管理、服务精确推送、政策及时兑现、数据辅助决策等。
建立惠企政策免申即享制度，市、县（区）人民政府和有关部门应当及时公布免申即享清单，对符合条件的企业免予申报、直接享受政策。
-/

/- 免申即享。对免申即享事项，符合条件的企业免予申报并直接享受政策。 -/
def eligibleEnterpriseDirectBenefitRule (listed eligible : Bool) : Bool :=
  listed && eligible

theorem eligibleEnterpriseDirectBenefit : eligibleEnterpriseDirectBenefitRule true false = false := rfl

example : eligibleEnterpriseDirectBenefitRule true true = true := by decide
example : eligibleEnterpriseDirectBenefitRule false true = false := by decide

/- 原文
第三十四条　有关单位和个人在营商环境改革创新工作中出现失误或者偏差，符合以下条件的，可以免除或者减轻责任：
（一）符合国家和省确定的改革方向和政策取向；
（二）决策及其执行程序符合法律、法规规定；
（三）履行勤勉尽责义务且未谋取非法利益；
（四）未恶意串通损害公共利益和他人合法权益；
（五）未造成重大损失和社会负面影响；
（六）法律法规规定的其他情形。
-/

/- 免责减责条件。模型仅检查政策方向、法定程序、尽责与利益条件、无恶意串通和损失影响及其他法定情形，结论是可以免减责任。 -/
def procedureRequiredForReliefRule (policyAligned lawfulProcedure diligentNoIllegalGain noMaliciousCollusion noMajorLossOrNegativeImpact otherLegalConditions : Bool) : Bool :=
  policyAligned && lawfulProcedure && diligentNoIllegalGain && noMaliciousCollusion && noMajorLossOrNegativeImpact && otherLegalConditions

theorem procedureRequiredForRelief : procedureRequiredForReliefRule true false true true true true = false := rfl

example : procedureRequiredForReliefRule true true true true true true = true := by decide
example : procedureRequiredForReliefRule true true true true false true = false := by decide

/- 原文
第三十六条　本条例自2022年10月1日起施行。
PAGE
— 16 —
-/

/- 施行日。用公历日期的年月日顺序编码表示施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsOnEncodedDate (date : Nat) : Bool :=
  decide (20221001 ≤ date)

theorem effectiveBoundary36 :
    startsOnEncodedDate 20221001 = true ∧ startsOnEncodedDate 20220930 = false := by decide

example : startsOnEncodedDate 20221001 = true := by decide
example : startsOnEncodedDate 20220930 = false := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市优化营商环境条例»
