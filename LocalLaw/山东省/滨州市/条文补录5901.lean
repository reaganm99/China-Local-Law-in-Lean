import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_fa8180bf238a_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_fa8180bf238a_3 (e : Evidence) :
    review check_fa8180bf238a_3 e = .met ↔ confirmed check_fa8180bf238a_3 e :=
  met_iff check_fa8180bf238a_3 e
example : tests check_fa8180bf238a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第五条（节选）　城区道路坚持统一规划、配套建设、协调发展和综合管理的原则。
多项原则分项复核
-/
def check_ab4a4b09ee0a_5 : Rule :=
  ⟨"城区道路", "坚持", "统一规划", "配套建设", ["协调发展和综合管理"]⟩
theorem rule_ab4a4b09ee0a_5 (e : Evidence) :
    review check_ab4a4b09ee0a_5 e = .met ↔ confirmed check_ab4a4b09ee0a_5 e :=
  met_iff check_ab4a4b09ee0a_5 e
example : tests check_ab4a4b09ee0a_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第三条（节选）　扬尘污染防治遵循政府主导、部门监管、主体自律、公众监督、污染追责的原则。
多项原则分项复核
-/
def check_1135f33da792_3 : Rule :=
  ⟨"扬尘污染防治", "遵循", "政府主导", "部门监管", ["主体自律", "公众监督", "污染追责"]⟩
theorem rule_1135f33da792_3 (e : Evidence) :
    review check_1135f33da792_3 e = .met ↔ confirmed check_1135f33da792_3 e :=
  met_iff check_1135f33da792_3 e
example : tests check_1135f33da792_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
