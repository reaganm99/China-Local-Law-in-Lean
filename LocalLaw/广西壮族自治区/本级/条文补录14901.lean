import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十五条（节选）　北部湾经济区县级以上人民政府应当优化人才激励机制，完善人才薪酬待遇、医疗和住房保障、教育培训、子女入学、配偶就业等方面的配套政策，吸引国内外高层次人才聚集。
明示主体的整句履行义务
-/
def check_2448ebc1a6ee_45 : Rule :=
  ⟨"北部湾经济区县级以上人民政府", "北部湾经济区县级以上人民政府", "", "优化人才激励机制，完善人才薪酬待遇、医疗和住房保障、教育培训、子女入学、配偶就业等方面的配套政策，吸引国内外高层次人才聚集", .duty⟩
theorem rule_2448ebc1a6ee_45 (e : Evidence) :
    review check_2448ebc1a6ee_45 e = outcome check_2448ebc1a6ee_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_45.context = .yes ∧ e.party check_2448ebc1a6ee_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_45.action = .yes ∧ qualification check_2448ebc1a6ee_45 e = .yes :=
  review_iff check_2448ebc1a6ee_45 e
example : tests check_2448ebc1a6ee_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第三十一条（节选）　自治区、设区的市人民政府应当建立专利预警机制,监测和通报重点区域、行业、产业和技术领域的国内外专利状况、发展趋势和竞争态势。
明示主体的整句履行义务
-/
def check_eff5ff5e8164_31 : Rule :=
  ⟨"自治区、设区的市人民政府", "自治区、设区的市人民政府", "", "建立专利预警机制,监测和通报重点区域、行业、产业和技术领域的国内外专利状况、发展趋势和竞争态势", .duty⟩
theorem rule_eff5ff5e8164_31 (e : Evidence) :
    review check_eff5ff5e8164_31 e = outcome check_eff5ff5e8164_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_eff5ff5e8164_31.context = .yes ∧ e.party check_eff5ff5e8164_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eff5ff5e8164_31.action = .yes ∧ qualification check_eff5ff5e8164_31 e = .yes :=
  review_iff check_eff5ff5e8164_31 e
example : tests check_eff5ff5e8164_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十九条（节选）　县级以上人民政府应当推进教育、医疗、养老等生活性服务业数字化，推动乡村网络远程教育、医疗等应用普及，促进优质公共资源城乡共享。
明示主体的整句履行义务
-/
def check_0abd633ae6c7_69 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "推进教育、医疗、养老等生活性服务业数字化，推动乡村网络远程教育、医疗等应用普及，促进优质公共资源城乡共享", .duty⟩
theorem rule_0abd633ae6c7_69 (e : Evidence) :
    review check_0abd633ae6c7_69 e = outcome check_0abd633ae6c7_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abd633ae6c7_69.context = .yes ∧ e.party check_0abd633ae6c7_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abd633ae6c7_69.action = .yes ∧ qualification check_0abd633ae6c7_69 e = .yes :=
  review_iff check_0abd633ae6c7_69 e
example : tests check_0abd633ae6c7_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二十一条（节选）　县级以上人民政府应当采取措施，加强对家政服务、医疗护理、养老服务、托幼服务等与人民生活密切相关职业的培训指导和市场培育。
明示主体的整句履行义务
-/
def check_9384ca51bc0b_21 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取措施，加强对家政服务、医疗护理、养老服务、托幼服务等与人民生活密切相关职业的培训指导和市场培育", .duty⟩
theorem rule_9384ca51bc0b_21 (e : Evidence) :
    review check_9384ca51bc0b_21 e = outcome check_9384ca51bc0b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9384ca51bc0b_21.context = .yes ∧ e.party check_9384ca51bc0b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9384ca51bc0b_21.action = .yes ∧ qualification check_9384ca51bc0b_21 e = .yes :=
  review_iff check_9384ca51bc0b_21 e
example : tests check_9384ca51bc0b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第十一条（节选）　城市、县人民政府城乡规划主管部门或者自治区人民政府确定的镇人民政府应当完善建设工程规划许可证办理制度，依法逐步扩大建设工程设计方案免于审查范围。
明示主体的整句履行义务
-/
def check_971ee6c30b3c_11 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门或者自治区人民政府确定的镇人民政府", "城市、县人民政府城乡规划主管部门或者自治区人民政府确定的镇人民政府", "", "完善建设工程规划许可证办理制度，依法逐步扩大建设工程设计方案免于审查范围", .duty⟩
theorem rule_971ee6c30b3c_11 (e : Evidence) :
    review check_971ee6c30b3c_11 e = outcome check_971ee6c30b3c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_971ee6c30b3c_11.context = .yes ∧ e.party check_971ee6c30b3c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_971ee6c30b3c_11.action = .yes ∧ qualification check_971ee6c30b3c_11 e = .yes :=
  review_iff check_971ee6c30b3c_11 e
example : tests check_971ee6c30b3c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第七条（节选）　自治区人民政府农业农村主管部门应当会同工业和信息化、卫生健康、市场监督管理、林业等有关部门建立健全六堡茶标准体系，制定完善茶园建设、茶树种植、茶叶加工和品质、仓储陈化等标准，指导监督六堡茶生产经营主体按照标准生产经营。
明示主体的整句履行义务
-/
def check_8100787380ef_7 : Rule :=
  ⟨"自治区人民政府农业农村主管部门", "自治区人民政府农业农村主管部门", "", "会同工业和信息化、卫生健康、市场监督管理、林业等有关部门建立健全六堡茶标准体系，制定完善茶园建设、茶树种植、茶叶加工和品质、仓储陈化等标准，指导监督六堡茶生产经营主体按照标准生产经营", .duty⟩
theorem rule_8100787380ef_7 (e : Evidence) :
    review check_8100787380ef_7 e = outcome check_8100787380ef_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8100787380ef_7.context = .yes ∧ e.party check_8100787380ef_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8100787380ef_7.action = .yes ∧ qualification check_8100787380ef_7 e = .yes :=
  review_iff check_8100787380ef_7 e
example : tests check_8100787380ef_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第九条（节选）　自治区人民政府农业农村主管部门应当会同林业部门和六堡茶产区人民政府加强适制六堡茶的茶树种质资源保护，建立种质资源目录，健全种质资源库（圃）和档案，并加强优良品种的选育、引进、推广工作。
明示主体的整句履行义务
-/
def check_8100787380ef_9 : Rule :=
  ⟨"自治区人民政府农业农村主管部门", "自治区人民政府农业农村主管部门", "", "会同林业部门和六堡茶产区人民政府加强适制六堡茶的茶树种质资源保护，建立种质资源目录，健全种质资源库（圃）和档案，并加强优良品种的选育、引进、推广工作", .duty⟩
theorem rule_8100787380ef_9 (e : Evidence) :
    review check_8100787380ef_9 e = outcome check_8100787380ef_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8100787380ef_9.context = .yes ∧ e.party check_8100787380ef_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8100787380ef_9.action = .yes ∧ qualification check_8100787380ef_9 e = .yes :=
  review_iff check_8100787380ef_9 e
example : tests check_8100787380ef_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十条（节选）　县级以上人民政府卫生健康部门应当会同民政、医疗保障等部门根据老年人口数量和分布以及医疗卫生和养老服务设施资源状况，建立健全医疗卫生机构与养老机构合作机制，促进医疗卫生和养老服务融合发展。
明示主体的整句履行义务
-/
def check_9d2660b36a4d_40 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "县级以上人民政府卫生健康部门", "", "会同民政、医疗保障等部门根据老年人口数量和分布以及医疗卫生和养老服务设施资源状况，建立健全医疗卫生机构与养老机构合作机制，促进医疗卫生和养老服务融合发展", .duty⟩
theorem rule_9d2660b36a4d_40 (e : Evidence) :
    review check_9d2660b36a4d_40 e = outcome check_9d2660b36a4d_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_40.context = .yes ∧ e.party check_9d2660b36a4d_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_40.action = .yes ∧ qualification check_9d2660b36a4d_40 e = .yes :=
  review_iff check_9d2660b36a4d_40 e
example : tests check_9d2660b36a4d_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十四条（节选）　县级以上人民政府医疗保障部门应当优化医疗保险费用报销流程和结算方式，做好老年人异地就医直接结算服务。
明示主体的整句履行义务
-/
def check_9d2660b36a4d_44 : Rule :=
  ⟨"县级以上人民政府医疗保障部门", "县级以上人民政府医疗保障部门", "", "优化医疗保险费用报销流程和结算方式，做好老年人异地就医直接结算服务", .duty⟩
theorem rule_9d2660b36a4d_44 (e : Evidence) :
    review check_9d2660b36a4d_44 e = outcome check_9d2660b36a4d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_44.context = .yes ∧ e.party check_9d2660b36a4d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_44.action = .yes ∧ qualification check_9d2660b36a4d_44 e = .yes :=
  review_iff check_9d2660b36a4d_44 e
example : tests check_9d2660b36a4d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十七条（节选）　承担基本公共卫生服务项目的基层医疗卫生机构应当为老年人建立健康档案，扩展家庭医生签约服务覆盖范围，提供定期免费体检、疾病预防、健康评估、医疗咨询等服务。
明示主体的整句履行义务
-/
def check_9d2660b36a4d_47 : Rule :=
  ⟨"承担基本公共卫生服务项目的基层医疗卫生机构", "承担基本公共卫生服务项目的基层医疗卫生机构", "", "为老年人建立健康档案，扩展家庭医生签约服务覆盖范围，提供定期免费体检、疾病预防、健康评估、医疗咨询等服务", .duty⟩
theorem rule_9d2660b36a4d_47 (e : Evidence) :
    review check_9d2660b36a4d_47 e = outcome check_9d2660b36a4d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_47.context = .yes ∧ e.party check_9d2660b36a4d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_47.action = .yes ∧ qualification check_9d2660b36a4d_47 e = .yes :=
  review_iff check_9d2660b36a4d_47 e
example : tests check_9d2660b36a4d_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第九条（节选）　县级以上人民政府应当组织农业机械化主管部门等有关部门，建立健全农业机械与农艺融合机制，促进农业机械设计研发、制造工艺、作业技术等与农田建设规范、农作物品种选育标准、栽培模式、田间管理等互相适应、融合。
明示主体的整句履行义务
-/
def check_b059cde410f3_9 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织农业机械化主管部门等有关部门，建立健全农业机械与农艺融合机制，促进农业机械设计研发、制造工艺、作业技术等与农田建设规范、农作物品种选育标准、栽培模式、田间管理等互相适应、融合", .duty⟩
theorem rule_b059cde410f3_9 (e : Evidence) :
    review check_b059cde410f3_9 e = outcome check_b059cde410f3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b059cde410f3_9.context = .yes ∧ e.party check_b059cde410f3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b059cde410f3_9.action = .yes ∧ qualification check_b059cde410f3_9 e = .yes :=
  review_iff check_b059cde410f3_9 e
example : tests check_b059cde410f3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第五条（节选）　自治区人民政府应当建立种子储备制度。
明示主体的整句履行义务
-/
def check_d4664004c6ae_5 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立种子储备制度", .duty⟩
theorem rule_d4664004c6ae_5 (e : Evidence) :
    review check_d4664004c6ae_5 e = outcome check_d4664004c6ae_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_5.context = .yes ∧ e.party check_d4664004c6ae_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_5.action = .yes ∧ qualification check_d4664004c6ae_5 e = .yes :=
  review_iff check_d4664004c6ae_5 e
