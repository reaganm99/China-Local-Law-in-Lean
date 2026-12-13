import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第十九条（节选）　市、县（市、区）人民政府应与同级工会建立联席会议制度，定期通报政府重要工作部署，研究解决涉及职工权益和职工普遍关心的重大问题。
指定主体实际经办的核对
-/
def check_7cbb41a6faf5_19 : Rule :=
  ⟨"市、县（市、区）人民政府应与同级工会", "市、县（市、区）人民政府应与同级工会", "建立联席会议制度，定期通报政府重要工作部署，研究解决涉及职工权益和职工普遍关心的重大问题", .routine⟩
theorem rule_7cbb41a6faf5_19 (e : Evidence) :
    completed check_7cbb41a6faf5_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_7cbb41a6faf5_19.scope = .yes ∧
    e.identity check_7cbb41a6faf5_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7cbb41a6faf5_19.office check_7cbb41a6faf5_19.task = .yes ∧
    e.recorded check_7cbb41a6faf5_19.office check_7cbb41a6faf5_19.task = .yes ∧ routeCheck check_7cbb41a6faf5_19.route e = .yes :=
  completed_iff check_7cbb41a6faf5_19 e
example : tests check_7cbb41a6faf5_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第四条（节选）　本条例由市、县（市、区）人民政府组织实施。
指定主体实际经办的核对
-/
def check_2cb6c1df2582_4 : Rule :=
  ⟨"本条例由", "市、县（市、区）人民政府", "组织实施", .routine⟩
theorem rule_2cb6c1df2582_4 (e : Evidence) :
    completed check_2cb6c1df2582_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_2cb6c1df2582_4.scope = .yes ∧
    e.identity check_2cb6c1df2582_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2cb6c1df2582_4.office check_2cb6c1df2582_4.task = .yes ∧
    e.recorded check_2cb6c1df2582_4.office check_2cb6c1df2582_4.task = .yes ∧ routeCheck check_2cb6c1df2582_4.route e = .yes :=
  completed_iff check_2cb6c1df2582_4 e
example : tests check_2cb6c1df2582_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第十二条（节选）　公民因见义勇为牺牲的，由见义勇为发生地的县（市、区）人民政府依照《革命烈士褒扬条例》报批，并做好家属的抚恤工作。
指定主体实际经办的核对
-/
def check_2cb6c1df2582_12 : Rule :=
  ⟨"公民因见义勇为牺牲的，由", "见义勇为发生地的县（市、区）人民政府", "依照《革命烈士褒扬条例》报批，并做好家属的抚恤工作", .routine⟩
theorem rule_2cb6c1df2582_12 (e : Evidence) :
    completed check_2cb6c1df2582_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_2cb6c1df2582_12.scope = .yes ∧
    e.identity check_2cb6c1df2582_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2cb6c1df2582_12.office check_2cb6c1df2582_12.task = .yes ∧
    e.recorded check_2cb6c1df2582_12.office check_2cb6c1df2582_12.task = .yes ∧ routeCheck check_2cb6c1df2582_12.route e = .yes :=
  completed_iff check_2cb6c1df2582_12 e
example : tests check_2cb6c1df2582_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第五条（节选）　市人民政府统一领导本市历史文化名城保护工作，负责统筹、指导、协调和监督全市历史文化名城保护工作。
指定主体实际经办的核对
-/
def check_1729a8f7a203_5 : Rule :=
  ⟨"市人民政府", "市人民政府", "统一领导本市历史文化名城保护工作，负责统筹、指导、协调和监督全市历史文化名城保护工作", .routine⟩
theorem rule_1729a8f7a203_5 (e : Evidence) :
    completed check_1729a8f7a203_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1729a8f7a203_5.scope = .yes ∧
    e.identity check_1729a8f7a203_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1729a8f7a203_5.office check_1729a8f7a203_5.task = .yes ∧
    e.recorded check_1729a8f7a203_5.office check_1729a8f7a203_5.task = .yes ∧ routeCheck check_1729a8f7a203_5.route e = .yes :=
  completed_iff check_1729a8f7a203_5 e
