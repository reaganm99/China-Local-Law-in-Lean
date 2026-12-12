import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第十三条（节选）　市、县（市、区）人民政府应当对在寒区试车产业服务工作中作出突出贡献的单位和个人，按照有关规定给予奖励。
层级履行核对
-/
def check_886aef6abb1e_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在寒区试车产业服务工作中作出突出贡献的单位和个人，按照有关规定给予奖励"⟩
theorem rule_886aef6abb1e_13 (e : Evidence) :
    review check_886aef6abb1e_13 e = .differentLevel ↔
    (e check_886aef6abb1e_13).area = .yes ∧ ∃ k, (e check_886aef6abb1e_13).category = some k ∧
      k ∉ check_886aef6abb1e_13.named := other_level_iff check_886aef6abb1e_13 e
example : tests check_886aef6abb1e_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当统一规划设置再生资源回收经营场所。
层级履行核对
-/
def check_0667f4dd3dec_44 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统一规划设置再生资源回收经营场所"⟩
theorem rule_0667f4dd3dec_44 (e : Evidence) :
    review check_0667f4dd3dec_44 e = .differentLevel ↔
    (e check_0667f4dd3dec_44).area = .yes ∧ ∃ k, (e check_0667f4dd3dec_44).category = some k ∧
      k ∉ check_0667f4dd3dec_44.named := other_level_iff check_0667f4dd3dec_44 e
example : tests check_0667f4dd3dec_44 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第五十条（节选）　市、县（市、区）人民政府应当加快实施垃圾分类投放、收集、运输和处理。
层级履行核对
-/
def check_0667f4dd3dec_50 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快实施垃圾分类投放、收集、运输和处理"⟩
theorem rule_0667f4dd3dec_50 (e : Evidence) :
    review check_0667f4dd3dec_50 e = .differentLevel ↔
    (e check_0667f4dd3dec_50).area = .yes ∧ ∃ k, (e check_0667f4dd3dec_50).category = some k ∧
      k ∉ check_0667f4dd3dec_50.named := other_level_iff check_0667f4dd3dec_50 e
example : tests check_0667f4dd3dec_50 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
