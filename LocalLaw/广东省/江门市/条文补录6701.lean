import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十九条（节选）　专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_3fd52927ae36_49 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_3fd52927ae36_49 (e : Evidence) :
    review check_3fd52927ae36_49 e = .matched ↔ backed check_3fd52927ae36_49 e :=
  matched_iff check_3fd52927ae36_49 e
example : tests check_3fd52927ae36_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第十三条（节选）　城市主要干道、景观地区、繁华区域，其边界应当设置高度二百五十厘米以上的围挡；
同一记录办理事项核对
-/
def check_03891d383d89_13 : Rule :=
  ⟨"城市主要干道、景观地区、繁华区域，其边界应当", false, .actSetUp, "高度二百五十厘米以上的围挡"⟩
theorem rule_03891d383d89_13 (e : Evidence) :
    review check_03891d383d89_13 e = .matched ↔ backed check_03891d383d89_13 e :=
  matched_iff check_03891d383d89_13 e
example : tests check_03891d383d89_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第十七条（节选）　出口应当设置车辆专用冲洗设施，
同一记录办理事项核对
-/
def check_03891d383d89_17 : Rule :=
  ⟨"出口应当", false, .actSetUp, "车辆专用冲洗设施"⟩
theorem rule_03891d383d89_17 (e : Evidence) :
    review check_03891d383d89_17 e = .matched ↔ backed check_03891d383d89_17 e :=
  matched_iff check_03891d383d89_17 e
example : tests check_03891d383d89_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第十一条（节选）　在本市行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当遵守公序良俗及各类文明行为规范，
同一记录办理事项核对
-/
def check_a3288ac936e8_11 : Rule :=
  ⟨"在本市行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当", false, .actObserve, "公序良俗及各类文明行为规范"⟩
theorem rule_a3288ac936e8_11 (e : Evidence) :
    review check_a3288ac936e8_11 e = .matched ↔ backed check_a3288ac936e8_11 e :=
  matched_iff check_a3288ac936e8_11 e
example : tests check_a3288ac936e8_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
