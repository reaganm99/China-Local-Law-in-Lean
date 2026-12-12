import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十一条（节选）　市人民政府应当建立和公布历史建筑、工业遗产名录。
层级履行核对
-/
def check_ece0151f5db6_31 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "建立和公布历史建筑、工业遗产名录"⟩
theorem rule_ece0151f5db6_31 (e : Evidence) :
    review check_ece0151f5db6_31 e = .differentLevel ↔
    (e check_ece0151f5db6_31).area = .yes ∧ ∃ k, (e check_ece0151f5db6_31).category = some k ∧
      k ∉ check_ece0151f5db6_31.named := other_level_iff check_ece0151f5db6_31 e
example : tests check_ece0151f5db6_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第二十九条（节选）　市人民政府应当对因水资源缺乏导致功能退化的城中草原湿地，采取措施，通过恢复自然水系或者人工调水等措施及时进行补水，恢复湿地功能。
层级履行核对
-/
def check_36e36358ffd1_29 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "对因水资源缺乏导致功能退化的城中草原湿地，采取措施，通过恢复自然水系或者人工调水等措施及时进行补水，恢复湿地功能"⟩
theorem rule_36e36358ffd1_29 (e : Evidence) :
    review check_36e36358ffd1_29 e = .differentLevel ↔
    (e check_36e36358ffd1_29).area = .yes ∧ ∃ k, (e check_36e36358ffd1_29).category = some k ∧
      k ∉ check_36e36358ffd1_29.named := other_level_iff check_36e36358ffd1_29 e
example : tests check_36e36358ffd1_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
