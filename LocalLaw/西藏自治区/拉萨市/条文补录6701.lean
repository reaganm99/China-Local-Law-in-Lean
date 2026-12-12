import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第三十二条（节选）　市人民代表大会秘书处应当召开有各专门委员会负责人参加的代表议案办理协调工作会议，
同一记录办理事项核对
-/
def check_fc288d91b5cd_32 : Rule :=
  ⟨"市人民代表大会秘书处应当", false, .actConvene, "有各专门委员会负责人参加的代表议案办理协调工作会议"⟩
theorem rule_fc288d91b5cd_32 (e : Evidence) :
    review check_fc288d91b5cd_32 e = .matched ↔ backed check_fc288d91b5cd_32 e :=
  matched_iff check_fc288d91b5cd_32 e
example : tests check_fc288d91b5cd_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十八条（节选）　市、县（区）人民政府及其有关部门应当建立健全突发事件涉企应急救助机制，
同一记录办理事项核对
-/
def check_d487ee24f5d7_28 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门应当", false, .actBuildAndImprove, "突发事件涉企应急救助机制"⟩
theorem rule_d487ee24f5d7_28 (e : Evidence) :
    review check_d487ee24f5d7_28 e = .matched ↔ backed check_d487ee24f5d7_28 e :=
  matched_iff check_d487ee24f5d7_28 e
example : tests check_d487ee24f5d7_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十二条（节选）　市、县（区）人民政府及有关部门应当落实公平竞争审查制度，
同一记录办理事项核对
-/
def check_d487ee24f5d7_32 : Rule :=
  ⟨"市、县（区）人民政府及有关部门应当", false, .actImplement, "公平竞争审查制度"⟩
theorem rule_d487ee24f5d7_32 (e : Evidence) :
    review check_d487ee24f5d7_32 e = .matched ↔ backed check_d487ee24f5d7_32 e :=
  matched_iff check_d487ee24f5d7_32 e
example : tests check_d487ee24f5d7_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第三条（节选）　南北山绿化工作应当遵循统一规划、建管并重，
同一记录办理事项核对
-/
def check_3a6084630615_3 : Rule :=
  ⟨"南北山绿化工作应当", false, .actFollow, "统一规划、建管并重"⟩
theorem rule_3a6084630615_3 (e : Evidence) :
    review check_3a6084630615_3 e = .matched ↔ backed check_3a6084630615_3 e :=
  matched_iff check_3a6084630615_3 e
example : tests check_3a6084630615_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第四条（节选）　古村落保护应当遵循科学规划、整体保护、抢救第一、活态传承、合理利用、政府引导、社会参与的原则。
同一记录办理事项核对
-/
def check_726544264685_4 : Rule :=
  ⟨"古村落保护应当", false, .actFollow, "科学规划、整体保护、抢救第一、活态传承、合理利用、政府引导、社会参与的原则"⟩
theorem rule_726544264685_4 (e : Evidence) :
    review check_726544264685_4 e = .matched ↔ backed check_726544264685_4 e :=
  matched_iff check_726544264685_4 e
example : tests check_726544264685_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第四条（节选）　城市供水用水，应当遵循合理开发水资源和计划用水、安全用水、节约用水相结合，
同一记录办理事项核对
-/
def check_5dca7e863091_4 : Rule :=
  ⟨"城市供水用水，应当", false, .actFollow, "合理开发水资源和计划用水、安全用水、节约用水相结合"⟩
theorem rule_5dca7e863091_4 (e : Evidence) :
    review check_5dca7e863091_4 e = .matched ↔ backed check_5dca7e863091_4 e :=
  matched_iff check_5dca7e863091_4 e
example : tests check_5dca7e863091_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第八条（节选）　保护区应当划定外围保护地带，
同一记录办理事项核对
-/
def check_49b6eea29375_8 : Rule :=
  ⟨"保护区应当", false, .actDemarcate, "外围保护地带"⟩
theorem rule_49b6eea29375_8 (e : Evidence) :
    review check_49b6eea29375_8 e = .matched ↔ backed check_49b6eea29375_8 e :=
  matched_iff check_49b6eea29375_8 e
example : tests check_49b6eea29375_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第二十一条（节选）　开采矿藏或者建设地下工程，因疏干排水导致地下水水位下降、枯竭或者地面塌陷，对其他单位或者个人的生活和生产造成损失的，采矿单位或者建设单位应当采取补救措施并赔偿损失。
同一记录办理事项核对
-/
def check_d3f1b09438f5_21 : Rule :=
  ⟨"开采矿藏或者建设地下工程，因疏干排水导致地下水水位下降、枯竭或者地面塌陷，对其他单位或者个人的生活和生产造成损失的，采矿单位或者建设单位应当", false, .actTake, "补救措施并赔偿损失"⟩
theorem rule_d3f1b09438f5_21 (e : Evidence) :
    review check_d3f1b09438f5_21 e = .matched ↔ backed check_d3f1b09438f5_21 e :=
  matched_iff check_d3f1b09438f5_21 e
example : tests check_d3f1b09438f5_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十一条（节选）　新建、改建、扩建建设项目应当落实海绵城市建设管控指标。
同一记录办理事项核对
-/
def check_f4b7430b8971_11 : Rule :=
  ⟨"新建、改建、扩建建设项目应当", false, .actImplement, "海绵城市建设管控指标"⟩
theorem rule_f4b7430b8971_11 (e : Evidence) :
    review check_f4b7430b8971_11 e = .matched ↔ backed check_f4b7430b8971_11 e :=
  matched_iff check_f4b7430b8971_11 e
example : tests check_f4b7430b8971_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十八条（节选）　勘察、设计、施工、监理单位应当执行海绵城市建设有关技术规范、标准等有关规定，
同一记录办理事项核对
-/
def check_f4b7430b8971_18 : Rule :=
  ⟨"勘察、设计、施工、监理单位应当", false, .actExecute, "海绵城市建设有关技术规范、标准等有关规定"⟩
theorem rule_f4b7430b8971_18 (e : Evidence) :
    review check_f4b7430b8971_18 e = .matched ↔ backed check_f4b7430b8971_18 e :=
  matched_iff check_f4b7430b8971_18 e
example : tests check_f4b7430b8971_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第九条（节选）　任何单位和个人都应当履行保护树木花草和绿化设施的义务，
同一记录办理事项核对
-/
def check_e4e2300e5ea0_9 : Rule :=
  ⟨"任何单位和个人都应当", false, .actFulfill, "保护树木花草和绿化设施的义务"⟩
theorem rule_e4e2300e5ea0_9 (e : Evidence) :
    review check_e4e2300e5ea0_9 e = .matched ↔ backed check_e4e2300e5ea0_9 e :=
  matched_iff check_e4e2300e5ea0_9 e
example : tests check_e4e2300e5ea0_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第二十条（节选）　所有排烟装置应当采取消烟除尘措施。
同一记录办理事项核对
-/
def check_f03be32c6508_20 : Rule :=
  ⟨"所有排烟装置应当", false, .actTake, "消烟除尘措施"⟩
theorem rule_f03be32c6508_20 (e : Evidence) :
    review check_f03be32c6508_20 e = .matched ↔ backed check_f03be32c6508_20 e :=
  matched_iff check_f03be32c6508_20 e
example : tests check_f03be32c6508_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
