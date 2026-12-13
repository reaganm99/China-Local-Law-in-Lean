import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十二条（节选）　县级以上人民政府应当采取措施，鼓励企业在研发、生产、经营、管理等方面应用信息技术，推动节能降耗，保护环境，提高产品质量，促进技术进步和产业升级；
层级履行核对
-/
def check_1ac8ba9c4060_22 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "采取措施，鼓励企业在研发、生产、经营、管理等方面应用信息技术，推动节能降耗，保护环境，提高产品质量，促进技术进步和产业升级"⟩
theorem rule_1ac8ba9c4060_22 (e : Evidence) :
    review check_1ac8ba9c4060_22 e = .differentLevel ↔
    (e check_1ac8ba9c4060_22).area = .yes ∧ ∃ k, (e check_1ac8ba9c4060_22).category = some k ∧
      k ∉ check_1ac8ba9c4060_22.named := other_level_iff check_1ac8ba9c4060_22 e
example : tests check_1ac8ba9c4060_22 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第八条（节选）　县级以上人民政府应当加大对农产品质量安全源头管理力度，转变发展方式，采取综合措施，加强标准化、规模化农产品生产基地建设；
层级履行核对
-/
def check_45f2a7fda67e_8 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "加大对农产品质量安全源头管理力度，转变发展方式，采取综合措施，加强标准化、规模化农产品生产基地建设"⟩
theorem rule_45f2a7fda67e_8 (e : Evidence) :
    review check_45f2a7fda67e_8 e = .differentLevel ↔
    (e check_45f2a7fda67e_8).area = .yes ∧ ∃ k, (e check_45f2a7fda67e_8).category = some k ∧
      k ∉ check_45f2a7fda67e_8.named := other_level_iff check_45f2a7fda67e_8 e
example : tests check_45f2a7fda67e_8 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门应当保障职业技能竞赛经费，积极组织开展职业技能竞赛活动，对获得中华技能大奖、全国技术能手和自治区技术能手称号的，给予奖励。
层级履行核对
-/
def check_b55d1ba6d076_48 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "保障职业技能竞赛经费，积极组织开展职业技能竞赛活动，对获得中华技能大奖、全国技术能手和自治区技术能手称号的，给予奖励"⟩
theorem rule_b55d1ba6d076_48 (e : Evidence) :
    review check_b55d1ba6d076_48 e = .differentLevel ↔
    (e check_b55d1ba6d076_48).area = .yes ∧ ∃ k, (e check_b55d1ba6d076_48).category = some k ∧
      k ∉ check_b55d1ba6d076_48.named := other_level_iff check_b55d1ba6d076_48 e
example : tests check_b55d1ba6d076_48 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十一条（节选）　县级以上人民政府应当至少每十年组织气象主管机构和有关部门开展气象灾害普查，按照气象灾害的种类进行气象灾害风险评估并建立气象灾害数据库，根据气象灾害分布情况、风险点、易发区域、主要致灾因子等因素划定气象灾害风险区域，并及时向社会公布。
层级履行核对
-/
def check_be94c747ad50_11 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "至少每十年组织气象主管机构和有关部门开展气象灾害普查，按照气象灾害的种类进行气象灾害风险评估并建立气象灾害数据库，根据气象灾害分布情况、风险点、易发区域、主要致灾因子等因素划定气象灾害风险区域，并及时向社会公布"⟩
theorem rule_be94c747ad50_11 (e : Evidence) :
    review check_be94c747ad50_11 e = .differentLevel ↔
    (e check_be94c747ad50_11).area = .yes ∧ ∃ k, (e check_be94c747ad50_11).category = some k ∧
      k ∉ check_be94c747ad50_11.named := other_level_iff check_be94c747ad50_11 e
example : tests check_be94c747ad50_11 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
