import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第六条（节选）　本市归侨在外地的配偶及未成年子女可以按照有关规定迁入本市。
可选办理依据核对
-/
def check_7d9ddf058f06_6 : Rule :=
  ⟨"本市归侨在外地的配偶及未成年子女可以", true, "按照有关规定", "迁入本市", .rules, false⟩
theorem rule_7d9ddf058f06_6 (e : Evidence) :
    review check_7d9ddf058f06_6 e = .met ↔ observed check_7d9ddf058f06_6 e :=
  met_iff check_7d9ddf058f06_6 e
example : tests check_7d9ddf058f06_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第五十条（节选）　休闲旅游船舶应当按照规定取得船舶检验机构核发的检验证书。
明示办理依据核对
-/
def check_476dde04e2fc_50 : Rule :=
  ⟨"休闲旅游船舶应当", false, "按照规定", "取得船舶检验机构核发的检验证书", .rules, false⟩
theorem rule_476dde04e2fc_50 (e : Evidence) :
    review check_476dde04e2fc_50 e = .met ↔ observed check_476dde04e2fc_50 e :=
  met_iff check_476dde04e2fc_50 e
example : tests check_476dde04e2fc_50 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第四十条（节选）　建筑外墙墙面采用涂料饰面的，应当按照规定定期刷新，
明示办理依据核对
-/
def check_19c266686d9d_40 : Rule :=
  ⟨"建筑外墙墙面采用涂料饰面的，应当", false, "按照规定", "定期刷新", .rules, false⟩
theorem rule_19c266686d9d_40 (e : Evidence) :
    review check_19c266686d9d_40 e = .met ↔ observed check_19c266686d9d_40 e :=
  met_iff check_19c266686d9d_40 e
example : tests check_19c266686d9d_40 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
