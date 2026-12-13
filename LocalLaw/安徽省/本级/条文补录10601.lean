import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十四条（节选）　需经常务委员会会议三次审议的法规案，常务委员会会议第一次审议时，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者工作委员会的意见，由分组会议初步审议。
明列事项的承办核对
-/
def check_f6f074ff7291_24 : Rule :=
  ⟨"需经常务委员会会议三次审议的法规案，常务委员会会议第一次审议时，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者工作委员会的意见", .matter, "分组会议初步审议"⟩
theorem rule_f6f074ff7291_24 (e : Evidence) :
    review check_f6f074ff7291_24 e = .recorded ↔ e.scope check_f6f074ff7291_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f6f074ff7291_24 e = .yes ∧ e.office check_f6f074ff7291_24.handling = .yes ∧
      e.action check_f6f074ff7291_24.handling = .yes :=
  recorded_iff check_f6f074ff7291_24 e
example : tests check_f6f074ff7291_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第八条（节选）　省高级人民法院副院长、审判委员会委员、庭长、副庭长和审判员，由省高级人民法院院长提请省人民代表大会常务委员会任免。
明列事项的承办核对
-/
def check_71f958398023_8 : Rule :=
  ⟨"省高级人民法院副院长、审判委员会委员、庭长、副庭长和审判员", .matter, "省高级人民法院院长提请省人民代表大会常务委员会任免"⟩
theorem rule_71f958398023_8 (e : Evidence) :
    review check_71f958398023_8 e = .recorded ↔ e.scope check_71f958398023_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71f958398023_8 e = .yes ∧ e.office check_71f958398023_8.handling = .yes ∧
      e.action check_71f958398023_8.handling = .yes :=
  recorded_iff check_71f958398023_8 e
example : tests check_71f958398023_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十条（节选）　省人民检察院副检察长、检察委员会委员和检察员，由省人民检察院检察长提请省人民代表大会常务委员会任免。
明列事项的承办核对
-/
def check_71f958398023_10 : Rule :=
  ⟨"省人民检察院副检察长、检察委员会委员和检察员", .matter, "省人民检察院检察长提请省人民代表大会常务委员会任免"⟩
theorem rule_71f958398023_10 (e : Evidence) :
    review check_71f958398023_10 e = .recorded ↔ e.scope check_71f958398023_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71f958398023_10 e = .yes ∧ e.office check_71f958398023_10.handling = .yes ∧
      e.action check_71f958398023_10.handling = .yes :=
  recorded_iff check_71f958398023_10 e
example : tests check_71f958398023_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十二条（节选）　省人民检察院依法设立的作为派出机构的人民检察院的检察长、副检察长、检察委员会委员和检察员，由省人民检察院检察长提请省人民代表大会常务委员会任免。
明列事项的承办核对
-/
def check_71f958398023_12 : Rule :=
  ⟨"省人民检察院依法设立的作为派出机构的人民检察院的检察长、副检察长、检察委员会委员和检察员", .matter, "省人民检察院检察长提请省人民代表大会常务委员会任免"⟩
theorem rule_71f958398023_12 (e : Evidence) :
    review check_71f958398023_12 e = .recorded ↔ e.scope check_71f958398023_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71f958398023_12 e = .yes ∧ e.office check_71f958398023_12.handling = .yes ∧
      e.action check_71f958398023_12.handling = .yes :=
  recorded_iff check_71f958398023_12 e
example : tests check_71f958398023_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十七条（节选）　省人民代表大会常务委员会任命的工作人员在任职期间去世的，其所任职务自然终止，由原提请机关报常务委员会备案。
明列事项的承办核对
-/
def check_71f958398023_17 : Rule :=
  ⟨"省人民代表大会常务委员会任命的工作人员在任职期间去世的，其所任职务自然终止", .matter, "原提请机关报常务委员会备案"⟩
theorem rule_71f958398023_17 (e : Evidence) :
    review check_71f958398023_17 e = .recorded ↔ e.scope check_71f958398023_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71f958398023_17 e = .yes ∧ e.office check_71f958398023_17.handling = .yes ∧
      e.action check_71f958398023_17.handling = .yes :=
  recorded_iff check_71f958398023_17 e
example : tests check_71f958398023_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十九条（节选）　省人民代表大会常务委员会副秘书长，办事机构、工作机构主任、副主任等，由常务委员会主任会议或者常务委员会主任提请常务委员会任免。
明列事项的承办核对
-/
def check_71f958398023_19 : Rule :=
  ⟨"省人民代表大会常务委员会副秘书长，办事机构、工作机构主任、副主任等", .matter, "常务委员会主任会议或者常务委员会主任提请常务委员会任免"⟩
