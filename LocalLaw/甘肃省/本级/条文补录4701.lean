import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第四十三条（节选）　县（市、区）人民政府教育行政部门应当均衡配置本地区学校师资力量，组织校长、教师的培训和流动。
层级履行核对
-/
def check_94d3dd12bdde_43 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "教育行政部门"), false, .duty, "均衡配置本地区学校师资力量，组织校长、教师的培训和流动"⟩
theorem rule_94d3dd12bdde_43 (e : Evidence) :
    review check_94d3dd12bdde_43 e = .differentLevel ↔
    (e check_94d3dd12bdde_43).area = .yes ∧ ∃ k, (e check_94d3dd12bdde_43).category = some k ∧
      k ∉ check_94d3dd12bdde_43.named := other_level_iff check_94d3dd12bdde_43 e
example : tests check_94d3dd12bdde_43 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第五十条（节选）　县级以上人民政府应当加快建立以城带乡、整体推进、城乡一体、均衡发展的义务教育发展机制，深化县域内城乡义务教育一体化改革，将农民工随迁子女义务教育纳入当地教育发展规划和财政保障范畴，落实城乡义务教育经费保障机制，巩固提升农村中小学生入学率，做好控辍保学工作，推进县域内义务教育发展基本均衡。
层级履行核对
-/
def check_27fb002d2d23_50 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "加快建立以城带乡、整体推进、城乡一体、均衡发展的义务教育发展机制，深化县域内城乡义务教育一体化改革，将农民工随迁子女义务教育纳入当地教育发展规划和财政保障范畴，落实城乡义务教育经费保障机制，巩固提升农村中小学生入学率，做好控辍保学工作，推进县域内义务教育发展基本均衡"⟩
theorem rule_27fb002d2d23_50 (e : Evidence) :
    review check_27fb002d2d23_50 e = .differentLevel ↔
    (e check_27fb002d2d23_50).area = .yes ∧ ∃ k, (e check_27fb002d2d23_50).category = some k ∧
      k ∉ check_27fb002d2d23_50.named := other_level_iff check_27fb002d2d23_50 e
example : tests check_27fb002d2d23_50 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第十七条（节选）　省人民政府市场监督管理部门负责全省产品质量监督抽查工作，组织实施本级监督抽查，汇总、分析全省的监督抽查信息。
层级职责核对
-/
def check_23e5babcda3f_17 : Rule :=
  ⟨"省人民政府", [.province], (some "市场监督管理部门"), false, .assignment, "全省产品质量监督抽查工作，组织实施本级监督抽查，汇总、分析全省的监督抽查信息"⟩
theorem rule_23e5babcda3f_17 (e : Evidence) :
    review check_23e5babcda3f_17 e = .differentLevel ↔
    (e check_23e5babcda3f_17).area = .yes ∧ ∃ k, (e check_23e5babcda3f_17).category = some k ∧
      k ∉ check_23e5babcda3f_17.named := other_level_iff check_23e5babcda3f_17 e
example : tests check_23e5babcda3f_17 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第二十七条（节选）　县级以上人民政府应当深化投资审批制度改革，精简审批要件，简化技术审查事项，严格控制增设或者变相增设审批环节；
层级履行核对
-/
def check_b04f1925291a_27 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "深化投资审批制度改革，精简审批要件，简化技术审查事项，严格控制增设或者变相增设审批环节"⟩
theorem rule_b04f1925291a_27 (e : Evidence) :
    review check_b04f1925291a_27 e = .differentLevel ↔
    (e check_b04f1925291a_27).area = .yes ∧ ∃ k, (e check_b04f1925291a_27).category = some k ∧
      k ∉ check_b04f1925291a_27.named := other_level_iff check_b04f1925291a_27 e
example : tests check_b04f1925291a_27 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第三十六条（节选）　乡（镇）人民政府可以结合农村最低生活保障、政府购买公益性岗位等实际情况，建立相对稳定的群众性养护组织或者采取个人、家庭分段承包等方式，对乡道、村道实施日常养护。
层级权限核对
-/
def check_85b302223cfa_36 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .power, "结合农村最低生活保障、政府购买公益性岗位等实际情况，建立相对稳定的群众性养护组织或者采取个人、家庭分段承包等方式，对乡道、村道实施日常养护"⟩
theorem rule_85b302223cfa_36 (e : Evidence) :
    review check_85b302223cfa_36 e = .differentLevel ↔
    (e check_85b302223cfa_36).area = .yes ∧ ∃ k, (e check_85b302223cfa_36).category = some k ∧
      k ∉ check_85b302223cfa_36.named := other_level_iff check_85b302223cfa_36 e
