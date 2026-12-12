import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处负责对辖区农贸市场开展日常巡查，督促市场开办者和场内经营者落实相关责任，发现违法行为应当及时制止，
履行时间限定核对
-/
def check_7783ed141a44_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处负责对辖区农贸市场开展日常巡查，督促市场开办者和场内经营者落实相关责任，发现违法行为应当", "制止", .timely, none⟩
theorem rule_7783ed141a44_7 (e : Evidence) :
    review check_7783ed141a44_7 e = .met ↔ fulfilled check_7783ed141a44_7 e :=
  met_iff check_7783ed141a44_7 e
example : tests check_7783ed141a44_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
