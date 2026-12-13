import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第八条（节选）　浮山绿线和太平山绿线不得擅自调整。
擅自行为禁止核对
-/
def check_a10912f5ae98_8 : Rule :=
  ⟨"浮山绿线和太平山绿线不得擅自", "", none, true, "调整"⟩
theorem rule_a10912f5ae98_8 (e : Evidence) :
    review check_a10912f5ae98_8 e = .triggered ↔ triggered check_a10912f5ae98_8 e :=
  triggered_iff check_a10912f5ae98_8 e
example : tests check_a10912f5ae98_8 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十四条（节选）　任何组织和个人未经授权不得使用红十字标志和名称，
明示同意或批准门槛核对
-/
def check_f178e0000861_24 : Rule :=
  ⟨"任何组织和个人未经授权不得", "", (some .authority), false, "使用红十字标志和名称"⟩
theorem rule_f178e0000861_24 (e : Evidence) :
    review check_f178e0000861_24 e = .triggered ↔ triggered check_f178e0000861_24 e :=
  triggered_iff check_f178e0000861_24 e
example : tests check_f178e0000861_24 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .notTriggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
