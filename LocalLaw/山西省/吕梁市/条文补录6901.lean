import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第十四条（节选）　任何单位和个人不得擅自改变中小学校、幼儿园预留用地性质，
擅自行为禁止核对
-/
def check_937947e8bcaf_14 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "改变中小学校、幼儿园预留用地性质"⟩
theorem rule_937947e8bcaf_14 (e : Evidence) :
    review check_937947e8bcaf_14 e = .triggered ↔ triggered check_937947e8bcaf_14 e :=
  triggered_iff check_937947e8bcaf_14 e
example : tests check_937947e8bcaf_14 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二十八条（节选）　河道岸线不得擅自占用。
擅自行为禁止核对
-/
def check_18b4a453138b_28 : Rule :=
  ⟨"河道岸线不得擅自", "", none, true, "占用"⟩
theorem rule_18b4a453138b_28 (e : Evidence) :
    review check_18b4a453138b_28 e = .triggered ↔ triggered check_18b4a453138b_28 e :=
  triggered_iff check_18b4a453138b_28 e
example : tests check_18b4a453138b_28 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
