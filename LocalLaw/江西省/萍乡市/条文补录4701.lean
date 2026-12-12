import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第七条（节选）　市、县（区）人民政府应当通过规划引领、政策激励、服务引导，支持企业技术创新，推动企业发挥科技创新主体作用。
层级履行核对
-/
def check_4d6c492a59f3_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "通过规划引领、政策激励、服务引导，支持企业技术创新，推动企业发挥科技创新主体作用"⟩
theorem rule_4d6c492a59f3_7 (e : Evidence) :
    review check_4d6c492a59f3_7 e = .differentLevel ↔
    (e check_4d6c492a59f3_7).area = .yes ∧ ∃ k, (e check_4d6c492a59f3_7).category = some k ∧
      k ∉ check_4d6c492a59f3_7.named := other_level_iff check_4d6c492a59f3_7 e
example : tests check_4d6c492a59f3_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第九条（节选）　市人民政府有关部门应当会同株洲市人民政府有关部门加强道路扬尘协同监管，对在两市交界处车辆未按照规定密闭运输、随意倾倒和抛撒建筑垃圾等行为开展联合整治。
层级履行核对
-/
def check_a1b2cdf143f9_9 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), false, .duty, "会同株洲市人民政府有关部门加强道路扬尘协同监管，对在两市交界处车辆未按照规定密闭运输、随意倾倒和抛撒建筑垃圾等行为开展联合整治"⟩
theorem rule_a1b2cdf143f9_9 (e : Evidence) :
    review check_a1b2cdf143f9_9 e = .differentLevel ↔
    (e check_a1b2cdf143f9_9).area = .yes ∧ ∃ k, (e check_a1b2cdf143f9_9).category = some k ∧
      k ∉ check_a1b2cdf143f9_9.named := other_level_iff check_a1b2cdf143f9_9 e
example : tests check_a1b2cdf143f9_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文节选
第十三条（节选）　市、县（区）人民政府及其有关部门应当会同株洲市同级人民政府及其有关部门依法公开萍水河—渌水流域协同保护相关信息，完善公众参与协同保护程序，为公民、法人和非法人组织参与和监督萍水河—渌水流域协同保护提供便利。
层级履行核对
-/
def check_b17670554fed_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "会同株洲市同级人民政府及其有关部门依法公开萍水河—渌水流域协同保护相关信息，完善公众参与协同保护程序，为公民、法人和非法人组织参与和监督萍水河—渌水流域协同保护提供便利"⟩
theorem rule_b17670554fed_13 (e : Evidence) :
    review check_b17670554fed_13 e = .differentLevel ↔
    (e check_b17670554fed_13).area = .yes ∧ ∃ k, (e check_b17670554fed_13).category = some k ∧
      k ∉ check_b17670554fed_13.named := other_level_iff check_b17670554fed_13 e
example : tests check_b17670554fed_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
