import Std

/- 《青岛市轨道交通条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2015-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市轨道交通条例»

/- 原文
第三十八条　禁止下列危害轨道交通设施设备的行为：
1.  损坏车辆、隧道、轨道、线网、路基、车站、桥梁等设施设备；
2.  损坏和干扰电缆、机电设备、自动售检票系统、通信信号系统；
3.  损坏、移动、遮盖各种安全、消防警示标志、疏散导向标志、测量设施以及安全防护设备；
4.  非紧急状态下启动紧急装置；
（五）其他危害轨道交通设施设备的行为。
[第五章 安全与应急管理]{.smallcaps}
-/

/- 禁止损坏轨道设施及非法启用装置。危害轨道交通设施的损坏干扰行为、非紧急状态启动紧急装置均被禁止 -/
def railFacilityDamageProhibited (railTransitFacility damagesOrInterferes activatesEmergencyDevice emergency : Bool) : Bool :=
  railTransitFacility && (damagesOrInterferes || (activatesEmergencyDevice && !emergency))

theorem railFacilityDamageProhibitedBoundary :
    railFacilityDamageProhibited true true true true = true ∧ railFacilityDamageProhibited true false true true = false := by decide

example : railFacilityDamageProhibited true true true true = true := by decide
example : railFacilityDamageProhibited true false true true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市轨道交通条例»
