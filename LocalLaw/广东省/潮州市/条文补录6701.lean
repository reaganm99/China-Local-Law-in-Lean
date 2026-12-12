import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第十九条（节选）　有权提出地方性法规案的机关或者人员可以组织起草地方性法规草案。
同一记录可选事项核对
-/
def check_03071e0ac407_19 : Rule :=
  ⟨"有权提出地方性法规案的机关或者人员可以", true, .actOrganize, "起草地方性法规草案"⟩
theorem rule_03071e0ac407_19 (e : Evidence) :
    review check_03071e0ac407_19 e = .matched ↔ backed check_03071e0ac407_19 e :=
  matched_iff check_03071e0ac407_19 e
example : tests check_03071e0ac407_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第三条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_5a4520f509c9_3 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_5a4520f509c9_3 (e : Evidence) :
    review check_5a4520f509c9_3 e = .matched ↔ backed check_5a4520f509c9_3 e :=
  matched_iff check_5a4520f509c9_3 e
example : tests check_5a4520f509c9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第十二条（节选）　出入口应当设置车辆冲洗设施，
同一记录办理事项核对
-/
def check_d550d5eb17b2_12 : Rule :=
  ⟨"出入口应当", false, .actSetUp, "车辆冲洗设施"⟩
theorem rule_d550d5eb17b2_12 (e : Evidence) :
    review check_d550d5eb17b2_12 e = .matched ↔ backed check_d550d5eb17b2_12 e :=
  matched_iff check_d550d5eb17b2_12 e
example : tests check_d550d5eb17b2_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第十三条（节选）　保护名录内具有重要价值的红色文化资源，尚未核定公布为文物保护单位或者尚未认定为珍贵文物的，市、县（区）人民政府文化主管部门应当组织申报相应级别的文物保护单位或向省级文物鉴定部门申请文物定级。
同一记录办理事项核对
-/
def check_c27a8ab3f674_13 : Rule :=
  ⟨"保护名录内具有重要价值的红色文化资源，尚未核定公布为文物保护单位或者尚未认定为珍贵文物的，市、县（区）人民政府文化主管部门应当", false, .actOrganize, "申报相应级别的文物保护单位或向省级文物鉴定部门申请文物定级"⟩
theorem rule_c27a8ab3f674_13 (e : Evidence) :
    review check_c27a8ab3f674_13 e = .matched ↔ backed check_c27a8ab3f674_13 e :=
  matched_iff check_c27a8ab3f674_13 e
example : tests check_c27a8ab3f674_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第十八条（节选）　已设立但未实现污水集中处理的工业集聚区，应当制定改造规划，
同一记录办理事项核对
-/
def check_e2c06bf84c40_18 : Rule :=
  ⟨"已设立但未实现污水集中处理的工业集聚区，应当", false, .actMake, "改造规划"⟩
theorem rule_e2c06bf84c40_18 (e : Evidence) :
    review check_e2c06bf84c40_18 e = .matched ↔ backed check_e2c06bf84c40_18 e :=
  matched_iff check_e2c06bf84c40_18 e
example : tests check_e2c06bf84c40_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
