import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第三十三条（节选）　违反本条例第二十三条规定，生产和经营殡葬设备、丧葬用品未经工商登记的，或者制造、销售封建迷信丧葬用品和棺材的，由民政部门会同工商（市场监管）、住房和城乡建设等部门依据有关法律、法规予以处罚。
同版引条前件
-/
def check_2973d5493536_33 : Rule :=
  ⟨⟨"2973d5493536", 23, 0, 0⟩, "生产和经营殡葬设备、丧葬用品未经工商登记的，或者制造、销售封建迷信丧葬用品和棺材的，由民政部门会同工商（市场监管）、住房和城乡建设等部门依据有关法律、法规予以处罚"⟩
theorem rule_2973d5493536_33 (e : Evidence) :
    review check_2973d5493536_33 e = .triggerMatched ↔
      e.basis = check_2973d5493536_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2973d5493536_33.remainder = .yes :=
  trigger_iff check_2973d5493536_33 e
example : tests check_2973d5493536_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
