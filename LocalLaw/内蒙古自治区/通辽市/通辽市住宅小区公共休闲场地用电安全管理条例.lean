import Std

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市住宅小区公共休闲场地用电安全管理条例»

/- 原文
第六条　供电企业履行提供住宅小区供配电方案和技术指导，以供用电合同为依托明确住宅小区公共休闲场地用电设施的产权分界点及运行安全责任，配合建设单位完成用电设施的报装、接电工作，参与用电设施的竣工验收，对产权范围内供用电衔接、计量装置安装、线路敷设等环节进行核验，参与用电安全事故的调查处理，提供技术鉴定意见和相关资料等职责。
-/

/- 供用电合同所依托明确的事项。产权分界点和运行安全责任均需明确 -/
def contractClarifiesBoth (boundarySpecified responsibilitySpecified : Bool) : Bool :=
  boundarySpecified && responsibilitySpecified

theorem boundaryAloneIsInsufficient :
    contractClarifiesBoth true false = false := by
  rfl

example : contractClarifiesBoth true true = true := by decide
example : contractClarifiesBoth false true = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市住宅小区公共休闲场地用电安全管理条例»
