import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第四十二条（节选）　禁止擅自改变非机动车停车场地使用性质，
擅自行为禁止核对
-/
def check_ed070bb04c60_42 : Rule :=
  ⟨"禁止擅自", "", none, true, "改变非机动车停车场地使用性质"⟩
theorem rule_ed070bb04c60_42 (e : Evidence) :
    review check_ed070bb04c60_42 e = .triggered ↔ triggered check_ed070bb04c60_42 e :=
  triggered_iff check_ed070bb04c60_42 e
example : tests check_ed070bb04c60_42 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第十六条（节选）　经批准的历史文化名城保护规划、历史文化街区保护规划、历史建筑保护和利用规划不得擅自修改；
擅自行为禁止核对
-/
def check_c0619fd4103b_16 : Rule :=
  ⟨"经批准的历史文化名城保护规划、历史文化街区保护规划、历史建筑保护和利用规划不得擅自", "", none, true, "修改"⟩
theorem rule_c0619fd4103b_16 (e : Evidence) :
    review check_c0619fd4103b_16 e = .triggered ↔ triggered check_c0619fd4103b_16 e :=
  triggered_iff check_c0619fd4103b_16 e
example : tests check_c0619fd4103b_16 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第十九条（节选）　在采暖期内供热单位不得擅自停止供热，
擅自行为禁止核对
-/
def check_7643bc850a98_19 : Rule :=
  ⟨"在采暖期内供热单位不得擅自", "", none, true, "停止供热"⟩
theorem rule_7643bc850a98_19 (e : Evidence) :
    review check_7643bc850a98_19 e = .triggered ↔ triggered check_7643bc850a98_19 e :=
  triggered_iff check_7643bc850a98_19 e
example : tests check_7643bc850a98_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第十条（节选）　牌匾标识的设置单位应按批准的位置、朝向、形式、规格、材质、内容进行设置，不得擅自变更。
擅自行为禁止核对
-/
def check_246ce45bf2fa_10 : Rule :=
  ⟨"牌匾标识的设置单位应按批准的位置、朝向、形式、规格、材质、内容进行设置，不得擅自", "", none, true, "变更"⟩
theorem rule_246ce45bf2fa_10 (e : Evidence) :
    review check_246ce45bf2fa_10 e = .triggered ↔ triggered check_246ce45bf2fa_10 e :=
  triggered_iff check_246ce45bf2fa_10 e
example : tests check_246ce45bf2fa_10 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
