import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第十条（节选）　城市管理行政执法部门应当建立市容和环境卫生投诉、举报受理制度，
同一记录办理事项核对
-/
def check_c5a06f06bd49_10 : Rule :=
  ⟨"城市管理行政执法部门应当", false, .actBuild, "市容和环境卫生投诉、举报受理制度"⟩
theorem rule_c5a06f06bd49_10 (e : Evidence) :
    review check_c5a06f06bd49_10 e = .matched ↔ backed check_c5a06f06bd49_10 e :=
  matched_iff check_c5a06f06bd49_10 e
example : tests check_c5a06f06bd49_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十七条（节选）　专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_463c8cd5aa99_57 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_463c8cd5aa99_57 (e : Evidence) :
    review check_463c8cd5aa99_57 e = .matched ↔ backed check_463c8cd5aa99_57 e :=
  matched_iff check_463c8cd5aa99_57 e
example : tests check_463c8cd5aa99_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第六条（节选）　市、县（区）人民政府及其相关部门、社会团体、学校、新闻媒体等，应当开展大气污染防治法律法规宣传教育，
同一记录办理事项核对
-/
def check_575e05332953_6 : Rule :=
  ⟨"市、县（区）人民政府及其相关部门、社会团体、学校、新闻媒体等，应当", false, .actCarryOut, "大气污染防治法律法规宣传教育"⟩
theorem rule_575e05332953_6 (e : Evidence) :
    review check_575e05332953_6 e = .matched ↔ backed check_575e05332953_6 e :=
  matched_iff check_575e05332953_6 e
example : tests check_575e05332953_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第九条（节选）　安岳县人民政府应当设置安岳石刻保护标志，
同一记录办理事项核对
-/
def check_6ddd552e21a3_9 : Rule :=
  ⟨"安岳县人民政府应当", false, .actSetUp, "安岳石刻保护标志"⟩
theorem rule_6ddd552e21a3_9 (e : Evidence) :
    review check_6ddd552e21a3_9 e = .matched ↔ backed check_6ddd552e21a3_9 e :=
  matched_iff check_6ddd552e21a3_9 e
example : tests check_6ddd552e21a3_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第二十四条（节选）　在安岳石刻保护范围和建设控制地带内开展实景演出、影视摄制或者其他大型群众性活动，应当制定方案，
同一记录办理事项核对
-/
def check_6ddd552e21a3_24 : Rule :=
  ⟨"在安岳石刻保护范围和建设控制地带内开展实景演出、影视摄制或者其他大型群众性活动，应当", false, .actMake, "方案"⟩
theorem rule_6ddd552e21a3_24 (e : Evidence) :
    review check_6ddd552e21a3_24 e = .matched ↔ backed check_6ddd552e21a3_24 e :=
  matched_iff check_6ddd552e21a3_24 e
example : tests check_6ddd552e21a3_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
