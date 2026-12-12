import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第十八条（节选）　新建、改建、扩建市政基础设施工程，应当按照规定配套建设污水管网、再生水利用或者雨水收集利用设施。
明示办理依据核对
-/
def check_66e083786c55_18 : Rule :=
  ⟨"新建、改建、扩建市政基础设施工程，应当", false, "按照规定", "配套建设污水管网、再生水利用或者雨水收集利用设施", .rules, false⟩
theorem rule_66e083786c55_18 (e : Evidence) :
    review check_66e083786c55_18 e = .met ↔ observed check_66e083786c55_18 e :=
  met_iff check_66e083786c55_18 e
example : tests check_66e083786c55_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第二十三条（节选）　从事车辆清洗、修理等经营活动的单位和个人，应当按照规定配备污水、污泥处理设施以及垃圾收集容器，
明示办理依据核对
-/
def check_66e083786c55_23 : Rule :=
  ⟨"从事车辆清洗、修理等经营活动的单位和个人，应当", false, "按照规定", "配备污水、污泥处理设施以及垃圾收集容器", .rules, false⟩
theorem rule_66e083786c55_23 (e : Evidence) :
    review check_66e083786c55_23 e = .met ↔ observed check_66e083786c55_23 e :=
  met_iff check_66e083786c55_23 e
example : tests check_66e083786c55_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
