import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十六条（节选）　市、县级人民政府应当重点培育有区域特征和地方特色的乡村民宿品牌。
层级履行核对
-/
def check_3a90b009dca9_16 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "重点培育有区域特征和地方特色的乡村民宿品牌"⟩
theorem rule_3a90b009dca9_16 (e : Evidence) :
    review check_3a90b009dca9_16 e = .differentLevel ↔
    (e check_3a90b009dca9_16).area = .yes ∧ ∃ k, (e check_3a90b009dca9_16).category = some k ∧
      k ∉ check_3a90b009dca9_16.named := other_level_iff check_3a90b009dca9_16 e
example : tests check_3a90b009dca9_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第十四条（节选）　市、县级人民政府及有关部门应当按照省人民政府审定的农用地风险管控类别建立农用地分类管理档案，依法进行分类管理。
层级履行核对
-/
def check_4d5eaad957ba_14 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "按照省人民政府审定的农用地风险管控类别建立农用地分类管理档案，依法进行分类管理"⟩
theorem rule_4d5eaad957ba_14 (e : Evidence) :
    review check_4d5eaad957ba_14 e = .differentLevel ↔
    (e check_4d5eaad957ba_14).area = .yes ∧ ∃ k, (e check_4d5eaad957ba_14).category = some k ∧
      k ∉ check_4d5eaad957ba_14.named := other_level_iff check_4d5eaad957ba_14 e
example : tests check_4d5eaad957ba_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第十五条（节选）　县（市、区）人民政府应当依法划定禁止露天烧烤食品的区域。
层级履行核对
-/
def check_6aecc2db863b_15 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "依法划定禁止露天烧烤食品的区域"⟩
theorem rule_6aecc2db863b_15 (e : Evidence) :
    review check_6aecc2db863b_15 e = .differentLevel ↔
    (e check_6aecc2db863b_15).area = .yes ∧ ∃ k, (e check_6aecc2db863b_15).category = some k ∧
      k ∉ check_6aecc2db863b_15.named := other_level_iff check_6aecc2db863b_15 e
example : tests check_6aecc2db863b_15 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第九条（节选）　市、县级人民政府及其有关部门应当鼓励和引导经营快递业务的企业采用先进技术，促进自动化分拣设备、机械化装卸设备、无人车（机）等智能服务设备、智能末端服务设施、快递电子运单以及快件信息化管理系统等的推广应用，降低快递业务成本。
层级履行核对
-/
def check_ac6330a8d3fd_9 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "鼓励和引导经营快递业务的企业采用先进技术，促进自动化分拣设备、机械化装卸设备、无人车（机）等智能服务设备、智能末端服务设施、快递电子运单以及快件信息化管理系统等的推广应用，降低快递业务成本"⟩
theorem rule_ac6330a8d3fd_9 (e : Evidence) :
    review check_ac6330a8d3fd_9 e = .differentLevel ↔
    (e check_ac6330a8d3fd_9).area = .yes ∧ ∃ k, (e check_ac6330a8d3fd_9).category = some k ∧
      k ∉ check_ac6330a8d3fd_9.named := other_level_iff check_ac6330a8d3fd_9 e
example : tests check_ac6330a8d3fd_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第十五条（节选）　市、县（市、区）人民政府应当根据生活垃圾处理设施专项规划和村容村貌规划,合理布局农村生活垃圾投放站点,统筹安排建设农村生活垃圾收集、运输、处理设施、场所。
层级履行核对
-/
def check_463ffca66613_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据生活垃圾处理设施专项规划和村容村貌规划,合理布局农村生活垃圾投放站点,统筹安排建设农村生活垃圾收集、运输、处理设施、场所"⟩
theorem rule_463ffca66613_15 (e : Evidence) :
    review check_463ffca66613_15 e = .differentLevel ↔
    (e check_463ffca66613_15).area = .yes ∧ ∃ k, (e check_463ffca66613_15).category = some k ∧
      k ∉ check_463ffca66613_15.named := other_level_iff check_463ffca66613_15 e
