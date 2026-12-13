import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第十四条（节选）　农村村民申请建房，应当符合下列条件之一：（一）无自有住房的；（二）已经分户或者具备分户条件需另立户新建住房的；（三）现有住房属于危旧房或者因自然灾害毁损，需拆除重建或者异地新建的；（四）因国家、集体建设需要迁建或者按政策实行移民搬迁的；（五）法律、法规、规章规定的其他情形。
择一事由和适用性核对
-/
def check_200235256754_14 : Rule :=
  ⟨"农村村民申请建房，应当符合下列条件之一：", .trigger, "无自有住房的", "已经分户或者具备分户条件需另立户新建住房的", ["现有住房属于危旧房或者因自然灾害毁损，需拆除重建或者异地新建的",
   "因国家、集体建设需要迁建或者按政策实行移民搬迁的",
   "法律、法规、规章规定的其他情形"]⟩
theorem rule_200235256754_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_200235256754_14 s xs = hit check_200235256754_14.mode ↔
      s = .yes ∧ xs.length = count check_200235256754_14 ∧ witness check_200235256754_14.mode ∈ xs :=
  hit_iff check_200235256754_14 s xs
example : tests check_200235256754_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
