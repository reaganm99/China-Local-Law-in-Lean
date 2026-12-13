import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十三条（节选）　由常委会任命的国家机关工作人员，因法定事由需受降级或者撤职、开除处分的，原提请人应当报常委会依法予以免职或者撤职，但依法不需报请的除外；
义务事项明示除外核对
-/
def check_5b669e38535e_13 : Rule :=
  ⟨"由常委会任命的国家机关工作人员，因法定事由需受降级或者撤职、开除处分的，原提请人", .duty, "报常委会依法予以免职或者撤职", "依法不需报请的"⟩
theorem rule_5b669e38535e_13 (e : Evidence) :
    (review check_5b669e38535e_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_5b669e38535e_13.exception = .yes) ∧
    (review check_5b669e38535e_13 e = ordinary check_5b669e38535e_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_5b669e38535e_13.exception = .no ∧ e.happened check_5b669e38535e_13.action = .yes) :=
  ⟨exception_iff check_5b669e38535e_13 e, main_iff check_5b669e38535e_13 e⟩
example : tests check_5b669e38535e_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十一条（节选）　邮件外包装出现明显破损等情况的，投递员应当告知收件人或者代收人先验内件再签收；邮政企业与寄件人另有约定的除外。
义务事项明示除外核对
-/
def check_395b168e7eb3_21 : Rule :=
  ⟨"邮件外包装出现明显破损等情况的，投递员", .duty, "告知收件人或者代收人先验内件再签收", "邮政企业与寄件人另有约定的"⟩
theorem rule_395b168e7eb3_21 (e : Evidence) :
    (review check_395b168e7eb3_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_395b168e7eb3_21.exception = .yes) ∧
    (review check_395b168e7eb3_21 e = ordinary check_395b168e7eb3_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_395b168e7eb3_21.exception = .no ∧ e.happened check_395b168e7eb3_21.action = .yes) :=
  ⟨exception_iff check_395b168e7eb3_21 e, main_iff check_395b168e7eb3_21 e⟩
example : tests check_395b168e7eb3_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
