import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第五条（节选）　市、区（市）人民政府有关部门应当对社会投资的小型低风险新建、改扩建项目发布统一的企业开工条件，在确保安全前提下，企业取得用地、满足开工条件并作出相关承诺后，直接发放相关证书，项目即可开工。
层级履行核对
-/
def check_cb71a0211777_5 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), false, .duty, "对社会投资的小型低风险新建、改扩建项目发布统一的企业开工条件，在确保安全前提下，企业取得用地、满足开工条件并作出相关承诺后，直接发放相关证书，项目即可开工"⟩
theorem rule_cb71a0211777_5 (e : Evidence) :
    review check_cb71a0211777_5 e = .differentLevel ↔
    (e check_cb71a0211777_5).area = .yes ∧ ∃ k, (e check_cb71a0211777_5).category = some k ∧
      k ∉ check_cb71a0211777_5.named := other_level_iff check_cb71a0211777_5 e
example : tests check_cb71a0211777_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第六条（节选）　市、区（市）人民政府有关部门应当实行公共资源交易目录管理。
层级履行核对
-/
def check_cb71a0211777_6 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), false, .duty, "实行公共资源交易目录管理"⟩
theorem rule_cb71a0211777_6 (e : Evidence) :
    review check_cb71a0211777_6 e = .differentLevel ↔
    (e check_cb71a0211777_6).area = .yes ∧ ∃ k, (e check_cb71a0211777_6).category = some k ∧
      k ∉ check_cb71a0211777_6.named := other_level_iff check_cb71a0211777_6 e
example : tests check_cb71a0211777_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第七条（节选）　市、区（市）人民政府应当引导和支持社会团体、个人参与智慧城市建设。
层级履行核对
-/
def check_bc6261e59dc5_7 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "引导和支持社会团体、个人参与智慧城市建设"⟩
theorem rule_bc6261e59dc5_7 (e : Evidence) :
    review check_bc6261e59dc5_7 e = .differentLevel ↔
    (e check_bc6261e59dc5_7).area = .yes ∧ ∃ k, (e check_bc6261e59dc5_7).category = some k ∧
      k ∉ check_bc6261e59dc5_7.named := other_level_iff check_bc6261e59dc5_7 e
example : tests check_bc6261e59dc5_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十三条（节选）　市、区（市）人民政府应当加快信息基础设施的建设、改造、配套和完善。
层级履行核对
-/
def check_bc6261e59dc5_13 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "加快信息基础设施的建设、改造、配套和完善"⟩
theorem rule_bc6261e59dc5_13 (e : Evidence) :
    review check_bc6261e59dc5_13 e = .differentLevel ↔
    (e check_bc6261e59dc5_13).area = .yes ∧ ∃ k, (e check_bc6261e59dc5_13).category = some k ∧
      k ∉ check_bc6261e59dc5_13.named := other_level_iff check_bc6261e59dc5_13 e
example : tests check_bc6261e59dc5_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第十七条（节选）　市、区（市）人民政府应当保障有关部门运行维护海绵城市设施的相关费用。
层级履行核对
-/
def check_d0f5bd8db979_17 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "保障有关部门运行维护海绵城市设施的相关费用"⟩
theorem rule_d0f5bd8db979_17 (e : Evidence) :
    review check_d0f5bd8db979_17 e = .differentLevel ↔
    (e check_d0f5bd8db979_17).area = .yes ∧ ∃ k, (e check_d0f5bd8db979_17).category = some k ∧
      k ∉ check_d0f5bd8db979_17.named := other_level_iff check_d0f5bd8db979_17 e
example : tests check_d0f5bd8db979_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第四条（节选）　市、区（市）人民政府应当将耕地污染防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告，并将发生的重大耕地污染事件及处置情况及时向本级人民代表大会常务委员会报告，依法接受监督。
层级履行核对
-/
def check_b9c1d544fdb0_4 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "将耕地污染防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告，并将发生的重大耕地污染事件及处置情况及时向本级人民代表大会常务委员会报告，依法接受监督"⟩
theorem rule_b9c1d544fdb0_4 (e : Evidence) :
    review check_b9c1d544fdb0_4 e = .differentLevel ↔
    (e check_b9c1d544fdb0_4).area = .yes ∧ ∃ k, (e check_b9c1d544fdb0_4).category = some k ∧
      k ∉ check_b9c1d544fdb0_4.named := other_level_iff check_b9c1d544fdb0_4 e
example : tests check_b9c1d544fdb0_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
