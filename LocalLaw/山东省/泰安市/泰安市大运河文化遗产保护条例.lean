import Std

/- 《泰安市大运河文化遗产保护条例》
泰安市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市大运河文化遗产保护条例»

/- 原文
第十七条　市、大运河沿线县（区）人民政府应当组织相关主管部门采取以下措施，优化大运河生态环境：
（一）按照国家和省相关规划要求，划定滨河生态空间与核心监控区，纳入国土空间规划，落实生态环境保护、国土空间等管控要求，并与大运河文化遗产及其历史风貌相适应，滨河生态空间内严格控制新增非公益性建设用地，并因地制宜制定发布核心监控区禁止和限制发展产业目录，对其开发利用实行负面清单准入管理；
（二）加强大运河河道水系治理管护和岸线保护，建立健全大运河水体污染防治机制，严格管控污染排放；
（三）加强大运河河道两岸文化景观保护和修复。
-/

/- 第一项滨河生态空间与核心监控区划定和规划纳入。核对是否按国家和省相关规划要求划定两类区域，并将两者纳入国土空间规划。 -/
def bothZonesPlanned (bothDesignated riverSpaceIncluded coreZoneIncluded : Bool) : Bool :=
  bothDesignated && riverSpaceIncluded && coreZoneIncluded

theorem coreZoneMustBeIncluded : bothZonesPlanned true true false = false := rfl

example : bothZonesPlanned true true true = true := rfl
example : bothZonesPlanned true false true = false := rfl

end LocalLaw.«山东省».«泰安市».«泰安市大运河文化遗产保护条例»
