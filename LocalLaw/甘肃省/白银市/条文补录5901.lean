import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第十条（节选）　管廊专项规划的编制应当纳入城市总体规划，并与各类地下管线、城市交通、文物保护、地下空间开发利用等专项规划相衔接，坚持因地制宜、远近兼顾、全面规划、分步实施的原则，
多项原则分项复核
-/
def check_f63c41f8068a_10 : Rule :=
  ⟨"管廊专项规划的编制应当纳入城市总体规划，并与各类地下管线、城市交通、文物保护、地下空间开发利用等专项规划相衔接，", "坚持", "因地制宜", "远近兼顾", ["全面规划", "分步实施"]⟩
theorem rule_f63c41f8068a_10 (e : Evidence) :
    review check_f63c41f8068a_10 e = .met ↔ confirmed check_f63c41f8068a_10 e :=
  met_iff check_f63c41f8068a_10 e
example : tests check_f63c41f8068a_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第三条（节选）　永泰城址保护贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持科学规划、原状保护、属地管理的原则。
多项原则分项复核
-/
def check_375f46d7720c_3 : Rule :=
  ⟨"永泰城址保护贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "坚持", "科学规划", "原状保护", ["属地管理"]⟩
theorem rule_375f46d7720c_3 (e : Evidence) :
    review check_375f46d7720c_3 e = .met ↔ confirmed check_375f46d7720c_3 e :=
  met_iff check_375f46d7720c_3 e
example : tests check_375f46d7720c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
