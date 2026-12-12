import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第二十一条（节选）　职业技能等级认定结果可以按规定作为照护服务人员岗位（职务）、工资（薪酬）调整的依据。
可选办理依据核对
-/
def check_ce119d5a9910_21 : Rule :=
  ⟨"职业技能等级认定结果可以", true, "按规定", "作为照护服务人员岗位（职务）、工资（薪酬）调整的依据", .rules, false⟩
theorem rule_ce119d5a9910_21 (e : Evidence) :
    review check_ce119d5a9910_21 e = .met ↔ observed check_ce119d5a9910_21 e :=
  met_iff check_ce119d5a9910_21 e
example : tests check_ce119d5a9910_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第九条（节选）　尚未登记的载客汽车，需要临时上道路行驶的，应当按照规定同时粘贴两张临时行驶车号牌，
明示办理依据核对
-/
def check_c558358b5288_9 : Rule :=
  ⟨"尚未登记的载客汽车，需要临时上道路行驶的，应当", false, "按照规定", "同时粘贴两张临时行驶车号牌", .rules, false⟩
theorem rule_c558358b5288_9 (e : Evidence) :
    review check_c558358b5288_9 e = .met ↔ observed check_c558358b5288_9 e :=
  met_iff check_c558358b5288_9 e
example : tests check_c558358b5288_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
