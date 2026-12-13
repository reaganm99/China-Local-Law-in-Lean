import Std

/- 《白山市城市绿化管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
-/

namespace LocalLaw.«吉林省».«白山市».«白山市城市绿化管理条例»

/- 原文
第十四条　城市绿地管理责任按下列规定划分：
（一）公共绿地、道路绿化中的树木和绿地，由城市绿化主管部门的所属机构或者委托的相关单位负责；
（二）居住区绿地，有物业服务企业的，由物业服务企业负责；没有物业服务企业的，由城市绿化主管部门确定的责任单位负责；
（三）单位附属绿地，由该单位负责；
（四）铁路、公路、河流、水库等用地范围内的绿地，由有关单位负责；
（五）建设工程范围内保留的绿地，在建设期间由建设单位负责；
（六）苗圃、草圃等生产绿地，由经营者负责；
（七）管理责任不明的绿地和树木，由城市绿化主管部门确定的责任单位负责。
-/

/- 第（二）项。居住区绿地由物业服务企业管理；无物业服务企业时由城市绿化主管部门确定的责任单位管理 -/
inductive Art14ResidentialManager where
  | propertyServiceEnterprise
  | designatedUnit
  deriving DecidableEq

def Art14Manager (hasPropertyServiceEnterprise : Bool) : Art14ResidentialManager :=
  if hasPropertyServiceEnterprise then .propertyServiceEnterprise else .designatedUnit

theorem designatedUnitWhenNoPropertyManager (hasPropertyServiceEnterprise : Bool)
    (h : hasPropertyServiceEnterprise = false) :
    Art14Manager hasPropertyServiceEnterprise = .designatedUnit := by
  simp [Art14Manager, h]

example : Art14Manager false = .designatedUnit := by decide
example : Art14Manager true = .propertyServiceEnterprise := by decide

end LocalLaw.«吉林省».«白山市».«白山市城市绿化管理条例»
