import Std

/- 《焦作市城乡社区治理促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2024-08-15，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市城乡社区治理促进条例»

/- 原文
第十二条　市、县（市）、区人民政府应当加强城乡社区信息化建设，构建党建宣传、社会保障、矛盾化解、便民服务、治安防控、应急管理等为一体的数字化综合信息服务平台，实现信息共享，提高城乡社区治理信息化水平。
-/

/- 市、县（市）、区人民政府的社区信息化建设义务。各级列明政府承担建设数字化综合信息服务平台和实现信息共享的义务，模型覆盖义务主体和一般目标。 -/
inductive Actor where
  | municipality | countyLevelGovernment | district | community

def digitizationDuties : Actor → List String
  | .municipality | .countyLevelGovernment | .district => ["buildIntegratedPlatform", "enableInformationSharing"]
  | .community => []

theorem districtHasBothDigitizationDuties :
    digitizationDuties .district = ["buildIntegratedPlatform", "enableInformationSharing"] := rfl

example : "enableInformationSharing" ∈ digitizationDuties .countyLevelGovernment := by decide
example : "buildIntegratedPlatform" ∉ digitizationDuties .community := by decide

end LocalLaw.«河南省».«焦作市».«焦作市城乡社区治理促进条例»
