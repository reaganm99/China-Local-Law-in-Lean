import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十二条（节选）　市人民政府应当挖掘利用关中平原城市群历史文化资源优势，加强丝绸之路、秦岭古道、秦驰道等历史文化遗产价值研究和宣传推广，推动西安城墙、西汉帝陵等申报世界文化遗产。
层级履行核对
-/
def check_d27836e9ba4b_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "挖掘利用关中平原城市群历史文化资源优势，加强丝绸之路、秦岭古道、秦驰道等历史文化遗产价值研究和宣传推广，推动西安城墙、西汉帝陵等申报世界文化遗产"⟩
theorem rule_d27836e9ba4b_12 (e : Evidence) :
    review check_d27836e9ba4b_12 e = .differentLevel ↔
    (e check_d27836e9ba4b_12).area = .yes ∧ ∃ k, (e check_d27836e9ba4b_12).category = some k ∧
      k ∉ check_d27836e9ba4b_12.named := other_level_iff check_d27836e9ba4b_12 e
example : tests check_d27836e9ba4b_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第五条（节选）　市、区、县人民政府应当根据本地经济社会发展的实际，在城市总体规划、镇总体规划中合理确定城市、镇的发展规模、步骤和建设标准；
层级履行核对
-/
def check_c9ea1e6622f2_5 : Rule :=
  ⟨"市、区、县人民政府", [.city, .county, .district], none, false, .duty, "根据本地经济社会发展的实际，在城市总体规划、镇总体规划中合理确定城市、镇的发展规模、步骤和建设标准"⟩
theorem rule_c9ea1e6622f2_5 (e : Evidence) :
    review check_c9ea1e6622f2_5 e = .differentLevel ↔
    (e check_c9ea1e6622f2_5).area = .yes ∧ ∃ k, (e check_c9ea1e6622f2_5).category = some k ∧
      k ∉ check_c9ea1e6622f2_5.named := other_level_iff check_c9ea1e6622f2_5 e
example : tests check_c9ea1e6622f2_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十一条（节选）　市、区、县人民政府劳动和社会保障行政部门应当会同同级工会、外商投资企业和私人投资企业方面代表，建立劳动关系三方协商机制，共同研究解决企业劳动关系方面的重大问题，促进企业劳动关系的和谐稳定。
层级履行核对
-/
def check_8c883f548e4a_31 : Rule :=
  ⟨"市、区、县人民政府", [.city, .county, .district], (some "劳动和社会保障行政部门"), false, .duty, "会同同级工会、外商投资企业和私人投资企业方面代表，建立劳动关系三方协商机制，共同研究解决企业劳动关系方面的重大问题，促进企业劳动关系的和谐稳定"⟩
theorem rule_8c883f548e4a_31 (e : Evidence) :
    review check_8c883f548e4a_31 e = .differentLevel ↔
    (e check_8c883f548e4a_31).area = .yes ∧ ∃ k, (e check_8c883f548e4a_31).category = some k ∧
      k ∉ check_8c883f548e4a_31.named := other_level_iff check_8c883f548e4a_31 e
example : tests check_8c883f548e4a_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第四十四条（节选）　市人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_ae33cec9d551_44 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_ae33cec9d551_44 (e : Evidence) :
    review check_ae33cec9d551_44 e = .differentLevel ↔
    (e check_ae33cec9d551_44).area = .yes ∧ ∃ k, (e check_ae33cec9d551_44).category = some k ∧
      k ∉ check_ae33cec9d551_44.named := other_level_iff check_ae33cec9d551_44 e
example : tests check_ae33cec9d551_44 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第十三条（节选）　市、区、县人民政府应当在城镇显著位置、人员密集场所设立气象灾害预警信号播发设施。
层级履行核对
-/
def check_d54a50f9525d_13 : Rule :=
  ⟨"市、区、县人民政府", [.city, .county, .district], none, false, .duty, "在城镇显著位置、人员密集场所设立气象灾害预警信号播发设施"⟩
theorem rule_d54a50f9525d_13 (e : Evidence) :
    review check_d54a50f9525d_13 e = .differentLevel ↔
    (e check_d54a50f9525d_13).area = .yes ∧ ∃ k, (e check_d54a50f9525d_13).category = some k ∧
      k ∉ check_d54a50f9525d_13.named := other_level_iff check_d54a50f9525d_13 e
example : tests check_d54a50f9525d_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第三条（节选）　市、区、县人民政府应当根据国民经济和社会发展规划，优化和调整经济结构，积极培植税源，加强税收征管，促进经济可持续发展。
层级履行核对
-/
def check_a364d2d0eba5_3 : Rule :=
  ⟨"市、区、县人民政府", [.city, .county, .district], none, false, .duty, "根据国民经济和社会发展规划，优化和调整经济结构，积极培植税源，加强税收征管，促进经济可持续发展"⟩
theorem rule_a364d2d0eba5_3 (e : Evidence) :
    review check_a364d2d0eba5_3 e = .differentLevel ↔
    (e check_a364d2d0eba5_3).area = .yes ∧ ∃ k, (e check_a364d2d0eba5_3).category = some k ∧
      k ∉ check_a364d2d0eba5_3.named := other_level_iff check_a364d2d0eba5_3 e
example : tests check_a364d2d0eba5_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
