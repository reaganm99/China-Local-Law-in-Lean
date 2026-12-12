import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第四条（节选）　市、县（市、区）人民政府应当领导和组织中小学校、幼儿园的规划建设，将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、国土空间规划，优先安排中小学校、幼儿园的建设用地和资金。
层级履行核对
-/
def check_190ef75e96d2_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "领导和组织中小学校、幼儿园的规划建设，将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、国土空间规划，优先安排中小学校、幼儿园的建设用地和资金"⟩
theorem rule_190ef75e96d2_4 (e : Evidence) :
    review check_190ef75e96d2_4 e = .differentLevel ↔
    (e check_190ef75e96d2_4).area = .yes ∧ ∃ k, (e check_190ef75e96d2_4).category = some k ∧
      k ∉ check_190ef75e96d2_4.named := other_level_iff check_190ef75e96d2_4 e
example : tests check_190ef75e96d2_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第七条（节选）　市、县（市）人民政府应当组织城市绿化行政主管部门或者园林绿化管理机构和城乡规划主管部门等共同编制城市绿地系统规划，纳入城市总体规划。
层级履行核对
-/
def check_2aa627e0ad32_7 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "组织城市绿化行政主管部门或者园林绿化管理机构和城乡规划主管部门等共同编制城市绿地系统规划，纳入城市总体规划"⟩
theorem rule_2aa627e0ad32_7 (e : Evidence) :
    review check_2aa627e0ad32_7 e = .differentLevel ↔
    (e check_2aa627e0ad32_7).area = .yes ∧ ∃ k, (e check_2aa627e0ad32_7).category = some k ∧
      k ∉ check_2aa627e0ad32_7.named := other_level_iff check_2aa627e0ad32_7 e
example : tests check_2aa627e0ad32_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第九条（节选）　市、县（市、区）人民政府应当对在居民住宅区消防安全工作中作出突出贡献的单位和个人依法给予表彰、奖励。
层级履行核对
-/
def check_70fb1203820c_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在居民住宅区消防安全工作中作出突出贡献的单位和个人依法给予表彰、奖励"⟩
theorem rule_70fb1203820c_9 (e : Evidence) :
    review check_70fb1203820c_9 e = .differentLevel ↔
    (e check_70fb1203820c_9).area = .yes ∧ ∃ k, (e check_70fb1203820c_9).category = some k ∧
      k ∉ check_70fb1203820c_9.named := other_level_iff check_70fb1203820c_9 e
example : tests check_70fb1203820c_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当在人员密集的公共场所设立展示和纪念设施，宣传时代楷模、道德模范、岗位学雷锋标兵、身边好人等先进模范人物及其事迹。
层级履行核对
-/
def check_8f3d0a0a6e65_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在人员密集的公共场所设立展示和纪念设施，宣传时代楷模、道德模范、岗位学雷锋标兵、身边好人等先进模范人物及其事迹"⟩
theorem rule_8f3d0a0a6e65_21 (e : Evidence) :
    review check_8f3d0a0a6e65_21 e = .differentLevel ↔
    (e check_8f3d0a0a6e65_21).area = .yes ∧ ∃ k, (e check_8f3d0a0a6e65_21).category = some k ∧
      k ∉ check_8f3d0a0a6e65_21.named := other_level_iff check_8f3d0a0a6e65_21 e
example : tests check_8f3d0a0a6e65_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当对文明行为促进工作中表现突出的单位和个人依法给予表彰奖励。
层级履行核对
-/
def check_8f3d0a0a6e65_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对文明行为促进工作中表现突出的单位和个人依法给予表彰奖励"⟩
theorem rule_8f3d0a0a6e65_28 (e : Evidence) :
    review check_8f3d0a0a6e65_28 e = .differentLevel ↔
    (e check_8f3d0a0a6e65_28).area = .yes ∧ ∃ k, (e check_8f3d0a0a6e65_28).category = some k ∧
      k ∉ check_8f3d0a0a6e65_28.named := other_level_iff check_8f3d0a0a6e65_28 e
