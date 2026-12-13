import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第十六条（节选）　宗教活动场所应当加强场所内常住和暂住人员的管理，将常住人员报所在地县（市、区）宗教事务部门备案。
主语或事项与履行记录
-/
def check_3db002981768_16 : Rule :=
  ⟨"宗教活动场所", .subject, "应当加强场所内常住和暂住人员的管理，将常住人员报所在地县（市、区）宗教事务部门备案"⟩
theorem rule_3db002981768_16 (e : Evidence) :
    review check_3db002981768_16 e = .supports ↔ e.scope check_3db002981768_16.lead = .yes ∧
      e.subject check_3db002981768_16.lead = .yes ∧ frameMatches check_3db002981768_16 e = .yes ∧ e.excepted = .no ∧
      found check_3db002981768_16 e true = true ∧ found check_3db002981768_16 e false = false :=
  support_iff check_3db002981768_16 e
example : tests check_3db002981768_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第七条（节选）　举行集会、游行、示威，必须有负责人。
主语或事项与履行记录
-/
def check_0e4272cdcfeb_7 : Rule :=
  ⟨"举行集会、游行、示威，", .subject, "必须有负责人"⟩
theorem rule_0e4272cdcfeb_7 (e : Evidence) :
    review check_0e4272cdcfeb_7 e = .supports ↔ e.scope check_0e4272cdcfeb_7.lead = .yes ∧
      e.subject check_0e4272cdcfeb_7.lead = .yes ∧ frameMatches check_0e4272cdcfeb_7 e = .yes ∧ e.excepted = .no ∧
      found check_0e4272cdcfeb_7 e true = true ∧ found check_0e4272cdcfeb_7 e false = false :=
  support_iff check_0e4272cdcfeb_7 e
example : tests check_0e4272cdcfeb_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第二十八条（节选）　县级以上人民政府对辖区内的高速公路服务区用水、用电、用地、垃圾转运、污水处理等，应当予以支持。
主语或事项与履行记录
-/
def check_bc3d1024eb4a_28 : Rule :=
  ⟨"县级以上人民政府对辖区内的高速公路服务区用水、用电、用地、垃圾转运、污水处理等，", .subject, "应当予以支持"⟩
theorem rule_bc3d1024eb4a_28 (e : Evidence) :
    review check_bc3d1024eb4a_28 e = .supports ↔ e.scope check_bc3d1024eb4a_28.lead = .yes ∧
      e.subject check_bc3d1024eb4a_28.lead = .yes ∧ frameMatches check_bc3d1024eb4a_28 e = .yes ∧ e.excepted = .no ∧
      found check_bc3d1024eb4a_28 e true = true ∧ found check_bc3d1024eb4a_28 e false = false :=
  support_iff check_bc3d1024eb4a_28 e
example : tests check_bc3d1024eb4a_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
