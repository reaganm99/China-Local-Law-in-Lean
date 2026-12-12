import Std

/- 《宁波市公筷使用规定》
宁波市人民代表大会常务委员会 · 索引公布日 2022-08-11，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市公筷使用规定»

/- 原文
第四条　在餐饮服务场所，餐饮服务提供者应当为合餐者每人或者每菜配备公筷。
公筷应当具备明显标识。餐饮服务提供者配备的公用筷子应当在颜色上区别于其他筷子，并标注"公筷"字样。
餐饮服务提供者应当在餐饮服务场所醒目位置设置公筷使用提示，并引导合餐者使用公筷。
-/

/- 共享用餐场所公筷的配置、标识和引导。每人或每菜配备公筷，并满足显著标识、颜色区别、字样、醒目提示和引导要求。 -/
def servingChopsticksCompliant (perDiner perDish prominentMark distinctColor requiredLabel visibleNotice guidance : Bool) : Bool :=
  (perDiner || perDish) && prominentMark && distinctColor && requiredLabel && visibleNotice && guidance

theorem byDishProvisionSuffices (perDiner : Bool) :
    servingChopsticksCompliant perDiner true true true true true true = true := by
  cases perDiner <;> decide

example : servingChopsticksCompliant false true true true true true true = true := by decide
example : servingChopsticksCompliant true false true true false true true = false := by decide

/- 原文
第七条　任何单位和个人可以对违反本规定的行为进行劝告，并可以通过政务咨询投诉举报平台投诉、举报。
-/

/- 单位和个人对违规行为的劝告、投诉与举报。劝告与投诉举报分别可以进行，投诉举报可经政务咨询投诉举报平台。 -/
inductive ViolationResponse where
  | advise
  | complain
  | report

def responseCovered (violation throughGovernmentPlatform : Bool) (response : ViolationResponse) : Bool :=
  violation && (match response with
  | .advise => true
  | .complain | .report => throughGovernmentPlatform)

theorem adviceNeedsNoPlatform (violation : Bool) :
    responseCovered violation false .advise = responseCovered violation true .advise := by rfl

example : responseCovered true false .advise = true := by decide
example : responseCovered true true .report = true := by decide
example : responseCovered false true .complain = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市公筷使用规定»
