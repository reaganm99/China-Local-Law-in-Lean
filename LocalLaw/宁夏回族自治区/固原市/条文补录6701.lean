import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第十条（节选）　固原古城遗址保护范围内应当设立保护标志、界碑及其他保护设施，
同一记录办理事项核对
-/
def check_0f3af937d1a9_10 : Rule :=
  ⟨"固原古城遗址保护范围内应当", false, .actCreate, "保护标志、界碑及其他保护设施"⟩
theorem rule_0f3af937d1a9_10 (e : Evidence) :
    review check_0f3af937d1a9_10 e = .matched ↔ backed check_0f3af937d1a9_10 e :=
  matched_iff check_0f3af937d1a9_10 e
example : tests check_0f3af937d1a9_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十条（节选）　固原北朝隋唐墓地保护范围和建设控制地带应当设立保护标志和界碑及其他保护设施，
同一记录办理事项核对
-/
def check_0562b9d3673a_10 : Rule :=
  ⟨"固原北朝隋唐墓地保护范围和建设控制地带应当", false, .actCreate, "保护标志和界碑及其他保护设施"⟩
theorem rule_0562b9d3673a_10 (e : Evidence) :
    review check_0562b9d3673a_10 e = .matched ↔ backed check_0562b9d3673a_10 e :=
  matched_iff check_0562b9d3673a_10 e
example : tests check_0562b9d3673a_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第十五条（节选）　对已经列入保护名录的红色文化遗址，市、县（区）人民政府应当划定保护范围，
同一记录办理事项核对
-/
def check_131dc940e8c6_15 : Rule :=
  ⟨"对已经列入保护名录的红色文化遗址，市、县（区）人民政府应当", false, .actDemarcate, "保护范围"⟩
theorem rule_131dc940e8c6_15 (e : Evidence) :
    review check_131dc940e8c6_15 e = .matched ↔ backed check_131dc940e8c6_15 e :=
  matched_iff check_131dc940e8c6_15 e
example : tests check_131dc940e8c6_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第十六条（节选）　红色文化遗址保护范围应当设立保护标志。
同一记录办理事项核对
-/
def check_131dc940e8c6_16 : Rule :=
  ⟨"红色文化遗址保护范围应当", false, .actCreate, "保护标志"⟩
theorem rule_131dc940e8c6_16 (e : Evidence) :
    review check_131dc940e8c6_16 e = .matched ↔ backed check_131dc940e8c6_16 e :=
  matched_iff check_131dc940e8c6_16 e
example : tests check_131dc940e8c6_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第二十三条（节选）　列入保护名录的红色文化遗址应当实施原址保护。
同一记录办理事项核对
-/
def check_131dc940e8c6_23 : Rule :=
  ⟨"列入保护名录的红色文化遗址应当", false, .actApply, "原址保护"⟩
theorem rule_131dc940e8c6_23 (e : Evidence) :
    review check_131dc940e8c6_23 e = .matched ↔ backed check_131dc940e8c6_23 e :=
  matched_iff check_131dc940e8c6_23 e
example : tests check_131dc940e8c6_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第二十四条（节选）　因特殊情况需要在原址重建的，应当履行报批手续。
同一记录办理事项核对
-/
def check_131dc940e8c6_24 : Rule :=
  ⟨"因特殊情况需要在原址重建的，应当", false, .actFulfill, "报批手续"⟩
theorem rule_131dc940e8c6_24 (e : Evidence) :
    review check_131dc940e8c6_24 e = .matched ↔ backed check_131dc940e8c6_24 e :=
  matched_iff check_131dc940e8c6_24 e
example : tests check_131dc940e8c6_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第八条（节选）　保护范围和建设控制地带应当设置保护标志和界碑及其他保护设施，
同一记录办理事项核对
-/
def check_03a2da79ab3e_8 : Rule :=
  ⟨"保护范围和建设控制地带应当", false, .actSetUp, "保护标志和界碑及其他保护设施"⟩
theorem rule_03a2da79ab3e_8 (e : Evidence) :
    review check_03a2da79ab3e_8 e = .matched ↔ backed check_03a2da79ab3e_8 e :=
  matched_iff check_03a2da79ab3e_8 e
example : tests check_03a2da79ab3e_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
