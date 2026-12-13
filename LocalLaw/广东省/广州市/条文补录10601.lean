import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第四十条（节选）　为实施国土空间规划而将农用地、未利用地转为建设用地的，由市规划和自然资源行政主管部门等拟订农用地转用方案后依法报批。
明示前提的承办核对
-/
def check_394abda6a156_40 : Rule :=
  ⟨"为实施国土空间规划而将农用地、未利用地转为建设用地的", .ifCase, "市规划和自然资源行政主管部门等拟订农用地转用方案后依法报批"⟩
theorem rule_394abda6a156_40 (e : Evidence) :
    review check_394abda6a156_40 e = .recorded ↔ e.scope check_394abda6a156_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_394abda6a156_40 e = .yes ∧ e.office check_394abda6a156_40.handling = .yes ∧
      e.action check_394abda6a156_40.handling = .yes :=
  recorded_iff check_394abda6a156_40 e
example : tests check_394abda6a156_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十三条（节选）　见义勇为人员参加工伤保险的，经人力资源和社会保障部门进行确认和评定伤残等级后，由社会保险机构按有关规定给予工伤保险待遇。
所列节点之后的承办核对
-/
def check_c3c0c3cf606d_13 : Rule :=
  ⟨"见义勇为人员参加工伤保险的，经人力资源和社会保障部门进行确认和评定伤残等级后", .later, "社会保险机构按有关规定给予工伤保险待遇"⟩
theorem rule_c3c0c3cf606d_13 (e : Evidence) :
    review check_c3c0c3cf606d_13 e = .recorded ↔ e.scope check_c3c0c3cf606d_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c3c0c3cf606d_13 e = .yes ∧ e.office check_c3c0c3cf606d_13.handling = .yes ∧
      e.action check_c3c0c3cf606d_13.handling = .yes :=
  recorded_iff check_c3c0c3cf606d_13 e
example : tests check_c3c0c3cf606d_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第十八条（节选）　越秀区、荔湾区、海珠区、天河区、白云区、黄埔区内河涌的管理范围，由市水务行政主管部门会同有关行政管理部门划定，报市人民政府批准。
明列事项的承办核对
-/
def check_ec3525720597_18 : Rule :=
  ⟨"越秀区、荔湾区、海珠区、天河区、白云区、黄埔区内河涌的管理范围", .matter, "市水务行政主管部门会同有关行政管理部门划定，报市人民政府批准"⟩
theorem rule_ec3525720597_18 (e : Evidence) :
    review check_ec3525720597_18 e = .recorded ↔ e.scope check_ec3525720597_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ec3525720597_18 e = .yes ∧ e.office check_ec3525720597_18.handling = .yes ∧
      e.action check_ec3525720597_18.handling = .yes :=
  recorded_iff check_ec3525720597_18 e
example : tests check_ec3525720597_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第二十一条（节选）　物业服务区域内只有一个业主的，由业主自行决定本区域的物业管理事务。
明示前提的承办核对
-/
def check_0297df22a88d_21 : Rule :=
  ⟨"物业服务区域内只有一个业主的", .ifCase, "业主自行决定本区域的物业管理事务"⟩
theorem rule_0297df22a88d_21 (e : Evidence) :
    review check_0297df22a88d_21 e = .recorded ↔ e.scope check_0297df22a88d_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0297df22a88d_21 e = .yes ∧ e.office check_0297df22a88d_21.handling = .yes ∧
      e.action check_0297df22a88d_21.handling = .yes :=
  recorded_iff check_0297df22a88d_21 e
example : tests check_0297df22a88d_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
