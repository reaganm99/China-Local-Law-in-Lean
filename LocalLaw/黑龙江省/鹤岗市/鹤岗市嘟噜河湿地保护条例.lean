import Std

/- 《鹤岗市嘟噜河湿地保护条例》
鹤岗市人民代表大会常务委员会 · 索引公布日 2023-11-02，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市嘟噜河湿地保护条例»

/- 原文
第六条　鹤岗市人民政府、湿地所在地县、镇人民政府及有关部门应当与佳木斯市人民政府、湿地所在地县人民政府及有关部门，建立湿地保护协同机制，协同开展湿地保护区域会商、规范性文件制定、规划编制、动态监测、生态补水、调查评价、联动执法、信息共享等活动。
-/

/- 跨市建立协同机制。条文所列鹤岗一侧机关应当与条文所列佳木斯一侧机关建立湿地保护协同机制 -/
def mustEstablishCoordination (listedOnHegangSide listedOnJiamusiSide : Prop) : Prop :=
  listedOnHegangSide ∧ listedOnJiamusiSide

theorem listedAuthoritiesMustEstablishCoordination
    (listedOnHegangSide listedOnJiamusiSide : Prop)
    (hegangListed : listedOnHegangSide) (jiamusiListed : listedOnJiamusiSide) :
    mustEstablishCoordination listedOnHegangSide listedOnJiamusiSide :=
  ⟨hegangListed, jiamusiListed⟩

example : mustEstablishCoordination True True := by unfold mustEstablishCoordination; decide
example : ¬ mustEstablishCoordination True False := by unfold mustEstablishCoordination; decide

/- 原文
第十四条　有关主管部门可以根据《中华人民共和国行政处罚法》委托嘟噜河湿地管理机构，实施相关的行政处罚。
-/

/- 委托实施行政处罚。有关主管部门可依行政处罚法委托嘟噜河湿地管理机构实施相关的行政处罚 -/
def mayDelegatePenalty (relevantAuthority wetlandManager relatedPenalty compliesWithLaw : Bool) : Bool :=
  relevantAuthority && wetlandManager && relatedPenalty && compliesWithLaw

theorem delegationRequiresStatutoryCompliance
    (authority manager penalty compliance : Bool)
    (permitted : mayDelegatePenalty authority manager penalty compliance = true) :
    compliance = true := by
  cases compliance <;> simp_all [mayDelegatePenalty]

example : mayDelegatePenalty true true true true = true := by decide
example : mayDelegatePenalty true false true true = false := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市嘟噜河湿地保护条例»