example : tests check_1729a8f7a203_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第十条（节选）　实行历史文化名城保护名录制度，保护名录由市人民政府公布。
指定主体实际经办的核对
-/
def check_1729a8f7a203_10 : Rule :=
  ⟨"实行历史文化名城保护名录制度，保护名录由", "市人民政府", "公布", .routine⟩
theorem rule_1729a8f7a203_10 (e : Evidence) :
    completed check_1729a8f7a203_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_1729a8f7a203_10.scope = .yes ∧
    e.identity check_1729a8f7a203_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1729a8f7a203_10.office check_1729a8f7a203_10.task = .yes ∧
    e.recorded check_1729a8f7a203_10.office check_1729a8f7a203_10.task = .yes ∧ routeCheck check_1729a8f7a203_10.route e = .yes :=
  completed_iff check_1729a8f7a203_10 e
example : tests check_1729a8f7a203_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第六条（节选）　相关行政管理部门在各自职责范围内，共同做好中小学校、幼儿园的规划建设管理工作。
指定主体实际经办的核对
-/
def check_9ad8c88dbd6b_6 : Rule :=
  ⟨"相关行政管理部门", "相关行政管理部门", "在各自职责范围内，共同做好中小学校、幼儿园的规划建设管理工作", .routine⟩
theorem rule_9ad8c88dbd6b_6 (e : Evidence) :
    completed check_9ad8c88dbd6b_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ad8c88dbd6b_6.scope = .yes ∧
    e.identity check_9ad8c88dbd6b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ad8c88dbd6b_6.office check_9ad8c88dbd6b_6.task = .yes ∧
    e.recorded check_9ad8c88dbd6b_6.office check_9ad8c88dbd6b_6.task = .yes ∧ routeCheck check_9ad8c88dbd6b_6.route e = .yes :=
  completed_iff check_9ad8c88dbd6b_6 e
example : tests check_9ad8c88dbd6b_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第七条（节选）　市、县（市）、吉利区人民政府根据城市总体规划和教育事业发展规划，编制中小学校、幼儿园布局专项规划。
指定主体实际经办的核对
-/
def check_9ad8c88dbd6b_7 : Rule :=
  ⟨"市、县（市）、吉利区人民政府", "市、县（市）、吉利区人民政府", "根据城市总体规划和教育事业发展规划，编制中小学校、幼儿园布局专项规划", .routine⟩
theorem rule_9ad8c88dbd6b_7 (e : Evidence) :
    completed check_9ad8c88dbd6b_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ad8c88dbd6b_7.scope = .yes ∧
    e.identity check_9ad8c88dbd6b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ad8c88dbd6b_7.office check_9ad8c88dbd6b_7.task = .yes ∧
    e.recorded check_9ad8c88dbd6b_7.office check_9ad8c88dbd6b_7.task = .yes ∧ routeCheck check_9ad8c88dbd6b_7.route e = .yes :=
  completed_iff check_9ad8c88dbd6b_7 e
example : tests check_9ad8c88dbd6b_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第十三条（节选）　政府举办的中小学校的建设资金，由市、县（市、区）人民政府纳入基本建设财政预算，予以保障。
指定主体实际经办的核对
-/
def check_9ad8c88dbd6b_13 : Rule :=
  ⟨"政府举办的中小学校的建设资金，由", "市、县（市、区）人民政府", "纳入基本建设财政预算，予以保障", .routine⟩
theorem rule_9ad8c88dbd6b_13 (e : Evidence) :
    completed check_9ad8c88dbd6b_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ad8c88dbd6b_13.scope = .yes ∧
    e.identity check_9ad8c88dbd6b_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ad8c88dbd6b_13.office check_9ad8c88dbd6b_13.task = .yes ∧
    e.recorded check_9ad8c88dbd6b_13.office check_9ad8c88dbd6b_13.task = .yes ∧ routeCheck check_9ad8c88dbd6b_13.route e = .yes :=
  completed_iff check_9ad8c88dbd6b_13 e
