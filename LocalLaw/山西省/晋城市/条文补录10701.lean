import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第十一条（节选）　新建、改建或者扩建公园，应当融合绿色生态环境和生产生活空间，配套建设相应的健身场地设施。
主语或事项与履行记录
-/
def check_3d0e9796345c_11 : Rule :=
  ⟨"新建、改建或者扩建公园，", .subject, "应当融合绿色生态环境和生产生活空间，配套建设相应的健身场地设施"⟩
theorem rule_3d0e9796345c_11 (e : Evidence) :
    review check_3d0e9796345c_11 e = .supports ↔ e.scope check_3d0e9796345c_11.lead = .yes ∧
      e.subject check_3d0e9796345c_11.lead = .yes ∧ frameMatches check_3d0e9796345c_11 e = .yes ∧ e.excepted = .no ∧
      found check_3d0e9796345c_11 e true = true ∧ found check_3d0e9796345c_11 e false = false :=
  support_iff check_3d0e9796345c_11 e
example : tests check_3d0e9796345c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三十二条（节选）　城市公共交通应当实现公共交通站点三百至五百米全覆盖，农村公共交通根据实际需求设立公共交通站点。
主语或事项与履行记录
-/
def check_efc1c5e5ae5d_32 : Rule :=
  ⟨"城市公共交通", .subject, "应当实现公共交通站点三百至五百米全覆盖，农村公共交通根据实际需求设立公共交通站点"⟩
theorem rule_efc1c5e5ae5d_32 (e : Evidence) :
    review check_efc1c5e5ae5d_32 e = .supports ↔ e.scope check_efc1c5e5ae5d_32.lead = .yes ∧
      e.subject check_efc1c5e5ae5d_32.lead = .yes ∧ frameMatches check_efc1c5e5ae5d_32 e = .yes ∧ e.excepted = .no ∧
      found check_efc1c5e5ae5d_32 e true = true ∧ found check_efc1c5e5ae5d_32 e false = false :=
  support_iff check_efc1c5e5ae5d_32 e
example : tests check_efc1c5e5ae5d_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，坚持源头治理、规划先行、突出重点、防治结合、政府主导、部门联动、公众参与的原则。
主语或事项与履行记录
-/
def check_4a6dbf91c731_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以改善大气环境质量为目标，坚持源头治理、规划先行、突出重点、防治结合、政府主导、部门联动、公众参与的原则"⟩
theorem rule_4a6dbf91c731_3 (e : Evidence) :
    review check_4a6dbf91c731_3 e = .supports ↔ e.scope check_4a6dbf91c731_3.lead = .yes ∧
      e.subject check_4a6dbf91c731_3.lead = .yes ∧ frameMatches check_4a6dbf91c731_3 e = .yes ∧ e.excepted = .no ∧
      found check_4a6dbf91c731_3 e true = true ∧ found check_4a6dbf91c731_3 e false = false :=
  support_iff check_4a6dbf91c731_3 e
example : tests check_4a6dbf91c731_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第八条（节选）　市、县（市、区）人民政府应当科学划分网格单元，明确网格监管对象、监管标准和责任人，实施大气污染防治常态化、精细化、制度化管理。
主语或事项与履行记录
-/
def check_4a6dbf91c731_8 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当科学划分网格单元，明确网格监管对象、监管标准和责任人，实施大气污染防治常态化、精细化、制度化管理"⟩
theorem rule_4a6dbf91c731_8 (e : Evidence) :
    review check_4a6dbf91c731_8 e = .supports ↔ e.scope check_4a6dbf91c731_8.lead = .yes ∧
      e.subject check_4a6dbf91c731_8.lead = .yes ∧ frameMatches check_4a6dbf91c731_8 e = .yes ∧ e.excepted = .no ∧
      found check_4a6dbf91c731_8 e true = true ∧ found check_4a6dbf91c731_8 e false = false :=
  support_iff check_4a6dbf91c731_8 e
example : tests check_4a6dbf91c731_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第五十三条（节选）　市、县（市、区）住房和城乡建设主管部门应当依法依规采集信用信息，开展物业服务人信用等级评价，定期公开信用评价结果，实行信用分级分类监管。
主语或事项与履行记录
-/
def check_c1de956f4ed7_53 : Rule :=
  ⟨"市、县（市、区）住房和城乡建设主管部门", .subject, "应当依法依规采集信用信息，开展物业服务人信用等级评价，定期公开信用评价结果，实行信用分级分类监管"⟩
theorem rule_c1de956f4ed7_53 (e : Evidence) :
    review check_c1de956f4ed7_53 e = .supports ↔ e.scope check_c1de956f4ed7_53.lead = .yes ∧
      e.subject check_c1de956f4ed7_53.lead = .yes ∧ frameMatches check_c1de956f4ed7_53 e = .yes ∧ e.excepted = .no ∧
      found check_c1de956f4ed7_53 e true = true ∧ found check_c1de956f4ed7_53 e false = false :=
  support_iff check_c1de956f4ed7_53 e
example : tests check_c1de956f4ed7_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第二十六条（节选）　电动自行车、电动普通摩托车、电动轻便摩托车驾驶人、乘坐人应当佩戴安全头盔。
主语或事项与履行记录
-/
def check_148d9875ddd9_26 : Rule :=
  ⟨"电动自行车、电动普通摩托车、电动轻便摩托车驾驶人、乘坐人", .subject, "应当佩戴安全头盔"⟩
theorem rule_148d9875ddd9_26 (e : Evidence) :
    review check_148d9875ddd9_26 e = .supports ↔ e.scope check_148d9875ddd9_26.lead = .yes ∧
      e.subject check_148d9875ddd9_26.lead = .yes ∧ frameMatches check_148d9875ddd9_26 e = .yes ∧ e.excepted = .no ∧
      found check_148d9875ddd9_26 e true = true ∧ found check_148d9875ddd9_26 e false = false :=
  support_iff check_148d9875ddd9_26 e
example : tests check_148d9875ddd9_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
