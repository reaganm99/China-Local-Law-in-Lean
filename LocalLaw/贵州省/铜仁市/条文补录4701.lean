import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第十三条（节选）　区人民政府应当按照管辖权限依法确定责任单位，与责任单位签订山体保护责任书，明确其山体保护责任。
层级履行核对
-/
def check_aa4f062b9e25_13 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "按照管辖权限依法确定责任单位，与责任单位签订山体保护责任书，明确其山体保护责任"⟩
theorem rule_aa4f062b9e25_13 (e : Evidence) :
    review check_aa4f062b9e25_13 e = .differentLevel ↔
    (e check_aa4f062b9e25_13).area = .yes ∧ ∃ k, (e check_aa4f062b9e25_13).category = some k ∧
      k ∉ check_aa4f062b9e25_13.named := other_level_iff check_aa4f062b9e25_13 e
example : tests check_aa4f062b9e25_13 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第十条（节选）　县级人民政府文化主管部门应当对列入保护名录的红色遗址遗迹建立电子档案数据库，载明红色遗址遗迹的名称、地址、类型、权属、历史价值、保护范围及建设控制地带等内容。
层级履行核对
-/
def check_810167d00c5b_10 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "文化主管部门"), false, .duty, "对列入保护名录的红色遗址遗迹建立电子档案数据库，载明红色遗址遗迹的名称、地址、类型、权属、历史价值、保护范围及建设控制地带等内容"⟩
theorem rule_810167d00c5b_10 (e : Evidence) :
    review check_810167d00c5b_10 e = .differentLevel ↔
    (e check_810167d00c5b_10).area = .yes ∧ ∃ k, (e check_810167d00c5b_10).category = some k ∧
      k ∉ check_810167d00c5b_10.named := other_level_iff check_810167d00c5b_10 e
example : tests check_810167d00c5b_10 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第七条（节选）　县级人民政府负责组织认定本级非物质文化遗产代表性项目，建立本级非物质文化遗产代表性项目名录，并向社会公布。
层级职责核对
-/
def check_98f66b22d8a6_7 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .assignment, "组织认定本级非物质文化遗产代表性项目，建立本级非物质文化遗产代表性项目名录，并向社会公布"⟩
theorem rule_98f66b22d8a6_7 (e : Evidence) :
    review check_98f66b22d8a6_7 e = .differentLevel ↔
    (e check_98f66b22d8a6_7).area = .yes ∧ ∃ k, (e check_98f66b22d8a6_7).category = some k ∧
      k ∉ check_98f66b22d8a6_7.named := other_level_iff check_98f66b22d8a6_7 e
example : tests check_98f66b22d8a6_7 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
