import Std

/- 《贵阳市地下空间开发利用条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-10-15，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市地下空间开发利用条例»

/- 原文
第十七条　地下建设项目的设计文件，除符合有关法律、法规规定和相关技术标准规范外，还应当满足地下空间对生态环境、安全保障、防灾减灾、设施运行维护等方面的要求，使用功能和出入口设计应当与地表建设相协调。
-/

/- 全文。地下项目设计应满足法定标准、生态安全防灾及运维要求，功能出入口与地上协调。 -/
def undergroundDesignCompliance17 (undergroundProject lawsAndStandards ecologicalNeeds safetyAndDisasterNeeds operationMaintenance surfaceCoordination : Bool) : Bool := undergroundProject && lawsAndStandards && ecologicalNeeds && safetyAndDisasterNeeds && operationMaintenance && surfaceCoordination
theorem undergroundDesignCompliance17Positive : undergroundDesignCompliance17 true true true true true true = true := rfl
example : undergroundDesignCompliance17 true true true true true true = true := rfl
example : undergroundDesignCompliance17 true true true true true false = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市地下空间开发利用条例»
