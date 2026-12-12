import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当按照国家、省营商环境评价体系要求，结合实际探索创新性、特色化的优化营商环境具体措施，并根据营商环境评价结果，及时调整完善优化营商环境的政策措施。
层级履行核对
-/
def check_5f37970b3d5d_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "按照国家、省营商环境评价体系要求，结合实际探索创新性、特色化的优化营商环境具体措施，并根据营商环境评价结果，及时调整完善优化营商环境的政策措施"⟩
theorem rule_5f37970b3d5d_7 (e : Evidence) :
    review check_5f37970b3d5d_7 e = .differentLevel ↔
    (e check_5f37970b3d5d_7).area = .yes ∧ ∃ k, (e check_5f37970b3d5d_7).category = some k ∧
      k ∉ check_5f37970b3d5d_7.named := other_level_iff check_5f37970b3d5d_7 e
example : tests check_5f37970b3d5d_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第三条（节选）　市、县（市、区）人民政府负责本行政区域内历史建筑的保护和监督管理工作，将历史建筑保护纳入国民经济和社会发展规划以及国土空间规划，保护经费列入本级财政预算。
层级职责核对
-/
def check_80df0ed8ef3c_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内历史建筑的保护和监督管理工作，将历史建筑保护纳入国民经济和社会发展规划以及国土空间规划，保护经费列入本级财政预算"⟩
theorem rule_80df0ed8ef3c_3 (e : Evidence) :
    review check_80df0ed8ef3c_3 e = .differentLevel ↔
    (e check_80df0ed8ef3c_3).area = .yes ∧ ∃ k, (e check_80df0ed8ef3c_3).category = some k ∧
      k ∉ check_80df0ed8ef3c_3.named := other_level_iff check_80df0ed8ef3c_3 e
example : tests check_80df0ed8ef3c_3 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第十三条（节选）　县（市、区）人民政府应当合理布局再生资源回收站点、专门收集点，公开预约联系方式，为投放体积较大的废弃物品提供便利。
层级履行核对
-/
def check_2c29fa8beeac_13 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "合理布局再生资源回收站点、专门收集点，公开预约联系方式，为投放体积较大的废弃物品提供便利"⟩
theorem rule_2c29fa8beeac_13 (e : Evidence) :
    review check_2c29fa8beeac_13 e = .differentLevel ↔
    (e check_2c29fa8beeac_13).area = .yes ∧ ∃ k, (e check_2c29fa8beeac_13).category = some k ∧
      k ∉ check_2c29fa8beeac_13.named := other_level_iff check_2c29fa8beeac_13 e
example : tests check_2c29fa8beeac_13 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