example : tests check_9ad8c88dbd6b_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第五条（节选）　在勘查、开发、保护矿产资源和地质灾害防治、矿山安全生产及科学技术研究等方面成绩显著的单位和个人，由市、县（市、区）人民政府给予奖励。
指定主体实际经办的核对
-/
def check_5a6081d19124_5 : Rule :=
  ⟨"在勘查、开发、保护矿产资源和地质灾害防治、矿山安全生产及科学技术研究等方面成绩显著的单位和个人，由", "市、县（市、区）人民政府", "给予奖励", .routine⟩
theorem rule_5a6081d19124_5 (e : Evidence) :
    completed check_5a6081d19124_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a6081d19124_5.scope = .yes ∧
    e.identity check_5a6081d19124_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a6081d19124_5.office check_5a6081d19124_5.task = .yes ∧
    e.recorded check_5a6081d19124_5.office check_5a6081d19124_5.task = .yes ∧ routeCheck check_5a6081d19124_5.route e = .yes :=
  completed_iff check_5a6081d19124_5 e
example : tests check_5a6081d19124_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二十一条（节选）　依照国家有关规定编制的地质灾害防治方案和防灾预案，由地质矿产行政主管部门会同有关部门组织实施。
指定主体共同办理的核对
-/
def check_5a6081d19124_21 : Rule :=
  ⟨"依照国家有关规定编制的地质灾害防治方案和防灾预案，由", "地质矿产行政主管部门", "会同有关部门组织实施", .coordination⟩
theorem rule_5a6081d19124_21 (e : Evidence) :
    completed check_5a6081d19124_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a6081d19124_21.scope = .yes ∧
    e.identity check_5a6081d19124_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a6081d19124_21.office check_5a6081d19124_21.task = .yes ∧
    e.recorded check_5a6081d19124_21.office check_5a6081d19124_21.task = .yes ∧ routeCheck check_5a6081d19124_21.route e = .yes :=
  completed_iff check_5a6081d19124_21 e
example : tests check_5a6081d19124_21 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十八条（节选）　本市城市区的供热起止时间为每年11月15日零时至次年3月15日二十四时，县（市）区域的供热起止时间由县（市）人民政府确定。
指定主体实际经办的核对
-/
def check_1a591a385af0_18 : Rule :=
  ⟨"本市城市区的供热起止时间为每年11月15日零时至次年3月15日二十四时，县（市）区域的供热起止时间由", "县（市）人民政府", "确定", .routine⟩
theorem rule_1a591a385af0_18 (e : Evidence) :
    completed check_1a591a385af0_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_1a591a385af0_18.scope = .yes ∧
    e.identity check_1a591a385af0_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1a591a385af0_18.office check_1a591a385af0_18.task = .yes ∧
    e.recorded check_1a591a385af0_18.office check_1a591a385af0_18.task = .yes ∧ routeCheck check_1a591a385af0_18.route e = .yes :=
  completed_iff check_1a591a385af0_18 e
example : tests check_1a591a385af0_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十九条（节选）　供热价格由市人民政府按照有关规定实行政府定价。
指定主体实际经办的核对
-/
def check_1a591a385af0_19 : Rule :=
  ⟨"供热价格由", "市人民政府", "按照有关规定实行政府定价", .routine⟩
theorem rule_1a591a385af0_19 (e : Evidence) :
    completed check_1a591a385af0_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_1a591a385af0_19.scope = .yes ∧
    e.identity check_1a591a385af0_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1a591a385af0_19.office check_1a591a385af0_19.task = .yes ∧
    e.recorded check_1a591a385af0_19.office check_1a591a385af0_19.task = .yes ∧ routeCheck check_1a591a385af0_19.route e = .yes :=
  completed_iff check_1a591a385af0_19 e
example : tests check_1a591a385af0_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
