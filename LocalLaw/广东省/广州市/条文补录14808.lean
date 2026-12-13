import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第五条（节选）　市人民政府可以根据经济社会发展的实际需要，逐步增设禁止吸烟的场所。
层级权限核对
-/
def check_6da637f67460_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据经济社会发展的实际需要，逐步增设禁止吸烟的场所"⟩
theorem rule_6da637f67460_5 (e : Evidence) :
    review check_6da637f67460_5 e = .differentLevel ↔
    (e check_6da637f67460_5).area = .yes ∧ ∃ k, (e check_6da637f67460_5).category = some k ∧
      k ∉ check_6da637f67460_5.named := other_level_iff check_6da637f67460_5 e
example : tests check_6da637f67460_5 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第二十条（节选）　市、区人民政府可以依法对电动自行车限制、禁止通行的道路作出规定。
层级权限核对
-/
def check_4d4de3aad202_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .power, "依法对电动自行车限制、禁止通行的道路作出规定"⟩
theorem rule_4d4de3aad202_20 (e : Evidence) :
    review check_4d4de3aad202_20 e = .differentLevel ↔
    (e check_4d4de3aad202_20).area = .yes ∧ ∃ k, (e check_4d4de3aad202_20).category = some k ∧
      k ∉ check_4d4de3aad202_20.named := other_level_iff check_4d4de3aad202_20 e
example : tests check_4d4de3aad202_20 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十四条（节选）　市人民政府应当将本市禁止人力三轮车、电动自行车、摩托车上道路行驶的区域向社会公告。
层级履行核对
-/
def check_670724c0a563_14 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "将本市禁止人力三轮车、电动自行车、摩托车上道路行驶的区域向社会公告"⟩
theorem rule_670724c0a563_14 (e : Evidence) :
    review check_670724c0a563_14 e = .differentLevel ↔
    (e check_670724c0a563_14).area = .yes ∧ ∃ k, (e check_670724c0a563_14).category = some k ∧
      k ∉ check_670724c0a563_14.named := other_level_iff check_670724c0a563_14 e
example : tests check_670724c0a563_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
