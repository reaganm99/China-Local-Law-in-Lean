import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第十七条（节选）　禁止擅自安装、移动、拆换注册计量设施。
擅自行为禁止核对
-/
def check_e0e9044255aa_17 : Rule :=
  ⟨"禁止擅自", "", none, true, "安装、移动、拆换注册计量设施"⟩
theorem rule_e0e9044255aa_17 (e : Evidence) :
    review check_e0e9044255aa_17 e = .triggered ↔ triggered check_e0e9044255aa_17 e :=
  triggered_iff check_e0e9044255aa_17 e
example : tests check_e0e9044255aa_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第二十四条（节选）　龙门景区内实行封闭管理的区域，机动车辆不得擅自驶入；
擅自行为禁止核对
-/
def check_6b80aebe99ad_24 : Rule :=
  ⟨"龙门景区内实行封闭管理的区域，机动车辆不得擅自", "", none, true, "驶入"⟩
theorem rule_6b80aebe99ad_24 (e : Evidence) :
    review check_6b80aebe99ad_24 e = .triggered ↔ triggered check_6b80aebe99ad_24 e :=
  triggered_iff check_6b80aebe99ad_24 e
example : tests check_6b80aebe99ad_24 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
