import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十条（节选）　对规划或者建设项目进行水资源论证时，高耗水行业应当优先配置再生水。
履行方式限定核对
-/
def check_fb37517ae2c8_20 : Rule :=
  ⟨"对规划或者建设项目进行水资源论证时，高耗水行业应当", "配置再生水", .priority, none⟩
theorem rule_fb37517ae2c8_20 (e : Evidence) :
    review check_fb37517ae2c8_20 e = .met ↔ fulfilled check_fb37517ae2c8_20 e :=
  met_iff check_fb37517ae2c8_20 e
example : tests check_fb37517ae2c8_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
