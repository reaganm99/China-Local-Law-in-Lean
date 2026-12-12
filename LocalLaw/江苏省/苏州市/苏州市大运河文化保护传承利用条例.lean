import Std

/- 《苏州市大运河文化保护传承利用条例》
苏州市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市大运河文化保护传承利用条例»

/- 原文
第二十二条　禁止涂污、损坏、擅自移动或者拆除大运河文化遗产保护标识、界桩，或者大运河国家文化公园标识。
-/

/- 大运河保护标识、界桩和国家文化公园标识。对受保护对象涂污、损坏、擅自移动或者擅自拆除属于禁止行为。 -/
def markerActionForbidden (coveredMarker soiled damaged moved removed authorized : Bool) : Bool :=
  coveredMarker && (soiled || damaged || ((moved || removed) && !authorized))

theorem unauthorizedMoveOfProtectedMarkerForbidden (soiled damaged removed : Bool) :
    markerActionForbidden true soiled damaged true removed false = true := by
  cases soiled <;> cases damaged <;> rfl

example : markerActionForbidden true false true false false true = true := rfl
example : markerActionForbidden true false false true false true = false := rfl

/- 原文
第四十条　对破坏大运河文化遗产、违反国家规定污染大运河生态环境等损害国家利益或者社会公共利益的行为，国家规定的机关和法律规定的组织可以依法提起公益诉讼。
-/

/- 第四十条规定的公益诉讼资格。对损害国家利益或社会公共利益的相关行为，国家规定的机关或法律规定的组织可以依法提起公益诉讼。 -/
def mayBringCanalPublicInterestSuit
    (relevantConduct harmsState harmsPublic designatedAgency designatedOrganization : Bool) : Bool :=
  relevantConduct && (harmsState || harmsPublic) && (designatedAgency || designatedOrganization)

theorem noPublicInterestSuitWithoutProtectedInterestHarm
    (relevantConduct designatedOrganization : Bool) :
    mayBringCanalPublicInterestSuit relevantConduct false false true designatedOrganization = false := by
  cases relevantConduct <;> rfl

example : mayBringCanalPublicInterestSuit true false true false true = true := rfl
example : mayBringCanalPublicInterestSuit true true true false false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市大运河文化保护传承利用条例»
