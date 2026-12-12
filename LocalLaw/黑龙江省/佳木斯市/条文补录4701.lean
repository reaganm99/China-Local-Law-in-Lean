import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第十九条（节选）　市、县（市、区）人民政府应当科学规划早市、夜市、临时摊区或其他形式的露天市场，完善配套设施，引导农产品、日用小商品经营者进入指定或划定的经营场所规范有序从事经营活动。
层级履行核对
-/
def check_a084b2183d8e_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "科学规划早市、夜市、临时摊区或其他形式的露天市场，完善配套设施，引导农产品、日用小商品经营者进入指定或划定的经营场所规范有序从事经营活动"⟩
theorem rule_a084b2183d8e_19 (e : Evidence) :
    review check_a084b2183d8e_19 e = .differentLevel ↔
    (e check_a084b2183d8e_19).area = .yes ∧ ∃ k, (e check_a084b2183d8e_19).category = some k ∧
      k ∉ check_a084b2183d8e_19.named := other_level_iff check_a084b2183d8e_19 e
example : tests check_a084b2183d8e_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当投资和鼓励社会资本建设苗圃、花圃、草圃等生产绿地，培育和驯化适宜北方城市绿化的特色苗木和花草。
层级履行核对
-/
def check_ef3f9f89286a_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "投资和鼓励社会资本建设苗圃、花圃、草圃等生产绿地，培育和驯化适宜北方城市绿化的特色苗木和花草"⟩
theorem rule_ef3f9f89286a_23 (e : Evidence) :
    review check_ef3f9f89286a_23 e = .differentLevel ↔
    (e check_ef3f9f89286a_23).area = .yes ∧ ∃ k, (e check_ef3f9f89286a_23).category = some k ∧
      k ∉ check_ef3f9f89286a_23.named := other_level_iff check_ef3f9f89286a_23 e
example : tests check_ef3f9f89286a_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第十八条（节选）　市、县（市、区）人民政府应当在人员密集的公共场所设立展示和纪念设施，宣传道德模范、身边好人、见义勇为人员等模范人物和先进事迹。
层级履行核对
-/
def check_13543cb89a2a_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在人员密集的公共场所设立展示和纪念设施，宣传道德模范、身边好人、见义勇为人员等模范人物和先进事迹"⟩
theorem rule_13543cb89a2a_18 (e : Evidence) :
    review check_13543cb89a2a_18 e = .differentLevel ↔
    (e check_13543cb89a2a_18).area = .yes ∧ ∃ k, (e check_13543cb89a2a_18).category = some k ∧
      k ∉ check_13543cb89a2a_18.named := other_level_iff check_13543cb89a2a_18 e
example : tests check_13543cb89a2a_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当对文明行为促进工作中表现突出的组织和个人给予表彰奖励，对生活有困难的文明行为先进人物给予优先帮扶。
层级履行核对
-/
def check_13543cb89a2a_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对文明行为促进工作中表现突出的组织和个人给予表彰奖励，对生活有困难的文明行为先进人物给予优先帮扶"⟩
theorem rule_13543cb89a2a_19 (e : Evidence) :
    review check_13543cb89a2a_19 e = .differentLevel ↔
    (e check_13543cb89a2a_19).area = .yes ∧ ∃ k, (e check_13543cb89a2a_19).category = some k ∧
      k ∉ check_13543cb89a2a_19.named := other_level_iff check_13543cb89a2a_19 e
example : tests check_13543cb89a2a_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第六十三条（节选）　市、县（市）区人民政府负责制定经营收益补贴、财政资金补贴等方面的扶持政策，引导物业服务企业为老旧小区提供物业服务。
层级职责核对
-/
def check_1e496df3e292_63 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "制定经营收益补贴、财政资金补贴等方面的扶持政策，引导物业服务企业为老旧小区提供物业服务"⟩
theorem rule_1e496df3e292_63 (e : Evidence) :
    review check_1e496df3e292_63 e = .differentLevel ↔
    (e check_1e496df3e292_63).area = .yes ∧ ∃ k, (e check_1e496df3e292_63).category = some k ∧
      k ∉ check_1e496df3e292_63.named := other_level_iff check_1e496df3e292_63 e
example : tests check_1e496df3e292_63 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