example : tests check_d4664004c6ae_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第七条（节选）　自治区人民政府农业农村主管部门应当建立种质资源库（圃），并根据需要建立种质资源保护区、种质资源保护地，设立保护标志。
明示主体的整句履行义务
-/
def check_d4664004c6ae_7 : Rule :=
  ⟨"自治区人民政府农业农村主管部门", "自治区人民政府农业农村主管部门", "", "建立种质资源库（圃），并根据需要建立种质资源保护区、种质资源保护地，设立保护标志", .duty⟩
theorem rule_d4664004c6ae_7 (e : Evidence) :
    review check_d4664004c6ae_7 e = outcome check_d4664004c6ae_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_7.context = .yes ∧ e.party check_d4664004c6ae_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_7.action = .yes ∧ qualification check_d4664004c6ae_7 e = .yes :=
  review_iff check_d4664004c6ae_7 e
example : tests check_d4664004c6ae_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第八条（节选）　种质资源保护单位应当建立健全管理制度，定期监测、更新农作物种质资源，维护种质资源生长和保存条件，保障种质资源安全。
明示主体的整句履行义务
-/
def check_d4664004c6ae_8 : Rule :=
  ⟨"种质资源保护单位", "种质资源保护单位", "", "建立健全管理制度，定期监测、更新农作物种质资源，维护种质资源生长和保存条件，保障种质资源安全", .duty⟩
theorem rule_d4664004c6ae_8 (e : Evidence) :
    review check_d4664004c6ae_8 e = outcome check_d4664004c6ae_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_8.context = .yes ∧ e.party check_d4664004c6ae_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_8.action = .yes ∧ qualification check_d4664004c6ae_8 e = .yes :=
  review_iff check_d4664004c6ae_8 e
example : tests check_d4664004c6ae_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十条（节选）　种质资源保护单位应当按照国家标准，开展种质资源植物学类别和主要农艺性状等鉴定、评价，发掘优异农作物种质资源特性和利用价值。
明示主体的整句履行义务
-/
def check_d4664004c6ae_10 : Rule :=
  ⟨"种质资源保护单位", "种质资源保护单位", "", "按照国家标准，开展种质资源植物学类别和主要农艺性状等鉴定、评价，发掘优异农作物种质资源特性和利用价值", .duty⟩
theorem rule_d4664004c6ae_10 (e : Evidence) :
    review check_d4664004c6ae_10 e = outcome check_d4664004c6ae_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_10.context = .yes ∧ e.party check_d4664004c6ae_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_10.action = .yes ∧ qualification check_d4664004c6ae_10 e = .yes :=
  review_iff check_d4664004c6ae_10 e
example : tests check_d4664004c6ae_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十四条（节选）　电子商务平台经营者应当对申请进入平台销售种子的经营者身份、地址、联系方式、种子生产经营许可证或者备案文件等信息进行核验、登记，建立登记档案，并定期核验更新。
明示主体的整句履行义务
-/
def check_d4664004c6ae_24 : Rule :=
  ⟨"电子商务平台经营者", "电子商务平台经营者", "", "对申请进入平台销售种子的经营者身份、地址、联系方式、种子生产经营许可证或者备案文件等信息进行核验、登记，建立登记档案，并定期核验更新", .duty⟩
theorem rule_d4664004c6ae_24 (e : Evidence) :
    review check_d4664004c6ae_24 e = outcome check_d4664004c6ae_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_24.context = .yes ∧ e.party check_d4664004c6ae_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_24.action = .yes ∧ qualification check_d4664004c6ae_24 e = .yes :=
  review_iff check_d4664004c6ae_24 e
example : tests check_d4664004c6ae_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十六条（节选）　县级以上人民政府农业农村主管部门应当加强对种子生产经营的监督管理，建立完善种子质量追溯机制，会同公安、市场监督管理等有关部门建立联合执法机制，依法打击品种侵权和生产经营假、劣种子等违法行为，保障农业用种安全。
明示主体的整句履行义务
-/
def check_d4664004c6ae_26 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "加强对种子生产经营的监督管理，建立完善种子质量追溯机制，会同公安、市场监督管理等有关部门建立联合执法机制，依法打击品种侵权和生产经营假、劣种子等违法行为，保障农业用种安全", .duty⟩
theorem rule_d4664004c6ae_26 (e : Evidence) :
    review check_d4664004c6ae_26 e = outcome check_d4664004c6ae_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_26.context = .yes ∧ e.party check_d4664004c6ae_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_26.action = .yes ∧ qualification check_d4664004c6ae_26 e = .yes :=
  review_iff check_d4664004c6ae_26 e
example : tests check_d4664004c6ae_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十八条（节选）　县级以上人民政府农业农村主管部门应当建立种子投诉举报机制，公开投诉举报渠道与方式，及时处理投诉举报，并反馈处理结果，接受社会监督。
明示主体的整句履行义务
-/
def check_d4664004c6ae_28 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "建立种子投诉举报机制，公开投诉举报渠道与方式，及时处理投诉举报，并反馈处理结果，接受社会监督", .duty⟩
theorem rule_d4664004c6ae_28 (e : Evidence) :
    review check_d4664004c6ae_28 e = outcome check_d4664004c6ae_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_28.context = .yes ∧ e.party check_d4664004c6ae_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_28.action = .yes ∧ qualification check_d4664004c6ae_28 e = .yes :=
  review_iff check_d4664004c6ae_28 e
example : tests check_d4664004c6ae_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十三条（节选）　县级以上人民政府可以根据产业发展规划和自身区域优势，建立优势种子、特色种子科研和生产基地，吸引社会资本投入，改善基地基础设施，推进田间基础设施标准化、制种全程机械化、种子加工自动化、流程控制信息化建设。
明示主体的整句选择办理
-/
def check_d4664004c6ae_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据产业发展规划和自身区域优势，建立优势种子、特色种子科研和生产基地，吸引社会资本投入，改善基地基础设施，推进田间基础设施标准化、制种全程机械化、种子加工自动化、流程控制信息化建设", .choice⟩
theorem rule_d4664004c6ae_33 (e : Evidence) :
    review check_d4664004c6ae_33 e = outcome check_d4664004c6ae_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_33.context = .yes ∧ e.party check_d4664004c6ae_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_33.action = .yes ∧ qualification check_d4664004c6ae_33 e = .yes :=
  review_iff check_d4664004c6ae_33 e
example : tests check_d4664004c6ae_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十四条（节选）　县级以上人民政府卫生健康主管部门应当制定生活饮用水水质监测计划,对农村生活饮用水水质卫生进行监测。
明示主体的整句履行义务
-/
def check_a762b80d8c52_24 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "县级以上人民政府卫生健康主管部门", "", "制定生活饮用水水质监测计划,对农村生活饮用水水质卫生进行监测", .duty⟩
theorem rule_a762b80d8c52_24 (e : Evidence) :
    review check_a762b80d8c52_24 e = outcome check_a762b80d8c52_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_24.context = .yes ∧ e.party check_a762b80d8c52_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_24.action = .yes ∧ qualification check_a762b80d8c52_24 e = .yes :=
  review_iff check_a762b80d8c52_24 e
example : tests check_a762b80d8c52_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十三条（节选）　县级以上人民政府古树名木主管部门应当制定预防重大灾害损害古树名木的应急预案，在重大灾害发生时，及时启动应急预案，组织采取相应措施。
明示主体的整句履行义务
-/
def check_84cb87b14cc1_33 : Rule :=
  ⟨"县级以上人民政府古树名木主管部门", "县级以上人民政府古树名木主管部门", "", "制定预防重大灾害损害古树名木的应急预案，在重大灾害发生时，及时启动应急预案，组织采取相应措施", .duty⟩
theorem rule_84cb87b14cc1_33 (e : Evidence) :
    review check_84cb87b14cc1_33 e = outcome check_84cb87b14cc1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_84cb87b14cc1_33.context = .yes ∧ e.party check_84cb87b14cc1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84cb87b14cc1_33.action = .yes ∧ qualification check_84cb87b14cc1_33 e = .yes :=
  review_iff check_84cb87b14cc1_33 e
example : tests check_84cb87b14cc1_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第八条（节选）　自治区人民政府司法行政部门与本级人民法院、人民检察院、公安机关、国家安全机关应当建立司法鉴定工作联动协调机制。
明示主体的整句履行义务
-/
def check_31a6894971ec_8 : Rule :=
  ⟨"自治区人民政府司法行政部门与本级人民法院、人民检察院、公安机关、国家安全机关", "自治区人民政府司法行政部门与本级人民法院、人民检察院、公安机关、国家安全机关", "", "建立司法鉴定工作联动协调机制", .duty⟩
theorem rule_31a6894971ec_8 (e : Evidence) :
    review check_31a6894971ec_8 e = outcome check_31a6894971ec_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a6894971ec_8.context = .yes ∧ e.party check_31a6894971ec_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a6894971ec_8.action = .yes ∧ qualification check_31a6894971ec_8 e = .yes :=
  review_iff check_31a6894971ec_8 e
example : tests check_31a6894971ec_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十六条（节选）　自治区、设区的市人民政府生态环境主管部门应当会同有关部门建立健全危险废物监管体系，对危险废物的产生、收集、贮存、转移、利用、处置实行全过程监督管理。
明示主体的整句履行义务
-/
def check_1bb91f5e4999_36 : Rule :=
  ⟨"自治区、设区的市人民政府生态环境主管部门", "自治区、设区的市人民政府生态环境主管部门", "", "会同有关部门建立健全危险废物监管体系，对危险废物的产生、收集、贮存、转移、利用、处置实行全过程监督管理", .duty⟩
theorem rule_1bb91f5e4999_36 (e : Evidence) :
    review check_1bb91f5e4999_36 e = outcome check_1bb91f5e4999_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_36.context = .yes ∧ e.party check_1bb91f5e4999_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_36.action = .yes ∧ qualification check_1bb91f5e4999_36 e = .yes :=
  review_iff check_1bb91f5e4999_36 e
example : tests check_1bb91f5e4999_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十七条（节选）　自治区人民政府应当组织有关部门编制危险废物集中处置设施、场所的建设规划，科学评估危险废物处置需求，合理布局危险废物集中处置设施、场所，确保本行政区域的危险废物得到妥善处置。
明示主体的整句履行义务
-/
def check_1bb91f5e4999_37 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "组织有关部门编制危险废物集中处置设施、场所的建设规划，科学评估危险废物处置需求，合理布局危险废物集中处置设施、场所，确保本行政区域的危险废物得到妥善处置", .duty⟩
theorem rule_1bb91f5e4999_37 (e : Evidence) :
    review check_1bb91f5e4999_37 e = outcome check_1bb91f5e4999_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_37.context = .yes ∧ e.party check_1bb91f5e4999_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_37.action = .yes ∧ qualification check_1bb91f5e4999_37 e = .yes :=
  review_iff check_1bb91f5e4999_37 e
