import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_8c5dca763ec2_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_8c5dca763ec2_3 (e : Evidence) :
    review check_8c5dca763ec2_3 e = .met ↔ confirmed check_8c5dca763ec2_3 e :=
  met_iff check_8c5dca763ec2_3 e
example : tests check_8c5dca763ec2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三条（节选）　全民健身事业坚持以人民健康为中心，遵循科学文明、因地制宜、融合发展、共建共享的原则，
多项原则分项复核
-/
def check_01a8c92a13f5_3 : Rule :=
  ⟨"全民健身事业坚持以人民健康为中心，", "遵循", "科学文明", "因地制宜", ["融合发展", "共建共享"]⟩
theorem rule_01a8c92a13f5_3 (e : Evidence) :
    review check_01a8c92a13f5_3 e = .met ↔ confirmed check_01a8c92a13f5_3 e :=
  met_iff check_01a8c92a13f5_3 e
example : tests check_01a8c92a13f5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第三条（节选）　大运河文化遗产保护传承利用工作坚持以社会主义核心价值观为引领，遵循保护优先、科学规划、活化传承、合理利用的原则，
多项原则分项复核
-/
def check_c277aa3a10cc_3 : Rule :=
  ⟨"大运河文化遗产保护传承利用工作坚持以社会主义核心价值观为引领，", "遵循", "保护优先", "科学规划", ["活化传承", "合理利用"]⟩
theorem rule_c277aa3a10cc_3 (e : Evidence) :
    review check_c277aa3a10cc_3 e = .met ↔ confirmed check_c277aa3a10cc_3 e :=
  met_iff check_c277aa3a10cc_3 e
example : tests check_c277aa3a10cc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第三条（节选）　引黄干渠保护工作坚持分级管理、权责统一、标本兼治、保护为主的原则。
多项原则分项复核
-/
def check_84f50167c1c4_3 : Rule :=
  ⟨"引黄干渠保护工作", "坚持", "分级管理", "权责统一", ["标本兼治", "保护为主"]⟩
theorem rule_84f50167c1c4_3 (e : Evidence) :
    review check_84f50167c1c4_3 e = .met ↔ confirmed check_84f50167c1c4_3 e :=
  met_iff check_84f50167c1c4_3 e
example : tests check_84f50167c1c4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第三条（节选）　文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循属地管理、分级负责的原则。
并列原则分项复核
-/
def check_493a620375db_3 : Rule :=
  ⟨"文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "遵循", "属地管理", "分级负责", []⟩
theorem rule_493a620375db_3 (e : Evidence) :
    review check_493a620375db_3 e = .met ↔ confirmed check_493a620375db_3 e :=
  met_iff check_493a620375db_3 e
example : tests check_493a620375db_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