theorem rule_71f958398023_19 (e : Evidence) :
    review check_71f958398023_19 e = .recorded ↔ e.scope check_71f958398023_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71f958398023_19 e = .yes ∧ e.office check_71f958398023_19.handling = .yes ∧
      e.action check_71f958398023_19.handling = .yes :=
  recorded_iff check_71f958398023_19 e
example : tests check_71f958398023_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二十条（节选）　省人民代表大会常务委员会主任，因为健康状况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止。
明列事项的承办核对
-/
def check_71f958398023_20 : Rule :=
  ⟨"省人民代表大会常务委员会主任，因为健康状况不能工作或者缺位的时候", .matter, "常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止"⟩
theorem rule_71f958398023_20 (e : Evidence) :
    review check_71f958398023_20 e = .recorded ↔ e.scope check_71f958398023_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71f958398023_20 e = .yes ∧ e.office check_71f958398023_20.handling = .yes ∧
      e.action check_71f958398023_20.handling = .yes :=
  recorded_iff check_71f958398023_20 e
example : tests check_71f958398023_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第二十三条（节选）　专项工作报告满意度测评结果，由有关工作机构提交有关部门，作为考核管理和选拔任用有关国家机关工作人员的重要依据。
明列事项的承办核对
-/
def check_00c214b84e8b_23 : Rule :=
  ⟨"专项工作报告满意度测评结果", .matter, "有关工作机构提交有关部门，作为考核管理和选拔任用有关国家机关工作人员的重要依据"⟩
theorem rule_00c214b84e8b_23 (e : Evidence) :
    review check_00c214b84e8b_23 e = .recorded ↔ e.scope check_00c214b84e8b_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_00c214b84e8b_23 e = .yes ∧ e.office check_00c214b84e8b_23.handling = .yes ∧
      e.action check_00c214b84e8b_23.handling = .yes :=
  recorded_iff check_00c214b84e8b_23 e
example : tests check_00c214b84e8b_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第五条（节选）　农村义务植树按《农民承担费用和劳务管理条例》的规定和义务植树规划要求，由乡（镇）人民政府组织实施。
明列事项的承办核对
-/
def check_79391f39f5c7_5 : Rule :=
  ⟨"农村义务植树按《农民承担费用和劳务管理条例》的规定和义务植树规划要求", .matter, "乡（镇）人民政府组织实施"⟩
theorem rule_79391f39f5c7_5 (e : Evidence) :
    review check_79391f39f5c7_5 e = .recorded ↔ e.scope check_79391f39f5c7_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79391f39f5c7_5 e = .yes ∧ e.office check_79391f39f5c7_5.handling = .yes ∧
      e.action check_79391f39f5c7_5.handling = .yes :=
  recorded_iff check_79391f39f5c7_5 e
example : tests check_79391f39f5c7_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第十二条（节选）　义务植树所需的苗木、花草，由林权所属单位负责解决或者报请当地绿化委员会协调解决。
明列事项的承办核对
-/
def check_79391f39f5c7_12 : Rule :=
  ⟨"义务植树所需的苗木、花草", .matter, "林权所属单位负责解决或者报请当地绿化委员会协调解决"⟩
theorem rule_79391f39f5c7_12 (e : Evidence) :
    review check_79391f39f5c7_12 e = .recorded ↔ e.scope check_79391f39f5c7_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79391f39f5c7_12 e = .yes ∧ e.office check_79391f39f5c7_12.handling = .yes ∧
      e.action check_79391f39f5c7_12.handling = .yes :=
  recorded_iff check_79391f39f5c7_12 e
example : tests check_79391f39f5c7_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第十四条（节选）　（一）城市公共地段义务栽植的树木、花草、绿地，由城市园林部门统一安排，实行专业管护和群众管护相结合的办法，分段划片，指定就近单位负责管护。
明列事项的承办核对
-/
def check_79391f39f5c7_14 : Rule :=
  ⟨"（一）城市公共地段义务栽植的树木、花草、绿地", .matter, "城市园林部门统一安排，实行专业管护和群众管护相结合的办法，分段划片，指定就近单位负责管护"⟩
