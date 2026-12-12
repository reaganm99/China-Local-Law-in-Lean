import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第九条（节选）　市、县（市）、区人民政府应当制定政策，推广绿色建筑，采用先进的大气污染防治技术，使用天然气、液化气以及沼气、风能、电能、太阳能等清洁能源，鼓励使用集中供热。
层级履行核对
-/
def check_9879d3c21ec6_9 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定政策，推广绿色建筑，采用先进的大气污染防治技术，使用天然气、液化气以及沼气、风能、电能、太阳能等清洁能源，鼓励使用集中供热"⟩
theorem rule_9879d3c21ec6_9 (e : Evidence) :
    review check_9879d3c21ec6_9 e = .differentLevel ↔
    (e check_9879d3c21ec6_9).area = .yes ∧ ∃ k, (e check_9879d3c21ec6_9).category = some k ∧
      k ∉ check_9879d3c21ec6_9.named := other_level_iff check_9879d3c21ec6_9 e
example : tests check_9879d3c21ec6_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第八条（节选）　市、县（市、区）人民政府应当划定湿地生态红线，建立健全生态红线管控措施，保持湿地总量，提升生态功能。
层级履行核对
-/
def check_2f7b9219ebfa_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "划定湿地生态红线，建立健全生态红线管控措施，保持湿地总量，提升生态功能"⟩
theorem rule_2f7b9219ebfa_8 (e : Evidence) :
    review check_2f7b9219ebfa_8 e = .differentLevel ↔
    (e check_2f7b9219ebfa_8).area = .yes ∧ ∃ k, (e check_2f7b9219ebfa_8).category = some k ∧
      k ∉ check_2f7b9219ebfa_8.named := other_level_iff check_2f7b9219ebfa_8 e
example : tests check_2f7b9219ebfa_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当统筹协调与湿地保护相关的基础设施和公共服务设施建设，科学、节约利用湿地资源。
层级履行核对
-/
def check_2f7b9219ebfa_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹协调与湿地保护相关的基础设施和公共服务设施建设，科学、节约利用湿地资源"⟩
theorem rule_2f7b9219ebfa_25 (e : Evidence) :
    review check_2f7b9219ebfa_25 e = .differentLevel ↔
    (e check_2f7b9219ebfa_25).area = .yes ∧ ∃ k, (e check_2f7b9219ebfa_25).category = some k ∧
      k ∉ check_2f7b9219ebfa_25.named := other_level_iff check_2f7b9219ebfa_25 e
example : tests check_2f7b9219ebfa_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当制定措施，鼓励、支持有条件的地区和单位建设集雨水窖、水池、水塘等蓄水工程，适时拦蓄雨洪水，增加有效水源。
层级履行核对
-/
def check_93431f97273a_36 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定措施，鼓励、支持有条件的地区和单位建设集雨水窖、水池、水塘等蓄水工程，适时拦蓄雨洪水，增加有效水源"⟩
theorem rule_93431f97273a_36 (e : Evidence) :
    review check_93431f97273a_36 e = .differentLevel ↔
    (e check_93431f97273a_36).area = .yes ∧ ∃ k, (e check_93431f97273a_36).category = some k ∧
      k ∉ check_93431f97273a_36.named := other_level_iff check_93431f97273a_36 e
example : tests check_93431f97273a_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