example : tests check_8f3d0a0a6e65_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当在公共财政支出中统筹安排资金，保障文明行为促进工作正常开展。
层级履行核对
-/
def check_8f3d0a0a6e65_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在公共财政支出中统筹安排资金，保障文明行为促进工作正常开展"⟩
theorem rule_8f3d0a0a6e65_29 (e : Evidence) :
    review check_8f3d0a0a6e65_29 e = .differentLevel ↔
    (e check_8f3d0a0a6e65_29).area = .yes ∧ ∃ k, (e check_8f3d0a0a6e65_29).category = some k ∧
      k ∉ check_8f3d0a0a6e65_29.named := other_level_iff check_8f3d0a0a6e65_29 e
example : tests check_8f3d0a0a6e65_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当积极开展社会主义核心价值观、中华优秀传统文化、地方特色文化、新时代公民道德规范以及法律法规等宣传教育，培育时代新风尚，营造积极健康、崇德向善的社会氛围。
层级履行核对
-/
def check_8f3d0a0a6e65_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "积极开展社会主义核心价值观、中华优秀传统文化、地方特色文化、新时代公民道德规范以及法律法规等宣传教育，培育时代新风尚，营造积极健康、崇德向善的社会氛围"⟩
theorem rule_8f3d0a0a6e65_31 (e : Evidence) :
    review check_8f3d0a0a6e65_31 e = .differentLevel ↔
    (e check_8f3d0a0a6e65_31).area = .yes ∧ ∃ k, (e check_8f3d0a0a6e65_31).category = some k ∧
      k ∉ check_8f3d0a0a6e65_31.named := other_level_iff check_8f3d0a0a6e65_31 e
example : tests check_8f3d0a0a6e65_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文物保护事业纳入国民经济和社会发展规划，所需经费列入本级财政预算，并根据发展需要，逐步增加文物保护经费。
层级履行核对
-/
def check_c1b4f83ac9bc_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将文物保护事业纳入国民经济和社会发展规划，所需经费列入本级财政预算，并根据发展需要，逐步增加文物保护经费"⟩
theorem rule_c1b4f83ac9bc_6 (e : Evidence) :
    review check_c1b4f83ac9bc_6 e = .differentLevel ↔
    (e check_c1b4f83ac9bc_6).area = .yes ∧ ∃ k, (e check_c1b4f83ac9bc_6).category = some k ∧
      k ∉ check_c1b4f83ac9bc_6.named := other_level_iff check_c1b4f83ac9bc_6 e
example : tests check_c1b4f83ac9bc_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十八条（节选）　市、县（市）、区人民政府应当整合月季特色产业资源，通过中欧班列、郑州航空港、南阳卧龙综合保税区航空物流等渠道，促进月季产品出口。
层级履行核对
-/
def check_16e515d3cf45_18 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合月季特色产业资源，通过中欧班列、郑州航空港、南阳卧龙综合保税区航空物流等渠道，促进月季产品出口"⟩
theorem rule_16e515d3cf45_18 (e : Evidence) :
    review check_16e515d3cf45_18 e = .differentLevel ↔
    (e check_16e515d3cf45_18).area = .yes ∧ ∃ k, (e check_16e515d3cf45_18).category = some k ∧
      k ∉ check_16e515d3cf45_18.named := other_level_iff check_16e515d3cf45_18 e
example : tests check_16e515d3cf45_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十六条（节选）　市、县（市）、区人民政府应当做好南阳月季文化挖掘和传承工作，结合实际在城乡规划和建设中合理融入月季元素，彰显南阳月季文化特色。
层级履行核对
-/
def check_16e515d3cf45_26 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "做好南阳月季文化挖掘和传承工作，结合实际在城乡规划和建设中合理融入月季元素，彰显南阳月季文化特色"⟩
theorem rule_16e515d3cf45_26 (e : Evidence) :
    review check_16e515d3cf45_26 e = .differentLevel ↔
    (e check_16e515d3cf45_26).area = .yes ∧ ∃ k, (e check_16e515d3cf45_26).category = some k ∧
      k ∉ check_16e515d3cf45_26.named := other_level_iff check_16e515d3cf45_26 e