theorem rule_79391f39f5c7_14 (e : Evidence) :
    review check_79391f39f5c7_14 e = .recorded ↔ e.scope check_79391f39f5c7_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79391f39f5c7_14 e = .yes ∧ e.office check_79391f39f5c7_14.handling = .yes ∧
      e.action check_79391f39f5c7_14.handling = .yes :=
  recorded_iff check_79391f39f5c7_14 e
example : tests check_79391f39f5c7_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第八条（节选）　公证机构的设立、变更，由所在地的司法行政部门报省人民政府司法行政部门批准。
明列事项的承办核对
-/
def check_76c26e2caae5_8 : Rule :=
  ⟨"公证机构的设立、变更", .matter, "所在地的司法行政部门报省人民政府司法行政部门批准"⟩
theorem rule_76c26e2caae5_8 (e : Evidence) :
    review check_76c26e2caae5_8 e = .recorded ↔ e.scope check_76c26e2caae5_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_76c26e2caae5_8 e = .yes ∧ e.office check_76c26e2caae5_8.handling = .yes ∧
      e.action check_76c26e2caae5_8.handling = .yes :=
  recorded_iff check_76c26e2caae5_8 e
example : tests check_76c26e2caae5_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二十二条（节选）　多个单位在同一现场施工时，由总承包单位全面负责劳动安全卫生工作，现场施工单位负责安全知识教育及安全卫生技术措施的落实。
所列场合的承办核对
-/
def check_4c8391f57392_22 : Rule :=
  ⟨"多个单位在同一现场施工时", .atOccasion, "总承包单位全面负责劳动安全卫生工作，现场施工单位负责安全知识教育及安全卫生技术措施的落实"⟩
theorem rule_4c8391f57392_22 (e : Evidence) :
    review check_4c8391f57392_22 e = .recorded ↔ e.scope check_4c8391f57392_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4c8391f57392_22 e = .yes ∧ e.office check_4c8391f57392_22.handling = .yes ∧
      e.action check_4c8391f57392_22.handling = .yes :=
  recorded_iff check_4c8391f57392_22 e
example : tests check_4c8391f57392_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第五十二条（节选）　有关劳动安全资格审查、发证问题，由省政府根据本条例制定实施办法。
明列事项的承办核对
-/
def check_4c8391f57392_52 : Rule :=
  ⟨"有关劳动安全资格审查、发证问题", .matter, "省政府根据本条例制定实施办法"⟩
theorem rule_4c8391f57392_52 (e : Evidence) :
    review check_4c8391f57392_52 e = .recorded ↔ e.scope check_4c8391f57392_52.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4c8391f57392_52 e = .yes ∧ e.office check_4c8391f57392_52.handling = .yes ∧
      e.action check_4c8391f57392_52.handling = .yes :=
  recorded_iff check_4c8391f57392_52 e
example : tests check_4c8391f57392_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第十六条（节选）　地方各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_8238333422ae_16 : Rule :=
  ⟨"地方各级人民代表大会代表名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_8238333422ae_16 (e : Evidence) :
    review check_8238333422ae_16 e = .recorded ↔ e.scope check_8238333422ae_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8238333422ae_16 e = .yes ∧ e.office check_8238333422ae_16.handling = .yes ∧
      e.action check_8238333422ae_16.handling = .yes :=
  recorded_iff check_8238333422ae_16 e
example : tests check_8238333422ae_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十五条（节选）　依法收回的土地使用权，由县级以上人民政府重新确定。
明列事项的承办核对
-/
def check_a790cf29f769_25 : Rule :=
  ⟨"依法收回的土地使用权", .matter, "县级以上人民政府重新确定"⟩
theorem rule_a790cf29f769_25 (e : Evidence) :
    review check_a790cf29f769_25 e = .recorded ↔ e.scope check_a790cf29f769_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a790cf29f769_25 e = .yes ∧ e.office check_a790cf29f769_25.handling = .yes ∧
      e.action check_a790cf29f769_25.handling = .yes :=
  recorded_iff check_a790cf29f769_25 e
example : tests check_a790cf29f769_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第四十四条（节选）　代表暂时停止执行代表职务或者恢复其执行代表职务，由本级人民代表大会常务委员会工作机构或者乡、民族乡、镇人民代表大会主席、副主席通知代表原选举单位或者原选区和代表本人。
明列事项的承办核对
-/
def check_18ed021294cb_44 : Rule :=
  ⟨"代表暂时停止执行代表职务或者恢复其执行代表职务", .matter, "本级人民代表大会常务委员会工作机构或者乡、民族乡、镇人民代表大会主席、副主席通知代表原选举单位或者原选区和代表本人"⟩
