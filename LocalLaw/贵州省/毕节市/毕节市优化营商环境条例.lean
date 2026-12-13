import Std

/- 《毕节市优化营商环境条例》
毕节市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市优化营商环境条例»

/- 原文
第四条　充分发挥毕节资源、人力和政策优势，主动融入长江经济带、粤港澳大湾区、成渝地区双城经济圈，推动基础设施互联互通、产业互补、市场融合、资源共享，全面提升集聚承载和辐射带动能力，促进全方位高质量发展。
-/

/- 区域协作与发展。面向条文列名的区域，以基础设施互联互通、产业互补、市场融合和资源共享为协作方向。 -/
def listedRegionalCooperation (region direction : Nat) : Bool :=
  -- 区域依次为长江经济带、粤港澳大湾区、成渝地区双城经济圈。
  -- 方向依次为基础设施互联互通、产业互补、市场融合、资源共享。
  ((region == 1) || (region == 2) || (region == 3)) &&
    ((direction == 1) || (direction == 2) || (direction == 3) || (direction == 4))

theorem greaterBayAreaResourceSharingListed : listedRegionalCooperation 2 4 = true := rfl

example : listedRegionalCooperation 3 1 = true := rfl
example : listedRegionalCooperation 4 1 = false := rfl

end LocalLaw.«贵州省».«毕节市».«毕节市优化营商环境条例»
