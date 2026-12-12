import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第三十一条（节选）　市、区人民政府应当对合理利用非物质文化遗产代表性项目的单位予以扶持。
层级履行核对
-/
def check_6327cbbf263b_31 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对合理利用非物质文化遗产代表性项目的单位予以扶持"⟩
theorem rule_6327cbbf263b_31 (e : Evidence) :
    review check_6327cbbf263b_31 e = .differentLevel ↔
    (e check_6327cbbf263b_31).area = .yes ∧ ∃ k, (e check_6327cbbf263b_31).category = some k ∧
      k ∉ check_6327cbbf263b_31.named := other_level_iff check_6327cbbf263b_31 e
example : tests check_6327cbbf263b_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当鼓励、支持与保护区有关的科学技术研究与推广应用。
层级履行核对
-/
def check_6c24c17b7428_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "鼓励、支持与保护区有关的科学技术研究与推广应用"⟩
theorem rule_6c24c17b7428_6 (e : Evidence) :
    review check_6c24c17b7428_6 e = .differentLevel ↔
    (e check_6c24c17b7428_6).area = .yes ∧ ∃ k, (e check_6c24c17b7428_6).category = some k ∧
      k ∉ check_6c24c17b7428_6.named := other_level_iff check_6c24c17b7428_6 e
example : tests check_6c24c17b7428_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第五条（节选）　乡镇人民政府应当成立村民住房建设管理议事机构，组织实施村庄规划编制、管理工作，研究、审议规范村民住房建设管理的各项措施。
层级履行核对
-/
def check_381442d90b91_5 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "成立村民住房建设管理议事机构，组织实施村庄规划编制、管理工作，研究、审议规范村民住房建设管理的各项措施"⟩
theorem rule_381442d90b91_5 (e : Evidence) :
    review check_381442d90b91_5 e = .differentLevel ↔
    (e check_381442d90b91_5).area = .yes ∧ ∃ k, (e check_381442d90b91_5).category = some k ∧
      k ∉ check_381442d90b91_5.named := other_level_iff check_381442d90b91_5 e
example : tests check_381442d90b91_5 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第九条（节选）　市、县（市、区）人民政府应当将扬尘污染防治应急措施纳入重污染天气应急预案，依据重污染天气预警等级及时启动应急预案。
层级履行核对
-/
def check_0aa6eda68f80_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将扬尘污染防治应急措施纳入重污染天气应急预案，依据重污染天气预警等级及时启动应急预案"⟩
theorem rule_0aa6eda68f80_9 (e : Evidence) :
    review check_0aa6eda68f80_9 e = .differentLevel ↔
    (e check_0aa6eda68f80_9).area = .yes ∧ ∃ k, (e check_0aa6eda68f80_9).category = some k ∧
      k ∉ check_0aa6eda68f80_9.named := other_level_iff check_0aa6eda68f80_9 e
example : tests check_0aa6eda68f80_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第三条（节选）　市人民政府应当将铁山水库饮用水水源保护目标完成情况作为对铁山水库饮用水水源地县和乡（镇）人民政府及其负责人考核评价的重要内容。
层级履行核对
-/
def check_827314f744c9_3 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "将铁山水库饮用水水源保护目标完成情况作为对铁山水库饮用水水源地县和乡（镇）人民政府及其负责人考核评价的重要内容"⟩
theorem rule_827314f744c9_3 (e : Evidence) :
    review check_827314f744c9_3 e = .differentLevel ↔
    (e check_827314f744c9_3).area = .yes ∧ ∃ k, (e check_827314f744c9_3).category = some k ∧
      k ∉ check_827314f744c9_3.named := other_level_iff check_827314f744c9_3 e
example : tests check_827314f744c9_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