example : tests check_1bb91f5e4999_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十二条（节选）　自治区人民政府生态环境主管部门应当建立本行政区域危险废物转移电子联单制度。
明示主体的整句履行义务
-/
def check_1bb91f5e4999_42 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "自治区人民政府生态环境主管部门", "", "建立本行政区域危险废物转移电子联单制度", .duty⟩
theorem rule_1bb91f5e4999_42 (e : Evidence) :
    review check_1bb91f5e4999_42 e = outcome check_1bb91f5e4999_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_42.context = .yes ∧ e.party check_1bb91f5e4999_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_42.action = .yes ∧ qualification check_1bb91f5e4999_42 e = .yes :=
  review_iff check_1bb91f5e4999_42 e
example : tests check_1bb91f5e4999_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十三条（节选）　县级以上人民政府交通运输主管部门应当公开本地具有危险废物运输许可资质条件的单位和车辆的信息，加强危险废物道路运输监督和管理，构建全过程、可追溯的电子监管系统，对从事危险废物运输的企业、车辆、从业人员等进行重点检查，保障危险废物道路运输安全。
明示主体的整句履行义务
-/
def check_1bb91f5e4999_43 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "县级以上人民政府交通运输主管部门", "", "公开本地具有危险废物运输许可资质条件的单位和车辆的信息，加强危险废物道路运输监督和管理，构建全过程、可追溯的电子监管系统，对从事危险废物运输的企业、车辆、从业人员等进行重点检查，保障危险废物道路运输安全", .duty⟩
theorem rule_1bb91f5e4999_43 (e : Evidence) :
    review check_1bb91f5e4999_43 e = outcome check_1bb91f5e4999_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_43.context = .yes ∧ e.party check_1bb91f5e4999_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_43.action = .yes ∧ qualification check_1bb91f5e4999_43 e = .yes :=
  review_iff check_1bb91f5e4999_43 e
example : tests check_1bb91f5e4999_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十四条（节选）　自治区人民政府卫生健康、生态环境主管部门应当建立医疗废物信息化管理机制，对医疗卫生机构的医疗废物分类、收集、贮存和集中处置单位的医疗废物运输、处置实行全过程信息化监管。
明示主体的整句履行义务
-/
def check_1bb91f5e4999_44 : Rule :=
  ⟨"自治区人民政府卫生健康、生态环境主管部门", "自治区人民政府卫生健康、生态环境主管部门", "", "建立医疗废物信息化管理机制，对医疗卫生机构的医疗废物分类、收集、贮存和集中处置单位的医疗废物运输、处置实行全过程信息化监管", .duty⟩
theorem rule_1bb91f5e4999_44 (e : Evidence) :
    review check_1bb91f5e4999_44 e = outcome check_1bb91f5e4999_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_44.context = .yes ∧ e.party check_1bb91f5e4999_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_44.action = .yes ∧ qualification check_1bb91f5e4999_44 e = .yes :=
  review_iff check_1bb91f5e4999_44 e
example : tests check_1bb91f5e4999_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十六条（节选）　从事机动车船保养维修活动的企业应当采取防渗漏、防雨、防晒等污染防治措施，按照国家有关规定和环境保护标准对其产生的废矿物油、废铅蓄电池、漆渣等危险废物分类收集、规范贮存，做好台账记录，并将产生的危险废物交由具备相应资质的单位进行处理。
明示主体的整句履行义务
-/
def check_1bb91f5e4999_46 : Rule :=
  ⟨"从事机动车船保养维修活动的企业", "从事机动车船保养维修活动的企业", "", "采取防渗漏、防雨、防晒等污染防治措施，按照国家有关规定和环境保护标准对其产生的废矿物油、废铅蓄电池、漆渣等危险废物分类收集、规范贮存，做好台账记录，并将产生的危险废物交由具备相应资质的单位进行处理", .duty⟩
theorem rule_1bb91f5e4999_46 (e : Evidence) :
    review check_1bb91f5e4999_46 e = outcome check_1bb91f5e4999_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_46.context = .yes ∧ e.party check_1bb91f5e4999_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_46.action = .yes ∧ qualification check_1bb91f5e4999_46 e = .yes :=
  review_iff check_1bb91f5e4999_46 e
example : tests check_1bb91f5e4999_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十七条（节选）　县级以上人民政府应当将涉危险废物突发环境事件应急处置纳入政府应急响应体系，完善环境应急响应预案，加强危险废物环境应急能力建设，保障危险废物应急处置。
明示主体的整句履行义务
-/
def check_1bb91f5e4999_47 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将涉危险废物突发环境事件应急处置纳入政府应急响应体系，完善环境应急响应预案，加强危险废物环境应急能力建设，保障危险废物应急处置", .duty⟩
theorem rule_1bb91f5e4999_47 (e : Evidence) :
    review check_1bb91f5e4999_47 e = outcome check_1bb91f5e4999_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_47.context = .yes ∧ e.party check_1bb91f5e4999_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_47.action = .yes ∧ qualification check_1bb91f5e4999_47 e = .yes :=
  review_iff check_1bb91f5e4999_47 e
example : tests check_1bb91f5e4999_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十二条（节选）　设区的市、县（市）人民政府可以采取先租赁后出让、在法定出让最高年期内合理确定出让年期的方式供应除商品住宅外的产业用地。
明示主体的整句选择办理
-/
def check_0cca74435909_42 : Rule :=
  ⟨"设区的市、县（市）人民政府", "设区的市、县（市）人民政府", "", "采取先租赁后出让、在法定出让最高年期内合理确定出让年期的方式供应除商品住宅外的产业用地", .choice⟩
theorem rule_0cca74435909_42 (e : Evidence) :
    review check_0cca74435909_42 e = outcome check_0cca74435909_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cca74435909_42.context = .yes ∧ e.party check_0cca74435909_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cca74435909_42.action = .yes ∧ qualification check_0cca74435909_42 e = .yes :=
  review_iff check_0cca74435909_42 e
example : tests check_0cca74435909_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第八条（节选）　自治区人民政府生态环境主管部门应当按照国家和自治区有关规定，会同自治区发展改革、工业和信息化、自然资源、住房城乡建设、水利、农业农村、卫生健康、应急、林业、大数据发展等主管部门建立土壤环境基础数据库，纳入全国土壤环境信息平台和自治区数据共享交换平台统一管理，实行数据整合、动态更新和信息共享。
明示主体的整句履行义务
-/
def check_47c7ed41ecfb_8 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "自治区人民政府生态环境主管部门", "", "按照国家和自治区有关规定，会同自治区发展改革、工业和信息化、自然资源、住房城乡建设、水利、农业农村、卫生健康、应急、林业、大数据发展等主管部门建立土壤环境基础数据库，纳入全国土壤环境信息平台和自治区数据共享交换平台统一管理，实行数据整合、动态更新和信息共享", .duty⟩
theorem rule_47c7ed41ecfb_8 (e : Evidence) :
    review check_47c7ed41ecfb_8 e = outcome check_47c7ed41ecfb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_8.context = .yes ∧ e.party check_47c7ed41ecfb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_8.action = .yes ∧ qualification check_47c7ed41ecfb_8 e = .yes :=
  review_iff check_47c7ed41ecfb_8 e
example : tests check_47c7ed41ecfb_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十四条（节选）　自治区人民政府生态环境主管部门应当在国家监测网络基础上，根据土壤环境管理需求，会同发展改革、工业和信息化、自然资源、住房城乡建设、水利、农业农村、卫生健康、应急、林业、大数据发展等主管部门设置自治区土壤环境监测站（点），完善监测体系。
明示主体的整句履行义务
-/
def check_47c7ed41ecfb_14 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "自治区人民政府生态环境主管部门", "", "在国家监测网络基础上，根据土壤环境管理需求，会同发展改革、工业和信息化、自然资源、住房城乡建设、水利、农业农村、卫生健康、应急、林业、大数据发展等主管部门设置自治区土壤环境监测站（点），完善监测体系", .duty⟩
theorem rule_47c7ed41ecfb_14 (e : Evidence) :
    review check_47c7ed41ecfb_14 e = outcome check_47c7ed41ecfb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_14.context = .yes ∧ e.party check_47c7ed41ecfb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_14.action = .yes ∧ qualification check_47c7ed41ecfb_14 e = .yes :=
  review_iff check_47c7ed41ecfb_14 e
example : tests check_47c7ed41ecfb_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门应当制定金融人才培养、引进计划和激励政策，在住房、子女教育、医疗等方面为金融人才提供便利。
明示主体的整句履行义务
-/
def check_5d3eb1b531dd_32 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "制定金融人才培养、引进计划和激励政策，在住房、子女教育、医疗等方面为金融人才提供便利", .duty⟩
theorem rule_5d3eb1b531dd_32 (e : Evidence) :
    review check_5d3eb1b531dd_32 e = outcome check_5d3eb1b531dd_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d3eb1b531dd_32.context = .yes ∧ e.party check_5d3eb1b531dd_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d3eb1b531dd_32.action = .yes ∧ qualification check_5d3eb1b531dd_32 e = .yes :=
  review_iff check_5d3eb1b531dd_32 e
example : tests check_5d3eb1b531dd_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十五条（节选）　城市管理综合执法部门应当制定突发事件应急预案，并根据实际需要和情势变化实行动态管理和调整，建立健全城市管理综合执法应对突发事件工作机制，提升应对突发事件的综合处置能力。
明示主体的整句履行义务
-/
def check_168518b7c9d2_35 : Rule :=
  ⟨"城市管理综合执法部门", "城市管理综合执法部门", "", "制定突发事件应急预案，并根据实际需要和情势变化实行动态管理和调整，建立健全城市管理综合执法应对突发事件工作机制，提升应对突发事件的综合处置能力", .duty⟩
theorem rule_168518b7c9d2_35 (e : Evidence) :
    review check_168518b7c9d2_35 e = outcome check_168518b7c9d2_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_168518b7c9d2_35.context = .yes ∧ e.party check_168518b7c9d2_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_168518b7c9d2_35.action = .yes ∧ qualification check_168518b7c9d2_35 e = .yes :=
  review_iff check_168518b7c9d2_35 e
example : tests check_168518b7c9d2_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当推动制造、交通、能源、农业农村、水利、林业、市政、电力、生态环境、通信等领域传统基础设施的数字化升级改造和教育、卫生健康、文化旅游、社会保障等领域公共服务设施的数字化转型，构建高效协同的融合基础设施体系。
明示主体的整句履行义务
-/
def check_78b8edc354ce_15 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "推动制造、交通、能源、农业农村、水利、林业、市政、电力、生态环境、通信等领域传统基础设施的数字化升级改造和教育、卫生健康、文化旅游、社会保障等领域公共服务设施的数字化转型，构建高效协同的融合基础设施体系", .duty⟩
theorem rule_78b8edc354ce_15 (e : Evidence) :
    review check_78b8edc354ce_15 e = outcome check_78b8edc354ce_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_15.context = .yes ∧ e.party check_78b8edc354ce_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_15.action = .yes ∧ qualification check_78b8edc354ce_15 e = .yes :=
  review_iff check_78b8edc354ce_15 e
example : tests check_78b8edc354ce_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十条（节选）　自治区人民政府大数据主管部门应当会同网信、发展改革、工业和信息化、公安、国家安全、通信管理等相关部门，建立涵盖公共数据存储、流通、开发等环节的安全监管制度，支持公共数据服务地方经济社会发展。
明示主体的整句履行义务
-/
def check_78b8edc354ce_70 : Rule :=
  ⟨"自治区人民政府大数据主管部门", "自治区人民政府大数据主管部门", "", "会同网信、发展改革、工业和信息化、公安、国家安全、通信管理等相关部门，建立涵盖公共数据存储、流通、开发等环节的安全监管制度，支持公共数据服务地方经济社会发展", .duty⟩
