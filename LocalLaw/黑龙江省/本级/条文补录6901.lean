import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第三十条（节选）　在公路和专用公路上不得擅自增设或改造平面交叉道口，
擅自行为禁止核对
-/
def check_847340ced319_30 : Rule :=
  ⟨"在公路和专用公路上不得擅自", "", none, true, "增设或改造平面交叉道口"⟩
theorem rule_847340ced319_30 (e : Evidence) :
    review check_847340ced319_30 e = .triggered ↔ triggered check_847340ced319_30 e :=
  triggered_iff check_847340ced319_30 e
example : tests check_847340ced319_30 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第八条（节选）　经营者不得擅自使用他人知名商品特有的商品名称、包装、装潢，
擅自行为禁止核对
-/
def check_edfff2d48ad5_8 : Rule :=
  ⟨"经营者不得擅自", "", none, true, "使用他人知名商品特有的商品名称、包装、装潢"⟩
theorem rule_edfff2d48ad5_8 (e : Evidence) :
    review check_edfff2d48ad5_8 e = .triggered ↔ triggered check_edfff2d48ad5_8 e :=
  triggered_iff check_edfff2d48ad5_8 e
example : tests check_edfff2d48ad5_8 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
