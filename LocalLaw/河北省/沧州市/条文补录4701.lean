import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第十二条（节选）　市、县级人民政府交通运输主管部门应当通过与城市公共汽车客运经营企业签订运营服务协议等方式，明确城市公共交通运营服务有关标准、规范、要求以及运营服务质量评价等事项。
层级履行核对
-/
def check_d18274ccfc10_12 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "交通运输主管部门"), false, .duty, "通过与城市公共汽车客运经营企业签订运营服务协议等方式，明确城市公共交通运营服务有关标准、规范、要求以及运营服务质量评价等事项"⟩
theorem rule_d18274ccfc10_12 (e : Evidence) :
    review check_d18274ccfc10_12 e = .differentLevel ↔
    (e check_d18274ccfc10_12).area = .yes ∧ ∃ k, (e check_d18274ccfc10_12).category = some k ∧
      k ∉ check_d18274ccfc10_12.named := other_level_iff check_d18274ccfc10_12 e
example : tests check_d18274ccfc10_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十五条（节选）　市、县（市、区）人民政府应当结合本地城市水系、道路建设、公园绿地、生态修复等建设，因地制宜、因形就势的建设城市绿道绿廊和生态防护林。
层级履行核对
-/
def check_aa8f62a46f6d_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合本地城市水系、道路建设、公园绿地、生态修复等建设，因地制宜、因形就势的建设城市绿道绿廊和生态防护林"⟩
theorem rule_aa8f62a46f6d_15 (e : Evidence) :
    review check_aa8f62a46f6d_15 e = .differentLevel ↔
    (e check_aa8f62a46f6d_15).area = .yes ∧ ∃ k, (e check_aa8f62a46f6d_15).category = some k ∧
      k ∉ check_aa8f62a46f6d_15.named := other_level_iff check_aa8f62a46f6d_15 e
example : tests check_aa8f62a46f6d_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第二十六条（节选）　市、县级人民政府应当将爱国卫生工作列入重要议事日程，完善目标管理责任制，实行属地管理和分级管理。
层级履行核对
-/
def check_bb1eab8ac1fa_26 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将爱国卫生工作列入重要议事日程，完善目标管理责任制，实行属地管理和分级管理"⟩
theorem rule_bb1eab8ac1fa_26 (e : Evidence) :
    review check_bb1eab8ac1fa_26 e = .differentLevel ↔
    (e check_bb1eab8ac1fa_26).area = .yes ∧ ∃ k, (e check_bb1eab8ac1fa_26).category = some k ∧
      k ∉ check_bb1eab8ac1fa_26.named := other_level_iff check_bb1eab8ac1fa_26 e
example : tests check_bb1eab8ac1fa_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
