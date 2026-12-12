import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第四十九条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，提案人可以按照规定程序就同一事项重新提出议案，
可选办理依据核对
-/
def check_e85621a53e60_49 : Rule :=
  ⟨"交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，提案人可以", true, "按照规定程序", "就同一事项重新提出议案", .process, false⟩
theorem rule_e85621a53e60_49 (e : Evidence) :
    review check_e85621a53e60_49 e = .met ↔ observed check_e85621a53e60_49 e :=
  met_iff check_e85621a53e60_49 e
example : tests check_e85621a53e60_49 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第二十一条（节选）　一般控制区可以按照规定划定适当区域，
可选办理依据核对
-/
def check_3641c42cccde_21 : Rule :=
  ⟨"一般控制区可以", true, "按照规定", "划定适当区域", .rules, false⟩
theorem rule_3641c42cccde_21 (e : Evidence) :
    review check_3641c42cccde_21 e = .met ↔ observed check_3641c42cccde_21 e :=
  met_iff check_3641c42cccde_21 e
example : tests check_3641c42cccde_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第二十九条（节选）　联席会议单位应当按照各自职责，在建设项目生态环境影响评价、施工许可等监督管理环节，
明示办理依据核对
-/
def check_9ac9a2dbc9d8_29 : Rule :=
  ⟨"联席会议单位应当", false, "按照各自职责", "在建设项目生态环境影响评价、施工许可等监督管理环节", .division, false⟩
theorem rule_9ac9a2dbc9d8_29 (e : Evidence) :
    review check_9ac9a2dbc9d8_29 e = .met ↔ observed check_9ac9a2dbc9d8_29 e :=
  met_iff check_9ac9a2dbc9d8_29 e
example : tests check_9ac9a2dbc9d8_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