example : tests check_85b302223cfa_36 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第十二条（节选）　县级以上人民政府人社行政部门负责农村劳动力转移就业技能培训政策的制定和组织实施，并制定农民教育培训专职教师职称评定的优惠政策。
层级职责核对
-/
def check_5eb2087f7e16_12 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "人社行政部门"), false, .assignment, "农村劳动力转移就业技能培训政策的制定和组织实施，并制定农民教育培训专职教师职称评定的优惠政策"⟩
theorem rule_5eb2087f7e16_12 (e : Evidence) :
    review check_5eb2087f7e16_12 e = .differentLevel ↔
    (e check_5eb2087f7e16_12).area = .yes ∧ ∃ k, (e check_5eb2087f7e16_12).category = some k ∧
      k ∉ check_5eb2087f7e16_12.named := other_level_iff check_5eb2087f7e16_12 e
example : tests check_5eb2087f7e16_12 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第十六条（节选）　县级以上人民政府有关部门应当根据农民教育培训规划和年度计划，结合地方实际，制定农民教育培训扶持办法；
层级履行核对
-/
def check_5eb2087f7e16_16 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), false, .duty, "根据农民教育培训规划和年度计划，结合地方实际，制定农民教育培训扶持办法"⟩
theorem rule_5eb2087f7e16_16 (e : Evidence) :
    review check_5eb2087f7e16_16 e = .differentLevel ↔
    (e check_5eb2087f7e16_16).area = .yes ∧ ∃ k, (e check_5eb2087f7e16_16).category = some k ∧
      k ∉ check_5eb2087f7e16_16.named := other_level_iff check_5eb2087f7e16_16 e
example : tests check_5eb2087f7e16_16 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第四条（节选）　县级以上人民政府负责见义勇为人员的奖励和保障工作，建立健全政府及其相关部门与同级见义勇为工作机构间的协调配合机制，将见义勇为奖励和保障经费纳入本级财政预算。
层级职责核对
-/
def check_17d1838a5481_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "见义勇为人员的奖励和保障工作，建立健全政府及其相关部门与同级见义勇为工作机构间的协调配合机制，将见义勇为奖励和保障经费纳入本级财政预算"⟩
theorem rule_17d1838a5481_4 (e : Evidence) :
    review check_17d1838a5481_4 e = .differentLevel ↔
    (e check_17d1838a5481_4).area = .yes ∧ ∃ k, (e check_17d1838a5481_4).category = some k ∧
      k ∉ check_17d1838a5481_4.named := other_level_iff check_17d1838a5481_4 e
example : tests check_17d1838a5481_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第六条（节选）　县级以上人民政府负责本行政区域的未成年人保护工作，将未成年人保护工作纳入国民经济和社会发展规划及年度计划，相关经费列入本级财政预算。
层级职责核对
-/
def check_48f5db816f89_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域的未成年人保护工作，将未成年人保护工作纳入国民经济和社会发展规划及年度计划，相关经费列入本级财政预算"⟩
theorem rule_48f5db816f89_6 (e : Evidence) :
    review check_48f5db816f89_6 e = .differentLevel ↔
    (e check_48f5db816f89_6).area = .yes ∧ ∃ k, (e check_48f5db816f89_6).category = some k ∧
      k ∉ check_48f5db816f89_6.named := other_level_iff check_48f5db816f89_6 e
example : tests check_48f5db816f89_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第三十条（节选）　县级以上人民政府林业草原主管部门可以依法委托符合法定条件的自然保护地管理机构，在其管辖范围内对破坏湿地的行为实施行政处罚。
层级权限核对
-/
def check_33c0bf768101_30 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业草原主管部门"), false, .power, "依法委托符合法定条件的自然保护地管理机构，在其管辖范围内对破坏湿地的行为实施行政处罚"⟩
theorem rule_33c0bf768101_30 (e : Evidence) :
    review check_33c0bf768101_30 e = .differentLevel ↔
    (e check_33c0bf768101_30).area = .yes ∧ ∃ k, (e check_33c0bf768101_30).category = some k ∧
      k ∉ check_33c0bf768101_30.named := other_level_iff check_33c0bf768101_30 e
example : tests check_33c0bf768101_30 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第二十七条（节选）　县级人民政府及其有关部门应当在居民委员会、村民委员会和有关单位建立信息报告员制度。
层级履行核对
-/
def check_3d2631f4608e_27 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "有关部门"), true, .duty, "在居民委员会、村民委员会和有关单位建立信息报告员制度"⟩
theorem rule_3d2631f4608e_27 (e : Evidence) :
    review check_3d2631f4608e_27 e = .differentLevel ↔
    (e check_3d2631f4608e_27).area = .yes ∧ ∃ k, (e check_3d2631f4608e_27).category = some k ∧
      k ∉ check_3d2631f4608e_27.named := other_level_iff check_3d2631f4608e_27 e
