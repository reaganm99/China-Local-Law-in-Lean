import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当安排历史建筑保护经费，主要用于历史建筑的维护、修缮和奖励、补助。
层级履行核对
-/
def check_7f35c026810a_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "安排历史建筑保护经费，主要用于历史建筑的维护、修缮和奖励、补助"⟩
theorem rule_7f35c026810a_23 (e : Evidence) :
    review check_7f35c026810a_23 e = .differentLevel ↔
    (e check_7f35c026810a_23).area = .yes ∧ ∃ k, (e check_7f35c026810a_23).category = some k ∧
      k ∉ check_7f35c026810a_23.named := other_level_iff check_7f35c026810a_23 e
example : tests check_7f35c026810a_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第十一条（节选）　市、县（市）人民政府应当制定和实施公共交通发展规划，优先发展公共交通。
层级履行核对
-/
def check_b8255bb92e67_11 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "制定和实施公共交通发展规划，优先发展公共交通"⟩
theorem rule_b8255bb92e67_11 (e : Evidence) :
    review check_b8255bb92e67_11 e = .differentLevel ↔
    (e check_b8255bb92e67_11).area = .yes ∧ ∃ k, (e check_b8255bb92e67_11).category = some k ∧
      k ∉ check_b8255bb92e67_11.named := other_level_iff check_b8255bb92e67_11 e
example : tests check_b8255bb92e67_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第十三条（节选）　市、县（市、区）人民政府应当对城区支路、小街、窄巷等容易引起交通拥堵的路段进行改造、连通，完善道路微循环交通网络。
层级履行核对
-/
def check_b8255bb92e67_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对城区支路、小街、窄巷等容易引起交通拥堵的路段进行改造、连通，完善道路微循环交通网络"⟩
theorem rule_b8255bb92e67_13 (e : Evidence) :
    review check_b8255bb92e67_13 e = .differentLevel ↔
    (e check_b8255bb92e67_13).area = .yes ∧ ∃ k, (e check_b8255bb92e67_13).category = some k ∧
      k ∉ check_b8255bb92e67_13.named := other_level_iff check_b8255bb92e67_13 e
example : tests check_b8255bb92e67_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第三十二条（节选）　市、县（市、区）人民政府[及]{.mark}有关部门应当指导、帮助受禁食野生动物规定影响的单位和个人调整、转变生产经营活动，在就业培训、社会保障、融资、税收等方面予以支持。
层级履行核对
-/
def check_d3719e2a9378_32 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "[及]{.mark}有关部门"), false, .duty, "指导、帮助受禁食野生动物规定影响的单位和个人调整、转变生产经营活动，在就业培训、社会保障、融资、税收等方面予以支持"⟩
theorem rule_d3719e2a9378_32 (e : Evidence) :
    review check_d3719e2a9378_32 e = .differentLevel ↔
    (e check_d3719e2a9378_32).area = .yes ∧ ∃ k, (e check_d3719e2a9378_32).category = some k ∧
      k ∉ check_d3719e2a9378_32.named := other_level_iff check_d3719e2a9378_32 e
example : tests check_d3719e2a9378_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