example : tests check_463ffca66613_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第二十六条（节选）　县（市、区）人民政府应当科学依法划定畜禽养殖业禁养区域,禁养区域内确需关闭和搬迁的已有畜禽规模养殖场要予以关闭或搬迁。
层级履行核对
-/
def check_463ffca66613_26 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "科学依法划定畜禽养殖业禁养区域,禁养区域内确需关闭和搬迁的已有畜禽规模养殖场要予以关闭或搬迁"⟩
theorem rule_463ffca66613_26 (e : Evidence) :
    review check_463ffca66613_26 e = .differentLevel ↔
    (e check_463ffca66613_26).area = .yes ∧ ∃ k, (e check_463ffca66613_26).category = some k ∧
      k ∉ check_463ffca66613_26.named := other_level_iff check_463ffca66613_26 e
example : tests check_463ffca66613_26 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第三十条（节选）　市、县（市、区）人民政府林业和草原主管部门应当指导制定乡村绿化美化工作方案,指导村庄绿化美化工作。
层级履行核对
-/
def check_463ffca66613_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "林业和草原主管部门"), false, .duty, "指导制定乡村绿化美化工作方案,指导村庄绿化美化工作"⟩
theorem rule_463ffca66613_30 (e : Evidence) :
    review check_463ffca66613_30 e = .differentLevel ↔
    (e check_463ffca66613_30).area = .yes ∧ ∃ k, (e check_463ffca66613_30).category = some k ∧
      k ∉ check_463ffca66613_30.named := other_level_iff check_463ffca66613_30 e
example : tests check_463ffca66613_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第二十三条（节选）　市、县级人民政府应当在实施林长制、河湖长制工作中加强和完善行政执法与刑事司法衔接机制建设。
层级履行核对
-/
def check_b1d9a93b99b6_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在实施林长制、河湖长制工作中加强和完善行政执法与刑事司法衔接机制建设"⟩
theorem rule_b1d9a93b99b6_23 (e : Evidence) :
    review check_b1d9a93b99b6_23 e = .differentLevel ↔
    (e check_b1d9a93b99b6_23).area = .yes ∧ ∃ k, (e check_b1d9a93b99b6_23).category = some k ∧
      k ∉ check_b1d9a93b99b6_23.named := other_level_iff check_b1d9a93b99b6_23 e
example : tests check_b1d9a93b99b6_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第五条（节选）　市、县级人民政府负责组织、协调水源涵养功能区保护工作，政府有关部门按照各自职责，负责做好水源涵养功能区保护工作。
层级职责核对
-/
def check_29d50d881d55_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织、协调水源涵养功能区保护工作，政府有关部门按照各自职责，负责做好水源涵养功能区保护工作"⟩
theorem rule_29d50d881d55_5 (e : Evidence) :
    review check_29d50d881d55_5 e = .differentLevel ↔
    (e check_29d50d881d55_5).area = .yes ∧ ∃ k, (e check_29d50d881d55_5).category = some k ∧
      k ∉ check_29d50d881d55_5.named := other_level_iff check_29d50d881d55_5 e
example : tests check_29d50d881d55_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十一条（节选）　市、县级人民政府应当划定和保护基本草原,严守草原生态红线。
层级履行核对
-/
def check_29d50d881d55_11 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "划定和保护基本草原,严守草原生态红线"⟩
theorem rule_29d50d881d55_11 (e : Evidence) :
    review check_29d50d881d55_11 e = .differentLevel ↔
    (e check_29d50d881d55_11).area = .yes ∧ ∃ k, (e check_29d50d881d55_11).category = some k ∧
      k ∉ check_29d50d881d55_11.named := other_level_iff check_29d50d881d55_11 e
example : tests check_29d50d881d55_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第二十二条（节选）　市、县级人民政府应当采取清淤、疏浚等方式对河道、沟渠等进行综合治理，清除污染源，恢复河渠生态功能。
层级履行核对
-/
def check_29d50d881d55_22 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取清淤、疏浚等方式对河道、沟渠等进行综合治理，清除污染源，恢复河渠生态功能"⟩
theorem rule_29d50d881d55_22 (e : Evidence) :
    review check_29d50d881d55_22 e = .differentLevel ↔
    (e check_29d50d881d55_22).area = .yes ∧ ∃ k, (e check_29d50d881d55_22).category = some k ∧
      k ∉ check_29d50d881d55_22.named := other_level_iff check_29d50d881d55_22 e
