import Std

/- 《曲靖市文明行为促进条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2019-10-01，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市文明行为促进条例»

/- 原文
第十四条　鼓励无偿献血，公职人员、医务工作者应当起好无偿献血模范带头作用，无偿献血者本人及其配偶和直系亲属在临床用血时可以依法享受优惠待遇。
鼓励自愿无偿捐献造血干细胞、人体器官（组织），尊重和保护捐献者的捐献意愿、捐献行为和人格尊严。
-/

/- 无偿献血优惠的亲属范围。无偿献血者本人、配偶、直系亲属列入依法享受优惠待遇的人员范围。 -/
inductive RelationshipToDonor where
  | donor | spouse | linealRelative | other

def inDonorPreferenceScope : RelationshipToDonor → Bool
  | .donor | .spouse | .linealRelative => true
  | .other => false

theorem donorSpouseInPreferenceScope : inDonorPreferenceScope .spouse = true := by decide

example : inDonorPreferenceScope .linealRelative = true := by decide
example : inDonorPreferenceScope .other = false := by decide

/- 原文
第二十四条　禁止下列不文明经营行为：
（一）擅自占用城市、县城建成区道路、广场、桥梁、人行天桥、地下通道或者其他公共场所设摊经营、兜售物品：
（二）公共场所周围建（构）筑物内的经营者，占用街面摆放物品、设摊经营；
（三）法律、法规禁止的其他不文明经营行为。
-/

/- 擅自占用公共场所经营。在城市、县城建成区擅自占用公共场所设摊经营或兜售物品，属于禁止行为。 -/
def prohibitedPublicSpaceVending (builtUpArea publicSpace unauthorized stallOrPeddling : Bool) : Bool := unauthorized && builtUpArea && publicSpace && stallOrPeddling

theorem unauthorizedOccupationRequired (builtUpArea publicSpace stallOrPeddling : Bool) : prohibitedPublicSpaceVending builtUpArea publicSpace false stallOrPeddling = false := by
  rfl

example : prohibitedPublicSpaceVending true true true true = true := by decide
example : prohibitedPublicSpaceVending true true false true = false := by decide

/- 原文
第二十六条　单位和个人有权对不文明行为进行劝阻、制止、投诉、举报，不文明行为实施人阻碍行政执法人员依法执行职务的，由公安机关依法处理。
-/

/- 劝阻、制止、投诉和举报权。单位和个人有权针对不文明行为劝阻、制止、投诉、举报。 -/
inductive CivicActor where
  | organization | individual

inductive CivicAction where
  | dissuade | stop | complain | report

def hasCivicActionRight (_actor : CivicActor) (_action : CivicAction)
    (targetIsUncivilConduct : Bool) : Bool :=
  targetIsUncivilConduct

theorem individualMayReportUncivilConduct :
    hasCivicActionRight .individual .report true = true := by decide

example : hasCivicActionRight .organization .complain true = true := by decide
example : hasCivicActionRight .individual .report false = false := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市文明行为促进条例»
