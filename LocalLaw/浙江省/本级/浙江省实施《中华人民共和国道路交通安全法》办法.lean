import Std

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国道路交通安全法》办法»

/- 原文
第十七条　机动车号牌号码实行随机选号的方式。
小型客车号牌号码可以采用公开竞价的方式实行有偿使用，公开竞价的号牌号码不得超过小型客车号牌号码总数的百分之二十。公开竞价的号牌号码应当公示，公开竞价所得价款全部用于建立道路交通事故社会救助基金。
-/

/- 小型客车号牌公开竞价。公开竞价数量以总数的百分之二十为上限，并须公示竞价号牌和将全部价款用于建立道路交通事故社会救助基金。 -/
def auctionCompliant (auctioned total : Nat) (published allProceedsToFund : Prop) : Prop :=
  5 * auctioned ≤ total ∧ published ∧ allProceedsToFund

theorem auctionInvalidAboveCap {auctioned total : Nat} {published allProceedsToFund : Prop}
    (over : total < 5 * auctioned) :
    ¬ auctionCompliant auctioned total published allProceedsToFund :=
  fun compliant => Nat.not_le_of_gt over compliant.1

example : auctionCompliant 2 10 True True := by
  unfold auctionCompliant
  decide

example : ¬ auctionCompliant 3 10 True True := by
  unfold auctionCompliant
  decide

/- 原文
第二十八条　持本省机动车驾驶证的驾驶人在道路交通安全违法行为或者交通事故处理完毕后，一个记分周期内累积记分未达满分的，可以申请参加驾驶证核发地公安机关交通管理部门组织的为期一日的道路交通安全法律、法规和相关知识教育。公安机关交通管理部门每次可以减少其累积记分二分，但一个记分周期内的安全教育减分不得超过四分。
-/

/- 一个记分周期内安全教育减分。对持本省驾驶证、违法或事故已处理完毕且未达满分的驾驶人，按每次减二分、同一周期累计最多减四分建模。 -/
def educationDeductionAllowed (localLicense processingComplete belowFullScore : Prop)
    (alreadyDeducted nextDeduction : Nat) : Prop :=
  localLicense ∧ processingComplete ∧ belowFullScore ∧
    nextDeduction = 2 ∧ alreadyDeducted + nextDeduction ≤ 4

theorem noFurtherEducationDeductionAtCap {localLicense processingComplete belowFullScore : Prop}
    (nextDeduction : Nat) :
    ¬ educationDeductionAllowed localLicense processingComplete belowFullScore 4 nextDeduction := by
  intro allowed
  have amount := allowed.2.2.2.1
  have cap := allowed.2.2.2.2
  omega

example : educationDeductionAllowed True True True 2 2 := by
  unfold educationDeductionAllowed
  decide

example : ¬ educationDeductionAllowed True True False 2 2 := by
  unfold educationDeductionAllowed
  decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国道路交通安全法》办法»
