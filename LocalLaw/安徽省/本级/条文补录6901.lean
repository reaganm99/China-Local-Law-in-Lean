import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十四条（节选）　禁止擅自进入未开发区域进行游览活动，
擅自行为禁止核对
-/
def check_e398a73395eb_24 : Rule :=
  ⟨"禁止擅自", "", none, true, "进入未开发区域进行游览活动"⟩
theorem rule_e398a73395eb_24 (e : Evidence) :
    review check_e398a73395eb_24 e = .triggered ↔ triggered check_e398a73395eb_24 e :=
  triggered_iff check_e398a73395eb_24 e
example : tests check_e398a73395eb_24 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十七条（节选）　农业行政主管部门不得擅自公开和泄漏被检查者的商业秘密。
擅自行为禁止核对
-/
def check_13d312b14424_27 : Rule :=
  ⟨"农业行政主管部门不得擅自", "", none, true, "公开和泄漏被检查者的商业秘密"⟩
theorem rule_13d312b14424_27 (e : Evidence) :
    review check_13d312b14424_27 e = .triggered ↔ triggered check_13d312b14424_27 e :=
  triggered_iff check_13d312b14424_27 e
example : tests check_13d312b14424_27 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第三十五条（节选）　进入景区的旅游者不得擅自进入未开发开放区域进行游览活动，
擅自行为禁止核对
-/
def check_950f5ebbbdd9_35 : Rule :=
  ⟨"进入景区的旅游者不得擅自", "", none, true, "进入未开发开放区域进行游览活动"⟩
theorem rule_950f5ebbbdd9_35 (e : Evidence) :
    review check_950f5ebbbdd9_35 e = .triggered ↔ triggered check_950f5ebbbdd9_35 e :=
  triggered_iff check_950f5ebbbdd9_35 e
example : tests check_950f5ebbbdd9_35 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第二十五条（节选）　禁止擅自进入未开发开放区域进行游览活动，
擅自行为禁止核对
-/
def check_f60178427837_25 : Rule :=
  ⟨"禁止擅自", "", none, true, "进入未开发开放区域进行游览活动"⟩
theorem rule_f60178427837_25 (e : Evidence) :
    review check_f60178427837_25 e = .triggered ↔ triggered check_f60178427837_25 e :=
  triggered_iff check_f60178427837_25 e
example : tests check_f60178427837_25 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
