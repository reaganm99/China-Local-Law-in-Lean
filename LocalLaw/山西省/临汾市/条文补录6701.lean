import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十二条（节选）　主席团、常务委员会或者十分之一以上的代表联名可以提出对市人民代表大会常务委员会组成人员，
同一记录可选事项核对
-/
def check_b6a7b4277352_52 : Rule :=
  ⟨"主席团、常务委员会或者十分之一以上的代表联名可以", true, .actPropose, "对市人民代表大会常务委员会组成人员"⟩
theorem rule_b6a7b4277352_52 (e : Evidence) :
    review check_b6a7b4277352_52 e = .matched ↔ backed check_b6a7b4277352_52 e :=
  matched_iff check_b6a7b4277352_52 e
example : tests check_b6a7b4277352_52 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十七条（节选）　如果提出的问题与原质询的问题无关，应当提出新的质询案。
同一记录办理事项核对
-/
def check_b6a7b4277352_57 : Rule :=
  ⟨"如果提出的问题与原质询的问题无关，应当", false, .actPropose, "新的质询案"⟩
theorem rule_b6a7b4277352_57 (e : Evidence) :
    review check_b6a7b4277352_57 e = .matched ↔ backed check_b6a7b4277352_57 e :=
  matched_iff check_b6a7b4277352_57 e
example : tests check_b6a7b4277352_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第十三条（节选）　农村环境卫生基础设施的所有权人应当建立健全管理制度，
同一记录办理事项核对
-/
def check_d2161f2e7789_13 : Rule :=
  ⟨"农村环境卫生基础设施的所有权人应当", false, .actBuildAndImprove, "管理制度"⟩
theorem rule_d2161f2e7789_13 (e : Evidence) :
    review check_d2161f2e7789_13 e = .matched ↔ backed check_d2161f2e7789_13 e :=
  matched_iff check_d2161f2e7789_13 e
example : tests check_d2161f2e7789_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十五条（节选）　煤矸石产生单位应当采取综合利用措施消纳煤矸石、消除矸石山；
同一记录办理事项核对
-/
def check_d442be7e0010_25 : Rule :=
  ⟨"煤矸石产生单位应当", false, .actTake, "综合利用措施消纳煤矸石、消除矸石山"⟩
theorem rule_d442be7e0010_25 (e : Evidence) :
    review check_d442be7e0010_25 e = .matched ↔ backed check_d442be7e0010_25 e :=
  matched_iff check_d442be7e0010_25 e
example : tests check_d442be7e0010_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十条（节选）　市、县（市、区）人民政府应当划定禁止露天烧烤食品的区域，
同一记录办理事项核对
-/
def check_d442be7e0010_50 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actDemarcate, "禁止露天烧烤食品的区域"⟩
theorem rule_d442be7e0010_50 (e : Evidence) :
    review check_d442be7e0010_50 e = .matched ↔ backed check_d442be7e0010_50 e :=
  matched_iff check_d442be7e0010_50 e
example : tests check_d442be7e0010_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第二十七条（节选）　文物建筑应当设置消防水源。
同一记录办理事项核对
-/
def check_ba257292c685_27 : Rule :=
  ⟨"文物建筑应当", false, .actSetUp, "消防水源"⟩
theorem rule_ba257292c685_27 (e : Evidence) :
    review check_ba257292c685_27 e = .matched ↔ backed check_ba257292c685_27 e :=
  matched_iff check_ba257292c685_27 e
example : tests check_ba257292c685_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第三条（节选）　晋西太德塬生态保护应当遵循重在保护、要在治理的要求，
同一记录办理事项核对
-/
def check_0653bb47e2a6_3 : Rule :=
  ⟨"晋西太德塬生态保护应当", false, .actFollow, "重在保护、要在治理的要求"⟩
theorem rule_0653bb47e2a6_3 (e : Evidence) :
    review check_0653bb47e2a6_3 e = .matched ↔ backed check_0653bb47e2a6_3 e :=
  matched_iff check_0653bb47e2a6_3 e
example : tests check_0653bb47e2a6_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第七条（节选）　广播、电视、网络、报刊等媒体应当开展对燃煤污染防治工作的公益性宣传，
同一记录办理事项核对
-/
def check_80641606b31d_7 : Rule :=
  ⟨"广播、电视、网络、报刊等媒体应当", false, .actCarryOut, "对燃煤污染防治工作的公益性宣传"⟩
theorem rule_80641606b31d_7 (e : Evidence) :
    review check_80641606b31d_7 e = .matched ↔ backed check_80641606b31d_7 e :=
  matched_iff check_80641606b31d_7 e
example : tests check_80641606b31d_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第五条（节选）　电动自行车驾驶人应当遵守道路交通安全、城市管理、消防安全等相关法律法规的规定，
同一记录办理事项核对
-/
def check_b2dfcd624314_5 : Rule :=
  ⟨"电动自行车驾驶人应当", false, .actObserve, "道路交通安全、城市管理、消防安全等相关法律法规的规定"⟩
theorem rule_b2dfcd624314_5 (e : Evidence) :
    review check_b2dfcd624314_5 e = .matched ↔ backed check_b2dfcd624314_5 e :=
  matched_iff check_b2dfcd624314_5 e
example : tests check_b2dfcd624314_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
