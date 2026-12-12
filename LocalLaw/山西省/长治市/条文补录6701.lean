import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第十四条（节选）　乡(镇)人民政府应当建立农村自建房规划审批事项公开制度，
同一记录办理事项核对
-/
def check_c6a002628e8d_14 : Rule :=
  ⟨"乡(镇)人民政府应当", false, .actBuild, "农村自建房规划审批事项公开制度"⟩
theorem rule_c6a002628e8d_14 (e : Evidence) :
    review check_c6a002628e8d_14 e = .matched ↔ backed check_c6a002628e8d_14 e :=
  matched_iff check_c6a002628e8d_14 e
example : tests check_c6a002628e8d_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五十六条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_ff67299ea24b_56 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_ff67299ea24b_56 (e : Evidence) :
    review check_ff67299ea24b_56 e = .matched ↔ backed check_ff67299ea24b_56 e :=
  matched_iff check_ff67299ea24b_56 e
example : tests check_ff67299ea24b_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_f0ec535b201b_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_f0ec535b201b_3 (e : Evidence) :
    review check_f0ec535b201b_3 e = .matched ↔ backed check_f0ec535b201b_3 e :=
  matched_iff check_f0ec535b201b_3 e
example : tests check_f0ec535b201b_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第二十二条（节选）　海绵城市设施运行维护单位应当建立健全管理机制，
同一记录办理事项核对
-/
def check_f0ec535b201b_22 : Rule :=
  ⟨"海绵城市设施运行维护单位应当", false, .actBuildAndImprove, "管理机制"⟩
theorem rule_f0ec535b201b_22 (e : Evidence) :
    review check_f0ec535b201b_22 e = .matched ↔ backed check_f0ec535b201b_22 e :=
  matched_iff check_f0ec535b201b_22 e
example : tests check_f0ec535b201b_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第二十二条（节选）　已设立但未实现污水集中处理的开发区或者集聚区，应当制定改造规划，
同一记录办理事项核对
-/
def check_c4f8107887d8_22 : Rule :=
  ⟨"已设立但未实现污水集中处理的开发区或者集聚区，应当", false, .actMake, "改造规划"⟩
theorem rule_c4f8107887d8_22 (e : Evidence) :
    review check_c4f8107887d8_22 e = .matched ↔ backed check_c4f8107887d8_22 e :=
  matched_iff check_c4f8107887d8_22 e
example : tests check_c4f8107887d8_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第二十八条（节选）　市、县（区）商务主管部门应当建立健全再生资源回收体系,合理布局再生资源回收网点,加强服务与管理。
同一记录办理事项核对
-/
def check_49cfae28f287_28 : Rule :=
  ⟨"市、县（区）商务主管部门应当", false, .actBuildAndImprove, "再生资源回收体系,合理布局再生资源回收网点,加强服务与管理"⟩
theorem rule_49cfae28f287_28 (e : Evidence) :
    review check_49cfae28f287_28 e = .matched ↔ backed check_49cfae28f287_28 e :=
  matched_iff check_49cfae28f287_28 e
example : tests check_49cfae28f287_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第三十二条（节选）　使用电动车从事快递、外卖等经营活动的企业，应当落实安全生产主体责任，
同一记录办理事项核对
-/
def check_f3ddab4cf500_32 : Rule :=
  ⟨"使用电动车从事快递、外卖等经营活动的企业，应当", false, .actImplement, "安全生产主体责任"⟩
theorem rule_f3ddab4cf500_32 (e : Evidence) :
    review check_f3ddab4cf500_32 e = .matched ↔ backed check_f3ddab4cf500_32 e :=
  matched_iff check_f3ddab4cf500_32 e
example : tests check_f3ddab4cf500_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第三十九条（节选）　电动车充电场所管理者、充电设施服务经营者应当建立保障用电安全的制度和措施，
同一记录办理事项核对
-/
def check_f3ddab4cf500_39 : Rule :=
  ⟨"电动车充电场所管理者、充电设施服务经营者应当", false, .actBuild, "保障用电安全的制度和措施"⟩
theorem rule_f3ddab4cf500_39 (e : Evidence) :
    review check_f3ddab4cf500_39 e = .matched ↔ backed check_f3ddab4cf500_39 e :=
  matched_iff check_f3ddab4cf500_39 e
example : tests check_f3ddab4cf500_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
