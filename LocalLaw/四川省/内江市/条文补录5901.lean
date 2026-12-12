import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_8dd29563165c_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_8dd29563165c_3 (e : Evidence) :
    review check_8dd29563165c_3 e = .met ↔ confirmed check_8dd29563165c_3 e :=
  met_iff check_8dd29563165c_3 e
example : tests check_8dd29563165c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第四条（节选）　甜城湖保护坚持科学规划、综合治理、严格保护、持续利用的原则。
多项原则分项复核
-/
def check_5df02355e17d_4 : Rule :=
  ⟨"甜城湖保护", "坚持", "科学规划", "综合治理", ["严格保护", "持续利用"]⟩
theorem rule_5df02355e17d_4 (e : Evidence) :
    review check_5df02355e17d_4 e = .met ↔ confirmed check_5df02355e17d_4 e :=
  met_iff check_5df02355e17d_4 e
example : tests check_5df02355e17d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第四条（节选）　违法建设治理遵循属地管理、源头防控、分类处置、综合治理的原则。
多项原则分项复核
-/
def check_ba3efecb2ba9_4 : Rule :=
  ⟨"违法建设治理", "遵循", "属地管理", "源头防控", ["分类处置", "综合治理"]⟩
theorem rule_ba3efecb2ba9_4 (e : Evidence) :
    review check_ba3efecb2ba9_4 e = .met ↔ confirmed check_ba3efecb2ba9_4 e :=
  met_iff check_ba3efecb2ba9_4 e
example : tests check_ba3efecb2ba9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