example : tests check_3d2631f4608e_27 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第二十一条（节选）　县级以上人民政府野生动物保护主管部门可以依法委托符合法定条件的野生动物保护管理机构或者自然保护区管理机构，在其管辖范围内对违反野生动物及其栖息地保护的行为实施行政处罚。
层级权限核对
-/
def check_32cd9c7b7453_21 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "野生动物保护主管部门"), false, .power, "依法委托符合法定条件的野生动物保护管理机构或者自然保护区管理机构，在其管辖范围内对违反野生动物及其栖息地保护的行为实施行政处罚"⟩
theorem rule_32cd9c7b7453_21 (e : Evidence) :
    review check_32cd9c7b7453_21 e = .differentLevel ↔
    (e check_32cd9c7b7453_21).area = .yes ∧ ∃ k, (e check_32cd9c7b7453_21).category = some k ∧
      k ∉ check_32cd9c7b7453_21.named := other_level_iff check_32cd9c7b7453_21 e
example : tests check_32cd9c7b7453_21 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第四条（节选）　县级以上人民政府负责本行政区域废旧农膜的污染防治，实行废旧农膜回收利用污染防治环境保护目标责任制，将废旧农膜回收利用所需经费纳入本级财政预算，加强废旧农膜回收利用体系建设，扶持企业、其他组织和个人回收利用废旧农膜。
层级职责核对
-/
def check_ca489e241d4b_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域废旧农膜的污染防治，实行废旧农膜回收利用污染防治环境保护目标责任制，将废旧农膜回收利用所需经费纳入本级财政预算，加强废旧农膜回收利用体系建设，扶持企业、其他组织和个人回收利用废旧农膜"⟩
theorem rule_ca489e241d4b_4 (e : Evidence) :
    review check_ca489e241d4b_4 e = .differentLevel ↔
    (e check_ca489e241d4b_4).area = .yes ∧ ∃ k, (e check_ca489e241d4b_4).category = some k ∧
      k ∉ check_ca489e241d4b_4.named := other_level_iff check_ca489e241d4b_4 e
example : tests check_ca489e241d4b_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第三十一条（节选）　县级以上人民政府应当根据开发区类型、规模等优化开发区政务服务中心设置模式；
层级履行核对
-/
def check_a2f21c192f35_31 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "根据开发区类型、规模等优化开发区政务服务中心设置模式"⟩
theorem rule_a2f21c192f35_31 (e : Evidence) :
    review check_a2f21c192f35_31 e = .differentLevel ↔
    (e check_a2f21c192f35_31).area = .yes ∧ ∃ k, (e check_a2f21c192f35_31).category = some k ∧
      k ∉ check_a2f21c192f35_31.named := other_level_iff check_a2f21c192f35_31 e
example : tests check_a2f21c192f35_31 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门可以通过产业政策支持、政府资金扶持、激励性措施鼓励、产学研用合作促进、典型示范带动等方式，在数据资源丰富、市场需求大的行业和领域，加快建设布局数据应用场景，带动数据要素高质量供给、合规高效流通，推动数据应用创新和产业融合发展。
层级权限核对
-/
def check_178da1c14f8d_32 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .power, "通过产业政策支持、政府资金扶持、激励性措施鼓励、产学研用合作促进、典型示范带动等方式，在数据资源丰富、市场需求大的行业和领域，加快建设布局数据应用场景，带动数据要素高质量供给、合规高效流通，推动数据应用创新和产业融合发展"⟩
theorem rule_178da1c14f8d_32 (e : Evidence) :
    review check_178da1c14f8d_32 e = .differentLevel ↔
    (e check_178da1c14f8d_32).area = .yes ∧ ∃ k, (e check_178da1c14f8d_32).category = some k ∧
      k ∉ check_178da1c14f8d_32.named := other_level_iff check_178da1c14f8d_32 e
example : tests check_178da1c14f8d_32 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .empowered, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第四十二条（节选）　县级以上人民政府和有关部门应当组织和扶持盲文读物、盲人有声读物及其他残疾人读物的编写和出版，根据盲人的实际需要，在公共图书馆设立盲文读物、盲人有声读物图书室；
层级履行核对
-/
def check_f9605f80d088_42 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "组织和扶持盲文读物、盲人有声读物及其他残疾人读物的编写和出版，根据盲人的实际需要，在公共图书馆设立盲文读物、盲人有声读物图书室"⟩
theorem rule_f9605f80d088_42 (e : Evidence) :
    review check_f9605f80d088_42 e = .differentLevel ↔
    (e check_f9605f80d088_42).area = .yes ∧ ∃ k, (e check_f9605f80d088_42).category = some k ∧
      k ∉ check_f9605f80d088_42.named := other_level_iff check_f9605f80d088_42 e
