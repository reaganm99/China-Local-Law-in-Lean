import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十三条（节选）　县级以上人民政府粮食和储备行政管理部门按照储备粮规模，根据市场供求情况下达购销计划，由储备粮承储主体按照计划组织实施。
明列事项的承办核对
-/
def check_1fdda9137c3d_13 : Rule :=
  ⟨"县级以上人民政府粮食和储备行政管理部门按照储备粮规模，根据市场供求情况下达购销计划", .matter, "储备粮承储主体按照计划组织实施"⟩
theorem rule_1fdda9137c3d_13 (e : Evidence) :
    review check_1fdda9137c3d_13 e = .recorded ↔ e.scope check_1fdda9137c3d_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1fdda9137c3d_13 e = .yes ∧ e.office check_1fdda9137c3d_13.handling = .yes ∧
      e.action check_1fdda9137c3d_13.handling = .yes :=
  recorded_iff check_1fdda9137c3d_13 e
example : tests check_1fdda9137c3d_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十六条（节选）　用人单位存在严重性别歧视或者侵害妇女劳动权利的，由人力资源和社会保障部门、工会、妇女联合会等联合约谈用人单位主要负责人，并督促限期整改。
明示前提的承办核对
-/
def check_16696bd43dac_26 : Rule :=
  ⟨"用人单位存在严重性别歧视或者侵害妇女劳动权利的", .ifCase, "人力资源和社会保障部门、工会、妇女联合会等联合约谈用人单位主要负责人，并督促限期整改"⟩
theorem rule_16696bd43dac_26 (e : Evidence) :
    review check_16696bd43dac_26 e = .recorded ↔ e.scope check_16696bd43dac_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_16696bd43dac_26 e = .yes ∧ e.office check_16696bd43dac_26.handling = .yes ∧
      e.action check_16696bd43dac_26.handling = .yes :=
  recorded_iff check_16696bd43dac_26 e
example : tests check_16696bd43dac_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第十二条（节选）　居民委员会主任、副主任和委员的候选人，由社区党组织或者十名以上选民联合提名推荐。
明列事项的承办核对
-/
def check_db5c74670888_12 : Rule :=
  ⟨"居民委员会主任、副主任和委员的候选人", .matter, "社区党组织或者十名以上选民联合提名推荐"⟩
theorem rule_db5c74670888_12 (e : Evidence) :
    review check_db5c74670888_12 e = .recorded ↔ e.scope check_db5c74670888_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_db5c74670888_12 e = .yes ∧ e.office check_db5c74670888_12.handling = .yes ∧
      e.action check_db5c74670888_12.handling = .yes :=
  recorded_iff check_db5c74670888_12 e
example : tests check_db5c74670888_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第十一条（节选）　农业气象预报、城市环境气象预报和火险气象等级预报等专业气象预报，由自治区气象主管机构管辖的各级气象台站根据需要发布。
明列事项的承办核对
-/
def check_4f0ce48c8e81_11 : Rule :=
  ⟨"农业气象预报、城市环境气象预报和火险气象等级预报等专业气象预报", .matter, "自治区气象主管机构管辖的各级气象台站根据需要发布"⟩
theorem rule_4f0ce48c8e81_11 (e : Evidence) :
    review check_4f0ce48c8e81_11 e = .recorded ↔ e.scope check_4f0ce48c8e81_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4f0ce48c8e81_11 e = .yes ∧ e.office check_4f0ce48c8e81_11.handling = .yes ∧
      e.action check_4f0ce48c8e81_11.handling = .yes :=
  recorded_iff check_4f0ce48c8e81_11 e
example : tests check_4f0ce48c8e81_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十条（节选）　经审核同意出版或者展示的地图，由自治区人民政府自然资源主管部门编发相应的审图号。
明列事项的承办核对
-/
def check_2ddb56b6a1aa_30 : Rule :=
  ⟨"经审核同意出版或者展示的地图", .matter, "自治区人民政府自然资源主管部门编发相应的审图号"⟩
theorem rule_2ddb56b6a1aa_30 (e : Evidence) :
    review check_2ddb56b6a1aa_30 e = .recorded ↔ e.scope check_2ddb56b6a1aa_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2ddb56b6a1aa_30 e = .yes ∧ e.office check_2ddb56b6a1aa_30.handling = .yes ∧
      e.action check_2ddb56b6a1aa_30.handling = .yes :=
  recorded_iff check_2ddb56b6a1aa_30 e
example : tests check_2ddb56b6a1aa_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
