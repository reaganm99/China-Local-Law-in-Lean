import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强绿色出行、文明停车宣传教育，倡导公众选择公共交通、非机动车等出行方式，缓解机动车停车位供需矛盾。
层级履行核对
-/
def check_526414e6e088_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强绿色出行、文明停车宣传教育，倡导公众选择公共交通、非机动车等出行方式，缓解机动车停车位供需矛盾"⟩
theorem rule_526414e6e088_7 (e : Evidence) :
    review check_526414e6e088_7 e = .differentLevel ↔
    (e check_526414e6e088_7).area = .yes ∧ ∃ k, (e check_526414e6e088_7).category = some k ∧
      k ∉ check_526414e6e088_7.named := other_level_iff check_526414e6e088_7 e
example : tests check_526414e6e088_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第二十八条（节选）　市、县（市）人民政府应当鼓励和引导各类投资主体参与公共交通设施建设和运营。
层级履行核对
-/
def check_80299e21f8eb_28 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "鼓励和引导各类投资主体参与公共交通设施建设和运营"⟩
theorem rule_80299e21f8eb_28 (e : Evidence) :
    review check_80299e21f8eb_28 e = .differentLevel ↔
    (e check_80299e21f8eb_28).area = .yes ∧ ∃ k, (e check_80299e21f8eb_28).category = some k ∧
      k ∉ check_80299e21f8eb_28.named := other_level_iff check_80299e21f8eb_28 e
example : tests check_80299e21f8eb_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第二十五条（节选）　市、县（市）人民政府应当建立适当规模的犬只收容留检场所，接收、检验和处置流浪、没收或者送交的犬只。
层级履行核对
-/
def check_10b47653f684_25 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "建立适当规模的犬只收容留检场所，接收、检验和处置流浪、没收或者送交的犬只"⟩
theorem rule_10b47653f684_25 (e : Evidence) :
    review check_10b47653f684_25 e = .differentLevel ↔
    (e check_10b47653f684_25).area = .yes ∧ ∃ k, (e check_10b47653f684_25).category = some k ∧
      k ∉ check_10b47653f684_25.named := other_level_iff check_10b47653f684_25 e
example : tests check_10b47653f684_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第二十二条（节选）　市人民政府应当建立并动态管理房屋安全鉴定机构名录，将具备相应专业技术人员和专业设备设施，符合有关法律、法规等规定的房屋安全鉴定机构列入名录，并向社会公布。
层级履行核对
-/
def check_706422380809_22 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "建立并动态管理房屋安全鉴定机构名录，将具备相应专业技术人员和专业设备设施，符合有关法律、法规等规定的房屋安全鉴定机构列入名录，并向社会公布"⟩
theorem rule_706422380809_22 (e : Evidence) :
    review check_706422380809_22 e = .differentLevel ↔
    (e check_706422380809_22).area = .yes ∧ ∃ k, (e check_706422380809_22).category = some k ∧
      k ∉ check_706422380809_22.named := other_level_iff check_706422380809_22 e
example : tests check_706422380809_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当为单位和个人践行文明行为规范提供基础保障，做好交通、环境卫生、无障碍、公益宣传等设施的建设、维护工作。
层级履行核对
-/
def check_c5c7a528b6c9_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "为单位和个人践行文明行为规范提供基础保障，做好交通、环境卫生、无障碍、公益宣传等设施的建设、维护工作"⟩
theorem rule_c5c7a528b6c9_26 (e : Evidence) :
    review check_c5c7a528b6c9_26 e = .differentLevel ↔
    (e check_c5c7a528b6c9_26).area = .yes ∧ ∃ k, (e check_c5c7a528b6c9_26).category = some k ∧
      k ∉ check_c5c7a528b6c9_26.named := other_level_iff check_c5c7a528b6c9_26 e
example : tests check_c5c7a528b6c9_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当利用报刊、广播电视、网站、新媒体等新闻媒体，开展既有住宅加装电梯的宣传工作，提升社会知晓度和参与度。
层级履行核对
-/
def check_5f2d3d3fe0f5_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "利用报刊、广播电视、网站、新媒体等新闻媒体，开展既有住宅加装电梯的宣传工作，提升社会知晓度和参与度"⟩
theorem rule_5f2d3d3fe0f5_6 (e : Evidence) :
    review check_5f2d3d3fe0f5_6 e = .differentLevel ↔
    (e check_5f2d3d3fe0f5_6).area = .yes ∧ ∃ k, (e check_5f2d3d3fe0f5_6).category = some k ∧
      k ∉ check_5f2d3d3fe0f5_6.named := other_level_iff check_5f2d3d3fe0f5_6 e
example : tests check_5f2d3d3fe0f5_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第十六条（节选）　县（市、区）人民政府应当结合城市更新、无障碍设施建设等工作，制定既有住宅加装电梯年度计划和工作方案，创建示范片区、示范项目。
层级履行核对
-/
def check_5f2d3d3fe0f5_16 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "结合城市更新、无障碍设施建设等工作，制定既有住宅加装电梯年度计划和工作方案，创建示范片区、示范项目"⟩
theorem rule_5f2d3d3fe0f5_16 (e : Evidence) :
    review check_5f2d3d3fe0f5_16 e = .differentLevel ↔
    (e check_5f2d3d3fe0f5_16).area = .yes ∧ ∃ k, (e check_5f2d3d3fe0f5_16).category = some k ∧
      k ∉ check_5f2d3d3fe0f5_16.named := other_level_iff check_5f2d3d3fe0f5_16 e
example : tests check_5f2d3d3fe0f5_16 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第十一条（节选）　市、县（市、区）人民政府应当规划建设备用饮用水水源，保障应急状态下的饮用水供应。
层级履行核对
-/
def check_915e26d67ffc_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划建设备用饮用水水源，保障应急状态下的饮用水供应"⟩
theorem rule_915e26d67ffc_11 (e : Evidence) :
    review check_915e26d67ffc_11 e = .differentLevel ↔
    (e check_915e26d67ffc_11).area = .yes ∧ ∃ k, (e check_915e26d67ffc_11).category = some k ∧
      k ∉ check_915e26d67ffc_11.named := other_level_iff check_915e26d67ffc_11 e
example : tests check_915e26d67ffc_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
