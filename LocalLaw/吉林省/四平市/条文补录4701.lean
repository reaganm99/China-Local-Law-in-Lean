import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第三条（节选）　市、区人民政府应当确定环境卫生主管部门，具体负责城市环境卫生管理工作。
层级履行核对
-/
def check_9322af48ef0a_3 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "确定环境卫生主管部门，具体负责城市环境卫生管理工作"⟩
theorem rule_9322af48ef0a_3 (e : Evidence) :
    review check_9322af48ef0a_3 e = .differentLevel ↔
    (e check_9322af48ef0a_3).area = .yes ∧ ∃ k, (e check_9322af48ef0a_3).category = some k ∧
      k ∉ check_9322af48ef0a_3.named := other_level_iff check_9322af48ef0a_3 e
example : tests check_9322af48ef0a_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第六条（节选）　市、县（市）区人民政府应当逐步加大财政投入，推广政府和社会资本合作模式建设公共停车场。
层级履行核对
-/
def check_c5f4d9d4e108_6 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "逐步加大财政投入，推广政府和社会资本合作模式建设公共停车场"⟩
theorem rule_c5f4d9d4e108_6 (e : Evidence) :
    review check_c5f4d9d4e108_6 e = .differentLevel ↔
    (e check_c5f4d9d4e108_6).area = .yes ∧ ∃ k, (e check_c5f4d9d4e108_6).category = some k ∧
      k ∉ check_c5f4d9d4e108_6.named := other_level_iff check_c5f4d9d4e108_6 e
example : tests check_c5f4d9d4e108_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第五条（节选）　市、县（市）区人民政府应当重点保护和利用新民主主义革命以来，中国共产党团结带领各族人民进行革命建设进程中，在本市行政区域内留存下来的旧址、遗址、遗迹、实物和纪念设施等红色文化遗产。
层级履行核对
-/
def check_acbcc32b65b7_5 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "重点保护和利用新民主主义革命以来，中国共产党团结带领各族人民进行革命建设进程中，在本市行政区域内留存下来的旧址、遗址、遗迹、实物和纪念设施等红色文化遗产"⟩
theorem rule_acbcc32b65b7_5 (e : Evidence) :
    review check_acbcc32b65b7_5 e = .differentLevel ↔
    (e check_acbcc32b65b7_5).area = .yes ∧ ∃ k, (e check_acbcc32b65b7_5).category = some k ∧
      k ∉ check_acbcc32b65b7_5.named := other_level_iff check_acbcc32b65b7_5 e
example : tests check_acbcc32b65b7_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