theorem rule_78b8edc354ce_70 (e : Evidence) :
    review check_78b8edc354ce_70 e = outcome check_78b8edc354ce_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_70.context = .yes ∧ e.party check_78b8edc354ce_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_70.action = .yes ∧ qualification check_78b8edc354ce_70 e = .yes :=
  review_iff check_78b8edc354ce_70 e
example : tests check_78b8edc354ce_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十八条（节选）　负有安全生产监督管理职责的有关部门应当定期分析本行业、领域发生的生产安全事故情况，并通报同级应急管理部门。
明示主体的整句履行义务
-/
def check_5a84430c13b4_48 : Rule :=
  ⟨"负有安全生产监督管理职责的有关部门", "负有安全生产监督管理职责的有关部门", "", "定期分析本行业、领域发生的生产安全事故情况，并通报同级应急管理部门", .duty⟩
theorem rule_5a84430c13b4_48 (e : Evidence) :
    review check_5a84430c13b4_48 e = outcome check_5a84430c13b4_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_48.context = .yes ∧ e.party check_5a84430c13b4_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_48.action = .yes ∧ qualification check_5a84430c13b4_48 e = .yes :=
  review_iff check_5a84430c13b4_48 e
example : tests check_5a84430c13b4_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十八条（节选）　各级人民政府和公安、民政、人力资源和社会保障、卫生、农业等部门应当在各自职责范围内为被解救的妇女提供康复救助、技能学习和就业机会，扶助其生产，帮助其在家庭和社会上享有与男子平等的权利。
明示主体的整句履行义务
-/
def check_33663d30cb0a_28 : Rule :=
  ⟨"各级人民政府和公安、民政、人力资源和社会保障、卫生、农业等部门", "各级人民政府和公安、民政、人力资源和社会保障、卫生、农业等部门", "", "在各自职责范围内为被解救的妇女提供康复救助、技能学习和就业机会，扶助其生产，帮助其在家庭和社会上享有与男子平等的权利", .duty⟩
theorem rule_33663d30cb0a_28 (e : Evidence) :
    review check_33663d30cb0a_28 e = outcome check_33663d30cb0a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_28.context = .yes ∧ e.party check_33663d30cb0a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_28.action = .yes ∧ qualification check_33663d30cb0a_28 e = .yes :=
  review_iff check_33663d30cb0a_28 e
example : tests check_33663d30cb0a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十三条（节选）　学校应当与公安机关、人民检察院、人民法院、司法行政机关建立法治教育联动机制，并配备法治副校长或者法治辅导员。
明示主体的整句履行义务
-/
def check_8874921c0d76_23 : Rule :=
  ⟨"学校", "学校", "", "与公安机关、人民检察院、人民法院、司法行政机关建立法治教育联动机制，并配备法治副校长或者法治辅导员", .duty⟩
theorem rule_8874921c0d76_23 (e : Evidence) :
    review check_8874921c0d76_23 e = outcome check_8874921c0d76_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_23.context = .yes ∧ e.party check_8874921c0d76_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_23.action = .yes ∧ qualification check_8874921c0d76_23 e = .yes :=
  review_iff check_8874921c0d76_23 e
example : tests check_8874921c0d76_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十九条（节选）　县级以上人民政府及其有关部门应当将进城务工人员随行未成年子女的义务教育和医疗保障纳入发展规划，解决进城务工人员未成年子女在教育、医疗等方面的困难。
明示主体的整句履行义务
-/
def check_8874921c0d76_49 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "将进城务工人员随行未成年子女的义务教育和医疗保障纳入发展规划，解决进城务工人员未成年子女在教育、医疗等方面的困难", .duty⟩
theorem rule_8874921c0d76_49 (e : Evidence) :
    review check_8874921c0d76_49 e = outcome check_8874921c0d76_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_49.context = .yes ∧ e.party check_8874921c0d76_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_49.action = .yes ∧ qualification check_8874921c0d76_49 e = .yes :=
  review_iff check_8874921c0d76_49 e
example : tests check_8874921c0d76_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第七条（节选）　各级人民政府及有关部门、团体、企业、事业等单位应当组织开展经常性的消防宣传教育。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_7 : Rule :=
  ⟨"各级人民政府及有关部门、团体、企业、事业等单位", "各级人民政府及有关部门、团体、企业、事业等单位", "", "组织开展经常性的消防宣传教育", .duty⟩
theorem rule_c72ecc48ed37_7 (e : Evidence) :
    review check_c72ecc48ed37_7 e = outcome check_c72ecc48ed37_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_7.context = .yes ∧ e.party check_c72ecc48ed37_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_7.action = .yes ∧ qualification check_c72ecc48ed37_7 e = .yes :=
  review_iff check_c72ecc48ed37_7 e
example : tests check_c72ecc48ed37_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十六条（节选）　消防行业协会应当加强行业自律管理，发挥行业服务和行业指导作用。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_16 : Rule :=
  ⟨"消防行业协会", "消防行业协会", "", "加强行业自律管理，发挥行业服务和行业指导作用", .duty⟩
theorem rule_c72ecc48ed37_16 (e : Evidence) :
    review check_c72ecc48ed37_16 e = outcome check_c72ecc48ed37_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_16.context = .yes ∧ e.party check_c72ecc48ed37_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_16.action = .yes ∧ qualification check_c72ecc48ed37_16 e = .yes :=
  review_iff check_c72ecc48ed37_16 e
example : tests check_c72ecc48ed37_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十九条（节选）　建设单位应当在申请施工许可或者申请批准开工报告时，提供满足施工需要的消防设计图纸及技术资料，在工程竣工验收合格之日起五个工作日内，报工程所在地县级以上人民政府住房和城乡建设主管部门备案，并如实提供建设工程的相关文件材料。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_19 : Rule :=
  ⟨"建设单位", "建设单位", "", "在申请施工许可或者申请批准开工报告时，提供满足施工需要的消防设计图纸及技术资料，在工程竣工验收合格之日起五个工作日内，报工程所在地县级以上人民政府住房和城乡建设主管部门备案，并如实提供建设工程的相关文件材料", .duty⟩
theorem rule_c72ecc48ed37_19 (e : Evidence) :
    review check_c72ecc48ed37_19 e = outcome check_c72ecc48ed37_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_19.context = .yes ∧ e.party check_c72ecc48ed37_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_19.action = .yes ∧ qualification check_c72ecc48ed37_19 e = .yes :=
  review_iff check_c72ecc48ed37_19 e
example : tests check_c72ecc48ed37_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十条（节选）　县级以上人民政府住房和城乡建设主管部门可以会同县级以上人民政府交通运输、水利、能源、铁路等部门和单位，根据需要建立专业建设工程消防设计审查、消防验收、备案和抽查等工作机制。
明示主体的整句选择办理
-/
def check_c72ecc48ed37_20 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门", "县级以上人民政府住房和城乡建设主管部门", "", "会同县级以上人民政府交通运输、水利、能源、铁路等部门和单位，根据需要建立专业建设工程消防设计审查、消防验收、备案和抽查等工作机制", .choice⟩
theorem rule_c72ecc48ed37_20 (e : Evidence) :
    review check_c72ecc48ed37_20 e = outcome check_c72ecc48ed37_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_20.context = .yes ∧ e.party check_c72ecc48ed37_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_20.action = .yes ∧ qualification check_c72ecc48ed37_20 e = .yes :=
  review_iff check_c72ecc48ed37_20 e
example : tests check_c72ecc48ed37_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十二条（节选）　承包、承租或者受委托经营管理的单位应当在使用管理区域范围内履行消防安全职责。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_32 : Rule :=
  ⟨"承包、承租或者受委托经营管理的单位", "承包、承租或者受委托经营管理的单位", "", "在使用管理区域范围内履行消防安全职责", .duty⟩
theorem rule_c72ecc48ed37_32 (e : Evidence) :
    review check_c72ecc48ed37_32 e = outcome check_c72ecc48ed37_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_32.context = .yes ∧ e.party check_c72ecc48ed37_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_32.action = .yes ∧ qualification check_c72ecc48ed37_32 e = .yes :=
  review_iff check_c72ecc48ed37_32 e
example : tests check_c72ecc48ed37_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十二条（节选）　县级以上人民政府应当将政府专职消防队建设纳入政府目标责任、平安建设范围，对依法登记的政府专职消防队进行管理。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_42 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将政府专职消防队建设纳入政府目标责任、平安建设范围，对依法登记的政府专职消防队进行管理", .duty⟩
theorem rule_c72ecc48ed37_42 (e : Evidence) :
    review check_c72ecc48ed37_42 e = outcome check_c72ecc48ed37_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_42.context = .yes ∧ e.party check_c72ecc48ed37_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_42.action = .yes ∧ qualification check_c72ecc48ed37_42 e = .yes :=
  review_iff check_c72ecc48ed37_42 e
example : tests check_c72ecc48ed37_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十三条（节选）　大型商业综合体、建筑高度超过一百米的公共建筑和各类工业园的产权人或者管理人应当按照规定组建专职消防队、志愿消防队等消防组织，提高自防自救能力。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_43 : Rule :=
  ⟨"大型商业综合体、建筑高度超过一百米的公共建筑和各类工业园的产权人或者管理人", "大型商业综合体、建筑高度超过一百米的公共建筑和各类工业园的产权人或者管理人", "", "按照规定组建专职消防队、志愿消防队等消防组织，提高自防自救能力", .duty⟩
theorem rule_c72ecc48ed37_43 (e : Evidence) :
    review check_c72ecc48ed37_43 e = outcome check_c72ecc48ed37_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_43.context = .yes ∧ e.party check_c72ecc48ed37_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_43.action = .yes ∧ qualification check_c72ecc48ed37_43 e = .yes :=
  review_iff check_c72ecc48ed37_43 e
example : tests check_c72ecc48ed37_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十五条（节选）　县级以上人民政府应当落实国家综合性消防救援人员、政府专职消防人员的经费保障责任。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_45 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "落实国家综合性消防救援人员、政府专职消防人员的经费保障责任", .duty⟩
theorem rule_c72ecc48ed37_45 (e : Evidence) :
    review check_c72ecc48ed37_45 e = outcome check_c72ecc48ed37_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_45.context = .yes ∧ e.party check_c72ecc48ed37_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_45.action = .yes ∧ qualification check_c72ecc48ed37_45 e = .yes :=
  review_iff check_c72ecc48ed37_45 e
example : tests check_c72ecc48ed37_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十六条（节选）　专职消防队的组建单位应当与消防队员依法签订劳动合同或者聘用合同，在合同期限内依法为其办理社会保险，并提供相应的工资和福利待遇。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_46 : Rule :=
  ⟨"专职消防队的组建单位", "专职消防队的组建单位", "", "与消防队员依法签订劳动合同或者聘用合同，在合同期限内依法为其办理社会保险，并提供相应的工资和福利待遇", .duty⟩