example : tests check_f9605f80d088_42 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第五条（节选）　县级以上人民政府价格主管部门负责本行政区域内涉案财物价格认定工作的指导、协调和认定行为的监督管理，健全对价格认定机构人员的管理、考核制度，受理举报和投诉。
层级职责核对
-/
def check_1aced5cf45ae_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "价格主管部门"), false, .assignment, "本行政区域内涉案财物价格认定工作的指导、协调和认定行为的监督管理，健全对价格认定机构人员的管理、考核制度，受理举报和投诉"⟩
theorem rule_1aced5cf45ae_5 (e : Evidence) :
    review check_1aced5cf45ae_5 e = .differentLevel ↔
    (e check_1aced5cf45ae_5).area = .yes ∧ ∃ k, (e check_1aced5cf45ae_5).category = some k ∧
      k ∉ check_1aced5cf45ae_5.named := other_level_iff check_1aced5cf45ae_5 e
example : tests check_1aced5cf45ae_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第十一条（节选）　县级以上人民政府应当保护本行政区域内具有高自然价值、功能价值、经济价值、文化价值的典型生态系统，加强对祁连山冰川与水源涵养区、黄土高原水土保持区、河西走廊荒漠绿洲、陇南亚热带森林、黄河干支流湿地和候鸟迁徙通道等区域的生态空间管控，根据不同类型生态空间保护区域的主导生态功能，实行分类分级保护和差别化管理。
层级履行核对
-/
def check_85c5596222b0_11 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "保护本行政区域内具有高自然价值、功能价值、经济价值、文化价值的典型生态系统，加强对祁连山冰川与水源涵养区、黄土高原水土保持区、河西走廊荒漠绿洲、陇南亚热带森林、黄河干支流湿地和候鸟迁徙通道等区域的生态空间管控，根据不同类型生态空间保护区域的主导生态功能，实行分类分级保护和差别化管理"⟩
theorem rule_85c5596222b0_11 (e : Evidence) :
    review check_85c5596222b0_11 e = .differentLevel ↔
    (e check_85c5596222b0_11).area = .yes ∧ ∃ k, (e check_85c5596222b0_11).category = some k ∧
      k ∉ check_85c5596222b0_11.named := other_level_iff check_85c5596222b0_11 e
example : tests check_85c5596222b0_11 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第十一条（节选）　省人民政府水行政主管部门负责流域水资源的统一调度，组织流域内市、县（区）人民政府水行政主管部门，根据批准的水量分配方案和年度预测来水量，制定水资源调度方案和年度水资源调度计划，并组织实施。
层级职责核对
-/
def check_ae6cbba6408a_11 : Rule :=
  ⟨"省人民政府", [.province], (some "水行政主管部门"), false, .assignment, "流域水资源的统一调度，组织流域内市、县（区）人民政府水行政主管部门，根据批准的水量分配方案和年度预测来水量，制定水资源调度方案和年度水资源调度计划，并组织实施"⟩
theorem rule_ae6cbba6408a_11 (e : Evidence) :
    review check_ae6cbba6408a_11 e = .differentLevel ↔
    (e check_ae6cbba6408a_11).area = .yes ∧ ∃ k, (e check_ae6cbba6408a_11).category = some k ∧
      k ∉ check_ae6cbba6408a_11.named := other_level_iff check_ae6cbba6408a_11 e
example : tests check_ae6cbba6408a_11 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第六条（节选）　县级以上人民政府负责老龄工作的机构，负责组织、协调、指导、督促有关部门做好老年人权益保障工作。
层级职责核对
-/
def check_7f384622ee36_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "老龄工作的机构，负责组织、协调、指导、督促有关部门做好老年人权益保障工作"⟩
theorem rule_7f384622ee36_6 (e : Evidence) :
    review check_7f384622ee36_6 e = .differentLevel ↔
    (e check_7f384622ee36_6).area = .yes ∧ ∃ k, (e check_7f384622ee36_6).category = some k ∧
      k ∉ check_7f384622ee36_6.named := other_level_iff check_7f384622ee36_6 e
