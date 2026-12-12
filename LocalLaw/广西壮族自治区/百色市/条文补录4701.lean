import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第四条（节选）　市、县（市、区）人民政府负责领导、组织、协调开展市容和环境卫生管理工作，将市容和环境卫生管理纳入国民经济和社会发展规划，加强市容和环境卫生基础设施建设，研究解决市容和环境卫生管理中的重大事项，保障市容和环境卫生管理所需经费。
层级职责核对
-/
def check_5e148edcf900_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "领导、组织、协调开展市容和环境卫生管理工作，将市容和环境卫生管理纳入国民经济和社会发展规划，加强市容和环境卫生基础设施建设，研究解决市容和环境卫生管理中的重大事项，保障市容和环境卫生管理所需经费"⟩
theorem rule_5e148edcf900_4 (e : Evidence) :
    review check_5e148edcf900_4 e = .differentLevel ↔
    (e check_5e148edcf900_4).area = .yes ∧ ∃ k, (e check_5e148edcf900_4).category = some k ∧
      k ∉ check_5e148edcf900_4.named := other_level_iff check_5e148edcf900_4 e
example : tests check_5e148edcf900_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第三条（节选）　市、县（市、区）人民政府负责本行政区域内扬尘污染防治工作，建立健全扬尘污染防治统筹协调、资金保障、信息共享和联合防治等机制，将扬尘污染防治纳入环境保护目标责任考核。
层级职责核对
-/
def check_dda2eaa1bdba_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内扬尘污染防治工作，建立健全扬尘污染防治统筹协调、资金保障、信息共享和联合防治等机制，将扬尘污染防治纳入环境保护目标责任考核"⟩
theorem rule_dda2eaa1bdba_3 (e : Evidence) :
    review check_dda2eaa1bdba_3 e = .differentLevel ↔
    (e check_dda2eaa1bdba_3).area = .yes ∧ ∃ k, (e check_dda2eaa1bdba_3).category = some k ∧
      k ∉ check_dda2eaa1bdba_3.named := other_level_iff check_dda2eaa1bdba_3 e
example : tests check_dda2eaa1bdba_3 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第十三条（节选）　市、县（市、区）人民政府应当有计划地按照城市道路技术规范改建、拓宽城市道路及其与公路的结合部，对与城市道路平面交叉的道口、城市道路规划红线至两侧建筑物外缘之间的地面进行硬化。
层级履行核对
-/
def check_dda2eaa1bdba_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "有计划地按照城市道路技术规范改建、拓宽城市道路及其与公路的结合部，对与城市道路平面交叉的道口、城市道路规划红线至两侧建筑物外缘之间的地面进行硬化"⟩
theorem rule_dda2eaa1bdba_13 (e : Evidence) :
    review check_dda2eaa1bdba_13 e = .differentLevel ↔
    (e check_dda2eaa1bdba_13).area = .yes ∧ ∃ k, (e check_dda2eaa1bdba_13).category = some k ∧
      k ∉ check_dda2eaa1bdba_13.named := other_level_iff check_dda2eaa1bdba_13 e
example : tests check_dda2eaa1bdba_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
