import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第十五条（节选）　村容村貌建设、农房建设与维修应当突出乡土文化和地域特色，符合相关国家标准和技术规范。
主语或事项与履行记录
-/
def check_e42f7b6b9aee_15 : Rule :=
  ⟨"村容村貌建设、农房建设与维修", .subject, "应当突出乡土文化和地域特色，符合相关国家标准和技术规范"⟩
theorem rule_e42f7b6b9aee_15 (e : Evidence) :
    review check_e42f7b6b9aee_15 e = .supports ↔ e.scope check_e42f7b6b9aee_15.lead = .yes ∧
      e.subject check_e42f7b6b9aee_15.lead = .yes ∧ frameMatches check_e42f7b6b9aee_15 e = .yes ∧ e.excepted = .no ∧
      found check_e42f7b6b9aee_15 e true = true ∧ found check_e42f7b6b9aee_15 e false = false :=
  support_iff check_e42f7b6b9aee_15 e
example : tests check_e42f7b6b9aee_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第十五条（节选）　建房人应当选用符合国家规定标准和质量要求的建筑材料，鼓励使用建筑墙体保温和太阳能光热、光伏等绿色建筑技术，鼓励使用新型节能环保材料、本土材料。
主语或事项与履行记录
-/
def check_43854c23a3e5_15 : Rule :=
  ⟨"建房人", .subject, "应当选用符合国家规定标准和质量要求的建筑材料，鼓励使用建筑墙体保温和太阳能光热、光伏等绿色建筑技术，鼓励使用新型节能环保材料、本土材料"⟩
theorem rule_43854c23a3e5_15 (e : Evidence) :
    review check_43854c23a3e5_15 e = .supports ↔ e.scope check_43854c23a3e5_15.lead = .yes ∧
      e.subject check_43854c23a3e5_15.lead = .yes ∧ frameMatches check_43854c23a3e5_15 e = .yes ∧ e.excepted = .no ∧
      found check_43854c23a3e5_15 e true = true ∧ found check_43854c23a3e5_15 e false = false :=
  support_iff check_43854c23a3e5_15 e
example : tests check_43854c23a3e5_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第十五条（节选）　建筑物名称标识（含小区、广场、商厦、办公楼等），应当按照地名管理部门核准的建筑物名称设置。
主语或事项与履行记录
-/
def check_67704c2485db_15 : Rule :=
  ⟨"建筑物名称标识（含小区、广场、商厦、办公楼等），", .subject, "应当按照地名管理部门核准的建筑物名称设置"⟩
theorem rule_67704c2485db_15 (e : Evidence) :
    review check_67704c2485db_15 e = .supports ↔ e.scope check_67704c2485db_15.lead = .yes ∧
      e.subject check_67704c2485db_15.lead = .yes ∧ frameMatches check_67704c2485db_15 e = .yes ∧ e.excepted = .no ∧
      found check_67704c2485db_15 e true = true ∧ found check_67704c2485db_15 e false = false :=
  support_iff check_67704c2485db_15 e
example : tests check_67704c2485db_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
