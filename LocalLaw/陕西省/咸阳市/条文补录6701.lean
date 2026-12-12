import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第三条（节选）　校园周边交通安全治理应当遵循以人为本、依法治理的指导思想，
同一记录办理事项核对
-/
def check_c9327c69fa52_3 : Rule :=
  ⟨"校园周边交通安全治理应当", false, .actFollow, "以人为本、依法治理的指导思想"⟩
theorem rule_c9327c69fa52_3 (e : Evidence) :
    review check_c9327c69fa52_3 e = .matched ↔ backed check_c9327c69fa52_3 e :=
  matched_iff check_c9327c69fa52_3 e
example : tests check_c9327c69fa52_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第十三条（节选）　依托陕西省市场主体维权服务平台、12345便民热线、优化营商环境服务热线等工作平台，保障投诉举报人合法、合理诉求得到及时响应和处置，对市场主体反映的共性、普遍性问题，应当建立解决问题的长效机制。
同一记录办理事项核对
-/
def check_5ba6611f49a4_13 : Rule :=
  ⟨"依托陕西省市场主体维权服务平台、12345便民热线、优化营商环境服务热线等工作平台，保障投诉举报人合法、合理诉求得到及时响应和处置，对市场主体反映的共性、普遍性问题，应当", false, .actBuild, "解决问题的长效机制"⟩
theorem rule_5ba6611f49a4_13 (e : Evidence) :
    review check_5ba6611f49a4_13 e = .matched ↔ backed check_5ba6611f49a4_13 e :=
  matched_iff check_5ba6611f49a4_13 e
example : tests check_5ba6611f49a4_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确立的基本原则，
同一记录办理事项核对
-/
def check_6cb0dcf265d9_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_6cb0dcf265d9_4 (e : Evidence) :
    review check_6cb0dcf265d9_4 e = .matched ↔ backed check_6cb0dcf265d9_4 e :=
  matched_iff check_6cb0dcf265d9_4 e
example : tests check_6cb0dcf265d9_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第十条（节选）　市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当遵守《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定。
同一记录办理事项核对
-/
def check_6cb0dcf265d9_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当", false, .actObserve, "《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定"⟩
theorem rule_6cb0dcf265d9_10 (e : Evidence) :
    review check_6cb0dcf265d9_10 e = .matched ↔ backed check_6cb0dcf265d9_10 e :=
  matched_iff check_6cb0dcf265d9_10 e
example : tests check_6cb0dcf265d9_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第三十条（节选）　专门委员会审议和工作委员会审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_6cb0dcf265d9_30 : Rule :=
  ⟨"专门委员会审议和工作委员会审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_6cb0dcf265d9_30 (e : Evidence) :
    review check_6cb0dcf265d9_30 e = .matched ↔ backed check_6cb0dcf265d9_30 e :=
  matched_iff check_6cb0dcf265d9_30 e
example : tests check_6cb0dcf265d9_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六十七条（节选）　市地方性法规颁布后，各级国家机关应当落实执法司法普法责任，
同一记录办理事项核对
-/
def check_6cb0dcf265d9_67 : Rule :=
  ⟨"市地方性法规颁布后，各级国家机关应当", false, .actImplement, "执法司法普法责任"⟩
theorem rule_6cb0dcf265d9_67 (e : Evidence) :
    review check_6cb0dcf265d9_67 e = .matched ↔ backed check_6cb0dcf265d9_67 e :=
  matched_iff check_6cb0dcf265d9_67 e
example : tests check_6cb0dcf265d9_67 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第八十条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_6cb0dcf265d9_80 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_6cb0dcf265d9_80 (e : Evidence) :
    review check_6cb0dcf265d9_80 e = .matched ↔ backed check_6cb0dcf265d9_80 e :=
  matched_iff check_6cb0dcf265d9_80 e
example : tests check_6cb0dcf265d9_80 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第八条（节选）　文化主管部门应当建立本级非物质文化遗产代表性项目备选名录，
同一记录办理事项核对
-/
def check_f014826b5d4c_8 : Rule :=
  ⟨"文化主管部门应当", false, .actBuild, "本级非物质文化遗产代表性项目备选名录"⟩
theorem rule_f014826b5d4c_8 (e : Evidence) :
    review check_f014826b5d4c_8 e = .matched ↔ backed check_f014826b5d4c_8 e :=
  matched_iff check_f014826b5d4c_8 e
example : tests check_f014826b5d4c_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