example : tests check_16e515d3cf45_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十条（节选）　市、县（市）、区人民政府应当依托现有水利工程设施，推进河湖连通工程建设，增强河湖水系抵御旱涝灾害和调蓄水资源的能力。
层级履行核对
-/
def check_3ecf2e2ebba4_20 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托现有水利工程设施，推进河湖连通工程建设，增强河湖水系抵御旱涝灾害和调蓄水资源的能力"⟩
theorem rule_3ecf2e2ebba4_20 (e : Evidence) :
    review check_3ecf2e2ebba4_20 e = .differentLevel ↔
    (e check_3ecf2e2ebba4_20).area = .yes ∧ ∃ k, (e check_3ecf2e2ebba4_20).category = some k ∧
      k ∉ check_3ecf2e2ebba4_20.named := other_level_iff check_3ecf2e2ebba4_20 e
example : tests check_3ecf2e2ebba4_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第七条（节选）　市、县（市、区）人民政府应当按照主体功能定位，结合资源环境承载能力、现有开发强度和发展潜力，确定不同区域的建设规模、结构和布局，形成人口、经济、资源环境相协调的国土空间开发格局。
层级履行核对
-/
def check_1626f539fee1_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照主体功能定位，结合资源环境承载能力、现有开发强度和发展潜力，确定不同区域的建设规模、结构和布局，形成人口、经济、资源环境相协调的国土空间开发格局"⟩
theorem rule_1626f539fee1_7 (e : Evidence) :
    review check_1626f539fee1_7 e = .differentLevel ↔
    (e check_1626f539fee1_7).area = .yes ∧ ∃ k, (e check_1626f539fee1_7).category = some k ∧
      k ∉ check_1626f539fee1_7.named := other_level_iff check_1626f539fee1_7 e
example : tests check_1626f539fee1_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第八条（节选）　市、县（市）人民政府应当优化城乡空间结构，通过优化城镇功能、完善城乡布局、创新管理体制机制，提高城镇综合承载能力和空间资源利用效率。
层级履行核对
-/
def check_1626f539fee1_8 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "优化城乡空间结构，通过优化城镇功能、完善城乡布局、创新管理体制机制，提高城镇综合承载能力和空间资源利用效率"⟩
theorem rule_1626f539fee1_8 (e : Evidence) :
    review check_1626f539fee1_8 e = .differentLevel ↔
    (e check_1626f539fee1_8).area = .yes ∧ ∃ k, (e check_1626f539fee1_8).category = some k ∧
      k ∉ check_1626f539fee1_8.named := other_level_iff check_1626f539fee1_8 e
example : tests check_1626f539fee1_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第九条（节选）　市、县（市）人民政府应当合理规划城镇布局，在国土空间规划中预留大气流动风道、绿色生态廊道，因地制宜扩大绿地、水面、湿地面积，构建优美的城市天际线，营造宜居环境。
层级履行核对
-/
def check_1626f539fee1_9 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "合理规划城镇布局，在国土空间规划中预留大气流动风道、绿色生态廊道，因地制宜扩大绿地、水面、湿地面积，构建优美的城市天际线，营造宜居环境"⟩
theorem rule_1626f539fee1_9 (e : Evidence) :
    review check_1626f539fee1_9 e = .differentLevel ↔
    (e check_1626f539fee1_9).area = .yes ∧ ∃ k, (e check_1626f539fee1_9).category = some k ∧
      k ∉ check_1626f539fee1_9.named := other_level_iff check_1626f539fee1_9 e
example : tests check_1626f539fee1_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十条（节选）　市、县（市）人民政府应当根据有关空间规划要求和主体功能定位，组织划定城镇开发边界，明确禁建区、限建区和适建区范围。
层级履行核对
-/
def check_1626f539fee1_10 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "根据有关空间规划要求和主体功能定位，组织划定城镇开发边界，明确禁建区、限建区和适建区范围"⟩
theorem rule_1626f539fee1_10 (e : Evidence) :
    review check_1626f539fee1_10 e = .differentLevel ↔
    (e check_1626f539fee1_10).area = .yes ∧ ∃ k, (e check_1626f539fee1_10).category = some k ∧
      k ∉ check_1626f539fee1_10.named := other_level_iff check_1626f539fee1_10 e
