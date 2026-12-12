import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第二十四条（节选）　市、县（区）人民政府价格主管部门应当对居家养老服务机构的服务收费进行监督管理，查处价格违法行为。
层级履行核对
-/
def check_1904fff16654_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "价格主管部门"), false, .duty, "对居家养老服务机构的服务收费进行监督管理，查处价格违法行为"⟩
theorem rule_1904fff16654_24 (e : Evidence) :
    review check_1904fff16654_24 e = .differentLevel ↔
    (e check_1904fff16654_24).area = .yes ∧ ∃ k, (e check_1904fff16654_24).category = some k ∧
      k ∉ check_1904fff16654_24.named := other_level_iff check_1904fff16654_24 e
example : tests check_1904fff16654_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第十五条（节选）　市、县（市）区人民政府应当对建筑垃圾消纳场的用地给予保障。
层级履行核对
-/
def check_307eb7b3cb39_15 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对建筑垃圾消纳场的用地给予保障"⟩
theorem rule_307eb7b3cb39_15 (e : Evidence) :
    review check_307eb7b3cb39_15 e = .differentLevel ↔
    (e check_307eb7b3cb39_15).area = .yes ∧ ∃ k, (e check_307eb7b3cb39_15).category = some k ∧
      k ∉ check_307eb7b3cb39_15.named := other_level_iff check_307eb7b3cb39_15 e
example : tests check_307eb7b3cb39_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第九条（节选）　市、县（市）区人民政府应当按照管理权限划定河道禁止采砂区和禁止采砂期，严格控制采砂区域、采砂总量和采砂区域内的采砂船舶数量。
层级履行核对
-/
def check_f9994dfa1545_9 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照管理权限划定河道禁止采砂区和禁止采砂期，严格控制采砂区域、采砂总量和采砂区域内的采砂船舶数量"⟩
theorem rule_f9994dfa1545_9 (e : Evidence) :
    review check_f9994dfa1545_9 e = .differentLevel ↔
    (e check_f9994dfa1545_9).area = .yes ∧ ∃ k, (e check_f9994dfa1545_9).category = some k ∧
      k ∉ check_f9994dfa1545_9.named := other_level_iff check_f9994dfa1545_9 e
example : tests check_f9994dfa1545_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