theorem rule_c72ecc48ed37_46 (e : Evidence) :
    review check_c72ecc48ed37_46 e = outcome check_c72ecc48ed37_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_46.context = .yes ∧ e.party check_c72ecc48ed37_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_46.action = .yes ∧ qualification check_c72ecc48ed37_46 e = .yes :=
  review_iff check_c72ecc48ed37_46 e
example : tests check_c72ecc48ed37_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十五条（节选）　通信管理部门、电信业务经营单位应当制定应急通信保障预案并定期组织演练，根据消防救援机构应急指挥通信需求加强通信保障，确保现场应急指挥通信畅通。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_55 : Rule :=
  ⟨"通信管理部门、电信业务经营单位", "通信管理部门、电信业务经营单位", "", "制定应急通信保障预案并定期组织演练，根据消防救援机构应急指挥通信需求加强通信保障，确保现场应急指挥通信畅通", .duty⟩
theorem rule_c72ecc48ed37_55 (e : Evidence) :
    review check_c72ecc48ed37_55 e = outcome check_c72ecc48ed37_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_55.context = .yes ∧ e.party check_c72ecc48ed37_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_55.action = .yes ∧ qualification check_c72ecc48ed37_55 e = .yes :=
  review_iff check_c72ecc48ed37_55 e
example : tests check_c72ecc48ed37_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十八条（节选）　各级人民政府应当对本行政区域内履行消防安全职责的情况加强监督检查。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_58 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "对本行政区域内履行消防安全职责的情况加强监督检查", .duty⟩
theorem rule_c72ecc48ed37_58 (e : Evidence) :
    review check_c72ecc48ed37_58 e = outcome check_c72ecc48ed37_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_58.context = .yes ∧ e.party check_c72ecc48ed37_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_58.action = .yes ∧ qualification check_c72ecc48ed37_58 e = .yes :=
  review_iff check_c72ecc48ed37_58 e
example : tests check_c72ecc48ed37_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六十二条（节选）　县级以上人民政府有关部门应当加强消防安全信用监管，按照国家和自治区有关规定将相关信息记入社会信用记录，依法实施守信激励、失信惩戒。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_62 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "加强消防安全信用监管，按照国家和自治区有关规定将相关信息记入社会信用记录，依法实施守信激励、失信惩戒", .duty⟩
theorem rule_c72ecc48ed37_62 (e : Evidence) :
    review check_c72ecc48ed37_62 e = outcome check_c72ecc48ed37_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_62.context = .yes ∧ e.party check_c72ecc48ed37_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_62.action = .yes ∧ qualification check_c72ecc48ed37_62 e = .yes :=
  review_iff check_c72ecc48ed37_62 e
example : tests check_c72ecc48ed37_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府的部署要求做好辖区突发事件的应对工作。
明示主体的整句履行义务
-/
def check_1f21668d2bba_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "按照上级人民政府的部署要求做好辖区突发事件的应对工作", .duty⟩
theorem rule_1f21668d2bba_5 (e : Evidence) :
    review check_1f21668d2bba_5 e = outcome check_1f21668d2bba_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_5.context = .yes ∧ e.party check_1f21668d2bba_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_5.action = .yes ∧ qualification check_1f21668d2bba_5 e = .yes :=
  review_iff check_1f21668d2bba_5 e
example : tests check_1f21668d2bba_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第六条（节选）　驻各地的中央直属、自治区直属单位应当按照履行统一领导职责或者组织处置突发事件的人民政府的要求，对突发事件应对工作予以配合和支持。
明示主体的整句履行义务
-/
def check_1f21668d2bba_6 : Rule :=
  ⟨"驻各地的中央直属、自治区直属单位", "驻各地的中央直属、自治区直属单位", "", "按照履行统一领导职责或者组织处置突发事件的人民政府的要求，对突发事件应对工作予以配合和支持", .duty⟩
theorem rule_1f21668d2bba_6 (e : Evidence) :
    review check_1f21668d2bba_6 e = outcome check_1f21668d2bba_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_6.context = .yes ∧ e.party check_1f21668d2bba_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_6.action = .yes ∧ qualification check_1f21668d2bba_6 e = .yes :=
  review_iff check_1f21668d2bba_6 e
example : tests check_1f21668d2bba_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第七条（节选）　县级以上人民政府应当编制突发事件应急体系建设规划，并纳入本级国民经济和社会发展规划。
明示主体的整句履行义务
-/
def check_1f21668d2bba_7 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "编制突发事件应急体系建设规划，并纳入本级国民经济和社会发展规划", .duty⟩
theorem rule_1f21668d2bba_7 (e : Evidence) :
    review check_1f21668d2bba_7 e = outcome check_1f21668d2bba_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_7.context = .yes ∧ e.party check_1f21668d2bba_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_7.action = .yes ∧ qualification check_1f21668d2bba_7 e = .yes :=
  review_iff check_1f21668d2bba_7 e
example : tests check_1f21668d2bba_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第八条（节选）　县级以上人民政府应当保障突发事件应对工作所需经费。
明示主体的整句履行义务
-/
def check_1f21668d2bba_8 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "保障突发事件应对工作所需经费", .duty⟩
theorem rule_1f21668d2bba_8 (e : Evidence) :
    review check_1f21668d2bba_8 e = outcome check_1f21668d2bba_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_8.context = .yes ∧ e.party check_1f21668d2bba_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_8.action = .yes ∧ qualification check_1f21668d2bba_8 e = .yes :=
  review_iff check_1f21668d2bba_8 e
example : tests check_1f21668d2bba_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十二条（节选）　乡镇人民政府和街道办事处应当根据上级人民政府及其有关部门的应急预案，结合本地实际制定突发事件应急预案。
明示主体的整句履行义务
-/
def check_1f21668d2bba_12 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "", "根据上级人民政府及其有关部门的应急预案，结合本地实际制定突发事件应急预案", .duty⟩
theorem rule_1f21668d2bba_12 (e : Evidence) :
    review check_1f21668d2bba_12 e = outcome check_1f21668d2bba_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_12.context = .yes ∧ e.party check_1f21668d2bba_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_12.action = .yes ∧ qualification check_1f21668d2bba_12 e = .yes :=
  review_iff check_1f21668d2bba_12 e
example : tests check_1f21668d2bba_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十四条（节选）　县级以上人民政府应当统筹管理本级和下一级各类应急预案，组织评估和审核本级专项应急预案，监督检查本行政区域内应急预案编制、修订、备案和实施情况。
明示主体的整句履行义务
-/
def check_1f21668d2bba_14 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "统筹管理本级和下一级各类应急预案，组织评估和审核本级专项应急预案，监督检查本行政区域内应急预案编制、修订、备案和实施情况", .duty⟩
theorem rule_1f21668d2bba_14 (e : Evidence) :
    review check_1f21668d2bba_14 e = outcome check_1f21668d2bba_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_14.context = .yes ∧ e.party check_1f21668d2bba_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_14.action = .yes ∧ qualification check_1f21668d2bba_14 e = .yes :=
  review_iff check_1f21668d2bba_14 e
example : tests check_1f21668d2bba_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当建立技术规范统一的应急平台，并纳入自治区应急平台体系，实现互联互通、资源共享。
明示主体的整句履行义务
-/
def check_1f21668d2bba_16 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "建立技术规范统一的应急平台，并纳入自治区应急平台体系，实现互联互通、资源共享", .duty⟩
theorem rule_1f21668d2bba_16 (e : Evidence) :
    review check_1f21668d2bba_16 e = outcome check_1f21668d2bba_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_16.context = .yes ∧ e.party check_1f21668d2bba_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_16.action = .yes ∧ qualification check_1f21668d2bba_16 e = .yes :=
  review_iff check_1f21668d2bba_16 e
example : tests check_1f21668d2bba_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十四条（节选）　县级以上人民政府应当建立应急交通保障制度，必要时对突发事件现场以及相关通道实行交通管制，开辟专用通道。
明示主体的整句履行义务
-/
def check_1f21668d2bba_24 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立应急交通保障制度，必要时对突发事件现场以及相关通道实行交通管制，开辟专用通道", .duty⟩
theorem rule_1f21668d2bba_24 (e : Evidence) :
    review check_1f21668d2bba_24 e = outcome check_1f21668d2bba_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_24.context = .yes ∧ e.party check_1f21668d2bba_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_24.action = .yes ∧ qualification check_1f21668d2bba_24 e = .yes :=
  review_iff check_1f21668d2bba_24 e
example : tests check_1f21668d2bba_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十五条（节选）　通信行政管理部门应当完善通信应急保障预案，组织、协调通信企业加强公用通信网保障和特殊通信保障体系的建设，确保突发事件应对工作的通信畅通。
明示主体的整句履行义务
-/
def check_1f21668d2bba_25 : Rule :=
  ⟨"通信行政管理部门", "通信行政管理部门", "", "完善通信应急保障预案，组织、协调通信企业加强公用通信网保障和特殊通信保障体系的建设，确保突发事件应对工作的通信畅通", .duty⟩
theorem rule_1f21668d2bba_25 (e : Evidence) :
    review check_1f21668d2bba_25 e = outcome check_1f21668d2bba_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_25.context = .yes ∧ e.party check_1f21668d2bba_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_25.action = .yes ∧ qualification check_1f21668d2bba_25 e = .yes :=
  review_iff check_1f21668d2bba_25 e
example : tests check_1f21668d2bba_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十七条（节选）　县级以上人民政府应当建立健全应急管理培训制度，制定培训规划和年度培训计划，对负有处置突发事件职责的人员进行培训。
明示主体的整句履行义务
-/
def check_1f21668d2bba_27 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全应急管理培训制度，制定培训规划和年度培训计划，对负有处置突发事件职责的人员进行培训", .duty⟩
theorem rule_1f21668d2bba_27 (e : Evidence) :
    review check_1f21668d2bba_27 e = outcome check_1f21668d2bba_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_27.context = .yes ∧ e.party check_1f21668d2bba_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_27.action = .yes ∧ qualification check_1f21668d2bba_27 e = .yes :=
  review_iff check_1f21668d2bba_27 e
example : tests check_1f21668d2bba_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十一条（节选）　履行统一领导职责或者负责组织处置突发事件的人民政府可以根据处置突发事件的需要，采取指导、劝告、建议、制定鼓励政策、提供技术帮助、发布相关信息等方式，引导公民、法人或者其他组织参与或者配合突发事件应对工作。
明示主体的整句选择办理
-/
def check_1f21668d2bba_41 : Rule :=
  ⟨"履行统一领导职责或者负责组织处置突发事件的人民政府", "履行统一领导职责或者负责组织处置突发事件的人民政府", "", "根据处置突发事件的需要，采取指导、劝告、建议、制定鼓励政策、提供技术帮助、发布相关信息等方式，引导公民、法人或者其他组织参与或者配合突发事件应对工作", .choice⟩
theorem rule_1f21668d2bba_41 (e : Evidence) :
    review check_1f21668d2bba_41 e = outcome check_1f21668d2bba_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_41.context = .yes ∧ e.party check_1f21668d2bba_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_41.action = .yes ∧ qualification check_1f21668d2bba_41 e = .yes :=
  review_iff check_1f21668d2bba_41 e
example : tests check_1f21668d2bba_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十七条（节选）　突发事件发生地或者受影响地的县级以上人民政府应当对突发事件造成的损失进行评估，并组织制定恢复重建计划。
明示主体的整句履行义务
-/
def check_1f21668d2bba_47 : Rule :=
  ⟨"突发事件发生地或者受影响地的县级以上人民政府", "突发事件发生地或者受影响地的县级以上人民政府", "", "对突发事件造成的损失进行评估，并组织制定恢复重建计划", .duty⟩
