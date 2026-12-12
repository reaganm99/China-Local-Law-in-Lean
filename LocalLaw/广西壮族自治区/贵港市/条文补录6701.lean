import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十四条（节选）　城市道路建设单位向城市道路行政主管部门办理移交手续时，应当提交书面申请，
同一记录办理事项核对
-/
def check_64044345efd6_14 : Rule :=
  ⟨"城市道路建设单位向城市道路行政主管部门办理移交手续时，应当", false, .actSubmit, "书面申请"⟩
theorem rule_64044345efd6_14 (e : Evidence) :
    review check_64044345efd6_14 e = .matched ↔ backed check_64044345efd6_14 e :=
  matched_iff check_64044345efd6_14 e
example : tests check_64044345efd6_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第二十三条（节选）　利用金田起义遗址举办大型活动或者拍摄电影、电视、广告，活动举办方或者影视拍摄方应当签订使用金田起义遗址安全责任书，
同一记录办理事项核对
-/
def check_39860db91a69_23 : Rule :=
  ⟨"利用金田起义遗址举办大型活动或者拍摄电影、电视、广告，活动举办方或者影视拍摄方应当", false, .actSign, "使用金田起义遗址安全责任书"⟩
theorem rule_39860db91a69_23 (e : Evidence) :
    review check_39860db91a69_23 e = .matched ↔ backed check_39860db91a69_23 e :=
  matched_iff check_39860db91a69_23 e
example : tests check_39860db91a69_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十二条（节选）　房屋建筑工程施工，在清理楼层、高处平台的建筑垃圾时，应当采取洒水、喷淋等防尘措施，
同一记录办理事项核对
-/
def check_796a87682c36_12 : Rule :=
  ⟨"房屋建筑工程施工，在清理楼层、高处平台的建筑垃圾时，应当", false, .actTake, "洒水、喷淋等防尘措施"⟩
theorem rule_796a87682c36_12 (e : Evidence) :
    review check_796a87682c36_12 e = .matched ↔ backed check_796a87682c36_12 e :=
  matched_iff check_796a87682c36_12 e
example : tests check_796a87682c36_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十九条（节选）　易产生扬尘的码头作业，应当采取覆盖、围挡、设置防风抑尘网、喷淋、清洗等措施防治扬尘污染。
同一记录办理事项核对
-/
def check_796a87682c36_19 : Rule :=
  ⟨"易产生扬尘的码头作业，应当", false, .actTake, "覆盖、围挡、设置防风抑尘网、喷淋、清洗等措施防治扬尘污染"⟩
theorem rule_796a87682c36_19 (e : Evidence) :
    review check_796a87682c36_19 e = .matched ↔ backed check_796a87682c36_19 e :=
  matched_iff check_796a87682c36_19 e
example : tests check_796a87682c36_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第十一条（节选）　编制立法规划和立法计划应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_220289818c48_11 : Rule :=
  ⟨"编制立法规划和立法计划应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_220289818c48_11 (e : Evidence) :
    review check_220289818c48_11 e = .matched ↔ backed check_220289818c48_11 e :=
  matched_iff check_220289818c48_11 e
example : tests check_220289818c48_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十四条（节选）　专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_220289818c48_44 : Rule :=
  ⟨"专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_220289818c48_44 (e : Evidence) :
    review check_220289818c48_44 e = .matched ↔ backed check_220289818c48_44 e :=
  matched_iff check_220289818c48_44 e
example : tests check_220289818c48_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
