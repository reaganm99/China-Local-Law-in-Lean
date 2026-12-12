import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第十九条（节选）　生活垃圾填埋场和建筑垃圾消纳场应当实施分区作业，
同一记录办理事项核对
-/
def check_d04c33921bfa_19 : Rule :=
  ⟨"生活垃圾填埋场和建筑垃圾消纳场应当", false, .actApply, "分区作业"⟩
theorem rule_d04c33921bfa_19 (e : Evidence) :
    review check_d04c33921bfa_19 e = .matched ↔ backed check_d04c33921bfa_19 e :=
  matched_iff check_d04c33921bfa_19 e
example : tests check_d04c33921bfa_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第二十三条（节选）　广播、电视、报刊、网络等传播媒介应当开展文明行为宣传工作和舆论监督，
同一记录办理事项核对
-/
def check_731e89f3927c_23 : Rule :=
  ⟨"广播、电视、报刊、网络等传播媒介应当", false, .actCarryOut, "文明行为宣传工作和舆论监督"⟩
theorem rule_731e89f3927c_23 (e : Evidence) :
    review check_731e89f3927c_23 e = .matched ↔ backed check_731e89f3927c_23 e :=
  matched_iff check_731e89f3927c_23 e
example : tests check_731e89f3927c_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第十三条（节选）　实行政府定价、政府指导价的机动车停车场应当设置一定时长的免费停放时间。
同一记录办理事项核对
-/
def check_91f42dcfaf89_13 : Rule :=
  ⟨"实行政府定价、政府指导价的机动车停车场应当", false, .actSetUp, "一定时长的免费停放时间"⟩
theorem rule_91f42dcfaf89_13 (e : Evidence) :
    review check_91f42dcfaf89_13 e = .matched ↔ backed check_91f42dcfaf89_13 e :=
  matched_iff check_91f42dcfaf89_13 e
example : tests check_91f42dcfaf89_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十三条（节选）　在涑水河流域内的城乡基础设施和重点项目建设应当采取生态环境保护措施，
同一记录办理事项核对
-/
def check_9e1b5bf1216a_23 : Rule :=
  ⟨"在涑水河流域内的城乡基础设施和重点项目建设应当", false, .actTake, "生态环境保护措施"⟩
theorem rule_9e1b5bf1216a_23 (e : Evidence) :
    review check_9e1b5bf1216a_23 e = .matched ↔ backed check_9e1b5bf1216a_23 e :=
  matched_iff check_9e1b5bf1216a_23 e
example : tests check_9e1b5bf1216a_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
