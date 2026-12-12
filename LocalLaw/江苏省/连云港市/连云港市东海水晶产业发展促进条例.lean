import Std

/- 《连云港市东海水晶产业发展促进条例》
连云港市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市东海水晶产业发展促进条例»

/- 原文
第十二条　市、东海县人民政府及其有关部门应当培育和支持水晶企业发展，支持有条件的水晶企业通过兼并重组、拓展新兴业务、上市等方式提升综合实力，培育东海水晶产业领军企业。
支持发展东海水晶产业总部经济，鼓励国内外水晶企业在东海县建立生产基地、研发中心等机构。
-/

/- 第一款列举的企业提升方式。市、东海县人民政府及有关部门支持有条件的水晶企业借助兼并重组、拓展新兴业务或上市提升综合实力 -/
def listedEnterpriseSupport (crystalEnterprise qualified merger newBusiness listing : Bool) : Bool :=
  crystalEnterprise && qualified && (merger || newBusiness || listing)

theorem allRoutesStillRequireConditions (qualified : Bool) :
    listedEnterpriseSupport true qualified true true true = qualified := by
  cases qualified <;> rfl

example : listedEnterpriseSupport true true false false true = true := by decide
example : listedEnterpriseSupport true false true true true = false := by decide
example : listedEnterpriseSupport false true false true false = false := by decide

/- 原文
第三十三条　市、东海县人民政府及其有关部门应当支持东海水晶产业研发设计、概念验证、孵化、中试服务、检验检测等共性技术平台建设，汇聚行业数据资源，推广共性应用场景。
鼓励境内外高等学校、科研机构、企业和个人在东海县设立水晶领域合作研发平台，建设重点实验室、工程（技术）研究中心、企业技术中心等科创平台，推进水晶产业技术创新以及应用转化平台融合发展。
-/

/- 第二款列举主体设立合作研发平台。境内外高等学校、科研机构、企业和个人在东海县设立水晶领域合作研发平台，属于该款列明的鼓励事项 -/
def encouragedResearchPlatform (school researchInstitution enterprise individual
    inDonghai crystalField collaborativeResearch : Bool) : Bool :=
  (school || researchInstitution || enterprise || individual) &&
    inDonghai && crystalField && collaborativeResearch

theorem enterprisePlatformRequiresCrystalResearch
    (school researchInstitution individual crystalField collaborativeResearch : Bool) :
    encouragedResearchPlatform school researchInstitution true individual true crystalField collaborativeResearch =
      (crystalField && collaborativeResearch) := by
  cases school <;> cases researchInstitution <;> rfl

example : encouragedResearchPlatform false true false false true true true = true := by decide
example : encouragedResearchPlatform false true false false false true true = false := by decide
example : encouragedResearchPlatform false false true false true true false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市东海水晶产业发展促进条例»