theorem rule_1f21668d2bba_47 (e : Evidence) :
    review check_1f21668d2bba_47 e = outcome check_1f21668d2bba_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_47.context = .yes ∧ e.party check_1f21668d2bba_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_47.action = .yes ∧ qualification check_1f21668d2bba_47 e = .yes :=
  review_iff check_1f21668d2bba_47 e
example : tests check_1f21668d2bba_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第九条（节选）　获得全国无偿献血奉献奖、无偿献血志愿服务终身荣誉奖、无偿捐献造血干细胞奖的个人可以按照政策享受免费游览政府投资主办的公园、风景名胜区、旅游景区等场所，免费乘坐城市公共交通工具和免交公立医院普通门诊诊察费。
明示主体的整句选择办理
-/
def check_bedbd3cbe742_9 : Rule :=
  ⟨"获得全国无偿献血奉献奖、无偿献血志愿服务终身荣誉奖、无偿捐献造血干细胞奖的个人", "获得全国无偿献血奉献奖、无偿献血志愿服务终身荣誉奖、无偿捐献造血干细胞奖的个人", "", "按照政策享受免费游览政府投资主办的公园、风景名胜区、旅游景区等场所，免费乘坐城市公共交通工具和免交公立医院普通门诊诊察费", .choice⟩
theorem rule_bedbd3cbe742_9 (e : Evidence) :
    review check_bedbd3cbe742_9 e = outcome check_bedbd3cbe742_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bedbd3cbe742_9.context = .yes ∧ e.party check_bedbd3cbe742_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bedbd3cbe742_9.action = .yes ∧ qualification check_bedbd3cbe742_9 e = .yes :=
  review_iff check_bedbd3cbe742_9 e
example : tests check_bedbd3cbe742_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十条（节选）　县级以上人民政府应当将老年医疗卫生服务纳入当地医疗卫生服务规划，建立健全医疗卫生机构和养老机构合作机制。
明示主体的整句履行义务
-/
def check_d3d3cafba063_30 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将老年医疗卫生服务纳入当地医疗卫生服务规划，建立健全医疗卫生机构和养老机构合作机制", .duty⟩
theorem rule_d3d3cafba063_30 (e : Evidence) :
    review check_d3d3cafba063_30 e = outcome check_d3d3cafba063_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_30.context = .yes ∧ e.party check_d3d3cafba063_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_30.action = .yes ∧ qualification check_d3d3cafba063_30 e = .yes :=
  review_iff check_d3d3cafba063_30 e
example : tests check_d3d3cafba063_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十一条（节选）　基层医疗卫生机构应当按照国家基本公共卫生服务的规定为辖区内老年人免费建立健康档案，每年至少提供一次免费体格检查和健康指导。
明示主体的整句履行义务
-/
def check_d3d3cafba063_41 : Rule :=
  ⟨"基层医疗卫生机构", "基层医疗卫生机构", "", "按照国家基本公共卫生服务的规定为辖区内老年人免费建立健康档案，每年至少提供一次免费体格检查和健康指导", .duty⟩
theorem rule_d3d3cafba063_41 (e : Evidence) :
    review check_d3d3cafba063_41 e = outcome check_d3d3cafba063_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_41.context = .yes ∧ e.party check_d3d3cafba063_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_41.action = .yes ∧ qualification check_d3d3cafba063_41 e = .yes :=
  review_iff check_d3d3cafba063_41 e
example : tests check_d3d3cafba063_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第十九条（节选）　从事广播电视播出、传输、覆盖等业务的单位应当根据安全播出突发事件的分类、级别和处置原则，制定和及时修订应急预案，定期组织演练，并将应急预案报广播电视行政主管部门备案。
明示主体的整句履行义务
-/
def check_8980488282e3_19 : Rule :=
  ⟨"从事广播电视播出、传输、覆盖等业务的单位", "从事广播电视播出、传输、覆盖等业务的单位", "", "根据安全播出突发事件的分类、级别和处置原则，制定和及时修订应急预案，定期组织演练，并将应急预案报广播电视行政主管部门备案", .duty⟩
theorem rule_8980488282e3_19 (e : Evidence) :
    review check_8980488282e3_19 e = outcome check_8980488282e3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8980488282e3_19.context = .yes ∧ e.party check_8980488282e3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8980488282e3_19.action = .yes ∧ qualification check_8980488282e3_19 e = .yes :=
  review_iff check_8980488282e3_19 e
example : tests check_8980488282e3_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十条（节选）　县级以上人民政府应当推动在公共文化场所、城乡社区、机场车站、景区景点等场所设立志愿服务站点，为志愿者、志愿服务组织开展志愿服务活动提供支持和帮助。
明示主体的整句履行义务
-/
def check_36cb7aec25a5_40 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "推动在公共文化场所、城乡社区、机场车站、景区景点等场所设立志愿服务站点，为志愿者、志愿服务组织开展志愿服务活动提供支持和帮助", .duty⟩
theorem rule_36cb7aec25a5_40 (e : Evidence) :
    review check_36cb7aec25a5_40 e = outcome check_36cb7aec25a5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cb7aec25a5_40.context = .yes ∧ e.party check_36cb7aec25a5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cb7aec25a5_40.action = .yes ∧ qualification check_36cb7aec25a5_40 e = .yes :=
  review_iff check_36cb7aec25a5_40 e
example : tests check_36cb7aec25a5_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十三条（节选）　县级以上人民政府及其卫生计生、人力资源社会保障、民政等有关部门应当保障贫困人口享受基本医疗卫生服务，加强贫困地区乡镇卫生院、村级卫生室及基层医疗卫生队伍建设，改善贫困地区医疗设施条件。
明示主体的整句履行义务
-/
def check_cc06983fe49c_33 : Rule :=
  ⟨"县级以上人民政府及其卫生计生、人力资源社会保障、民政等有关部门", "县级以上人民政府及其卫生计生、人力资源社会保障、民政等有关部门", "", "保障贫困人口享受基本医疗卫生服务，加强贫困地区乡镇卫生院、村级卫生室及基层医疗卫生队伍建设，改善贫困地区医疗设施条件", .duty⟩
theorem rule_cc06983fe49c_33 (e : Evidence) :
    review check_cc06983fe49c_33 e = outcome check_cc06983fe49c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_33.context = .yes ∧ e.party check_cc06983fe49c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_33.action = .yes ∧ qualification check_cc06983fe49c_33 e = .yes :=
  review_iff check_cc06983fe49c_33 e
example : tests check_cc06983fe49c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门应当建立完善与扶贫开发相衔接的城乡居民基本养老保险、城乡居民基本医疗保险、最低生活保障和特困人员救助供养等社会保障制度，将符合条件的贫困人口纳入救助范围，并实行动态管理。
明示主体的整句履行义务
-/
def check_cc06983fe49c_41 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "建立完善与扶贫开发相衔接的城乡居民基本养老保险、城乡居民基本医疗保险、最低生活保障和特困人员救助供养等社会保障制度，将符合条件的贫困人口纳入救助范围，并实行动态管理", .duty⟩
theorem rule_cc06983fe49c_41 (e : Evidence) :
    review check_cc06983fe49c_41 e = outcome check_cc06983fe49c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_41.context = .yes ∧ e.party check_cc06983fe49c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_41.action = .yes ∧ qualification check_cc06983fe49c_41 e = .yes :=
  review_iff check_cc06983fe49c_41 e
example : tests check_cc06983fe49c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十三条（节选）　县级以上人民政府应当根据本行政区域用水总量控制指标和行业用水定额，建立年度水量分配方案，合理配置水资源。
明示主体的整句履行义务
-/
def check_3c0ff846b905_13 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据本行政区域用水总量控制指标和行业用水定额，建立年度水量分配方案，合理配置水资源", .duty⟩
theorem rule_3c0ff846b905_13 (e : Evidence) :
    review check_3c0ff846b905_13 e = outcome check_3c0ff846b905_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0ff846b905_13.context = .yes ∧ e.party check_3c0ff846b905_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0ff846b905_13.action = .yes ∧ qualification check_3c0ff846b905_13 e = .yes :=
  review_iff check_3c0ff846b905_13 e
example : tests check_3c0ff846b905_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十六条（节选）　县级以上人民政府应当在应急打井、挖泉等抗旱用电用油方面给予补贴。
明示主体的整句履行义务
-/
def check_3c0ff846b905_26 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "在应急打井、挖泉等抗旱用电用油方面给予补贴", .duty⟩
theorem rule_3c0ff846b905_26 (e : Evidence) :
    review check_3c0ff846b905_26 e = outcome check_3c0ff846b905_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0ff846b905_26.context = .yes ∧ e.party check_3c0ff846b905_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0ff846b905_26.action = .yes ∧ qualification check_3c0ff846b905_26 e = .yes :=
  review_iff check_3c0ff846b905_26 e
example : tests check_3c0ff846b905_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十一条（节选）　县级以上人民政府公安、市场监督管理、卫生健康、文化旅游、交通运输、生态环境、城市管理等行政执法部门应当健全联合执法机制，针对列入重点治理清单的不文明行为，开展联合执法、重点监管等工作，并将有关情况报告本级精神文明建设工作机构。
明示主体的整句履行义务
-/
def check_641e3d33b94c_51 : Rule :=
  ⟨"县级以上人民政府公安、市场监督管理、卫生健康、文化旅游、交通运输、生态环境、城市管理等行政执法部门", "县级以上人民政府公安、市场监督管理、卫生健康、文化旅游、交通运输、生态环境、城市管理等行政执法部门", "", "健全联合执法机制，针对列入重点治理清单的不文明行为，开展联合执法、重点监管等工作，并将有关情况报告本级精神文明建设工作机构", .duty⟩
theorem rule_641e3d33b94c_51 (e : Evidence) :
    review check_641e3d33b94c_51 e = outcome check_641e3d33b94c_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_51.context = .yes ∧ e.party check_641e3d33b94c_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_51.action = .yes ∧ qualification check_641e3d33b94c_51 e = .yes :=
  review_iff check_641e3d33b94c_51 e
example : tests check_641e3d33b94c_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二十八条（节选）　文物保护单位、文物收藏单位应当制定文物安全突发事件应急预案。
明示主体的整句履行义务
-/
def check_9a7551d8aa07_28 : Rule :=
  ⟨"文物保护单位、文物收藏单位", "文物保护单位、文物收藏单位", "", "制定文物安全突发事件应急预案", .duty⟩
theorem rule_9a7551d8aa07_28 (e : Evidence) :
    review check_9a7551d8aa07_28 e = outcome check_9a7551d8aa07_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7551d8aa07_28.context = .yes ∧ e.party check_9a7551d8aa07_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7551d8aa07_28.action = .yes ∧ qualification check_9a7551d8aa07_28 e = .yes :=
  review_iff check_9a7551d8aa07_28 e