theorem rule_18ed021294cb_44 (e : Evidence) :
    review check_18ed021294cb_44 e = .recorded ↔ e.scope check_18ed021294cb_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_18ed021294cb_44 e = .yes ∧ e.office check_18ed021294cb_44.handling = .yes ∧
      e.action check_18ed021294cb_44.handling = .yes :=
  recorded_iff check_18ed021294cb_44 e
example : tests check_18ed021294cb_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十一条（节选）　对个别未达成征地补偿安置协议的，在征收土地申请经依法批准后，由设区的市、县（市）人民政府作出征地补偿安置决定。
所列节点之后的承办核对
-/
def check_9f8569187095_41 : Rule :=
  ⟨"对个别未达成征地补偿安置协议的，在征收土地申请经依法批准后", .later, "设区的市、县（市）人民政府作出征地补偿安置决定"⟩
theorem rule_9f8569187095_41 (e : Evidence) :
    review check_9f8569187095_41 e = .recorded ↔ e.scope check_9f8569187095_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9f8569187095_41 e = .yes ∧ e.office check_9f8569187095_41.handling = .yes ∧
      e.action check_9f8569187095_41.handling = .yes :=
  recorded_iff check_9f8569187095_41 e
example : tests check_9f8569187095_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第四条（节选）　居民委员会的设立、撤销、规模调整，由不设区的市、市辖区的人民政府决定，并报上一级人民政府民政部门备案。
明列事项的承办核对
-/
def check_207c37535c43_4 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整", .matter, "不设区的市、市辖区的人民政府决定，并报上一级人民政府民政部门备案"⟩
theorem rule_207c37535c43_4 (e : Evidence) :
    review check_207c37535c43_4 e = .recorded ↔ e.scope check_207c37535c43_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_207c37535c43_4 e = .yes ∧ e.office check_207c37535c43_4.handling = .yes ∧
      e.action check_207c37535c43_4.handling = .yes :=
  recorded_iff check_207c37535c43_4 e
example : tests check_207c37535c43_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第十五条（节选）　业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
明示前提的承办核对
-/
def check_4e5abe519af4_15 : Rule :=
  ⟨"业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会职责"⟩
theorem rule_4e5abe519af4_15 (e : Evidence) :
    review check_4e5abe519af4_15 e = .recorded ↔ e.scope check_4e5abe519af4_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4e5abe519af4_15 e = .yes ∧ e.office check_4e5abe519af4_15.handling = .yes ∧
      e.action check_4e5abe519af4_15.handling = .yes :=
  recorded_iff check_4e5abe519af4_15 e
example : tests check_4e5abe519af4_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第三十一条（节选）　用人单位合并、分立、重组后，原集体合同继续有效，由承继其权利和义务的用人单位继续履行。
明列事项的承办核对
-/
def check_cd8f31594cfb_31 : Rule :=
  ⟨"用人单位合并、分立、重组后，原集体合同继续有效", .matter, "承继其权利和义务的用人单位继续履行"⟩
theorem rule_cd8f31594cfb_31 (e : Evidence) :
    review check_cd8f31594cfb_31 e = .recorded ↔ e.scope check_cd8f31594cfb_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cd8f31594cfb_31 e = .yes ∧ e.office check_cd8f31594cfb_31.handling = .yes ∧
      e.action check_cd8f31594cfb_31.handling = .yes :=
  recorded_iff check_cd8f31594cfb_31 e
example : tests check_cd8f31594cfb_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第二十九条（节选）　对饮用水水源保护区和准保护区内不能确定责任人的污染源，由所在地县级人民政府组织有关部门和单位予以处置。
明列事项的承办核对
-/
def check_18b619e11c8a_29 : Rule :=
  ⟨"对饮用水水源保护区和准保护区内不能确定责任人的污染源", .matter, "所在地县级人民政府组织有关部门和单位予以处置"⟩
theorem rule_18b619e11c8a_29 (e : Evidence) :
    review check_18b619e11c8a_29 e = .recorded ↔ e.scope check_18b619e11c8a_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_18b619e11c8a_29 e = .yes ∧ e.office check_18b619e11c8a_29.handling = .yes ∧
      e.action check_18b619e11c8a_29.handling = .yes :=
  recorded_iff check_18b619e11c8a_29 e
example : tests check_18b619e11c8a_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
