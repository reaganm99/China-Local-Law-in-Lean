import Std

/- 《江苏省海洋经济促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2019-03-29，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
-/

namespace LocalLaw.«江苏省».«本级».«江苏省海洋经济促进条例»

/- 原文
第二十二条　发挥高等院校、科研机构职能作用，推进海洋综合研究机构建设，鼓励和支持国家级科研机构在本省设立海洋科教基地，促进产学研融合。
引导涉海企业建立海洋科技研发中心，提高海洋科技创新能力。涉海企业承担国家重点实验室、国家技术创新中心等平台建设任务的，由相关专项资金给予一定支持。
沿海、沿江设区的市、县（市、区）人民政府、涉海开发区应当建设海洋经济众创空间，加快与互联网融合创新，扶持培育新型创业创新服务机构。
-/

/- 第二款专项资金支持。涉海企业承担条文所列类型的国家级平台建设任务，由相关专项资金给予支持。 -/
def platformSupport (marineEnterprise coveredPlatformTask : Bool) : Bool :=
  marineEnterprise && coveredPlatformTask

theorem supportForPlatformTask : platformSupport true true = true := by decide

example : platformSupport false true = false := by decide
example : platformSupport true false = false := by decide

/- 原文
第二十九条　发展海洋经济应当严格执行生态保护红线制度，实行生态保护红线分类管控，建立和完善海洋环境保护区域限批制度。
生态脆弱和敏感区域、资源超载区域等限批区域，禁止新增除生态修复、污染治理外的工程建设项目。
-/

/- 第二款限批区域新增工程。限批区域禁止新增工程建设项目，生态修复或污染治理工程属于例外。 -/
def restrictedAreaBan (restrictedArea newConstruction restoration pollutionControl : Bool) : Bool :=
  restrictedArea && newConstruction && !(restoration || pollutionControl)

theorem restrictedAreaExceptions (restoration pollutionControl : Bool)
    (exception : (restoration || pollutionControl) = true) :
    restrictedAreaBan true true restoration pollutionControl = false := by
  simp [restrictedAreaBan, exception]

example : restrictedAreaBan true true false false = true := by decide
example : restrictedAreaBan true true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省海洋经济促进条例»
