import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第五十九条（节选）　（二）二次供水，是指从公共供水管道或者自建设施供水管道取水储存并经加压后再经供水管道将水供给用户的供水方式。
分项释义同一对象核对
-/
def check_e6bc8387b3b0_59 : Rule :=
  ⟨"二次供水", "从公共供水管道或者自建设施供水管道取水储存并经加压后再经供水管道将水供给用户", "供水方式", none⟩
theorem rule_e6bc8387b3b0_59 (e : Evidence) :
    positive (review check_e6bc8387b3b0_59 e) ↔ confirmed check_e6bc8387b3b0_59 e :=
  positive_iff check_e6bc8387b3b0_59 e
example : tests check_e6bc8387b3b0_59 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第六十三条（节选）　（一）巡游出租汽车，是指以在道路上巡游揽客、站点候客，喷涂、安装客运出租汽车标识，以符合条件的车辆和驾驶员为乘客提供运输服务，按照乘客意愿行驶，根据行驶里程和时间计费的方式经营的客运出租汽车。
分项释义同一对象核对
-/
def check_b5f79c8eeb78_63 : Rule :=
  ⟨"巡游出租汽车", "以在道路上巡游揽客、站点候客，喷涂、安装客运出租汽车标识，以符合条件的车辆和驾驶员为乘客提供运输服务，按照乘客意愿行驶，根据行驶里程和时间计费的方式经营", "客运出租汽车", none⟩
theorem rule_b5f79c8eeb78_63 (e : Evidence) :
    positive (review check_b5f79c8eeb78_63 e) ↔ confirmed check_b5f79c8eeb78_63 e :=
  positive_iff check_b5f79c8eeb78_63 e
example : tests check_b5f79c8eeb78_63 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第四十八条（节选）　（二）管道燃气是指以管道输送方式向用户提供的燃气。
分项释义同一对象核对
-/
def check_5e104a6dae02_48 : Rule :=
  ⟨"管道燃气", "以管道输送方式向用户提供", "燃气", none⟩
theorem rule_5e104a6dae02_48 (e : Evidence) :
    positive (review check_5e104a6dae02_48 e) ↔ confirmed check_5e104a6dae02_48 e :=
  positive_iff check_5e104a6dae02_48 e
example : tests check_5e104a6dae02_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
