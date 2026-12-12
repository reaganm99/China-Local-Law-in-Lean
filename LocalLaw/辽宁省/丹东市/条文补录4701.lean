import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十六条（节选）　市、县（市、区）人民政府应当健全家庭养老支持政策，鼓励家庭成员与老年人共同生活或者就近居住，并通过免费培训等形式普及照料失能、失智等老年人的护理知识和技能。
层级履行核对
-/
def check_76b65bc62918_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "健全家庭养老支持政策，鼓励家庭成员与老年人共同生活或者就近居住，并通过免费培训等形式普及照料失能、失智等老年人的护理知识和技能"⟩
theorem rule_76b65bc62918_16 (e : Evidence) :
    review check_76b65bc62918_16 e = .differentLevel ↔
    (e check_76b65bc62918_16).area = .yes ∧ ∃ k, (e check_76b65bc62918_16).category = some k ∧
      k ∉ check_76b65bc62918_16.named := other_level_iff check_76b65bc62918_16 e
example : tests check_76b65bc62918_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第二十一条（节选）　市、县（市、区）人民政府和有关部门应当运用互联网、物联网等技术手段，发展区域养老联合体，联系居家社区养老服务专业组织、企业、志愿者等为老年人提供居家社区养老服务，使社区文化、体育、教育等公共服务设施的功能相衔接，组织开展适合老年人的群众性文化、体育、娱乐等活动，丰富老年人的精神文化生活。
层级履行核对
-/
def check_76b65bc62918_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "运用互联网、物联网等技术手段，发展区域养老联合体，联系居家社区养老服务专业组织、企业、志愿者等为老年人提供居家社区养老服务，使社区文化、体育、教育等公共服务设施的功能相衔接，组织开展适合老年人的群众性文化、体育、娱乐等活动，丰富老年人的精神文化生活"⟩
theorem rule_76b65bc62918_21 (e : Evidence) :
    review check_76b65bc62918_21 e = .differentLevel ↔
    (e check_76b65bc62918_21).area = .yes ∧ ∃ k, (e check_76b65bc62918_21).category = some k ∧
      k ∉ check_76b65bc62918_21.named := other_level_iff check_76b65bc62918_21 e
example : tests check_76b65bc62918_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十七条（节选）　市人民政府应当将本级留成用于社会福利事业的彩票公益金中百分之五十五以上的资金用于支持发展养老服务；
层级履行核对
-/
def check_76b65bc62918_47 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "将本级留成用于社会福利事业的彩票公益金中百分之五十五以上的资金用于支持发展养老服务"⟩
theorem rule_76b65bc62918_47 (e : Evidence) :
    review check_76b65bc62918_47 e = .differentLevel ↔
    (e check_76b65bc62918_47).area = .yes ∧ ∃ k, (e check_76b65bc62918_47).category = some k ∧
      k ∉ check_76b65bc62918_47.named := other_level_iff check_76b65bc62918_47 e
example : tests check_76b65bc62918_47 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第十三条（节选）　市人民政府应当制定和公布农村垃圾的分类处理实施意见。
层级履行核对
-/
def check_78f27b9850b9_13 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "制定和公布农村垃圾的分类处理实施意见"⟩
theorem rule_78f27b9850b9_13 (e : Evidence) :
    review check_78f27b9850b9_13 e = .differentLevel ↔
    (e check_78f27b9850b9_13).area = .yes ∧ ∃ k, (e check_78f27b9850b9_13).category = some k ∧
      k ∉ check_78f27b9850b9_13.named := other_level_iff check_78f27b9850b9_13 e
example : tests check_78f27b9850b9_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第三十二条（节选）　市、县人民政府应当建立城市居民供热救助资金，专项用于城市低保户、低保边缘户和其他困难居民的热费补贴。
层级履行核对
-/
def check_428261599381_32 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "建立城市居民供热救助资金，专项用于城市低保户、低保边缘户和其他困难居民的热费补贴"⟩
theorem rule_428261599381_32 (e : Evidence) :
    review check_428261599381_32 e = .differentLevel ↔
    (e check_428261599381_32).area = .yes ∧ ∃ k, (e check_428261599381_32).category = some k ∧
      k ∉ check_428261599381_32.named := other_level_iff check_428261599381_32 e
