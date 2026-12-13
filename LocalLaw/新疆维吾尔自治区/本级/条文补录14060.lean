import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第五条（节选）　在自治区人民代表大会闭会期间，自治区人大常委会主任因健康情况不能工作或者缺位的时候，根据主任会议的提名，由常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者自治区人民代表大会选出新的主任为止。
明列事项的承办核对
-/
def check_0a61a79d654c_5 : Rule :=
  ⟨"在自治区人民代表大会闭会期间，自治区人大常委会主任因健康情况不能工作或者缺位的时候，根据主任会议的提名", .matter, "常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者自治区人民代表大会选出新的主任为止"⟩
theorem rule_0a61a79d654c_5 (e : Evidence) :
    review check_0a61a79d654c_5 e = .recorded ↔ e.scope check_0a61a79d654c_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0a61a79d654c_5 e = .yes ∧ e.office check_0a61a79d654c_5.handling = .yes ∧
      e.action check_0a61a79d654c_5.handling = .yes :=
  recorded_iff check_0a61a79d654c_5 e
example : tests check_0a61a79d654c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二十九条（节选）　常务委员会年度拟听取的报告，由主任会议于年初制定计划，以书面形式通报有关机关。
明列事项的承办核对
-/
def check_f9fdba8a2601_29 : Rule :=
  ⟨"常务委员会年度拟听取的报告", .matter, "主任会议于年初制定计划，以书面形式通报有关机关"⟩
theorem rule_f9fdba8a2601_29 (e : Evidence) :
    review check_f9fdba8a2601_29 e = .recorded ↔ e.scope check_f9fdba8a2601_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f9fdba8a2601_29 e = .yes ∧ e.office check_f9fdba8a2601_29.handling = .yes ∧
      e.action check_f9fdba8a2601_29.handling = .yes :=
  recorded_iff check_f9fdba8a2601_29 e
example : tests check_f9fdba8a2601_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十九条（节选）　跨兵地设立司法鉴定分支机构的，由兵地司法行政部门加强协作，压缩办理时间，降低办理成本。
明示前提的承办核对
-/
def check_4a59f2d6ac94_19 : Rule :=
  ⟨"跨兵地设立司法鉴定分支机构的", .ifCase, "兵地司法行政部门加强协作，压缩办理时间，降低办理成本"⟩
theorem rule_4a59f2d6ac94_19 (e : Evidence) :
    review check_4a59f2d6ac94_19 e = .recorded ↔ e.scope check_4a59f2d6ac94_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4a59f2d6ac94_19 e = .yes ∧ e.office check_4a59f2d6ac94_19.handling = .yes ∧
      e.action check_4a59f2d6ac94_19.handling = .yes :=
  recorded_iff check_4a59f2d6ac94_19 e
example : tests check_4a59f2d6ac94_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第十六条（节选）　对在交河故城遗址保护管理工作中成绩显著的单位和个人，由自治区人民政府或者吐鲁番地区行政公署给予表彰和奖励。
明列事项的承办核对
-/
def check_06d78f834f30_16 : Rule :=
  ⟨"对在交河故城遗址保护管理工作中成绩显著的单位和个人", .matter, "自治区人民政府或者吐鲁番地区行政公署给予表彰和奖励"⟩
theorem rule_06d78f834f30_16 (e : Evidence) :
    review check_06d78f834f30_16 e = .recorded ↔ e.scope check_06d78f834f30_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_06d78f834f30_16 e = .yes ∧ e.office check_06d78f834f30_16.handling = .yes ∧
      e.action check_06d78f834f30_16.handling = .yes :=
  recorded_iff check_06d78f834f30_16 e
example : tests check_06d78f834f30_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十九条（节选）　以出让方式提供国有土地使用权的建设项目，由项目所在地城市、县人民政府城乡规划行政主管部门提出规划条件，不需要申请选址意见书。
明列事项的承办核对
-/
def check_751548831eca_29 : Rule :=
  ⟨"以出让方式提供国有土地使用权的建设项目", .matter, "项目所在地城市、县人民政府城乡规划行政主管部门提出规划条件，不需要申请选址意见书"⟩
theorem rule_751548831eca_29 (e : Evidence) :
    review check_751548831eca_29 e = .recorded ↔ e.scope check_751548831eca_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_751548831eca_29 e = .yes ∧ e.office check_751548831eca_29.handling = .yes ∧
      e.action check_751548831eca_29.handling = .yes :=
  recorded_iff check_751548831eca_29 e
example : tests check_751548831eca_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
