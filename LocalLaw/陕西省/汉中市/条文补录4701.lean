import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第五十一条（节选）　市、县（区）人民政府可以结合实际，对物业服务管理活动制定规范性文件，并按规定报同级人大常委会备案。
层级权限核对
-/
def check_6e1c84881818_51 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "结合实际，对物业服务管理活动制定规范性文件，并按规定报同级人大常委会备案"⟩
theorem rule_6e1c84881818_51 (e : Evidence) :
    review check_6e1c84881818_51 e = .differentLevel ↔
    (e check_6e1c84881818_51).area = .yes ∧ ∃ k, (e check_6e1c84881818_51).category = some k ∧
      k ∉ check_6e1c84881818_51.named := other_level_iff check_6e1c84881818_51 e
example : tests check_6e1c84881818_51 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第十七条（节选）　市、县（区）人民政府应当坚持水质保护优先，依法规范渔业养殖、包装饮用水、亲水旅游、水电能源、航运等涉水产业发展，合理利用汉江流域水资源，促进绿色循环产业发展。
层级履行核对
-/
def check_119ab8d99c60_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持水质保护优先，依法规范渔业养殖、包装饮用水、亲水旅游、水电能源、航运等涉水产业发展，合理利用汉江流域水资源，促进绿色循环产业发展"⟩
theorem rule_119ab8d99c60_17 (e : Evidence) :
    review check_119ab8d99c60_17 e = .differentLevel ↔
    (e check_119ab8d99c60_17).area = .yes ∧ ∃ k, (e check_119ab8d99c60_17).category = some k ∧
      k ∉ check_119ab8d99c60_17.named := other_level_iff check_119ab8d99c60_17 e
example : tests check_119ab8d99c60_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第十六条（节选）　市、县（区）人民政府应当高度重视藤编产业发展，建立健全协调推进机制。
层级履行核对
-/
def check_b990a0f55b61_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "高度重视藤编产业发展，建立健全协调推进机制"⟩
theorem rule_b990a0f55b61_16 (e : Evidence) :
    review check_b990a0f55b61_16 e = .differentLevel ↔
    (e check_b990a0f55b61_16).area = .yes ∧ ∃ k, (e check_b990a0f55b61_16).category = some k ∧
      k ∉ check_b990a0f55b61_16.named := other_level_iff check_b990a0f55b61_16 e
example : tests check_b990a0f55b61_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
