import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第十一条（节选）　对在职业培训补贴目录范围内的参加培训人员和培训机构，以及用人单位和社会组织面向社会开放的培养培训平台，可以按照有关规定给予补贴。
可选办理依据核对
-/
def check_34d62b761880_11 : Rule :=
  ⟨"对在职业培训补贴目录范围内的参加培训人员和培训机构，以及用人单位和社会组织面向社会开放的培养培训平台，可以", true, "按照有关规定", "给予补贴", .rules, false⟩
theorem rule_34d62b761880_11 (e : Evidence) :
    review check_34d62b761880_11 e = .met ↔ observed check_34d62b761880_11 e :=
  met_iff check_34d62b761880_11 e
example : tests check_34d62b761880_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十一条（节选）　具备条件的博物馆、纪念馆、档案馆、图书馆等收藏研究单位，应当按照有关规定免费或者优惠向社会开放，
明示办理依据核对
-/
def check_910aefe264df_21 : Rule :=
  ⟨"具备条件的博物馆、纪念馆、档案馆、图书馆等收藏研究单位，应当", false, "按照有关规定", "免费或者优惠向社会开放", .rules, false⟩
theorem rule_910aefe264df_21 (e : Evidence) :
    review check_910aefe264df_21 e = .met ↔ observed check_910aefe264df_21 e :=
  met_iff check_910aefe264df_21 e
example : tests check_910aefe264df_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
