import Std

/- 《广西壮族自治区无居民海岛保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区无居民海岛保护条例»

/- 原文
第八条　自治区人民政府负责无居民海岛海岸线的保护与界定工作，对海岛海岸线进行统一管理。
对于改变原有海岛海岸线长度达到使用海岛海岸线长度30%以上或者减少沙滩面积的项目用岛，应当由自治区人民政府海洋主管部门组织进行专题论证。
-/

/- 第二款专题论证。项目改变原有海岛海岸线长度达到使用海岛海岸线长度的 30% 或者减少沙滩面积时，由自治区人民政府海洋主管部门组织专题论证。 -/
def shorelineReview (changed used : Nat) (beachReduced : Prop) : Prop :=
  0 < used ∧ (30 * used ≤ 100 * changed ∨ beachReduced)

theorem shorelineReview_iff (changed used : Nat) (beachReduced : Prop)
    (positive : 0 < used) :
    shorelineReview changed used beachReduced ↔
      30 * used ≤ 100 * changed ∨ beachReduced := by
  simp [shorelineReview, positive]

example : shorelineReview 30 100 False := by unfold shorelineReview; decide
example : shorelineReview 29 100 True := by unfold shorelineReview; decide
example : ¬ shorelineReview 29 100 False := by unfold shorelineReview; decide

/- 原文
第十四条　单位和个人使用无居民海岛的，应当依法取得无居民海岛使用权。无居民海岛使用权可以通过申请批准或者招标、拍卖、挂牌方式取得。
工业、旅游娱乐和其他经营性项目使用无居民海岛或者同一无居民海岛有两个以上相同使用类型的意向用岛单位和个人的，应当通过招标、拍卖、挂牌等方式取得。国家另有规定的，从其规定。
-/

/- 第二款竞争性方式。经营性项目用岛或同一海岛同一使用类型有至少两个意向主体时，应通过招标、拍卖、挂牌等方式取得使用权，国家另有规定时从其规定。 -/
def competitiveAcquisition (commercial : Prop) (sameTypeApplicants : Nat)
    (nationalRule : Prop) : Prop :=
  ¬ nationalRule ∧ (commercial ∨ 2 ≤ sameTypeApplicants)

theorem competitiveAcquisition_iff (commercial : Prop) (applicants : Nat)
    (nationalRule : Prop) (ordinary : ¬ nationalRule) :
    competitiveAcquisition commercial applicants nationalRule ↔
      commercial ∨ 2 ≤ applicants := by
  simp [competitiveAcquisition, ordinary]

example : competitiveAcquisition False 2 False := by unfold competitiveAcquisition; decide
example : ¬ competitiveAcquisition False 1 False := by unfold competitiveAcquisition; decide
example : ¬ competitiveAcquisition True 2 True := by unfold competitiveAcquisition; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区无居民海岛保护条例»
