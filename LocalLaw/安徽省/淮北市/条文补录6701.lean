import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第八条（节选）　城乡规划的制定、修改、实施和监督检查，应当建立健全公众参与制度，
同一记录办理事项核对
-/
def check_8f1c9dab5d9a_8 : Rule :=
  ⟨"城乡规划的制定、修改、实施和监督检查，应当", false, .actBuildAndImprove, "公众参与制度"⟩
theorem rule_8f1c9dab5d9a_8 (e : Evidence) :
    review check_8f1c9dab5d9a_8 e = .matched ↔ backed check_8f1c9dab5d9a_8 e :=
  matched_iff check_8f1c9dab5d9a_8 e
example : tests check_8f1c9dab5d9a_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第十条（节选）　养老服务设施应当设置在三层以下，
同一记录办理事项核对
-/
def check_3ac151d1dd43_10 : Rule :=
  ⟨"养老服务设施应当", false, .actSetUp, "在三层以下"⟩
theorem rule_3ac151d1dd43_10 (e : Evidence) :
    review check_3ac151d1dd43_10 e = .matched ↔ backed check_3ac151d1dd43_10 e :=
  matched_iff check_3ac151d1dd43_10 e
example : tests check_3ac151d1dd43_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十一条（节选）　各窗口服务行业、单位应当制定相关文明行为引导措施，
同一记录办理事项核对
-/
def check_b46706248e9c_21 : Rule :=
  ⟨"各窗口服务行业、单位应当", false, .actMake, "相关文明行为引导措施"⟩
theorem rule_b46706248e9c_21 (e : Evidence) :
    review check_b46706248e9c_21 e = .matched ↔ backed check_b46706248e9c_21 e :=
  matched_iff check_b46706248e9c_21 e
example : tests check_b46706248e9c_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文节选
第四条（节选）　镇人民政府、街道办事处应当设立爱国卫生组织，
同一记录办理事项核对
-/
def check_3c05686791a6_4 : Rule :=
  ⟨"镇人民政府、街道办事处应当", false, .actCreate, "爱国卫生组织"⟩
theorem rule_3c05686791a6_4 (e : Evidence) :
    review check_3c05686791a6_4 e = .matched ↔ backed check_3c05686791a6_4 e :=
  matched_iff check_3c05686791a6_4 e
example : tests check_3c05686791a6_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
