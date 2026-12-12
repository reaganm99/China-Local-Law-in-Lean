import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十九条（节选）　有权提出地方性法规案的机关或者人员可以组织起草地方性法规建议稿。
同一记录可选事项核对
-/
def check_91a94061c1d1_19 : Rule :=
  ⟨"有权提出地方性法规案的机关或者人员可以", true, .actOrganize, "起草地方性法规建议稿"⟩
theorem rule_91a94061c1d1_19 (e : Evidence) :
    review check_91a94061c1d1_19 e = .matched ↔ backed check_91a94061c1d1_19 e :=
  matched_iff check_91a94061c1d1_19 e
example : tests check_91a94061c1d1_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第五十条（节选）　专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_91a94061c1d1_50 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_91a94061c1d1_50 (e : Evidence) :
    review check_91a94061c1d1_50 e = .matched ↔ backed check_91a94061c1d1_50 e :=
  matched_iff check_91a94061c1d1_50 e
example : tests check_91a94061c1d1_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五十二条（节选）　从事环境卫生作业服务的企业，应当遵循环境卫生作业规范，
同一记录办理事项核对
-/
def check_e4f9fb83b21e_52 : Rule :=
  ⟨"从事环境卫生作业服务的企业，应当", false, .actFollow, "环境卫生作业规范"⟩
theorem rule_e4f9fb83b21e_52 (e : Evidence) :
    review check_e4f9fb83b21e_52 e = .matched ↔ backed check_e4f9fb83b21e_52 e :=
  matched_iff check_e4f9fb83b21e_52 e
example : tests check_e4f9fb83b21e_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十二条（节选）　列入保护名录的客家围龙屋应当实施原址保护，
同一记录办理事项核对
-/
def check_45641bf89798_22 : Rule :=
  ⟨"列入保护名录的客家围龙屋应当", false, .actApply, "原址保护"⟩
theorem rule_45641bf89798_22 (e : Evidence) :
    review check_45641bf89798_22 e = .matched ↔ backed check_45641bf89798_22 e :=
  matched_iff check_45641bf89798_22 e
example : tests check_45641bf89798_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第十六条（节选）　建设项目的建设、勘察、设计、施工、监理单位应当执行海绵城市建设要求，
同一记录办理事项核对
-/
def check_28e0f18d3994_16 : Rule :=
  ⟨"建设项目的建设、勘察、设计、施工、监理单位应当", false, .actExecute, "海绵城市建设要求"⟩
theorem rule_28e0f18d3994_16 (e : Evidence) :
    review check_28e0f18d3994_16 e = .matched ↔ backed check_28e0f18d3994_16 e :=
  matched_iff check_28e0f18d3994_16 e
example : tests check_28e0f18d3994_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十七条（节选）　市、县级人民政府及其体育行政部门应当完善青少年足球训练中心的训练场地和配套设施建设。
同一记录办理事项核对
-/
def check_3a98f472df22_17 : Rule :=
  ⟨"市、县级人民政府及其体育行政部门应当", false, .actImprove, "青少年足球训练中心的训练场地和配套设施建设"⟩
theorem rule_3a98f472df22_17 (e : Evidence) :
    review check_3a98f472df22_17 e = .matched ↔ backed check_3a98f472df22_17 e :=
  matched_iff check_3a98f472df22_17 e
example : tests check_3a98f472df22_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第二十九条（节选）　校园足球赛事、青少年足球赛事以及社会足球赛事可以采取主客场制、赛会制等形式进行，
同一记录可选事项核对
-/
def check_3a98f472df22_29 : Rule :=
  ⟨"校园足球赛事、青少年足球赛事以及社会足球赛事可以", true, .actTake, "主客场制、赛会制等形式进行"⟩
theorem rule_3a98f472df22_29 (e : Evidence) :
    review check_3a98f472df22_29 e = .matched ↔ backed check_3a98f472df22_29 e :=
  matched_iff check_3a98f472df22_29 e
example : tests check_3a98f472df22_29 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
