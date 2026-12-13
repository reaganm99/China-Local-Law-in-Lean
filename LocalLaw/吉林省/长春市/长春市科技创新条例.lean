import Std

/- 《长春市科技创新条例》
长春市人民代表大会常务委员会 · 索引公布日 2022-01-18，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
-/

namespace LocalLaw.«吉林省».«长春市».«长春市科技创新条例»

/- 原文
第三十五条　加强军用与民用科学技术协调发展，促进军用与民用科技资源、技术开发需求的互通交流和技术双向转移，发展军民两用技术。
-/

/- 协调目的。加强军用民用科技的组织协调与资源沟通。 -/
def scienceCoordination35 (municipalSciencePolicy civilScienceCoordination crossSectorResourceCoordination : Bool) : Bool := municipalSciencePolicy && civilScienceCoordination && crossSectorResourceCoordination
theorem scienceCoordination35Positive : scienceCoordination35 true true true = true := rfl
example : scienceCoordination35 true true true = true := rfl
example : scienceCoordination35 true false true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市科技创新条例»
