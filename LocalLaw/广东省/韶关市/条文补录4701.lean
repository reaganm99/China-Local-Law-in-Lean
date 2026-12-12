import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第二十四条（节选）　市、县（市、区）人民政府住房城乡建设主管部门应当重视传统建筑人才队伍建设，会同人力资源社会保障部门开展传统建筑工匠的教育培训，为传承和发展传统村落特色建筑文化和传统建筑技术提供可持续的人才支撑。
层级履行核对
-/
def check_da5f5b2408cd_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "住房城乡建设主管部门"), false, .duty, "重视传统建筑人才队伍建设，会同人力资源社会保障部门开展传统建筑工匠的教育培训，为传承和发展传统村落特色建筑文化和传统建筑技术提供可持续的人才支撑"⟩
theorem rule_da5f5b2408cd_24 (e : Evidence) :
    review check_da5f5b2408cd_24 e = .differentLevel ↔
    (e check_da5f5b2408cd_24).area = .yes ∧ ∃ k, (e check_da5f5b2408cd_24).category = some k ∧
      k ∉ check_da5f5b2408cd_24.named := other_level_iff check_da5f5b2408cd_24 e
example : tests check_da5f5b2408cd_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第十五条（节选）　市、县（市、区）人民政府城市园林绿化主管部门应当在城市绿地内设置显著标识，注明绿地名称、养护级别、管理责任人和管理规定等内容。
层级履行核对
-/
def check_381d4f5ef043_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "城市园林绿化主管部门"), false, .duty, "在城市绿地内设置显著标识，注明绿地名称、养护级别、管理责任人和管理规定等内容"⟩
theorem rule_381d4f5ef043_15 (e : Evidence) :
    review check_381d4f5ef043_15 e = .differentLevel ↔
    (e check_381d4f5ef043_15).area = .yes ∧ ∃ k, (e check_381d4f5ef043_15).category = some k ∧
      k ∉ check_381d4f5ef043_15.named := other_level_iff check_381d4f5ef043_15 e
example : tests check_381d4f5ef043_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第二十六条（节选）　市、县（市、区）人民政府城市园林绿化主管部门应当在城市绿地内划出禁止犬类动物活动范围，并设置警示标识。
层级履行核对
-/
def check_381d4f5ef043_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "城市园林绿化主管部门"), false, .duty, "在城市绿地内划出禁止犬类动物活动范围，并设置警示标识"⟩
theorem rule_381d4f5ef043_26 (e : Evidence) :
    review check_381d4f5ef043_26 e = .differentLevel ↔
    (e check_381d4f5ef043_26).area = .yes ∧ ∃ k, (e check_381d4f5ef043_26).category = some k ∧
      k ∉ check_381d4f5ef043_26.named := other_level_iff check_381d4f5ef043_26 e
example : tests check_381d4f5ef043_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照燃气发展规划，逐步提高城镇民用、商用管道燃气使用率和乡村管道燃气覆盖率。
层级履行核对
-/
def check_696130ab9e2d_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照燃气发展规划，逐步提高城镇民用、商用管道燃气使用率和乡村管道燃气覆盖率"⟩
theorem rule_696130ab9e2d_10 (e : Evidence) :
    review check_696130ab9e2d_10 e = .differentLevel ↔
    (e check_696130ab9e2d_10).area = .yes ∧ ∃ k, (e check_696130ab9e2d_10).category = some k ∧
      k ∉ check_696130ab9e2d_10.named := other_level_iff check_696130ab9e2d_10 e
example : tests check_696130ab9e2d_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当利用报刊、广播、电视、网络等新闻媒体加强红色资源保护工作的宣传。
层级履行核对
-/
def check_6ed8869a1378_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "利用报刊、广播、电视、网络等新闻媒体加强红色资源保护工作的宣传"⟩
theorem rule_6ed8869a1378_8 (e : Evidence) :
    review check_6ed8869a1378_8 e = .differentLevel ↔
    (e check_6ed8869a1378_8).area = .yes ∧ ∃ k, (e check_6ed8869a1378_8).category = some k ∧
      k ∉ check_6ed8869a1378_8.named := other_level_iff check_6ed8869a1378_8 e
example : tests check_6ed8869a1378_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
