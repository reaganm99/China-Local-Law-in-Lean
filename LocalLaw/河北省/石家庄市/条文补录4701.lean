import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当鼓励、引导金融机构在依法合规、风险可控的基础上创新金融产品，优化服务流程，通过动产、知识产权、股权、保单、订单质押以及应收账款保理等融资担保形式，为市场主体提供金融支持。
层级履行核对
-/
def check_cc0a9c3d7703_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "鼓励、引导金融机构在依法合规、风险可控的基础上创新金融产品，优化服务流程，通过动产、知识产权、股权、保单、订单质押以及应收账款保理等融资担保形式，为市场主体提供金融支持"⟩
theorem rule_cc0a9c3d7703_18 (e : Evidence) :
    review check_cc0a9c3d7703_18 e = .differentLevel ↔
    (e check_cc0a9c3d7703_18).area = .yes ∧ ∃ k, (e check_cc0a9c3d7703_18).category = some k ∧
      k ∉ check_cc0a9c3d7703_18.named := other_level_iff check_cc0a9c3d7703_18 e
example : tests check_cc0a9c3d7703_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十七条（节选）　市、县（市、区）人民政府及其有关部门应当整合律师、公证、司法鉴定、调解、仲裁等法律服务资源，在劳动争议、知识产权、生态环境保护、金融、商事等领域创新法律服务内容、形式和供给模式，为市场主体提供便捷、智能、高效的法律服务。
层级履行核对
-/
def check_cc0a9c3d7703_57 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "整合律师、公证、司法鉴定、调解、仲裁等法律服务资源，在劳动争议、知识产权、生态环境保护、金融、商事等领域创新法律服务内容、形式和供给模式，为市场主体提供便捷、智能、高效的法律服务"⟩
theorem rule_cc0a9c3d7703_57 (e : Evidence) :
    review check_cc0a9c3d7703_57 e = .differentLevel ↔
    (e check_cc0a9c3d7703_57).area = .yes ∧ ∃ k, (e check_cc0a9c3d7703_57).category = some k ∧
      k ∉ check_cc0a9c3d7703_57.named := other_level_iff check_cc0a9c3d7703_57 e
example : tests check_cc0a9c3d7703_57 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十条（节选）　市、县（市、区）人民政府应当在全民健身月集中组织开展宣传教育活动、健身指导服务，举办形式多样、参与广泛、富有特色的全民健身活动。
层级履行核对
-/
def check_538ab0144956_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在全民健身月集中组织开展宣传教育活动、健身指导服务，举办形式多样、参与广泛、富有特色的全民健身活动"⟩
theorem rule_538ab0144956_20 (e : Evidence) :
    review check_538ab0144956_20 e = .differentLevel ↔
    (e check_538ab0144956_20).area = .yes ∧ ∃ k, (e check_538ab0144956_20).category = some k ∧
      k ∉ check_538ab0144956_20.named := other_level_iff check_538ab0144956_20 e
example : tests check_538ab0144956_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第五条（节选）　市、县（市、区）人民政府应当落实本级养犬管理工作必要的人员、经费、场所、装备设施等工作保障。
层级履行核对
-/
def check_f99258281e6d_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "落实本级养犬管理工作必要的人员、经费、场所、装备设施等工作保障"⟩
theorem rule_f99258281e6d_5 (e : Evidence) :
    review check_f99258281e6d_5 e = .differentLevel ↔
    (e check_f99258281e6d_5).area = .yes ∧ ∃ k, (e check_f99258281e6d_5).category = some k ∧
      k ∉ check_f99258281e6d_5.named := other_level_iff check_f99258281e6d_5 e
example : tests check_f99258281e6d_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第七条（节选）　市、县（市、区）人民政府应当根据工作强度和社会经济发展水平等因素，逐步提高环境卫生作业人员工资福利待遇。
层级履行核对
-/
def check_8483990dde02_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据工作强度和社会经济发展水平等因素，逐步提高环境卫生作业人员工资福利待遇"⟩
theorem rule_8483990dde02_7 (e : Evidence) :
    review check_8483990dde02_7 e = .differentLevel ↔
    (e check_8483990dde02_7).area = .yes ∧ ∃ k, (e check_8483990dde02_7).category = some k ∧
      k ∉ check_8483990dde02_7.named := other_level_iff check_8483990dde02_7 e
example : tests check_8483990dde02_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第八条（节选）　市、县（市）人民政府应当分别建立城市更新管理平台，对城市更新实时动态监测，为城市更新工作提供保障。
层级履行核对
-/
def check_f15c3b689913_8 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "分别建立城市更新管理平台，对城市更新实时动态监测，为城市更新工作提供保障"⟩
theorem rule_f15c3b689913_8 (e : Evidence) :
    review check_f15c3b689913_8 e = .differentLevel ↔
    (e check_f15c3b689913_8).area = .yes ∧ ∃ k, (e check_f15c3b689913_8).category = some k ∧
      k ∉ check_f15c3b689913_8.named := other_level_iff check_f15c3b689913_8 e
