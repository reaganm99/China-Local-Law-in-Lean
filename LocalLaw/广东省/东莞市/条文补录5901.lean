import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第三条（节选）　城市管理综合执法应遵循合法、公正、公开的原则，
多项原则分项复核
-/
def check_ddb2befdfc25_3 : Rule :=
  ⟨"城市管理综合执法应", "遵循", "合法", "公正", ["公开"]⟩
theorem rule_ddb2befdfc25_3 (e : Evidence) :
    review check_ddb2befdfc25_3 e = .met ↔ confirmed check_ddb2befdfc25_3 e :=
  met_iff check_ddb2befdfc25_3 e
example : tests check_ddb2befdfc25_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第四条（节选）　电动自行车管理遵循保障安全、高效便民、科学引导、绿色出行的原则。
多项原则分项复核
-/
def check_005da758baf8_4 : Rule :=
  ⟨"电动自行车管理", "遵循", "保障安全", "高效便民", ["科学引导", "绿色出行"]⟩
theorem rule_005da758baf8_4 (e : Evidence) :
    review check_005da758baf8_4 e = .met ↔ confirmed check_005da758baf8_4 e :=
  met_iff check_005da758baf8_4 e
example : tests check_005da758baf8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
