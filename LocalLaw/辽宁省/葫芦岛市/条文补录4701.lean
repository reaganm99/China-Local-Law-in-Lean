import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四十条（节选）　市、县（市）区人民政府应当建立城市居民供热救助资金，专项用于城市低保户、低收入家庭和其他困难居民的热费补贴。
层级履行核对
-/
def check_f36863c622a0_40 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立城市居民供热救助资金，专项用于城市低保户、低收入家庭和其他困难居民的热费补贴"⟩
theorem rule_f36863c622a0_40 (e : Evidence) :
    review check_f36863c622a0_40 e = .differentLevel ↔
    (e check_f36863c622a0_40).area = .yes ∧ ∃ k, (e check_f36863c622a0_40).category = some k ∧
      k ∉ check_f36863c622a0_40.named := other_level_iff check_f36863c622a0_40 e
example : tests check_f36863c622a0_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第十条（节选）　市、县（市）人民政府应当将停车设施建设用地纳入年度建设用地供应计划，依法采取划拨、出让或者租赁等方式供应。
层级履行核对
-/
def check_5ddcb8b48d9d_10 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "将停车设施建设用地纳入年度建设用地供应计划，依法采取划拨、出让或者租赁等方式供应"⟩
theorem rule_5ddcb8b48d9d_10 (e : Evidence) :
    review check_5ddcb8b48d9d_10 e = .differentLevel ↔
    (e check_5ddcb8b48d9d_10).area = .yes ∧ ∃ k, (e check_5ddcb8b48d9d_10).category = some k ∧
      k ∉ check_5ddcb8b48d9d_10.named := other_level_iff check_5ddcb8b48d9d_10 e
example : tests check_5ddcb8b48d9d_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