example : tests check_f15c3b689913_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当探索建立城市更新规划、建设、管理、运行、拆除等全生命周期管理制度。
层级履行核对
-/
def check_f15c3b689913_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "探索建立城市更新规划、建设、管理、运行、拆除等全生命周期管理制度"⟩
theorem rule_f15c3b689913_38 (e : Evidence) :
    review check_f15c3b689913_38 e = .differentLevel ↔
    (e check_f15c3b689913_38).area = .yes ∧ ∃ k, (e check_f15c3b689913_38).category = some k ∧
      k ∉ check_f15c3b689913_38.named := other_level_iff check_f15c3b689913_38 e
example : tests check_f15c3b689913_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五条（节选）　市、县级人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，采取压煤、抑尘、控车、迁企、减排、增绿等综合措施，控制或者削减大气污染物的排放量，逐步改善大气环境质量。
层级履行核对
-/
def check_685506ab50f3_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，采取压煤、抑尘、控车、迁企、减排、增绿等综合措施，控制或者削减大气污染物的排放量，逐步改善大气环境质量"⟩
theorem rule_685506ab50f3_5 (e : Evidence) :
    review check_685506ab50f3_5 e = .differentLevel ↔
    (e check_685506ab50f3_5).area = .yes ∧ ∃ k, (e check_685506ab50f3_5).category = some k ∧
      k ∉ check_685506ab50f3_5.named := other_level_iff check_685506ab50f3_5 e
example : tests check_685506ab50f3_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第八条（节选）　市、县级人民政府应当对在防治大气污染、保护和改善大气环境质量方面成绩显著的单位和个人给予奖励。
层级履行核对
-/
def check_685506ab50f3_8 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在防治大气污染、保护和改善大气环境质量方面成绩显著的单位和个人给予奖励"⟩
theorem rule_685506ab50f3_8 (e : Evidence) :
    review check_685506ab50f3_8 e = .differentLevel ↔
    (e check_685506ab50f3_8).area = .yes ∧ ∃ k, (e check_685506ab50f3_8).category = some k ∧
      k ∉ check_685506ab50f3_8.named := other_level_iff check_685506ab50f3_8 e
example : tests check_685506ab50f3_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第九条（节选）　市、县级人民政府应当大力开展植树造林活动，鼓励全民植绿增绿，提高绿化覆盖率。
层级履行核对
-/
def check_685506ab50f3_9 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "大力开展植树造林活动，鼓励全民植绿增绿，提高绿化覆盖率"⟩
theorem rule_685506ab50f3_9 (e : Evidence) :
    review check_685506ab50f3_9 e = .differentLevel ↔
    (e check_685506ab50f3_9).area = .yes ∧ ∃ k, (e check_685506ab50f3_9).category = some k ∧
      k ∉ check_685506ab50f3_9.named := other_level_iff check_685506ab50f3_9 e
example : tests check_685506ab50f3_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第二十三条（节选）　市、县级人民政府应当根据有关规定，禁止生产、进口、销售和燃用不符合质量标准的煤炭及其制品。
层级履行核对
-/
def check_685506ab50f3_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据有关规定，禁止生产、进口、销售和燃用不符合质量标准的煤炭及其制品"⟩
theorem rule_685506ab50f3_23 (e : Evidence) :
    review check_685506ab50f3_23 e = .differentLevel ↔
    (e check_685506ab50f3_23).area = .yes ∧ ∃ k, (e check_685506ab50f3_23).category = some k ∧
      k ∉ check_685506ab50f3_23.named := other_level_iff check_685506ab50f3_23 e
example : tests check_685506ab50f3_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四十五条（节选）　市、县级人民政府应当合理规划工业发展布局，调整优化产业结构和能源结构，实施污染企业搬迁、升级改造，逐步减少大气污染物排放。
层级履行核对
-/
def check_685506ab50f3_45 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "合理规划工业发展布局，调整优化产业结构和能源结构，实施污染企业搬迁、升级改造，逐步减少大气污染物排放"⟩
theorem rule_685506ab50f3_45 (e : Evidence) :
    review check_685506ab50f3_45 e = .differentLevel ↔
    (e check_685506ab50f3_45).area = .yes ∧ ∃ k, (e check_685506ab50f3_45).category = some k ∧
      k ∉ check_685506ab50f3_45.named := other_level_iff check_685506ab50f3_45 e
example : tests check_685506ab50f3_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第二十四条（节选）　市、县级人民政府应当根据经济、社会发展水平等情况，结合城市更新有序推动既有建筑绿色改造，提升建筑绿色性能。
层级履行核对
-/
def check_28825b784aff_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据经济、社会发展水平等情况，结合城市更新有序推动既有建筑绿色改造，提升建筑绿色性能"⟩
theorem rule_28825b784aff_24 (e : Evidence) :
    review check_28825b784aff_24 e = .differentLevel ↔
    (e check_28825b784aff_24).area = .yes ∧ ∃ k, (e check_28825b784aff_24).category = some k ∧
      k ∉ check_28825b784aff_24.named := other_level_iff check_28825b784aff_24 e
example : tests check_28825b784aff_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