example : tests check_29d50d881d55_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第二十三条（节选）　市、县级人民政府应当划定小流域重点治理区域，遵循坡沟兼治、综合治理的原则，采取有效措施对重点区域进行治理。
层级履行核对
-/
def check_29d50d881d55_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "划定小流域重点治理区域，遵循坡沟兼治、综合治理的原则，采取有效措施对重点区域进行治理"⟩
theorem rule_29d50d881d55_23 (e : Evidence) :
    review check_29d50d881d55_23 e = .differentLevel ↔
    (e check_29d50d881d55_23).area = .yes ∧ ∃ k, (e check_29d50d881d55_23).category = some k ∧
      k ∉ check_29d50d881d55_23.named := other_level_iff check_29d50d881d55_23 e
example : tests check_29d50d881d55_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第十六条（节选）　市、县（市、区）人民政府应当依法严格饮用水水源保护区管理。
层级履行核对
-/
def check_aab4eb1745e5_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依法严格饮用水水源保护区管理"⟩
theorem rule_aab4eb1745e5_16 (e : Evidence) :
    review check_aab4eb1745e5_16 e = .differentLevel ↔
    (e check_aab4eb1745e5_16).area = .yes ∧ ∃ k, (e check_aab4eb1745e5_16).category = some k ∧
      k ∉ check_aab4eb1745e5_16.named := other_level_iff check_aab4eb1745e5_16 e
example : tests check_aab4eb1745e5_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第十条（节选）　市、县级人民政府应当将再生水、雨水等非常规水源纳入水资源统一配置，组织编制非常规水源利用计划，将非常规水源配置利用情况纳入水资源管理制度考核。
层级履行核对
-/
def check_3a026e843f07_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将再生水、雨水等非常规水源纳入水资源统一配置，组织编制非常规水源利用计划，将非常规水源配置利用情况纳入水资源管理制度考核"⟩
theorem rule_3a026e843f07_10 (e : Evidence) :
    review check_3a026e843f07_10 e = .differentLevel ↔
    (e check_3a026e843f07_10).area = .yes ∧ ∃ k, (e check_3a026e843f07_10).category = some k ∧
      k ∉ check_3a026e843f07_10.named := other_level_iff check_3a026e843f07_10 e
example : tests check_3a026e843f07_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第十一条（节选）　市、县级人民政府水行政主管部门应当会同有关部门强化用水过程管理，控制用水总量，提升计划用水规范化和精细化管理水平，按有关规定对计划用水单位实行计划用水管理。
层级履行核对
-/
def check_3a026e843f07_11 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "会同有关部门强化用水过程管理，控制用水总量，提升计划用水规范化和精细化管理水平，按有关规定对计划用水单位实行计划用水管理"⟩
theorem rule_3a026e843f07_11 (e : Evidence) :
    review check_3a026e843f07_11 e = .differentLevel ↔
    (e check_3a026e843f07_11).area = .yes ∧ ∃ k, (e check_3a026e843f07_11).category = some k ∧
      k ∉ check_3a026e843f07_11.named := other_level_iff check_3a026e843f07_11 e
example : tests check_3a026e843f07_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第二十一条（节选）　市、县级人民政府及相关部门应当对坝上及接坝地区采取节水保护措施，加强地下水管控，防止过度开采地下水。
层级履行核对
-/
def check_3a026e843f07_21 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "相关部门"), true, .duty, "对坝上及接坝地区采取节水保护措施，加强地下水管控，防止过度开采地下水"⟩
theorem rule_3a026e843f07_21 (e : Evidence) :
    review check_3a026e843f07_21 e = .differentLevel ↔
    (e check_3a026e843f07_21).area = .yes ∧ ∃ k, (e check_3a026e843f07_21).category = some k ∧
      k ∉ check_3a026e843f07_21.named := other_level_iff check_3a026e843f07_21 e
example : tests check_3a026e843f07_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
