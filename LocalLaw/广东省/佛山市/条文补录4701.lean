import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第十八条（节选）　市、区人民政府应当规范和优化市场主体数据信息报送管理，通过数字化手段实现有关数据信息在主管部门之间的共享，避免向市场主体重复收集数据信息。
层级履行核对
-/
def check_72e00d8bb50e_18 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "规范和优化市场主体数据信息报送管理，通过数字化手段实现有关数据信息在主管部门之间的共享，避免向市场主体重复收集数据信息"⟩
theorem rule_72e00d8bb50e_18 (e : Evidence) :
    review check_72e00d8bb50e_18 e = .differentLevel ↔
    (e check_72e00d8bb50e_18).area = .yes ∧ ∃ k, (e check_72e00d8bb50e_18).category = some k ∧
      k ∉ check_72e00d8bb50e_18.named := other_level_iff check_72e00d8bb50e_18 e
example : tests check_72e00d8bb50e_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第七条（节选）　市、区人民政府文化广电旅游体育部门应当在非物质文化遗产专家库中，建立具有较高餐饮理论水平、丰富实践经验和良好职业道德的广府菜相关非物质文化遗产项目专家组；
层级履行核对
-/
def check_f4ce1ba99966_7 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "文化广电旅游体育部门"), false, .duty, "在非物质文化遗产专家库中，建立具有较高餐饮理论水平、丰富实践经验和良好职业道德的广府菜相关非物质文化遗产项目专家组"⟩
theorem rule_f4ce1ba99966_7 (e : Evidence) :
    review check_f4ce1ba99966_7 e = .differentLevel ↔
    (e check_f4ce1ba99966_7).area = .yes ∧ ∃ k, (e check_f4ce1ba99966_7).category = some k ∧
      k ∉ check_f4ce1ba99966_7.named := other_level_iff check_f4ce1ba99966_7 e
example : tests check_f4ce1ba99966_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十条（节选）　市、区人民政府应当运用信息化手段建立完善残疾人统计调查制度，通过大数据分析、人工智能等方式定期开展残疾人状况的统计调查和分析，建立完善残疾人状况监测信息网络平台，加强残疾人各类信息的收集和动态监测，按年度向社会公布残疾人口变动等主要信息和数据。
层级履行核对
-/
def check_ad368ed28607_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "运用信息化手段建立完善残疾人统计调查制度，通过大数据分析、人工智能等方式定期开展残疾人状况的统计调查和分析，建立完善残疾人状况监测信息网络平台，加强残疾人各类信息的收集和动态监测，按年度向社会公布残疾人口变动等主要信息和数据"⟩
theorem rule_ad368ed28607_10 (e : Evidence) :
    review check_ad368ed28607_10 e = .differentLevel ↔
    (e check_ad368ed28607_10).area = .yes ∧ ∃ k, (e check_ad368ed28607_10).category = some k ∧
      k ∉ check_ad368ed28607_10.named := other_level_iff check_ad368ed28607_10 e
example : tests check_ad368ed28607_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十条（节选）　区人民政府教育部门应当会同卫生健康、民政等部门以及残疾人联合会，对本行政区域内的义务教育适龄残疾儿童、少年进行入学前登记，全面掌握本行政区域内义务教育适龄残疾儿童、少年的数量和残疾情况；
层级履行核对
-/
def check_ad368ed28607_20 : Rule :=
  ⟨"区人民政府", [.district], (some "教育部门"), false, .duty, "会同卫生健康、民政等部门以及残疾人联合会，对本行政区域内的义务教育适龄残疾儿童、少年进行入学前登记，全面掌握本行政区域内义务教育适龄残疾儿童、少年的数量和残疾情况"⟩
theorem rule_ad368ed28607_20 (e : Evidence) :
    review check_ad368ed28607_20 e = .differentLevel ↔
    (e check_ad368ed28607_20).area = .yes ∧ ∃ k, (e check_ad368ed28607_20).category = some k ∧
      k ∉ check_ad368ed28607_20.named := other_level_iff check_ad368ed28607_20 e
example : tests check_ad368ed28607_20 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