example : tests check_9a7551d8aa07_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第四条（节选）　无线电领域有关行业协会应当加强行业自律，依照法律、法规、规章和章程，组织开展职业道德教育和业务培训，推动无线电从业人员诚信建设，为无线电行业提供行业调查、技术交流与合作、宣传等服务，促进行业健康发展。
明示主体的整句履行义务
-/
def check_1b91ffc9bf2c_4 : Rule :=
  ⟨"无线电领域有关行业协会", "无线电领域有关行业协会", "", "加强行业自律，依照法律、法规、规章和章程，组织开展职业道德教育和业务培训，推动无线电从业人员诚信建设，为无线电行业提供行业调查、技术交流与合作、宣传等服务，促进行业健康发展", .duty⟩
theorem rule_1b91ffc9bf2c_4 (e : Evidence) :
    review check_1b91ffc9bf2c_4 e = outcome check_1b91ffc9bf2c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_4.context = .yes ∧ e.party check_1b91ffc9bf2c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_4.action = .yes ∧ qualification check_1b91ffc9bf2c_4 e = .yes :=
  review_iff check_1b91ffc9bf2c_4 e
example : tests check_1b91ffc9bf2c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第五条（节选）　自治区人民政府无线电主管部门及生态环境、农业农村、海事、广播电视、铁路、民航、通信管理等部门应当加强无线电知识、电磁辐射知识的宣传普及，增强公众保护无线电电磁环境和电磁辐射环境的意识，引导公众依法使用无线电频谱资源。
明示主体的整句履行义务
-/
def check_1b91ffc9bf2c_5 : Rule :=
  ⟨"自治区人民政府无线电主管部门及生态环境、农业农村、海事、广播电视、铁路、民航、通信管理等部门", "自治区人民政府无线电主管部门及生态环境、农业农村、海事、广播电视、铁路、民航、通信管理等部门", "", "加强无线电知识、电磁辐射知识的宣传普及，增强公众保护无线电电磁环境和电磁辐射环境的意识，引导公众依法使用无线电频谱资源", .duty⟩
theorem rule_1b91ffc9bf2c_5 (e : Evidence) :
    review check_1b91ffc9bf2c_5 e = outcome check_1b91ffc9bf2c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_5.context = .yes ∧ e.party check_1b91ffc9bf2c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_5.action = .yes ∧ qualification check_1b91ffc9bf2c_5 e = .yes :=
  review_iff check_1b91ffc9bf2c_5 e
example : tests check_1b91ffc9bf2c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第七条（节选）　自治区人民政府无线电主管部门应当加强对无线电频率资源的统筹使用和管理，优先保障国家安全、公共安全和公共利益的频率使用需求。
明示主体的整句履行义务
-/
def check_1b91ffc9bf2c_7 : Rule :=
  ⟨"自治区人民政府无线电主管部门", "自治区人民政府无线电主管部门", "", "加强对无线电频率资源的统筹使用和管理，优先保障国家安全、公共安全和公共利益的频率使用需求", .duty⟩
theorem rule_1b91ffc9bf2c_7 (e : Evidence) :
    review check_1b91ffc9bf2c_7 e = outcome check_1b91ffc9bf2c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_7.context = .yes ∧ e.party check_1b91ffc9bf2c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_7.action = .yes ∧ qualification check_1b91ffc9bf2c_7 e = .yes :=
  review_iff check_1b91ffc9bf2c_7 e
example : tests check_1b91ffc9bf2c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第八条（节选）　自治区人民政府无线电主管部门应当建立健全无线电信息数据开发、应用制度，推广和利用大数据技术，加强无线电信息数据采集、分析、加工和应用，提高无线电服务保障能力。
明示主体的整句履行义务
-/
def check_1b91ffc9bf2c_8 : Rule :=
  ⟨"自治区人民政府无线电主管部门", "自治区人民政府无线电主管部门", "", "建立健全无线电信息数据开发、应用制度，推广和利用大数据技术，加强无线电信息数据采集、分析、加工和应用，提高无线电服务保障能力", .duty⟩
theorem rule_1b91ffc9bf2c_8 (e : Evidence) :
    review check_1b91ffc9bf2c_8 e = outcome check_1b91ffc9bf2c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_8.context = .yes ∧ e.party check_1b91ffc9bf2c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_8.action = .yes ∧ qualification check_1b91ffc9bf2c_8 e = .yes :=
  review_iff check_1b91ffc9bf2c_8 e
example : tests check_1b91ffc9bf2c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十条（节选）　自治区人民政府无线电主管部门应当加强对无线电频谱资源的管理，引导、鼓励和支持研发、应用提高无线电频谱资源利用效率的新技术、新设备。
明示主体的整句履行义务
-/
def check_1b91ffc9bf2c_10 : Rule :=
  ⟨"自治区人民政府无线电主管部门", "自治区人民政府无线电主管部门", "", "加强对无线电频谱资源的管理，引导、鼓励和支持研发、应用提高无线电频谱资源利用效率的新技术、新设备", .duty⟩
theorem rule_1b91ffc9bf2c_10 (e : Evidence) :
    review check_1b91ffc9bf2c_10 e = outcome check_1b91ffc9bf2c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_10.context = .yes ∧ e.party check_1b91ffc9bf2c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_10.action = .yes ∧ qualification check_1b91ffc9bf2c_10 e = .yes :=
  review_iff check_1b91ffc9bf2c_10 e
example : tests check_1b91ffc9bf2c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十五条（节选）　自治区人民政府无线电主管部门应当会同有关部门，加强对边境、海岸、海岛的无线电信号监测和无线电台（站）的监督管理，维护国家无线电安全。
明示主体的整句履行义务
-/
def check_1b91ffc9bf2c_15 : Rule :=
  ⟨"自治区人民政府无线电主管部门", "自治区人民政府无线电主管部门", "", "会同有关部门，加强对边境、海岸、海岛的无线电信号监测和无线电台（站）的监督管理，维护国家无线电安全", .duty⟩
theorem rule_1b91ffc9bf2c_15 (e : Evidence) :
    review check_1b91ffc9bf2c_15 e = outcome check_1b91ffc9bf2c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_15.context = .yes ∧ e.party check_1b91ffc9bf2c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_15.action = .yes ∧ qualification check_1b91ffc9bf2c_15 e = .yes :=
  review_iff check_1b91ffc9bf2c_15 e
example : tests check_1b91ffc9bf2c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十二条（节选）　机关、团体、企业、事业等单位应当支持无线电管理技术设施建设，向无线电管理技术设施建设开放有关市政设施、公共设施。
明示主体的整句履行义务
-/
def check_1b91ffc9bf2c_22 : Rule :=
  ⟨"机关、团体、企业、事业等单位", "机关、团体、企业、事业等单位", "", "支持无线电管理技术设施建设，向无线电管理技术设施建设开放有关市政设施、公共设施", .duty⟩
theorem rule_1b91ffc9bf2c_22 (e : Evidence) :
    review check_1b91ffc9bf2c_22 e = outcome check_1b91ffc9bf2c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_22.context = .yes ∧ e.party check_1b91ffc9bf2c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_22.action = .yes ∧ qualification check_1b91ffc9bf2c_22 e = .yes :=
  review_iff check_1b91ffc9bf2c_22 e
example : tests check_1b91ffc9bf2c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第六条（节选）　县级以上人民政府林业主管部门应当有计划地组织开展林木种质资源普查、收集、整理、保存、交流和利用工作，建立林木种质资源档案，对林木种质资源进行保护。
明示主体的整句履行义务
-/
def check_a1748d8fa2ae_6 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "县级以上人民政府林业主管部门", "", "有计划地组织开展林木种质资源普查、收集、整理、保存、交流和利用工作，建立林木种质资源档案，对林木种质资源进行保护", .duty⟩
theorem rule_a1748d8fa2ae_6 (e : Evidence) :
    review check_a1748d8fa2ae_6 e = outcome check_a1748d8fa2ae_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1748d8fa2ae_6.context = .yes ∧ e.party check_a1748d8fa2ae_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1748d8fa2ae_6.action = .yes ∧ qualification check_a1748d8fa2ae_6 e = .yes :=
  review_iff check_a1748d8fa2ae_6 e
example : tests check_a1748d8fa2ae_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第九条（节选）　县级以上人民政府林业主管部门应当对林木种质资源库、种质资源保护区、种质资源保护地设立保护标志、建立保护档案，明确保护措施和管护责任人。
明示主体的整句履行义务
-/
def check_a1748d8fa2ae_9 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "县级以上人民政府林业主管部门", "", "对林木种质资源库、种质资源保护区、种质资源保护地设立保护标志、建立保护档案，明确保护措施和管护责任人", .duty⟩
theorem rule_a1748d8fa2ae_9 (e : Evidence) :
    review check_a1748d8fa2ae_9 e = outcome check_a1748d8fa2ae_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1748d8fa2ae_9.context = .yes ∧ e.party check_a1748d8fa2ae_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1748d8fa2ae_9.action = .yes ∧ qualification check_a1748d8fa2ae_9 e = .yes :=
  review_iff check_a1748d8fa2ae_9 e
example : tests check_a1748d8fa2ae_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十二条（节选）　县级人民政府应当组织森林防火区的乡镇人民政府、街道办事处根据森林火灾应急预案制定森林火灾应急处置办法。
明示主体的整句履行义务
-/
def check_5b45c14116b7_12 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "组织森林防火区的乡镇人民政府、街道办事处根据森林火灾应急预案制定森林火灾应急处置办法", .duty⟩
theorem rule_5b45c14116b7_12 (e : Evidence) :
    review check_5b45c14116b7_12 e = outcome check_5b45c14116b7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_12.context = .yes ∧ e.party check_5b45c14116b7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_12.action = .yes ∧ qualification check_5b45c14116b7_12 e = .yes :=
  review_iff check_5b45c14116b7_12 e
example : tests check_5b45c14116b7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十七条（节选）　县级以上人民政府应当鼓励、支持、引导森林防火区的村（居）民委员会以及非国有林业经营单位和个人组建森林火灾群众扑救队伍。
明示主体的整句履行义务
-/
def check_5b45c14116b7_17 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "鼓励、支持、引导森林防火区的村（居）民委员会以及非国有林业经营单位和个人组建森林火灾群众扑救队伍", .duty⟩
theorem rule_5b45c14116b7_17 (e : Evidence) :
    review check_5b45c14116b7_17 e = outcome check_5b45c14116b7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_17.context = .yes ∧ e.party check_5b45c14116b7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_17.action = .yes ∧ qualification check_5b45c14116b7_17 e = .yes :=
  review_iff check_5b45c14116b7_17 e
example : tests check_5b45c14116b7_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当每年组织一次以上森林火灾应急预案演练。
明示主体的整句履行义务
-/
def check_5b45c14116b7_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "每年组织一次以上森林火灾应急预案演练", .duty⟩
theorem rule_5b45c14116b7_29 (e : Evidence) :
    review check_5b45c14116b7_29 e = outcome check_5b45c14116b7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_29.context = .yes ∧ e.party check_5b45c14116b7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_29.action = .yes ∧ qualification check_5b45c14116b7_29 e = .yes :=
  review_iff check_5b45c14116b7_29 e
example : tests check_5b45c14116b7_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十条（节选）　县级以上气象主管机构应当会同有关部门开展农业、林业气象灾害监测预报预警服务，根据气象灾害防御需要，开发利用农业、林业和生态气候资源。
明示主体的整句履行义务
-/
def check_9f0c7729a1d4_10 : Rule :=
  ⟨"县级以上气象主管机构", "县级以上气象主管机构", "", "会同有关部门开展农业、林业气象灾害监测预报预警服务，根据气象灾害防御需要，开发利用农业、林业和生态气候资源", .duty⟩
