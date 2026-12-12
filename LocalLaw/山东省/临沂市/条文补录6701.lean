import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第十五条（节选）　市热线工作机构应当建立健全派单工作机制，
同一记录办理事项核对
-/
def check_40881c0ebe39_15 : Rule :=
  ⟨"市热线工作机构应当", false, .actBuildAndImprove, "派单工作机制"⟩
theorem rule_40881c0ebe39_15 (e : Evidence) :
    review check_40881c0ebe39_15 e = .matched ↔ backed check_40881c0ebe39_15 e :=
  matched_iff check_40881c0ebe39_15 e
example : tests check_40881c0ebe39_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第三十二条（节选）　经媒体监督后仍未有效解决的或者承办单位承诺办理但未办理的诉求，市、县（区）热线工作机构可以提交政府督查机构进行政务督查。
同一记录可选事项核对
-/
def check_40881c0ebe39_32 : Rule :=
  ⟨"经媒体监督后仍未有效解决的或者承办单位承诺办理但未办理的诉求，市、县（区）热线工作机构可以", true, .actSubmit, "政府督查机构进行政务督查"⟩
theorem rule_40881c0ebe39_32 (e : Evidence) :
    review check_40881c0ebe39_32 e = .matched ↔ backed check_40881c0ebe39_32 e :=
  matched_iff check_40881c0ebe39_32 e
example : tests check_40881c0ebe39_32 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .matched, .unused, .unused, .unused] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第三条（节选）　制定地方性法规应当遵循宪法和立法法规定的基本原则，
同一记录办理事项核对
-/
def check_a839ff582847_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "宪法和立法法规定的基本原则"⟩
theorem rule_a839ff582847_3 (e : Evidence) :
    review check_a839ff582847_3 e = .matched ↔ backed check_a839ff582847_3 e :=
  matched_iff check_a839ff582847_3 e
example : tests check_a839ff582847_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第二十九条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_a839ff582847_29 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_a839ff582847_29 (e : Evidence) :
    review check_a839ff582847_29 e = .matched ↔ backed check_a839ff582847_29 e :=
  matched_iff check_a839ff582847_29 e
example : tests check_a839ff582847_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五十五条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_a839ff582847_55 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_a839ff582847_55 (e : Evidence) :
    review check_a839ff582847_55 e = .matched ↔ backed check_a839ff582847_55 e :=
  matched_iff check_a839ff582847_55 e
example : tests check_a839ff582847_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第三条（节选）　城镇容貌和环境卫生工作应当遵循以人为本、服务优先、统一领导、分级管理、公众参与、社会监督的原则。
同一记录办理事项核对
-/
def check_0321c164980a_3 : Rule :=
  ⟨"城镇容貌和环境卫生工作应当", false, .actFollow, "以人为本、服务优先、统一领导、分级管理、公众参与、社会监督的原则"⟩
theorem rule_0321c164980a_3 (e : Evidence) :
    review check_0321c164980a_3 e = .matched ↔ backed check_0321c164980a_3 e :=
  matched_iff check_0321c164980a_3 e
example : tests check_0321c164980a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当开展大气污染防治法律、法规和大气环境保护科学知识的宣传，
同一记录办理事项核对
-/
def check_e9af02c37e22_8 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "大气污染防治法律、法规和大气环境保护科学知识的宣传"⟩
theorem rule_e9af02c37e22_8 (e : Evidence) :
    review check_e9af02c37e22_8 e = .matched ↔ backed check_e9af02c37e22_8 e :=
  matched_iff check_e9af02c37e22_8 e
example : tests check_e9af02c37e22_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三十三条（节选）　施工单位应当建立扬尘污染防治责任制，
同一记录办理事项核对
-/
def check_e9af02c37e22_33 : Rule :=
  ⟨"施工单位应当", false, .actBuild, "扬尘污染防治责任制"⟩
theorem rule_e9af02c37e22_33 (e : Evidence) :
    review check_e9af02c37e22_33 e = .matched ↔ backed check_e9af02c37e22_33 e :=
  matched_iff check_e9af02c37e22_33 e
example : tests check_e9af02c37e22_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三十七条（节选）　市人民代表大会常务委员会、市人民政府应当设立基层立法联系点，
同一记录办理事项核对
-/
def check_a625f311ba97_37 : Rule :=
  ⟨"市人民代表大会常务委员会、市人民政府应当", false, .actCreate, "基层立法联系点"⟩
theorem rule_a625f311ba97_37 (e : Evidence) :
    review check_a625f311ba97_37 e = .matched ↔ backed check_a625f311ba97_37 e :=
  matched_iff check_a625f311ba97_37 e
example : tests check_a625f311ba97_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第十四条（节选）　新闻媒体应当开展献血的社会公益性宣传，
同一记录办理事项核对
-/
def check_ac1a5c626e46_14 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "献血的社会公益性宣传"⟩
theorem rule_ac1a5c626e46_14 (e : Evidence) :
    review check_ac1a5c626e46_14 e = .matched ↔ backed check_ac1a5c626e46_14 e :=
  matched_iff check_ac1a5c626e46_14 e
example : tests check_ac1a5c626e46_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第十一条（节选）　有条件的村庄应当开展村庄设计，
同一记录办理事项核对
-/
def check_43f16a4da418_11 : Rule :=
  ⟨"有条件的村庄应当", false, .actCarryOut, "村庄设计"⟩
theorem rule_43f16a4da418_11 (e : Evidence) :
    review check_43f16a4da418_11 e = .matched ↔ backed check_43f16a4da418_11 e :=
  matched_iff check_43f16a4da418_11 e
example : tests check_43f16a4da418_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
