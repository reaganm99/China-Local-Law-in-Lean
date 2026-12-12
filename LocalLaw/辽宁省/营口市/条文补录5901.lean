import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第五条（节选）　文明行为促进工作坚持以人为本、统筹推进、奖惩并举的原则，
多项原则分项复核
-/
def check_1af973c245bb_5 : Rule :=
  ⟨"文明行为促进工作", "坚持", "以人为本", "统筹推进", ["奖惩并举"]⟩
theorem rule_1af973c245bb_5 (e : Evidence) :
    review check_1af973c245bb_5 e = .met ↔ confirmed check_1af973c245bb_5 e :=
  met_iff check_1af973c245bb_5 e
example : tests check_1af973c245bb_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第三十二条（节选）　业主和物业使用人使用物业，应当遵守法律、法规、规章以及管理规约的规定和业主大会、业主委员会的决定，在供水、排水、通风、采光、通行、维修、装饰装修、环境卫生、环境保护等方面，按照有利于物业安全使用、外观整洁以及公平合理、不损害公共利益和他人利益的原则，
多项原则分项复核
-/
def check_c3e7ee6c0924_32 : Rule :=
  ⟨"业主和物业使用人使用物业，应当遵守法律、法规、规章以及管理规约的规定和业主大会、业主委员会的决定，在供水、排水、通风、采光、通行、维修、装饰装修、环境卫生、环境保护等方面，", "按照", "有利于物业安全使用", "外观整洁以及公平合理", ["不损害公共利益和他人利益"]⟩
theorem rule_c3e7ee6c0924_32 (e : Evidence) :
    review check_c3e7ee6c0924_32 e = .met ↔ confirmed check_c3e7ee6c0924_32 e :=
  met_iff check_c3e7ee6c0924_32 e
example : tests check_c3e7ee6c0924_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
