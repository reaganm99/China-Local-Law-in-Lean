import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第四条（节选）　万寿岩遗址保护应当坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_c289e5bf08d1_4 : Rule :=
  ⟨"万寿岩遗址保护应当", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_c289e5bf08d1_4 (e : Evidence) :
    review check_c289e5bf08d1_4 e = .met ↔ confirmed check_c289e5bf08d1_4 e :=
  met_iff check_c289e5bf08d1_4 e
example : tests check_c289e5bf08d1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第三条（节选）　农村消防工作实行消防安全责任制，坚持统筹规划、因地制宜、综合治理、群防群治的原则，
多项原则分项复核
-/
def check_5ce5789478fa_3 : Rule :=
  ⟨"农村消防工作实行消防安全责任制，", "坚持", "统筹规划", "因地制宜", ["综合治理", "群防群治"]⟩
theorem rule_5ce5789478fa_3 (e : Evidence) :
    review check_5ce5789478fa_3 e = .met ↔ confirmed check_5ce5789478fa_3 e :=
  met_iff check_5ce5789478fa_3 e
example : tests check_5ce5789478fa_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
