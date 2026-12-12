import Std

/- 《杭州市法律援助条例》
杭州市人民代表大会常务委员会 · 索引公布日 2017-01-13
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市法律援助条例»

/- 原文
第十二条　符合下列条件的公民，可以向法律援助机构申请法律援助：
（一）符合规定的经济困难标准；
（二）申请事项依法在本行政区域审理或者处理；
（三）因维护自身合法权益需要法律帮助。
前款所称经济困难标准按照申请人住所地或者受理申请的法律援助机构所在地人民政府确定的低收入家庭人均收入标准执行。
-/

/- 第一款一般申请条件。经济困难、属本区域审理或处理和为维护自身合法权益需要法律帮助三项须同时满足 -/
def generalApplication (financialHardship localHandling needsRightsAssistance : Bool) : Bool :=
  financialHardship && localHandling && needsRightsAssistance

theorem generalApplicationRequiresLocalHandling (hardship needsHelp : Bool) :
    generalApplication hardship false needsHelp = false := by
  simp [generalApplication]

example : generalApplication true true true = true := by decide
example : generalApplication true true false = false := by decide
example : generalApplication false true true = false := by decide

/- 原文
第二十八条　申请事项已经审结或者处理完毕，申请人就同一事项依同一理由申请法律援助的，法律援助机构应当不予受理；已经受理的，应当作出不予提供法律援助的决定；但是因不服司法机关生效裁决而依法提出申诉的案件除外。
-/

/- 同事项同理由再次申请及例外。事项办结且同事项同理由时拒绝受理，已受理的决定不予援助，依法对生效裁决提出申诉的除外 -/
inductive RepeatDisposition where
  | noBarUnderThisArticle
  | refuseAcceptance
  | denyAid
  deriving DecidableEq

def repeatDisposition (concluded sameMatter sameReason lawfulChallenge accepted : Bool) :
    RepeatDisposition :=
  if concluded && sameMatter && sameReason && !lawfulChallenge then
    if accepted then .denyAid else .refuseAcceptance
  else
    .noBarUnderThisArticle

theorem lawfulChallengeOverridesRepeatBar (closed matter reason accepted : Bool) :
    repeatDisposition closed matter reason true accepted = .noBarUnderThisArticle := by
  simp [repeatDisposition]

example : repeatDisposition true true true false false = .refuseAcceptance := by decide
example : repeatDisposition true true true false true = .denyAid := by decide
example : repeatDisposition true true true true true = .noBarUnderThisArticle := by decide
example : repeatDisposition true true false false true = .noBarUnderThisArticle := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市法律援助条例»
