import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第十四条（节选）　市人民政府可以根据需要，组织有关部门和机构开展海上联合执法。
层级权限核对
-/
def check_461eca087b79_14 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据需要，组织有关部门和机构开展海上联合执法"⟩
theorem rule_461eca087b79_14 (e : Evidence) :
    review check_461eca087b79_14 e = .differentLevel ↔
    (e check_461eca087b79_14).area = .yes ∧ ∃ k, (e check_461eca087b79_14).category = some k ∧
      k ∉ check_461eca087b79_14.named := other_level_iff check_461eca087b79_14 e
example : tests check_461eca087b79_14 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第六条（节选）　市人民政府应当大力开展节约用水和保护水资源宣传教育，推进节水型社会建设，增强全民的水资源节约与保护意识。
层级履行核对
-/
def check_625b6affa2c4_6 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "大力开展节约用水和保护水资源宣传教育，推进节水型社会建设，增强全民的水资源节约与保护意识"⟩
theorem rule_625b6affa2c4_6 (e : Evidence) :
    review check_625b6affa2c4_6 e = .differentLevel ↔
    (e check_625b6affa2c4_6).area = .yes ∧ ∃ k, (e check_625b6affa2c4_6).category = some k ∧
      k ∉ check_625b6affa2c4_6.named := other_level_iff check_625b6affa2c4_6 e
example : tests check_625b6affa2c4_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第十八条（节选）　市人民政府水行政主管部门应当对污水集中处理设施的出水水质和水量进行监督检查。
层级履行核对
-/
def check_625b6affa2c4_18 : Rule :=
  ⟨"市人民政府", [.city], (some "水行政主管部门"), false, .duty, "对污水集中处理设施的出水水质和水量进行监督检查"⟩
theorem rule_625b6affa2c4_18 (e : Evidence) :
    review check_625b6affa2c4_18 e = .differentLevel ↔
    (e check_625b6affa2c4_18).area = .yes ∧ ∃ k, (e check_625b6affa2c4_18).category = some k ∧
      k ∉ check_625b6affa2c4_18.named := other_level_iff check_625b6affa2c4_18 e
example : tests check_625b6affa2c4_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
