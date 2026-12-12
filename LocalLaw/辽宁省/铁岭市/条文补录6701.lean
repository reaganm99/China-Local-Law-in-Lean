import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_7ec78885903d_41 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_7ec78885903d_41 (e : Evidence) :
    review check_7ec78885903d_41 e = .matched ↔ backed check_7ec78885903d_41 e :=
  matched_iff check_7ec78885903d_41 e
example : tests check_7ec78885903d_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第三条（节选）　农村生活垃圾分类及资源化利用工作应当遵循政府推动、属地管理、村民主体、全民参与、因地制宜、源头治理、分类处理、综合利用和减量化、资源化、无害化的原则，
同一记录办理事项核对
-/
def check_50c6c4896d6c_3 : Rule :=
  ⟨"农村生活垃圾分类及资源化利用工作应当", false, .actFollow, "政府推动、属地管理、村民主体、全民参与、因地制宜、源头治理、分类处理、综合利用和减量化、资源化、无害化的原则"⟩
theorem rule_50c6c4896d6c_3 (e : Evidence) :
    review check_50c6c4896d6c_3 e = .matched ↔ backed check_50c6c4896d6c_3 e :=
  matched_iff check_50c6c4896d6c_3 e
example : tests check_50c6c4896d6c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第三条（节选）　文明行为促进工作应当遵循党委领导、政府推进、社会共建、全民参与、奖惩并举的原则，
同一记录办理事项核对
-/
def check_e609d94b809c_3 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "党委领导、政府推进、社会共建、全民参与、奖惩并举的原则"⟩
theorem rule_e609d94b809c_3 (e : Evidence) :
    review check_e609d94b809c_3 e = .matched ↔ backed check_e609d94b809c_3 e :=
  matched_iff check_e609d94b809c_3 e
example : tests check_e609d94b809c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第九条（节选）　在本市行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当遵守文明行为规范和文明行为公约、守则。
同一记录办理事项核对
-/
def check_e609d94b809c_9 : Rule :=
  ⟨"在本市行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当", false, .actObserve, "文明行为规范和文明行为公约、守则"⟩
theorem rule_e609d94b809c_9 (e : Evidence) :
    review check_e609d94b809c_9 e = .matched ↔ backed check_e609d94b809c_9 e :=
  matched_iff check_e609d94b809c_9 e
example : tests check_e609d94b809c_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