example : tests check_1626f539fee1_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十三条（节选）　市、县（市、区）人民政府应当实施绿色发展战略，根据本行政区域不同片区的功能定位、生态状况和发展优势，建立绿色低碳产业体系。
层级履行核对
-/
def check_1626f539fee1_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "实施绿色发展战略，根据本行政区域不同片区的功能定位、生态状况和发展优势，建立绿色低碳产业体系"⟩
theorem rule_1626f539fee1_13 (e : Evidence) :
    review check_1626f539fee1_13 e = .differentLevel ↔
    (e check_1626f539fee1_13).area = .yes ∧ ∃ k, (e check_1626f539fee1_13).category = some k ∧
      k ∉ check_1626f539fee1_13.named := other_level_iff check_1626f539fee1_13 e
example : tests check_1626f539fee1_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当依法加强野生动植物保护及其疫病监控，保障生态安全。
层级履行核对
-/
def check_1626f539fee1_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依法加强野生动植物保护及其疫病监控，保障生态安全"⟩
theorem rule_1626f539fee1_28 (e : Evidence) :
    review check_1626f539fee1_28 e = .differentLevel ↔
    (e check_1626f539fee1_28).area = .yes ∧ ∃ k, (e check_1626f539fee1_28).category = some k ∧
      k ∉ check_1626f539fee1_28.named := other_level_iff check_1626f539fee1_28 e
example : tests check_1626f539fee1_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十条（节选）　市、县（市、区）人民政府应当出台相关政策、措施，支持节能环保产业发展，改善能源消费结构，促进能源梯级利用，加强重点领域节能管理，推广使用清洁能源，提高能源利用效率。
层级履行核对
-/
def check_1626f539fee1_40 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "出台相关政策、措施，支持节能环保产业发展，改善能源消费结构，促进能源梯级利用，加强重点领域节能管理，推广使用清洁能源，提高能源利用效率"⟩
theorem rule_1626f539fee1_40 (e : Evidence) :
    review check_1626f539fee1_40 e = .differentLevel ↔
    (e check_1626f539fee1_40).area = .yes ∧ ∃ k, (e check_1626f539fee1_40).category = some k ∧
      k ∉ check_1626f539fee1_40.named := other_level_iff check_1626f539fee1_40 e
example : tests check_1626f539fee1_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当科学收集、保存、利用南阳月季等优质种质资源，发掘花卉产业潜力，推动集约化、集团化和产业化发展。
层级履行核对
-/
def check_1626f539fee1_45 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "科学收集、保存、利用南阳月季等优质种质资源，发掘花卉产业潜力，推动集约化、集团化和产业化发展"⟩
theorem rule_1626f539fee1_45 (e : Evidence) :
    review check_1626f539fee1_45 e = .differentLevel ↔
    (e check_1626f539fee1_45).area = .yes ∧ ∃ k, (e check_1626f539fee1_45).category = some k ∧
      k ∉ check_1626f539fee1_45.named := other_level_iff check_1626f539fee1_45 e
example : tests check_1626f539fee1_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第五十二条（节选）　市、县（市、区）人民政府应当构建环境治理综合监管体系，优化环境监管和行政执法职能配置，整合相关部门污染防治和生态环境保护执法职责、队伍，统一实行生态环境保护执法。
层级履行核对
-/
def check_1626f539fee1_52 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "构建环境治理综合监管体系，优化环境监管和行政执法职能配置，整合相关部门污染防治和生态环境保护执法职责、队伍，统一实行生态环境保护执法"⟩
theorem rule_1626f539fee1_52 (e : Evidence) :
    review check_1626f539fee1_52 e = .differentLevel ↔
    (e check_1626f539fee1_52).area = .yes ∧ ∃ k, (e check_1626f539fee1_52).category = some k ∧
      k ∉ check_1626f539fee1_52.named := other_level_iff check_1626f539fee1_52 e
example : tests check_1626f539fee1_52 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第二十二条（节选）　市、县（市）、区人民政府应当规划建设雨水、污水分流管网和污水处理、中水回用设施。
层级履行核对
-/
def check_041fa2996583_22 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划建设雨水、污水分流管网和污水处理、中水回用设施"⟩
theorem rule_041fa2996583_22 (e : Evidence) :
    review check_041fa2996583_22 e = .differentLevel ↔
    (e check_041fa2996583_22).area = .yes ∧ ∃ k, (e check_041fa2996583_22).category = some k ∧
      k ∉ check_041fa2996583_22.named := other_level_iff check_041fa2996583_22 e
example : tests check_041fa2996583_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
