import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第二十四条（节选）　市、县（区）人民政府应当根据城市总体规划和环境卫生设施标准配套建设环境卫生设施。
层级履行核对
-/
def check_e7fe43f9acce_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据城市总体规划和环境卫生设施标准配套建设环境卫生设施"⟩
theorem rule_e7fe43f9acce_24 (e : Evidence) :
    review check_e7fe43f9acce_24 e = .differentLevel ↔
    (e check_e7fe43f9acce_24).area = .yes ∧ ∃ k, (e check_e7fe43f9acce_24).category = some k ∧
      k ∉ check_e7fe43f9acce_24.named := other_level_iff check_e7fe43f9acce_24 e
example : tests check_e7fe43f9acce_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第二十条（节选）　市、县（区）人民政府应当严格治理工矿企业、城镇生活、畜禽养殖、水产养殖、农业面源等污染，加快城乡雨污分流管网建设，推进污水集中处理和再生水利用，改善河道水环境质量。
层级履行核对
-/
def check_ffc351d45fd7_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "严格治理工矿企业、城镇生活、畜禽养殖、水产养殖、农业面源等污染，加快城乡雨污分流管网建设，推进污水集中处理和再生水利用，改善河道水环境质量"⟩
theorem rule_ffc351d45fd7_20 (e : Evidence) :
    review check_ffc351d45fd7_20 e = .differentLevel ↔
    (e check_ffc351d45fd7_20).area = .yes ∧ ∃ k, (e check_ffc351d45fd7_20).category = some k ∧
      k ∉ check_ffc351d45fd7_20.named := other_level_iff check_ffc351d45fd7_20 e
example : tests check_ffc351d45fd7_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第四条（节选）　市、县（区）人民政府负责组织协调、统筹推进移风易俗促进工作，建立健全移风易俗促进工作保障、监督、评价、激励等机制，将移风易俗促进工作经费列入本级财政预算。
层级职责核对
-/
def check_52b903b3ab1c_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "组织协调、统筹推进移风易俗促进工作，建立健全移风易俗促进工作保障、监督、评价、激励等机制，将移风易俗促进工作经费列入本级财政预算"⟩
theorem rule_52b903b3ab1c_4 (e : Evidence) :
    review check_52b903b3ab1c_4 e = .differentLevel ↔
    (e check_52b903b3ab1c_4).area = .yes ∧ ∃ k, (e check_52b903b3ab1c_4).category = some k ∧
      k ∉ check_52b903b3ab1c_4.named := other_level_iff check_52b903b3ab1c_4 e
example : tests check_52b903b3ab1c_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第十三条（节选）　市、县（区）人民政府应当将红色文化遗址保护列为公共文化建设的重要内容，所需经费纳入本级财政预算。
层级履行核对
-/
def check_131dc940e8c6_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将红色文化遗址保护列为公共文化建设的重要内容，所需经费纳入本级财政预算"⟩
theorem rule_131dc940e8c6_13 (e : Evidence) :
    review check_131dc940e8c6_13 e = .differentLevel ↔
    (e check_131dc940e8c6_13).area = .yes ∧ ∃ k, (e check_131dc940e8c6_13).category = some k ∧
      k ∉ check_131dc940e8c6_13.named := other_level_iff check_131dc940e8c6_13 e
example : tests check_131dc940e8c6_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