theorem rule_9f0c7729a1d4_10 (e : Evidence) :
    review check_9f0c7729a1d4_10 e = outcome check_9f0c7729a1d4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_10.context = .yes ∧ e.party check_9f0c7729a1d4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_10.action = .yes ∧ qualification check_9f0c7729a1d4_10 e = .yes :=
  review_iff check_9f0c7729a1d4_10 e
example : tests check_9f0c7729a1d4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第二十二条（节选）　县级以上人民政府应当加强气象预警与灾害预报的联动，完善突发事件预警发布平台，组织新闻媒体、电信运营商建立气象灾害预警信息快速发布通道，及时、准确、无偿播发或者刊载气象灾害预警信息。
明示主体的整句履行义务
-/
def check_9f0c7729a1d4_22 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强气象预警与灾害预报的联动，完善突发事件预警发布平台，组织新闻媒体、电信运营商建立气象灾害预警信息快速发布通道，及时、准确、无偿播发或者刊载气象灾害预警信息", .duty⟩
theorem rule_9f0c7729a1d4_22 (e : Evidence) :
    review check_9f0c7729a1d4_22 e = outcome check_9f0c7729a1d4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_22.context = .yes ∧ e.party check_9f0c7729a1d4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_22.action = .yes ∧ qualification check_9f0c7729a1d4_22 e = .yes :=
  review_iff check_9f0c7729a1d4_22 e
example : tests check_9f0c7729a1d4_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第十九条（节选）　县级以上人民政府应当组织本辖区水文机构及有关部门建设旱情灾害监测系统和洪水预报预警系统，加强对重点旱区、大石山区旱区的旱情监测和主要河流的洪水监测。
明示主体的整句履行义务
-/
def check_11b53b821def_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织本辖区水文机构及有关部门建设旱情灾害监测系统和洪水预报预警系统，加强对重点旱区、大石山区旱区的旱情监测和主要河流的洪水监测", .duty⟩
theorem rule_11b53b821def_19 (e : Evidence) :
    review check_11b53b821def_19 e = outcome check_11b53b821def_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_19.context = .yes ∧ e.party check_11b53b821def_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_19.action = .yes ∧ qualification check_11b53b821def_19 e = .yes :=
  review_iff check_11b53b821def_19 e
example : tests check_11b53b821def_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第十九条（节选）　水路运输经营者应当按照规定为船舶配备消防救生设备，并定期进行检查，及时更换不合格的设备。
明示主体的整句履行义务
-/
def check_df6a4cf76645_19 : Rule :=
  ⟨"水路运输经营者", "水路运输经营者", "", "按照规定为船舶配备消防救生设备，并定期进行检查，及时更换不合格的设备", .duty⟩
theorem rule_df6a4cf76645_19 (e : Evidence) :
    review check_df6a4cf76645_19 e = outcome check_df6a4cf76645_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_df6a4cf76645_19.context = .yes ∧ e.party check_df6a4cf76645_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df6a4cf76645_19.action = .yes ∧ qualification check_df6a4cf76645_19 e = .yes :=
  review_iff check_df6a4cf76645_19 e
example : tests check_df6a4cf76645_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第六条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全沟通协调机制，做好法律援助权利告知、申请转交、案件办理等方面的衔接工作，在各自职责范围内保障当事人依法获得法律援助，为法律援助人员依法了解案件有关情况、阅卷、会见等提供便利。
明示主体的整句履行义务
-/
def check_0418f6275e43_6 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、司法行政部门", "人民法院、人民检察院、公安机关、司法行政部门", "", "建立健全沟通协调机制，做好法律援助权利告知、申请转交、案件办理等方面的衔接工作，在各自职责范围内保障当事人依法获得法律援助，为法律援助人员依法了解案件有关情况、阅卷、会见等提供便利", .duty⟩
theorem rule_0418f6275e43_6 (e : Evidence) :
    review check_0418f6275e43_6 e = outcome check_0418f6275e43_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0418f6275e43_6.context = .yes ∧ e.party check_0418f6275e43_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0418f6275e43_6.action = .yes ∧ qualification check_0418f6275e43_6 e = .yes :=
  review_iff check_0418f6275e43_6 e
example : tests check_0418f6275e43_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第八条（节选）　医疗机构、通信、保险、船舶运输等有关企事业单位和个人应当协助配合做好海上搜寻救助有关工作。
明示主体的整句履行义务
-/
def check_2042e8c3318b_8 : Rule :=
  ⟨"医疗机构、通信、保险、船舶运输等有关企事业单位和个人", "医疗机构、通信、保险、船舶运输等有关企事业单位和个人", "", "协助配合做好海上搜寻救助有关工作", .duty⟩
theorem rule_2042e8c3318b_8 (e : Evidence) :
    review check_2042e8c3318b_8 e = outcome check_2042e8c3318b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2042e8c3318b_8.context = .yes ∧ e.party check_2042e8c3318b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2042e8c3318b_8.action = .yes ∧ qualification check_2042e8c3318b_8 e = .yes :=
  review_iff check_2042e8c3318b_8 e
example : tests check_2042e8c3318b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十条（节选）　海事、气象、海洋、水利、渔业、国土资源等有关部门和单位应当按照各自职责及时收集、研究分析可能造成海上突发事件发生的信息，根据国家有关规定及时发布预警信息，并及时向海上搜寻救助机构通报。
明示主体的整句履行义务
-/
def check_2042e8c3318b_10 : Rule :=
  ⟨"海事、气象、海洋、水利、渔业、国土资源等有关部门和单位", "海事、气象、海洋、水利、渔业、国土资源等有关部门和单位", "", "按照各自职责及时收集、研究分析可能造成海上突发事件发生的信息，根据国家有关规定及时发布预警信息，并及时向海上搜寻救助机构通报", .duty⟩
theorem rule_2042e8c3318b_10 (e : Evidence) :
    review check_2042e8c3318b_10 e = outcome check_2042e8c3318b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2042e8c3318b_10.context = .yes ∧ e.party check_2042e8c3318b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2042e8c3318b_10.action = .yes ∧ qualification check_2042e8c3318b_10 e = .yes :=
  review_iff check_2042e8c3318b_10 e
example : tests check_2042e8c3318b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十三条（节选）　沿海县级以上人民政府应当组织有关部门制定赤潮、风暴潮、海浪、海啸等海洋自然灾害和重大海洋环境污染事故的应急预案。
明示主体的整句履行义务
-/
def check_14f0bb271a82_13 : Rule :=
  ⟨"沿海县级以上人民政府", "沿海县级以上人民政府", "", "组织有关部门制定赤潮、风暴潮、海浪、海啸等海洋自然灾害和重大海洋环境污染事故的应急预案", .duty⟩
theorem rule_14f0bb271a82_13 (e : Evidence) :
    review check_14f0bb271a82_13 e = outcome check_14f0bb271a82_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_13.context = .yes ∧ e.party check_14f0bb271a82_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_13.action = .yes ∧ qualification check_14f0bb271a82_13 e = .yes :=
  review_iff check_14f0bb271a82_13 e
example : tests check_14f0bb271a82_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第六条（节选）　县级以上人民政府应当按照国家有关规定建立健全燃气应急储备制度，组织编制燃气储备应急预案，依据规划预留燃气应急气源储备设施建设用地，组织建设燃气应急储备设施，采取综合措施提高燃气应急保障能力。
明示主体的整句履行义务
-/
def check_b298f7706940_6 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "按照国家有关规定建立健全燃气应急储备制度，组织编制燃气储备应急预案，依据规划预留燃气应急气源储备设施建设用地，组织建设燃气应急储备设施，采取综合措施提高燃气应急保障能力", .duty⟩
theorem rule_b298f7706940_6 (e : Evidence) :
    review check_b298f7706940_6 e = outcome check_b298f7706940_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_6.context = .yes ∧ e.party check_b298f7706940_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_6.action = .yes ∧ qualification check_b298f7706940_6 e = .yes :=
  review_iff check_b298f7706940_6 e
example : tests check_b298f7706940_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十条（节选）　燃气经营者以及其他有关单位和个人应当予以配合，承担相关应急任务。
明示主体的整句履行义务
-/
def check_b298f7706940_40 : Rule :=
  ⟨"燃气经营者以及其他有关单位和个人", "燃气经营者以及其他有关单位和个人", "", "予以配合，承担相关应急任务", .duty⟩
theorem rule_b298f7706940_40 (e : Evidence) :
    review check_b298f7706940_40 e = outcome check_b298f7706940_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_40.context = .yes ∧ e.party check_b298f7706940_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_40.action = .yes ∧ qualification check_b298f7706940_40 e = .yes :=
  review_iff check_b298f7706940_40 e
example : tests check_b298f7706940_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十一条（节选）　燃气经营者应当按照国家和自治区有关规定，在燃气设施所在地、敷设有燃气管道的道路交叉口以及重要燃气设施显著位置设置醒目、统一的安全警示标志。
明示主体的整句履行义务
-/
def check_b298f7706940_41 : Rule :=
  ⟨"燃气经营者", "燃气经营者", "", "按照国家和自治区有关规定，在燃气设施所在地、敷设有燃气管道的道路交叉口以及重要燃气设施显著位置设置醒目、统一的安全警示标志", .duty⟩
theorem rule_b298f7706940_41 (e : Evidence) :
    review check_b298f7706940_41 e = outcome check_b298f7706940_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_41.context = .yes ∧ e.party check_b298f7706940_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_41.action = .yes ∧ qualification check_b298f7706940_41 e = .yes :=
  review_iff check_b298f7706940_41 e
example : tests check_b298f7706940_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十二条（节选）　医疗卫生机构应当按照规定开展戒烟医疗服务，为吸烟者提供戒烟咨询和指导。
明示主体的整句履行义务
-/
def check_ffdad61ffdf1_42 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "按照规定开展戒烟医疗服务，为吸烟者提供戒烟咨询和指导", .duty⟩
theorem rule_ffdad61ffdf1_42 (e : Evidence) :
    review check_ffdad61ffdf1_42 e = outcome check_ffdad61ffdf1_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_42.context = .yes ∧ e.party check_ffdad61ffdf1_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_42.action = .yes ∧ qualification check_ffdad61ffdf1_42 e = .yes :=
  review_iff check_ffdad61ffdf1_42 e
example : tests check_ffdad61ffdf1_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十六条（节选）　公安机关工作人员不得参与、变相参与特种行业经营活动或者为特种行业违法犯罪活动提供庇护。
明示主体的整句禁止行为
-/
def check_a57812cb04a6_26 : Rule :=
  ⟨"公安机关工作人员", "公安机关工作人员", "", "参与、变相参与特种行业经营活动或者为特种行业违法犯罪活动提供庇护", .ban⟩
theorem rule_a57812cb04a6_26 (e : Evidence) :
    review check_a57812cb04a6_26 e = outcome check_a57812cb04a6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57812cb04a6_26.context = .yes ∧ e.party check_a57812cb04a6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57812cb04a6_26.action = .yes ∧ qualification check_a57812cb04a6_26 e = .yes :=
  review_iff check_a57812cb04a6_26 e
example : tests check_a57812cb04a6_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
