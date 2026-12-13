import Std

/- 《南京市航道管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2013-08-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
-/

namespace LocalLaw.«江苏省».«南京市».«南京市航道管理条例»

/- 原文
第九条　调整航道等级、改变航道通航功能的，市交通运输行政主管部门应当进行论证，按照规定程序报经批准。其中降低航道等级或者取消航道功能的，应当召开听证会，充分听取各方意见。
-/

/- 航道等级或通航功能变动的程序。调级或变更通航功能须论证和报批。降级或取消功能时还须举行听证。 -/
def channelReviewRequired (gradeAdjusted functionChanged : Bool) : Bool :=
  gradeAdjusted || functionChanged

def channelHearingRequired (downgraded cancelled : Bool) : Bool :=
  downgraded || cancelled

theorem hearing_on_downgrade_or_cancellation (downgraded cancelled : Bool)
    (h : downgraded = true ∨ cancelled = true) :
    channelHearingRequired downgraded cancelled = true := by
  rcases h with hd | hc
  · simp [channelHearingRequired, hd]
  · simp [channelHearingRequired, hc]

example : channelHearingRequired false true = true := by decide
example : channelReviewRequired true false = true ∧
    channelHearingRequired false false = false := by decide

/- 原文
第二十四条　码头、港区水域外边线与航道中心线最小距离应当为该航道等级标准船宽的五倍，相应的作业、停泊水域应当设置在航道设计宽度水域以外；相邻的码头之间应当留有保证航道畅通和航行安全的距离。
-/

/- 码头、港区水域外边线及作业、停泊水域。外边线至航道中心线距离至少为标准船宽的五倍，作业、停泊水域均须在设计宽度水域外。 -/
def waterfrontLayoutCompliant (standardWidth distance : Nat)
    (operationsOutside berthingOutside : Bool) : Prop :=
  5 * standardWidth ≤ distance ∧ operationsOutside = true ∧ berthingOutside = true

theorem short_distance_fails (standardWidth distance : Nat)
    (h : distance < 5 * standardWidth) :
    ¬ waterfrontLayoutCompliant standardWidth distance true true := by
  intro compliant
  exact (Nat.not_lt_of_ge compliant.1) h

example : waterfrontLayoutCompliant 8 40 true true := by
  unfold waterfrontLayoutCompliant
  decide

example : ¬ waterfrontLayoutCompliant 8 39 true true := by
  unfold waterfrontLayoutCompliant
  decide

example : ¬ waterfrontLayoutCompliant 8 45 true false := by
  unfold waterfrontLayoutCompliant
  decide

end LocalLaw.«江苏省».«南京市».«南京市航道管理条例»


/- 《南京市航道管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2013-08-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
-/

namespace LocalLaw.«江苏省».«南京市».«南京市航道管理条例».Extra2

/- 原文
第二条　本市行政区域内除长江以外内河航道的规划、建设、养护、管理以及其他与通航有关的活动，适用本条例。
-/

/- 全文。本市长江以外内河航道的通航相关活动在适用范围内。 -/
def waterwayScope2 (inCity inland yangtze navigationActivity : Bool) : Bool := inCity && inland && !yangtze && navigationActivity
theorem waterwayScope2Positive : waterwayScope2 true true false true = true := rfl
example : waterwayScope2 true true false true = true := rfl
example : waterwayScope2 true true true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市航道管理条例».Extra2
