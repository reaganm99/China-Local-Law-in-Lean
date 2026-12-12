import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第十九条（节选）　市、县（区）人民政府应当设立供热政策性补贴资金，列入同级本年度财政预算，专项用于气温异常条件下延长供热期限、供热系统节能和环保改造、老旧住宅小区供热设施改造、困难群体供热补贴以及能源价格有较大涨幅等。
层级履行核对
-/
def check_f61ebcd47d51_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "设立供热政策性补贴资金，列入同级本年度财政预算，专项用于气温异常条件下延长供热期限、供热系统节能和环保改造、老旧住宅小区供热设施改造、困难群体供热补贴以及能源价格有较大涨幅等"⟩
theorem rule_f61ebcd47d51_19 (e : Evidence) :
    review check_f61ebcd47d51_19 e = .differentLevel ↔
    (e check_f61ebcd47d51_19).area = .yes ∧ ∃ k, (e check_f61ebcd47d51_19).category = some k ∧
      k ∉ check_f61ebcd47d51_19.named := other_level_iff check_f61ebcd47d51_19 e
example : tests check_f61ebcd47d51_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第二十条（节选）　市、县人民政府应当优化营商环境，鼓励金融机构开发保护岷县当归产业发展的金融产品，支持岷县当归生产经营者依法参加政策性保险或者商业保险，支持社会资本投资，促进岷县当归产业发展壮大。
层级履行核对
-/
def check_4ea9200a929a_20 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "优化营商环境，鼓励金融机构开发保护岷县当归产业发展的金融产品，支持岷县当归生产经营者依法参加政策性保险或者商业保险，支持社会资本投资，促进岷县当归产业发展壮大"⟩
theorem rule_4ea9200a929a_20 (e : Evidence) :
    review check_4ea9200a929a_20 e = .differentLevel ↔
    (e check_4ea9200a929a_20).area = .yes ∧ ∃ k, (e check_4ea9200a929a_20).category = some k ∧
      k ∉ check_4ea9200a929a_20.named := other_level_iff check_4ea9200a929a_20 e
example : tests check_4ea9200a929a_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第二十八条（节选）　市、县（区）人民政府应当利用具备条件的不可移动红色资源建立爱国主义教育基地，鼓励和支持有关单位依托红色资源建立教育培训等基地，组织开展爱国主义和革命传统教育。
层级履行核对
-/
def check_36b7e20ad8e0_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "利用具备条件的不可移动红色资源建立爱国主义教育基地，鼓励和支持有关单位依托红色资源建立教育培训等基地，组织开展爱国主义和革命传统教育"⟩
theorem rule_36b7e20ad8e0_28 (e : Evidence) :
    review check_36b7e20ad8e0_28 e = .differentLevel ↔
    (e check_36b7e20ad8e0_28).area = .yes ∧ ∃ k, (e check_36b7e20ad8e0_28).category = some k ∧
      k ∉ check_36b7e20ad8e0_28.named := other_level_iff check_36b7e20ad8e0_28 e
example : tests check_36b7e20ad8e0_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