example : tests check_428261599381_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第三十三条（节选）　市、县（市、区）人民政府及其有关部门应当建设和完善公共秩序、环境卫生、交通出行、文化体育、公益宣传、无障碍环境等公共服务设施，为推进文明行为促进工作提供保障。
层级履行核对
-/
def check_2de90f02b8fc_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "建设和完善公共秩序、环境卫生、交通出行、文化体育、公益宣传、无障碍环境等公共服务设施，为推进文明行为促进工作提供保障"⟩
theorem rule_2de90f02b8fc_33 (e : Evidence) :
    review check_2de90f02b8fc_33 e = .differentLevel ↔
    (e check_2de90f02b8fc_33).area = .yes ∧ ∃ k, (e check_2de90f02b8fc_33).category = some k ∧
      k ∉ check_2de90f02b8fc_33.named := other_level_iff check_2de90f02b8fc_33 e
example : tests check_2de90f02b8fc_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第四条（节选）　县（市）区人民政府负责统筹协调和组织实施本行政区域内停车设施的规划、建设、管理和机动车的停放管理，推进机动车停放区域治理。
层级职责核对
-/
def check_29cafb5215a4_4 : Rule :=
  ⟨"县（市）区人民政府", [.countyCity, .county, .district], none, false, .assignment, "统筹协调和组织实施本行政区域内停车设施的规划、建设、管理和机动车的停放管理，推进机动车停放区域治理"⟩
theorem rule_29cafb5215a4_4 (e : Evidence) :
    review check_29cafb5215a4_4 e = .differentLevel ↔
    (e check_29cafb5215a4_4).area = .yes ∧ ∃ k, (e check_29cafb5215a4_4).category = some k ∧
      k ∉ check_29cafb5215a4_4.named := other_level_iff check_29cafb5215a4_4 e
example : tests check_29cafb5215a4_4 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十二条（节选）　市、县（市、区）人民政府应当根据上一级人民政府气象灾害防御规划，结合本地气象灾害特点，编制本行政区域的气象灾害防御规划。
层级履行核对
-/
def check_a57559c58517_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据上一级人民政府气象灾害防御规划，结合本地气象灾害特点，编制本行政区域的气象灾害防御规划"⟩
theorem rule_a57559c58517_12 (e : Evidence) :
    review check_a57559c58517_12 e = .differentLevel ↔
    (e check_a57559c58517_12).area = .yes ∧ ∃ k, (e check_a57559c58517_12).category = some k ∧
      k ∉ check_a57559c58517_12.named := other_level_iff check_a57559c58517_12 e
example : tests check_a57559c58517_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第三十一条（节选）　市、县（市、区）人民政府及有关部门应当依据当地风能、太阳能可利用程度和资源区划，做好气候资源利用工作。
层级履行核对
-/
def check_a57559c58517_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依据当地风能、太阳能可利用程度和资源区划，做好气候资源利用工作"⟩
theorem rule_a57559c58517_31 (e : Evidence) :
    review check_a57559c58517_31 e = .differentLevel ↔
    (e check_a57559c58517_31).area = .yes ∧ ∃ k, (e check_a57559c58517_31).category = some k ∧
      k ∉ check_a57559c58517_31.named := other_level_iff check_a57559c58517_31 e
example : tests check_a57559c58517_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内红色资源保护利用工作，将红色资源保护利用纳入国土空间规划、国民经济和社会发展规划及相关专项规划，编制红色资源保护利用专项规划，建立与红色资源保护利用工作相适应的经费保障机制。
层级职责核对
-/
def check_c4f8dae6f95c_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内红色资源保护利用工作，将红色资源保护利用纳入国土空间规划、国民经济和社会发展规划及相关专项规划，编制红色资源保护利用专项规划，建立与红色资源保护利用工作相适应的经费保障机制"⟩
theorem rule_c4f8dae6f95c_5 (e : Evidence) :
    review check_c4f8dae6f95c_5 e = .differentLevel ↔
    (e check_c4f8dae6f95c_5).area = .yes ∧ ∃ k, (e check_c4f8dae6f95c_5).category = some k ∧
      k ∉ check_c4f8dae6f95c_5.named := other_level_iff check_c4f8dae6f95c_5 e
example : tests check_c4f8dae6f95c_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第十九条（节选）　市、县（市、区）人民政府有关部门应当通过多种形式对丹东草莓种植者开展专业技术、政策法规等方面的培训，提高丹东草莓种植者的技能和素质。
层级履行核对
-/
def check_b7136f5f1f43_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "通过多种形式对丹东草莓种植者开展专业技术、政策法规等方面的培训，提高丹东草莓种植者的技能和素质"⟩
theorem rule_b7136f5f1f43_19 (e : Evidence) :
    review check_b7136f5f1f43_19 e = .differentLevel ↔
    (e check_b7136f5f1f43_19).area = .yes ∧ ∃ k, (e check_b7136f5f1f43_19).category = some k ∧
      k ∉ check_b7136f5f1f43_19.named := other_level_iff check_b7136f5f1f43_19 e
example : tests check_b7136f5f1f43_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
