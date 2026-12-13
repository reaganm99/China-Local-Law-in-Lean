import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第三十八条（节选）　（四）自建供水设施，由建设单位或者管理人负责。
明列事项的承办核对
-/
def check_eebe28fada6e_38 : Rule :=
  ⟨"（四）自建供水设施", .matter, "建设单位或者管理人负责"⟩
theorem rule_eebe28fada6e_38 (e : Evidence) :
    review check_eebe28fada6e_38 e = .recorded ↔ e.scope check_eebe28fada6e_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_eebe28fada6e_38 e = .yes ∧ e.office check_eebe28fada6e_38.handling = .yes ∧
      e.action check_eebe28fada6e_38.handling = .yes :=
  recorded_iff check_eebe28fada6e_38 e
example : tests check_eebe28fada6e_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第十条（节选）　在开发、利用、节约、保护、管理水资源等方面成绩显著的单位和个人，由市及区（市）县人民政府给予表彰、奖励。
明列事项的承办核对
-/
def check_0e48293ea89e_10 : Rule :=
  ⟨"在开发、利用、节约、保护、管理水资源等方面成绩显著的单位和个人", .matter, "市及区（市）县人民政府给予表彰、奖励"⟩
theorem rule_0e48293ea89e_10 (e : Evidence) :
    review check_0e48293ea89e_10 e = .recorded ↔ e.scope check_0e48293ea89e_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0e48293ea89e_10 e = .yes ∧ e.office check_0e48293ea89e_10.handling = .yes ∧
      e.action check_0e48293ea89e_10.handling = .yes :=
  recorded_iff check_0e48293ea89e_10 e
example : tests check_0e48293ea89e_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第十六条（节选）　申请人为无民事行为能力人或者限制民事行为能力人的，由其法定代理人、住所地居民委员会或者村民委员会以及法律、法规规定的其他组织、人员代为申请法律援助。
明示前提的承办核对
-/
def check_ba7f9f4980ba_16 : Rule :=
  ⟨"申请人为无民事行为能力人或者限制民事行为能力人的", .ifCase, "其法定代理人、住所地居民委员会或者村民委员会以及法律、法规规定的其他组织、人员代为申请法律援助"⟩
theorem rule_ba7f9f4980ba_16 (e : Evidence) :
    review check_ba7f9f4980ba_16 e = .recorded ↔ e.scope check_ba7f9f4980ba_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ba7f9f4980ba_16 e = .yes ∧ e.office check_ba7f9f4980ba_16.handling = .yes ∧
      e.action check_ba7f9f4980ba_16.handling = .yes :=
  recorded_iff check_ba7f9f4980ba_16 e
example : tests check_ba7f9f4980ba_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第十九条（节选）　海域使用申请经依法批准后，由批准的人民政府登记造册，向申请人颁发海域使用权证书，并在1个月内向社会公告。
所列节点之后的承办核对
-/
def check_b0d9c219fc9c_19 : Rule :=
  ⟨"海域使用申请经依法批准后", .later, "批准的人民政府登记造册，向申请人颁发海域使用权证书，并在1个月内向社会公告"⟩
theorem rule_b0d9c219fc9c_19 (e : Evidence) :
    review check_b0d9c219fc9c_19 e = .recorded ↔ e.scope check_b0d9c219fc9c_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b0d9c219fc9c_19 e = .yes ∧ e.office check_b0d9c219fc9c_19.handling = .yes ∧
      e.action check_b0d9c219fc9c_19.handling = .yes :=
  recorded_iff check_b0d9c219fc9c_19 e
example : tests check_b0d9c219fc9c_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第十六条（节选）　市级以上林木种子生产基地生产的种子，由市级以上林业行政主管部门指定的单位统一收购和调剂使用。
明列事项的承办核对
-/
def check_11720c215635_16 : Rule :=
  ⟨"市级以上林木种子生产基地生产的种子", .matter, "市级以上林业行政主管部门指定的单位统一收购和调剂使用"⟩
theorem rule_11720c215635_16 (e : Evidence) :
    review check_11720c215635_16 e = .recorded ↔ e.scope check_11720c215635_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_11720c215635_16 e = .yes ∧ e.office check_11720c215635_16.handling = .yes ∧
      e.action check_11720c215635_16.handling = .yes :=
  recorded_iff check_11720c215635_16 e
example : tests check_11720c215635_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第二十四条（节选）　在风景名胜区保护、管理等方面做出显著成绩的单位和个人，由市、风景名胜区所在区（市）县人民政府或者风景名胜区主管部门给予表彰和奖励。
明列事项的承办核对
-/
def check_5dda7c4c56ac_24 : Rule :=
  ⟨"在风景名胜区保护、管理等方面做出显著成绩的单位和个人", .matter, "市、风景名胜区所在区（市）县人民政府或者风景名胜区主管部门给予表彰和奖励"⟩
theorem rule_5dda7c4c56ac_24 (e : Evidence) :
    review check_5dda7c4c56ac_24 e = .recorded ↔ e.scope check_5dda7c4c56ac_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5dda7c4c56ac_24 e = .yes ∧ e.office check_5dda7c4c56ac_24.handling = .yes ∧
      e.action check_5dda7c4c56ac_24.handling = .yes :=
  recorded_iff check_5dda7c4c56ac_24 e
example : tests check_5dda7c4c56ac_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
