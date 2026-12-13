import Std

/- 《内蒙古自治区防震减灾条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2012-09-22
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区防震减灾条例»

/- 原文
第二十二条　发生地震谣言，扰乱社会正常秩序时，旗县级以上人民政府地震工作主管部门或者机构应当采取措施，迅速予以澄清，新闻等有关部门应当给予配合、协助。
-/

/- 地震谣言扰乱秩序。发生地震谣言且扰乱社会正常秩序时启动迅速澄清和协助义务 -/
def clarificationRequired (earthquakeRumor disruptsNormalOrder : Bool) : Bool :=
  earthquakeRumor && disruptsNormalOrder

theorem rumorDisruptingOrder (r d : Bool) (hr : r = true) (hd : d = true) :
    clarificationRequired r d = true := by
  simp [clarificationRequired, hr, hd]

example : clarificationRequired true true = true := by decide
example : clarificationRequired true false = false := by decide

/- 原文
第二十九条　建设工程抗震设防要求应当纳入基本建设管理程序，旗县级以上人民政府发展和改革、住房和城乡建设、交通、水利、城乡规划等有关部门，应当将地震工作主管部门或者机构按规定提供的抗震设防要求审核意见书作为建设工程可行性论证、项目选址或者项目申请的必备内容。
对没有抗震设防要求审核意见书或者抗震设防要求的建设工程项目，有关部门不予批准。
-/

/- 建设工程审批。缺少抗震设防要求审核意见书或者抗震设防要求时不予批准 -/
def refusalRequired (hasReviewOpinion hasSeismicRequirements : Bool) : Bool :=
  !hasReviewOpinion || !hasSeismicRequirements

theorem missingSeismicPrerequisite (o s : Bool) (h : o = false ∨ s = false) :
    refusalRequired o s = true := by
  rcases h with ho | hs
  · simp [refusalRequired, ho]
  · simp [refusalRequired, hs]

example : refusalRequired true false = true := by decide
example : refusalRequired false true = true := by decide
example : refusalRequired true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区防震减灾条例»