example : tests check_7f384622ee36_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第五条（节选）　县级以上人民政府发展改革行政主管部门应当严格按照法律、法规的规定，开展自然保护区实验区内项目的审批、核准、备案、节能审查等工作，征得自然保护区主管部门同意后，对符合条件的生态保护与修复项目优先给予资金支持。
层级履行核对
-/
def check_a20a495ffee9_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "发展改革行政主管部门"), false, .duty, "严格按照法律、法规的规定，开展自然保护区实验区内项目的审批、核准、备案、节能审查等工作，征得自然保护区主管部门同意后，对符合条件的生态保护与修复项目优先给予资金支持"⟩
theorem rule_a20a495ffee9_5 (e : Evidence) :
    review check_a20a495ffee9_5 e = .differentLevel ↔
    (e check_a20a495ffee9_5).area = .yes ∧ ∃ k, (e check_a20a495ffee9_5).category = some k ∧
      k ∉ check_a20a495ffee9_5.named := other_level_iff check_a20a495ffee9_5 e
example : tests check_a20a495ffee9_5 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第六条（节选）　县级以上人民政府水行政主管部门负责本行政区域内节水管理和监督工作，拟定相关措施，指导、推进节水型社会建设。
层级职责核对
-/
def check_6a8723e49c97_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "本行政区域内节水管理和监督工作，拟定相关措施，指导、推进节水型社会建设"⟩
theorem rule_6a8723e49c97_6 (e : Evidence) :
    review check_6a8723e49c97_6 e = .differentLevel ↔
    (e check_6a8723e49c97_6).area = .yes ∧ ∃ k, (e check_6a8723e49c97_6).category = some k ∧
      k ∉ check_6a8723e49c97_6.named := other_level_iff check_6a8723e49c97_6 e
example : tests check_6a8723e49c97_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第十条（节选）　省人民政府水行政主管部门应当会同同级发展改革等部门，依据国家制定的本省行政区域用水总量和用水强度控制指标，制定市（州）用水总量和用水强度控制指标。
层级履行核对
-/
def check_6a8723e49c97_10 : Rule :=
  ⟨"省人民政府", [.province], (some "水行政主管部门"), false, .duty, "会同同级发展改革等部门，依据国家制定的本省行政区域用水总量和用水强度控制指标，制定市（州）用水总量和用水强度控制指标"⟩
theorem rule_6a8723e49c97_10 (e : Evidence) :
    review check_6a8723e49c97_10 e = .differentLevel ↔
    (e check_6a8723e49c97_10).area = .yes ∧ ∃ k, (e check_6a8723e49c97_10).category = some k ∧
      k ∉ check_6a8723e49c97_10.named := other_level_iff check_6a8723e49c97_10 e
example : tests check_6a8723e49c97_10 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第九条（节选）　省人民政府负责组织相关部门和黄河流域市（州）人民政府建立健全黄河流域信息共享系统，按照国家有关规定，共享生态环境、自然资源、水土保持、防洪安全以及管理执法等信息，为黄河流域生态保护和高质量发展提供支撑。
层级职责核对
-/
def check_480693c61ae8_9 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "组织相关部门和黄河流域市（州）人民政府建立健全黄河流域信息共享系统，按照国家有关规定，共享生态环境、自然资源、水土保持、防洪安全以及管理执法等信息，为黄河流域生态保护和高质量发展提供支撑"⟩
theorem rule_480693c61ae8_9 (e : Evidence) :
    review check_480693c61ae8_9 e = .differentLevel ↔
    (e check_480693c61ae8_9).area = .yes ∧ ∃ k, (e check_480693c61ae8_9).category = some k ∧
      k ∉ check_480693c61ae8_9.named := other_level_iff check_480693c61ae8_9 e
example : tests check_480693c61ae8_9 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内的鼠疫预防和控制工作，制定鼠疫预防控制规划和应急预案，建立区域间和部门间联防联控机制，组织鼠疫控制应急演练，将鼠疫预防和控制经费列入同级财政预算，实行目标责任制管理和考核。
层级职责核对
-/
def check_56fc0a052800_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的鼠疫预防和控制工作，制定鼠疫预防控制规划和应急预案，建立区域间和部门间联防联控机制，组织鼠疫控制应急演练，将鼠疫预防和控制经费列入同级财政预算，实行目标责任制管理和考核"⟩
theorem rule_56fc0a052800_4 (e : Evidence) :
    review check_56fc0a052800_4 e = .differentLevel ↔
    (e check_56fc0a052800_4).area = .yes ∧ ∃ k, (e check_56fc0a052800_4).category = some k ∧
      k ∉ check_56fc0a052800_4.named := other_level_iff check_56fc0a052800_4 e
example : tests check_56fc0a052800_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
