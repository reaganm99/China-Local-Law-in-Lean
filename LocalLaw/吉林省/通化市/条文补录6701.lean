import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十九条（节选）　列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关办事机构、工作机构，应当提供有关资料。
同一记录办理事项核对
-/
def check_f389d2a4726d_19 : Rule :=
  ⟨"列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关办事机构、工作机构，应当", false, .actSupply, "有关资料"⟩
theorem rule_f389d2a4726d_19 (e : Evidence) :
    review check_f389d2a4726d_19 e = .matched ↔ backed check_f389d2a4726d_19 e :=
  matched_iff check_f389d2a4726d_19 e
example : tests check_f389d2a4726d_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第十四条（节选）　列入常务委员会年度立法计划的项目应当明确提案人、提请时限；
同一记录办理事项核对
-/
def check_1eeca84e8c15_14 : Rule :=
  ⟨"列入常务委员会年度立法计划的项目应当", false, .actSpecify, "提案人、提请时限"⟩
theorem rule_1eeca84e8c15_14 (e : Evidence) :
    review check_1eeca84e8c15_14 e = .matched ↔ backed check_1eeca84e8c15_14 e :=
  matched_iff check_1eeca84e8c15_14 e
example : tests check_1eeca84e8c15_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十八条（节选）　按照国家规定需要有关部门批准、核准，以划拨方式提供国有土地使用权的建设项目，项目单位应当编制选址论证报告书，
同一记录办理事项核对
-/
def check_b6e1b55a61ba_18 : Rule :=
  ⟨"按照国家规定需要有关部门批准、核准，以划拨方式提供国有土地使用权的建设项目，项目单位应当", false, .actPrepare, "选址论证报告书"⟩
theorem rule_b6e1b55a61ba_18 (e : Evidence) :
    review check_b6e1b55a61ba_18 e = .matched ↔ backed check_b6e1b55a61ba_18 e :=
  matched_iff check_b6e1b55a61ba_18 e
example : tests check_b6e1b55a61ba_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三十七条（节选）　(六)依法应当监督检查的其他事项。
同一记录办理事项核对
-/
def check_b6e1b55a61ba_37 : Rule :=
  ⟨"(六)依法应当", false, .actOversee, "检查的其他事项"⟩
theorem rule_b6e1b55a61ba_37 (e : Evidence) :
    review check_b6e1b55a61ba_37 e = .matched ↔ backed check_b6e1b55a61ba_37 e :=
  matched_iff check_b6e1b55a61ba_37 e
example : tests check_b6e1b55a61ba_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三十九条（节选）　乡、镇人民政府和街道办事处可以建立巡查制度，
同一记录可选事项核对
-/
def check_b6e1b55a61ba_39 : Rule :=
  ⟨"乡、镇人民政府和街道办事处可以", true, .actBuild, "巡查制度"⟩
theorem rule_b6e1b55a61ba_39 (e : Evidence) :
    review check_b6e1b55a61ba_39 e = .matched ↔ backed check_b6e1b55a61ba_39 e :=
  matched_iff check_b6e1b55a61ba_39 e
example : tests check_b6e1b55a61ba_39 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十八条（节选）　建设地下工程设施或者进行地下勘察、采矿等活动，应当采取防护性措施，
同一记录办理事项核对
-/
def check_8f5c0d76b74b_28 : Rule :=
  ⟨"建设地下工程设施或者进行地下勘察、采矿等活动，应当", false, .actTake, "防护性措施"⟩
theorem rule_8f5c0d76b74b_28 (e : Evidence) :
    review check_8f5c0d76b74b_28 e = .matched ↔ backed check_8f5c0d76b74b_28 e :=
  matched_iff check_8f5c0d76b74b_28 e
example : tests check_8f5c0d76b74b_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十二条（节选）　网络信息内容服务平台应当履行信息内容管理主体责任，
同一记录办理事项核对
-/
def check_c0d975ff62b2_12 : Rule :=
  ⟨"网络信息内容服务平台应当", false, .actFulfill, "信息内容管理主体责任"⟩
theorem rule_c0d975ff62b2_12 (e : Evidence) :
    review check_c0d975ff62b2_12 e = .matched ↔ backed check_c0d975ff62b2_12 e :=
  matched_iff check_c0d975ff62b2_12 e
example : tests check_c0d975ff62b2_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十四条（节选）　网络信息内容服务平台采用个性化算法推荐技术等推送信息，应当设置符合法律法规和国家有关规定鼓励传播、禁止传播、防范和抵制传播等要求的推荐模型，
同一记录办理事项核对
-/
def check_c0d975ff62b2_14 : Rule :=
  ⟨"网络信息内容服务平台采用个性化算法推荐技术等推送信息，应当", false, .actSetUp, "符合法律法规和国家有关规定鼓励传播、禁止传播、防范和抵制传播等要求的推荐模型"⟩
theorem rule_c0d975ff62b2_14 (e : Evidence) :
    review check_c0d975ff62b2_14 e = .matched ↔ backed check_c0d975ff62b2_14 e :=
  matched_iff check_c0d975ff62b2_14 e
example : tests check_c0d975ff62b2_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
