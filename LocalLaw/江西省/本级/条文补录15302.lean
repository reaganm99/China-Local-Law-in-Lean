import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第三十四条（节选）　森林火灾信息由县级以上人民政府森林防火指挥机构或者林业主管部门按照规定的权限向社会发布，其他任何单位和个人不得擅自发布。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06fceebdb4c2_34 : Rule :=
  ⟨"森林火灾信息由县级以上人民政府森林防火指挥机构或者林业主管部门按照规定的权限向社会发布", "其他任何单位和个人", "", "擅自发布", .ban⟩
theorem rule_06fceebdb4c2_34 (e : Evidence) :
    review check_06fceebdb4c2_34 e = outcome check_06fceebdb4c2_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_06fceebdb4c2_34.context = .yes ∧ e.party check_06fceebdb4c2_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06fceebdb4c2_34.action = .yes ∧ qualification check_06fceebdb4c2_34 e = .yes :=
  review_iff check_06fceebdb4c2_34 e
example : tests check_06fceebdb4c2_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第六条（节选）　科学技术、气象、市场监督管理、海关、生态环境等部门和单位应当按照各自的职责，做好植物保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57b3eac4a48f_6 : Rule :=
  ⟨"科学技术、气象、市场监督管理、海关、生态环境等部门和单位", "科学技术、气象、市场监督管理、海关、生态环境等部门和单位", "", "按照各自的职责，做好植物保护工作", .duty⟩
theorem rule_57b3eac4a48f_6 (e : Evidence) :
    review check_57b3eac4a48f_6 e = outcome check_57b3eac4a48f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_57b3eac4a48f_6.context = .yes ∧ e.party check_57b3eac4a48f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57b3eac4a48f_6.action = .yes ∧ qualification check_57b3eac4a48f_6 e = .yes :=
  review_iff check_57b3eac4a48f_6 e
example : tests check_57b3eac4a48f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第十三条（节选）　县级以上人民政府及其有关部门和残疾人联合会应当组织和指导城乡社区服务组织开展社区残疾筛查，了解社区残疾人康复需求，建立康复服务档案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d81521eaaf1_13 : Rule :=
  ⟨"县级以上人民政府及其有关部门和残疾人联合会", "本分句依上下文确定的适用主体", "", "组织和指导城乡社区服务组织开展社区残疾筛查，了解社区残疾人康复需求，建立康复服务档案", .duty⟩
theorem rule_2d81521eaaf1_13 (e : Evidence) :
    review check_2d81521eaaf1_13 e = outcome check_2d81521eaaf1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d81521eaaf1_13.context = .yes ∧ e.party check_2d81521eaaf1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d81521eaaf1_13.action = .yes ∧ qualification check_2d81521eaaf1_13 e = .yes :=
  review_iff check_2d81521eaaf1_13 e
example : tests check_2d81521eaaf1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当建立国有企业和民营经济组织协同创新机制，引导国有企业与民营经济组织协作配套和协同创造，定期组织开展项目投资、技术对接、场景开放、数据资源共享等交流活动，促进民营经济组织的产品和服务进入国有企业供应链体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d38638ae8f6_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "建立国有企业和民营经济组织协同创新机制，引导国有企业与民营经济组织协作配套和协同创造，定期组织开展项目投资、技术对接、场景开放、数据资源共享等交流活动，促进民营经济组织的产品和服务进入国有企业供应链体系", .duty⟩
theorem rule_5d38638ae8f6_27 (e : Evidence) :
    review check_5d38638ae8f6_27 e = outcome check_5d38638ae8f6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d38638ae8f6_27.context = .yes ∧ e.party check_5d38638ae8f6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d38638ae8f6_27.action = .yes ∧ qualification check_5d38638ae8f6_27 e = .yes :=
  review_iff check_5d38638ae8f6_27 e
example : tests check_5d38638ae8f6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第五条（节选）　公安、交通运输、市场监督管理、水利、生态环境、海关等部门，应当在各自的职责范围内做好水产种苗的监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4d6dc9cb056_5 : Rule :=
  ⟨"公安、交通运输、市场监督管理、水利、生态环境、海关等部门，", "本分句依上下文确定的适用主体", "", "在各自的职责范围内做好水产种苗的监督管理工作", .duty⟩
theorem rule_e4d6dc9cb056_5 (e : Evidence) :
    review check_e4d6dc9cb056_5 e = outcome check_e4d6dc9cb056_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4d6dc9cb056_5.context = .yes ∧ e.party check_e4d6dc9cb056_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4d6dc9cb056_5.action = .yes ∧ qualification check_e4d6dc9cb056_5 e = .yes :=
  review_iff check_e4d6dc9cb056_5 e
example : tests check_e4d6dc9cb056_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第五条（节选）　县级以上人民政府交通运输、水利、农业农村、生态环境、林业、应急管理、消防救援、教育、民政、文化和旅游、商务、自然资源、市场监督管理、体育等部门，应当在各自职责范围内依法协助公安机关做好水域治安管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a45a8e9afb35_5 : Rule :=
  ⟨"县级以上人民政府交通运输、水利、农业农村、生态环境、林业、应急管理、消防救援、教育、民政、文化和旅游、商务、自然资源、市场监督管理、体育等部门，", "本分句依上下文确定的适用主体", "", "在各自职责范围内依法协助公安机关做好水域治安管理工作", .duty⟩
theorem rule_a45a8e9afb35_5 (e : Evidence) :
    review check_a45a8e9afb35_5 e = outcome check_a45a8e9afb35_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a45a8e9afb35_5.context = .yes ∧ e.party check_a45a8e9afb35_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a45a8e9afb35_5.action = .yes ∧ qualification check_a45a8e9afb35_5 e = .yes :=
  review_iff check_a45a8e9afb35_5 e
example : tests check_a45a8e9afb35_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第十七条（节选）　从事打捞业的单位或者个人，应当依法从事打捞并建立打捞物品登记制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a45a8e9afb35_17 : Rule :=
  ⟨"从事打捞业的单位或者个人，", "本分句依上下文确定的适用主体", "依法", "从事打捞并建立打捞物品登记制度", .duty⟩
theorem rule_a45a8e9afb35_17 (e : Evidence) :
    review check_a45a8e9afb35_17 e = outcome check_a45a8e9afb35_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a45a8e9afb35_17.context = .yes ∧ e.party check_a45a8e9afb35_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a45a8e9afb35_17.action = .yes ∧ qualification check_a45a8e9afb35_17 e = .yes :=
  review_iff check_a45a8e9afb35_17 e
example : tests check_a45a8e9afb35_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第二十三条（节选）　船舶上发生治安案件、治安事件时，有关船舶从业人员应当立即向公安机关报告，并协助公安机关进行调查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a45a8e9afb35_23 : Rule :=
  ⟨"船舶上发生治安案件、治安事件时", "有关船舶从业人员", "立即", "向公安机关报告，并协助公安机关进行调查", .duty⟩
theorem rule_a45a8e9afb35_23 (e : Evidence) :
    review check_a45a8e9afb35_23 e = outcome check_a45a8e9afb35_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a45a8e9afb35_23.context = .yes ∧ e.party check_a45a8e9afb35_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a45a8e9afb35_23.action = .yes ∧ qualification check_a45a8e9afb35_23 e = .yes :=
  review_iff check_a45a8e9afb35_23 e
example : tests check_a45a8e9afb35_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十五条（节选）　开发、利用地表水，应当维持江河的合理流量和湖泊、水库的合理水位，维护水体的自然净化能力，防止对生态环境造成破坏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0bbe7789089_15 : Rule :=
  ⟨"开发、利用地表水，", "本分句依上下文确定的适用主体", "", "维持江河的合理流量和湖泊、水库的合理水位，维护水体的自然净化能力，防止对生态环境造成破坏", .duty⟩
theorem rule_a0bbe7789089_15 (e : Evidence) :
    review check_a0bbe7789089_15 e = outcome check_a0bbe7789089_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0bbe7789089_15.context = .yes ∧ e.party check_a0bbe7789089_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0bbe7789089_15.action = .yes ∧ qualification check_a0bbe7789089_15 e = .yes :=
  review_iff check_a0bbe7789089_15 e
example : tests check_a0bbe7789089_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第四十七条（节选）　水资源紧缺地区应当根据当地自然条件、经济发展水平，发展耐旱作物和品种。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0bbe7789089_47 : Rule :=
  ⟨"水资源紧缺地区", "本分句依上下文确定的适用主体", "", "根据当地自然条件、经济发展水平，发展耐旱作物和品种", .duty⟩
theorem rule_a0bbe7789089_47 (e : Evidence) :
    review check_a0bbe7789089_47 e = outcome check_a0bbe7789089_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0bbe7789089_47.context = .yes ∧ e.party check_a0bbe7789089_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0bbe7789089_47.action = .yes ∧ qualification check_a0bbe7789089_47 e = .yes :=
  review_iff check_a0bbe7789089_47 e
example : tests check_a0bbe7789089_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第五十四条（节选）　发展水路交通应当统筹兼顾水生生物资源、水生态环境的保护，重点保护饮用水水源地、水生生物保护区和鸟类栖息地等重要、敏感生态功能区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44737141bb83_54 : Rule :=
  ⟨"发展水路交通", "本分句依上下文确定的适用主体", "", "统筹兼顾水生生物资源、水生态环境的保护，重点保护饮用水水源地、水生生物保护区和鸟类栖息地等重要、敏感生态功能区", .duty⟩
theorem rule_44737141bb83_54 (e : Evidence) :
    review check_44737141bb83_54 e = outcome check_44737141bb83_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_44737141bb83_54.context = .yes ∧ e.party check_44737141bb83_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44737141bb83_54.action = .yes ∧ qualification check_44737141bb83_54 e = .yes :=
  review_iff check_44737141bb83_54 e
example : tests check_44737141bb83_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第二条（节选）　在本省行政区域内从事测绘以及相关管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7233263cad29_2 : Rule :=
  ⟨"在本省行政区域内从事测绘以及相关管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_7233263cad29_2 (e : Evidence) :
    review check_7233263cad29_2 e = outcome check_7233263cad29_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_7233263cad29_2.context = .yes ∧ e.party check_7233263cad29_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7233263cad29_2.action = .yes ∧ qualification check_7233263cad29_2 e = .yes :=
  review_iff check_7233263cad29_2 e
example : tests check_7233263cad29_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第二十二条（节选）　建筑物或者场所出租使用的，产权方与承租方应当以书面形式明确各方消防安全责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af7a4912421b_22 : Rule :=
  ⟨"建筑物或者场所出租使用的，产权方与承租方", "本分句依上下文确定的适用主体", "", "以书面形式明确各方消防安全责任", .duty⟩
theorem rule_af7a4912421b_22 (e : Evidence) :
    review check_af7a4912421b_22 e = outcome check_af7a4912421b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_22.context = .yes ∧ e.party check_af7a4912421b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_22.action = .yes ∧ qualification check_af7a4912421b_22 e = .yes :=
  review_iff check_af7a4912421b_22 e
example : tests check_af7a4912421b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十条（节选）　托儿所、幼儿园、学校、养老院、福利院、医院等单位的灭火和应急疏散预案，应当包含在火灾发生时保护婴幼儿、学生、老人、残疾人、病人的相应措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af7a4912421b_40 : Rule :=
  ⟨"托儿所、幼儿园、学校、养老院、福利院、医院等单位的灭火和应急疏散预案，", "本分句依上下文确定的适用主体", "", "包含在火灾发生时保护婴幼儿、学生、老人、残疾人、病人的相应措施", .duty⟩
theorem rule_af7a4912421b_40 (e : Evidence) :
    review check_af7a4912421b_40 e = outcome check_af7a4912421b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_40.context = .yes ∧ e.party check_af7a4912421b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_40.action = .yes ∧ qualification check_af7a4912421b_40 e = .yes :=
  review_iff check_af7a4912421b_40 e
example : tests check_af7a4912421b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五十八条（节选）　火灾现场总指挥由现场的消防救援机构最高行政领导担任，参与火灾扑救及现场人员必须服从火灾现场总指挥的统一指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af7a4912421b_58 : Rule :=
  ⟨"火灾现场总指挥由现场的消防救援机构最高行政领导担任", "参与火灾扑救及现场人员", "", "服从火灾现场总指挥的统一指挥", .duty⟩
theorem rule_af7a4912421b_58 (e : Evidence) :
    review check_af7a4912421b_58 e = outcome check_af7a4912421b_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_58.context = .yes ∧ e.party check_af7a4912421b_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_58.action = .yes ∧ qualification check_af7a4912421b_58 e = .yes :=
  review_iff check_af7a4912421b_58 e
example : tests check_af7a4912421b_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第七十五条（节选）　根据国家和本省有关规定聘用的合同制消防员，经培训考试合格后可以协助消防救援机构工作人员从事消防监督检查、火灾事故调查等工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af7a4912421b_75 : Rule :=
  ⟨"根据国家和本省有关规定聘用的合同制消防员，经培训考试合格后", "本分句依上下文确定的适用主体", "", "协助消防救援机构工作人员从事消防监督检查、火灾事故调查等工作", .choice⟩
theorem rule_af7a4912421b_75 (e : Evidence) :
    review check_af7a4912421b_75 e = outcome check_af7a4912421b_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_75.context = .yes ∧ e.party check_af7a4912421b_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_75.action = .yes ∧ qualification check_af7a4912421b_75 e = .yes :=
  review_iff check_af7a4912421b_75 e
example : tests check_af7a4912421b_75 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第四十二条（节选）　从事水产养殖的单位应当建立水产品质量检验制度，保证水产品质量安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1aa3b7c3a431_42 : Rule :=
  ⟨"从事水产养殖的单位", "从事水产养殖的单位", "", "建立水产品质量检验制度，保证水产品质量安全", .duty⟩
theorem rule_1aa3b7c3a431_42 (e : Evidence) :
    review check_1aa3b7c3a431_42 e = outcome check_1aa3b7c3a431_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aa3b7c3a431_42.context = .yes ∧ e.party check_1aa3b7c3a431_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aa3b7c3a431_42.action = .yes ∧ qualification check_1aa3b7c3a431_42 e = .yes :=
  review_iff check_1aa3b7c3a431_42 e
example : tests check_1aa3b7c3a431_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二十七条（节选）　对农用薄膜、农药容器、捕捞网具等不可降解或者难以腐烂的废弃物，其使用者应当回收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_017f367cf7cb_27 : Rule :=
  ⟨"对农用薄膜、农药容器、捕捞网具等不可降解或者难以腐烂的废弃物", "其使用者", "", "回收", .duty⟩
theorem rule_017f367cf7cb_27 (e : Evidence) :
    review check_017f367cf7cb_27 e = outcome check_017f367cf7cb_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_017f367cf7cb_27.context = .yes ∧ e.party check_017f367cf7cb_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_017f367cf7cb_27.action = .yes ∧ qualification check_017f367cf7cb_27 e = .yes :=
  review_iff check_017f367cf7cb_27 e
example : tests check_017f367cf7cb_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第十九条（节选）　在城市携带犬、猫等宠物外出的，应当按照规定用牵引带牵领、装入笼内或者采取其他安全措施，主动避让行人，及时清理宠物粪便；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_980be898e706_19 : Rule :=
  ⟨"在城市携带犬、猫等宠物外出的，", "本分句依上下文确定的适用主体", "", "按照规定用牵引带牵领、装入笼内或者采取其他安全措施，主动避让行人，及时清理宠物粪便", .duty⟩
theorem rule_980be898e706_19 (e : Evidence) :
    review check_980be898e706_19 e = outcome check_980be898e706_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_980be898e706_19.context = .yes ∧ e.party check_980be898e706_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980be898e706_19.action = .yes ∧ qualification check_980be898e706_19 e = .yes :=
  review_iff check_980be898e706_19 e
example : tests check_980be898e706_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第三十二条（节选）　机关、团体、企业事业单位和其他组织应当对本单位职工进行健康教育和卫生健康知识培训，按照规定组织健康检查，减少和防控职业伤害、职业病以及其他相关疾病发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_980be898e706_32 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "对本单位职工进行健康教育和卫生健康知识培训，按照规定组织健康检查，减少和防控职业伤害、职业病以及其他相关疾病发生", .duty⟩
theorem rule_980be898e706_32 (e : Evidence) :
    review check_980be898e706_32 e = outcome check_980be898e706_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_980be898e706_32.context = .yes ∧ e.party check_980be898e706_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980be898e706_32.action = .yes ∧ qualification check_980be898e706_32 e = .yes :=
  review_iff check_980be898e706_32 e
example : tests check_980be898e706_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第四十五条（节选）　物业服务企业应当按照物业服务合同的约定以及国家有关物业服务的规范和标准提供服务，加强物业共用部位、共用设施设备运行状况的日常检查，依照法律、法规规定委托具备相应资质的检测机构对电梯、压力容器等特种设备进行定期检验检测；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f620ce6e5e2_45 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "按照物业服务合同的约定以及国家有关物业服务的规范和标准提供服务，加强物业共用部位、共用设施设备运行状况的日常检查，依照法律、法规规定委托具备相应资质的检测机构对电梯、压力容器等特种设备进行定期检验检测", .duty⟩
theorem rule_6f620ce6e5e2_45 (e : Evidence) :
    review check_6f620ce6e5e2_45 e = outcome check_6f620ce6e5e2_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f620ce6e5e2_45.context = .yes ∧ e.party check_6f620ce6e5e2_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f620ce6e5e2_45.action = .yes ∧ qualification check_6f620ce6e5e2_45 e = .yes :=
  review_iff check_6f620ce6e5e2_45 e
example : tests check_6f620ce6e5e2_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第十九条（节选）　物流园、批发市场、公园等场地的经营管理单位对进场使用的特种设备应当查验特种设备的使用登记证书、定期检验合格证明以及作业人员资格证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b111b306bc3f_19 : Rule :=
  ⟨"物流园、批发市场、公园等场地的经营管理单位对进场使用的特种设备", "本分句依上下文确定的适用主体", "", "查验特种设备的使用登记证书、定期检验合格证明以及作业人员资格证明", .duty⟩
theorem rule_b111b306bc3f_19 (e : Evidence) :
    review check_b111b306bc3f_19 e = outcome check_b111b306bc3f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b111b306bc3f_19.context = .yes ∧ e.party check_b111b306bc3f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b111b306bc3f_19.action = .yes ∧ qualification check_b111b306bc3f_19 e = .yes :=
  review_iff check_b111b306bc3f_19 e
example : tests check_b111b306bc3f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第十七条（节选）　血站应当依法设立。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cf6228e3d8f_17 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "依法设立", .duty⟩
theorem rule_4cf6228e3d8f_17 (e : Evidence) :
    review check_4cf6228e3d8f_17 e = outcome check_4cf6228e3d8f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf6228e3d8f_17.context = .yes ∧ e.party check_4cf6228e3d8f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf6228e3d8f_17.action = .yes ∧ qualification check_4cf6228e3d8f_17 e = .yes :=
  review_iff check_4cf6228e3d8f_17 e
example : tests check_4cf6228e3d8f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第二十九条（节选）　兴建地下工程设施或者进行地下勘测、探矿、采矿等活动，应当采取防护性措施，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9d8aef24565_29 : Rule :=
  ⟨"兴建地下工程设施或者进行地下勘测、探矿、采矿等活动，", "本分句依上下文确定的适用主体", "", "采取防护性措施，防止地下水污染", .duty⟩
theorem rule_d9d8aef24565_29 (e : Evidence) :
    review check_d9d8aef24565_29 e = outcome check_d9d8aef24565_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9d8aef24565_29.context = .yes ∧ e.party check_d9d8aef24565_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9d8aef24565_29.action = .yes ∧ qualification check_d9d8aef24565_29 e = .yes :=
  review_iff check_d9d8aef24565_29 e
example : tests check_d9d8aef24565_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三十四条（节选）　县级以上人民政府农业行政主管部门应当科学规划农业产业布局，合理调整农业产业结构，完善农业基础设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9d8aef24565_34 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门", "县级以上人民政府农业行政主管部门", "", "科学规划农业产业布局，合理调整农业产业结构，完善农业基础设施", .duty⟩
theorem rule_d9d8aef24565_34 (e : Evidence) :
    review check_d9d8aef24565_34 e = outcome check_d9d8aef24565_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9d8aef24565_34.context = .yes ∧ e.party check_d9d8aef24565_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9d8aef24565_34.action = .yes ∧ qualification check_d9d8aef24565_34 e = .yes :=
  review_iff check_d9d8aef24565_34 e
example : tests check_d9d8aef24565_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第四十六条（节选）　从事收集、贮存、利用、处置危险废物经营活动的单位，应当依法办理经营许可证，并按照许可证的规定从事经营活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9d8aef24565_46 : Rule :=
  ⟨"从事收集、贮存、利用、处置危险废物经营活动的单位，", "本分句依上下文确定的适用主体", "依法", "办理经营许可证，并按照许可证的规定从事经营活动", .duty⟩
theorem rule_d9d8aef24565_46 (e : Evidence) :
    review check_d9d8aef24565_46 e = outcome check_d9d8aef24565_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9d8aef24565_46.context = .yes ∧ e.party check_d9d8aef24565_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9d8aef24565_46.action = .yes ∧ qualification check_d9d8aef24565_46 e = .yes :=
  review_iff check_d9d8aef24565_46 e
example : tests check_d9d8aef24565_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第七条（节选）　县级以上人民政府发展改革、网信、工业和信息化、交通运输、市场监督管理、住房和城乡建设、自然资源、生态环境、公安、国家安全、文化和旅游、教育、广播电视、新闻出版等部门应当在各自职责范围内，做好电信业的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e12f1ac97a7b_7 : Rule :=
  ⟨"县级以上人民政府发展改革、网信、工业和信息化、交通运输、市场监督管理、住房和城乡建设、自然资源、生态环境、公安、国家安全、文化和旅游、教育、广播电视、新闻出版等部门", "县级以上人民政府发展改革、网信、工业和信息化、交通运输、市场监督管理、住房和城乡建设、自然资源、生态环境、公安、国家安全、文化和旅游、教育、广播电视、新闻出版等部门", "", "在各自职责范围内，做好电信业的相关工作", .duty⟩
theorem rule_e12f1ac97a7b_7 (e : Evidence) :
    review check_e12f1ac97a7b_7 e = outcome check_e12f1ac97a7b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e12f1ac97a7b_7.context = .yes ∧ e.party check_e12f1ac97a7b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e12f1ac97a7b_7.action = .yes ∧ qualification check_e12f1ac97a7b_7 e = .yes :=
  review_iff check_e12f1ac97a7b_7 e
example : tests check_e12f1ac97a7b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第三十条（节选）　通信车辆在执行特殊通信、应急通信保障和电信设施抢修任务时，进出高速公路、港口和通过渡口、桥梁、隧道、检查站，可以优先通行；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e12f1ac97a7b_30 : Rule :=
  ⟨"通信车辆在执行特殊通信、应急通信保障和电信设施抢修任务时，进出高速公路、港口和通过渡口、桥梁、隧道、检查站，", "本分句依上下文确定的适用主体", "", "优先通行", .choice⟩
theorem rule_e12f1ac97a7b_30 (e : Evidence) :
    review check_e12f1ac97a7b_30 e = outcome check_e12f1ac97a7b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e12f1ac97a7b_30.context = .yes ∧ e.party check_e12f1ac97a7b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e12f1ac97a7b_30.action = .yes ∧ qualification check_e12f1ac97a7b_30 e = .yes :=
  review_iff check_e12f1ac97a7b_30 e
example : tests check_e12f1ac97a7b_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第十一条（节选）　人民法院应当建立健全诉讼与非诉讼相衔接的矛盾纠纷解决机制，建设诉调对接平台，加强与各级综治中心、行政机关、仲裁机构、人民调解委员会、商事调解组织或者行业性、专业性调解组织（以下简称行业调解组织）以及其他具有调解职能的组织的协调配第二条本省行政区域内公安机关警务辅助人员的招聘使用、工作职责、权益保障、监督管理等适用本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c592052d1b8_11 : Rule :=
  ⟨"人民法院", "人民法院", "", "建立健全诉讼与非诉讼相衔接的矛盾纠纷解决机制，建设诉调对接平台，加强与各级综治中心、行政机关、仲裁机构、人民调解委员会、商事调解组织或者行业性、专业性调解组织（以下简称行业调解组织）以及其他具有调解职能的组织的协调配第二条本省行政区域内公安机关警务辅助人员的招聘使用、工作职责、权益保障、监督管理等适用本条例", .duty⟩
theorem rule_0c592052d1b8_11 (e : Evidence) :
    review check_0c592052d1b8_11 e = outcome check_0c592052d1b8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c592052d1b8_11.context = .yes ∧ e.party check_0c592052d1b8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c592052d1b8_11.action = .yes ∧ qualification check_0c592052d1b8_11 e = .yes :=
  review_iff check_0c592052d1b8_11 e
example : tests check_0c592052d1b8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第十六条（节选）　县级以上人民政府发展改革、教育、民政、人力资源和社会保障、自然资源、生态环境、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、退役军人事务、市场监督管理、林业等部门，应当按照各自职责依法开展行政调解、行政裁决工作，并会同司法行政部门推动行业调解组织的建设，化解本领域行业性、专业性矛盾纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c592052d1b8_16 : Rule :=
  ⟨"县级以上人民政府发展改革、教育、民政、人力资源和社会保障、自然资源、生态环境、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、退役军人事务、市场监督管理、林业等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责依法开展行政调解、行政裁决工作，并会同司法行政部门推动行业调解组织的建设，化解本领域行业性、专业性矛盾纠纷", .duty⟩
theorem rule_0c592052d1b8_16 (e : Evidence) :
    review check_0c592052d1b8_16 e = outcome check_0c592052d1b8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c592052d1b8_16.context = .yes ∧ e.party check_0c592052d1b8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c592052d1b8_16.action = .yes ∧ qualification check_0c592052d1b8_16 e = .yes :=
  review_iff check_0c592052d1b8_16 e
example : tests check_0c592052d1b8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十四条（节选）　信访工作机构收到信访事项，应当予以登记；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c592052d1b8_34 : Rule :=
  ⟨"信访工作机构收到信访事项，", "本分句依上下文确定的适用主体", "", "予以登记", .duty⟩
theorem rule_0c592052d1b8_34 (e : Evidence) :
    review check_0c592052d1b8_34 e = outcome check_0c592052d1b8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c592052d1b8_34.context = .yes ∧ e.party check_0c592052d1b8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c592052d1b8_34.action = .yes ∧ qualification check_0c592052d1b8_34 e = .yes :=
  review_iff check_0c592052d1b8_34 e
example : tests check_0c592052d1b8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第二十五条（节选）　邮政、快递、物流企业应当按照国家规定的期限留存寄递详情单、物流提取单据和相应的电子信息档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7b1b9dea823_25 : Rule :=
  ⟨"邮政、快递、物流企业", "邮政、快递、物流企业", "", "按照国家规定的期限留存寄递详情单、物流提取单据和相应的电子信息档案", .duty⟩
theorem rule_e7b1b9dea823_25 (e : Evidence) :
    review check_e7b1b9dea823_25 e = outcome check_e7b1b9dea823_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_25.context = .yes ∧ e.party check_e7b1b9dea823_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_25.action = .yes ∧ qualification check_e7b1b9dea823_25 e = .yes :=
  review_iff check_e7b1b9dea823_25 e
example : tests check_e7b1b9dea823_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第十九条（节选）　科学研究和技术开发机构、高等院校、自然科学和社会科学类社会团体，应当组织和支持科学技术工作者和教师开展科普活动，鼓励其结合本职工作进行科普作品创作和科普宣传；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e9b7ef3c1a1_19 : Rule :=
  ⟨"科学研究和技术开发机构、高等院校、自然科学和社会科学类社会团体，", "本分句依上下文确定的适用主体", "", "组织和支持科学技术工作者和教师开展科普活动，鼓励其结合本职工作进行科普作品创作和科普宣传", .duty⟩
theorem rule_3e9b7ef3c1a1_19 (e : Evidence) :
    review check_3e9b7ef3c1a1_19 e = outcome check_3e9b7ef3c1a1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e9b7ef3c1a1_19.context = .yes ∧ e.party check_3e9b7ef3c1a1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e9b7ef3c1a1_19.action = .yes ∧ qualification check_3e9b7ef3c1a1_19 e = .yes :=
  review_iff check_3e9b7ef3c1a1_19 e
example : tests check_3e9b7ef3c1a1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十七条（节选）　医疗卫生机构、公园、商场、机场、车站、码头、体育场馆、影剧院等各类公共场所的经营管理单位，应当根据各自特点，在所辖范围内面向公众开展经常性的科普宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e9b7ef3c1a1_27 : Rule :=
  ⟨"医疗卫生机构、公园、商场、机场、车站、码头、体育场馆、影剧院等各类公共场所的经营管理单位，", "本分句依上下文确定的适用主体", "", "根据各自特点，在所辖范围内面向公众开展经常性的科普宣传", .duty⟩
theorem rule_3e9b7ef3c1a1_27 (e : Evidence) :
    review check_3e9b7ef3c1a1_27 e = outcome check_3e9b7ef3c1a1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e9b7ef3c1a1_27.context = .yes ∧ e.party check_3e9b7ef3c1a1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e9b7ef3c1a1_27.action = .yes ∧ qualification check_3e9b7ef3c1a1_27 e = .yes :=
  review_iff check_3e9b7ef3c1a1_27 e
example : tests check_3e9b7ef3c1a1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第三条（节选）　科技创新工作应当坚持中国共产党的领导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0971a342a03_3 : Rule :=
  ⟨"科技创新工作", "科技创新工作", "", "坚持中国共产党的领导", .duty⟩
theorem rule_c0971a342a03_3 (e : Evidence) :
    review check_c0971a342a03_3 e = outcome check_c0971a342a03_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0971a342a03_3.context = .yes ∧ e.party check_c0971a342a03_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0971a342a03_3.action = .yes ∧ qualification check_c0971a342a03_3 e = .yes :=
  review_iff check_c0971a342a03_3 e
example : tests check_c0971a342a03_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第二十五条（节选）　本省应当围绕重大科学前沿、重大科技任务和重大科学工程，布局建设一批重大科技基础设施，加强科研基础条件支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0971a342a03_25 : Rule :=
  ⟨"本省", "本分句依上下文确定的适用主体", "", "围绕重大科学前沿、重大科技任务和重大科学工程，布局建设一批重大科技基础设施，加强科研基础条件支撑", .duty⟩
theorem rule_c0971a342a03_25 (e : Evidence) :
    review check_c0971a342a03_25 e = outcome check_c0971a342a03_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0971a342a03_25.context = .yes ∧ e.party check_c0971a342a03_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0971a342a03_25.action = .yes ∧ qualification check_c0971a342a03_25 e = .yes :=
  review_iff check_c0971a342a03_25 e
example : tests check_c0971a342a03_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第二十六条（节选）　本省应当深化科技创新人才发展体制机制改革，建立健全战略科学家、科技领军人才、青年科技人才等创新人才和团队的梯队培养、发现、引进、使用、评价机制，营造符合科技创新规律和人才成长规律的环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0971a342a03_26 : Rule :=
  ⟨"本省", "本分句依上下文确定的适用主体", "", "深化科技创新人才发展体制机制改革，建立健全战略科学家、科技领军人才、青年科技人才等创新人才和团队的梯队培养、发现、引进、使用、评价机制，营造符合科技创新规律和人才成长规律的环境", .duty⟩
theorem rule_c0971a342a03_26 (e : Evidence) :
    review check_c0971a342a03_26 e = outcome check_c0971a342a03_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0971a342a03_26.context = .yes ∧ e.party check_c0971a342a03_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0971a342a03_26.action = .yes ∧ qualification check_c0971a342a03_26 e = .yes :=
  review_iff check_c0971a342a03_26 e
example : tests check_c0971a342a03_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第四十四条（节选）　省、有关设区的市人民政府应当促进和保障鄱阳湖国家自主创新示范区建设，支持示范区在科技人才、科技金融、科技成果、协同开放等领域先行先试，推进高新技术产业开发区等园区创新发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0971a342a03_44 : Rule :=
  ⟨"省、有关设区的市人民政府", "省、有关设区的市人民政府", "", "促进和保障鄱阳湖国家自主创新示范区建设，支持示范区在科技人才、科技金融、科技成果、协同开放等领域先行先试，推进高新技术产业开发区等园区创新发展", .duty⟩
theorem rule_c0971a342a03_44 (e : Evidence) :
    review check_c0971a342a03_44 e = outcome check_c0971a342a03_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0971a342a03_44.context = .yes ∧ e.party check_c0971a342a03_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0971a342a03_44.action = .yes ∧ qualification check_c0971a342a03_44 e = .yes :=
  review_iff check_c0971a342a03_44 e
example : tests check_c0971a342a03_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五十三条（节选）　省人民政府科学技术主管部门应当建立健全科技资源开放共享机制，制定科技资源开放共享目录，并每两年更新一次。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0971a342a03_53 : Rule :=
  ⟨"省人民政府科学技术主管部门", "省人民政府科学技术主管部门", "", "建立健全科技资源开放共享机制，制定科技资源开放共享目录，并每两年更新一次", .duty⟩
theorem rule_c0971a342a03_53 (e : Evidence) :
    review check_c0971a342a03_53 e = outcome check_c0971a342a03_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0971a342a03_53.context = .yes ∧ e.party check_c0971a342a03_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0971a342a03_53.action = .yes ∧ qualification check_c0971a342a03_53 e = .yes :=
  review_iff check_c0971a342a03_53 e
example : tests check_c0971a342a03_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第十三条（节选）　乡镇人民政府、街道办事处可以结合实际，合并编制总体应急预案和专项应急预案，简化应急预案的形式、要素和内容，突出先期处置特点。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1732def05704_13 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "结合实际，合并编制总体应急预案和专项应急预案，简化应急预案的形式、要素和内容，突出先期处置特点", .choice⟩
theorem rule_1732def05704_13 (e : Evidence) :
    review check_1732def05704_13 e = outcome check_1732def05704_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1732def05704_13.context = .yes ∧ e.party check_1732def05704_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1732def05704_13.action = .yes ∧ qualification check_1732def05704_13 e = .yes :=
  review_iff check_1732def05704_13 e
example : tests check_1732def05704_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第十七条（节选）　应急预案制定单位应当按照有关规定组织开展应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1732def05704_17 : Rule :=
  ⟨"应急预案制定单位", "应急预案制定单位", "", "按照有关规定组织开展应急演练", .duty⟩
theorem rule_1732def05704_17 (e : Evidence) :
    review check_1732def05704_17 e = outcome check_1732def05704_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1732def05704_17.context = .yes ∧ e.party check_1732def05704_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1732def05704_17.action = .yes ∧ qualification check_1732def05704_17 e = .yes :=
  review_iff check_1732def05704_17 e
example : tests check_1732def05704_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第二十三条（节选）　制定政策、计划，检查政策、计划执行情况，考核经济效益、社会效益和工作成绩，进行奖惩等，需要使用统计资料的，必须依照《中华人民共和国统计法》和本条例第二十条规定的管辖范围，以各级统计机构或者统计负责人签署、盖章的统计资料为准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a56f8a6a5c0d_23 : Rule :=
  ⟨"制定政策、计划，检查政策、计划执行情况，考核经济效益、社会效益和工作成绩，进行奖惩等，需要使用统计资料的，", "本分句依上下文确定的适用主体", "", "依照《中华人民共和国统计法》和本条例第二十条规定的管辖范围，以各级统计机构或者统计负责人签署、盖章的统计资料为准", .duty⟩
theorem rule_a56f8a6a5c0d_23 (e : Evidence) :
    review check_a56f8a6a5c0d_23 e = outcome check_a56f8a6a5c0d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a56f8a6a5c0d_23.context = .yes ∧ e.party check_a56f8a6a5c0d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a56f8a6a5c0d_23.action = .yes ∧ qualification check_a56f8a6a5c0d_23 e = .yes :=
  review_iff check_a56f8a6a5c0d_23 e
example : tests check_a56f8a6a5c0d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第六条（节选）　县级以上人民政府及其有关部门，应当按照其职责对企业、事业单位以及其他组织执行本条例的情况进行监督检查，依法处理违反本条例的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4717c4274ad_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门，", "本分句依上下文确定的适用主体", "", "按照其职责对企业、事业单位以及其他组织执行本条例的情况进行监督检查，依法处理违反本条例的行为", .duty⟩
theorem rule_e4717c4274ad_6 (e : Evidence) :
    review check_e4717c4274ad_6 e = outcome check_e4717c4274ad_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4717c4274ad_6.context = .yes ∧ e.party check_e4717c4274ad_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4717c4274ad_6.action = .yes ∧ qualification check_e4717c4274ad_6 e = .yes :=
  review_iff check_e4717c4274ad_6 e
example : tests check_e4717c4274ad_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第九条（节选）　县级以上人民政府负有自然资源监督检查职责的部门对监督检查中发现的问题，可以采取通报、约谈或者抄送、移送其他主管部门等方式，推动问题整改；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5ac868be2cc_9 : Rule :=
  ⟨"县级以上人民政府负有自然资源监督检查职责的部门对监督检查中发现的问题，", "本分句依上下文确定的适用主体", "", "采取通报、约谈或者抄送、移送其他主管部门等方式，推动问题整改", .choice⟩
theorem rule_b5ac868be2cc_9 (e : Evidence) :
    review check_b5ac868be2cc_9 e = outcome check_b5ac868be2cc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5ac868be2cc_9.context = .yes ∧ e.party check_b5ac868be2cc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5ac868be2cc_9.action = .yes ∧ qualification check_b5ac868be2cc_9 e = .yes :=
  review_iff check_b5ac868be2cc_9 e
example : tests check_b5ac868be2cc_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第八条（节选）　血防区县级以上人民政府卫生健康、农业农村、水利、林业等有关部门应当按照国务院《血吸虫病防治条例》的规定，切实履行监督检查职责，及时纠正和查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa4bd11ffd86_8 : Rule :=
  ⟨"血防区县级以上人民政府卫生健康、农业农村、水利、林业等有关部门", "血防区县级以上人民政府卫生健康、农业农村、水利、林业等有关部门", "", "按照国务院《血吸虫病防治条例》的规定，切实履行监督检查职责，及时纠正和查处违法行为", .duty⟩
theorem rule_aa4bd11ffd86_8 (e : Evidence) :
    review check_aa4bd11ffd86_8 e = outcome check_aa4bd11ffd86_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4bd11ffd86_8.context = .yes ∧ e.party check_aa4bd11ffd86_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4bd11ffd86_8.action = .yes ∧ qualification check_aa4bd11ffd86_8 e = .yes :=
  review_iff check_aa4bd11ffd86_8 e
example : tests check_aa4bd11ffd86_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第十三条（节选）　血防区县级以上人民政府应当根据国家血吸虫病预防控制标准，将血防区划分为重点防治区和一般防治区，实行分类指导、科学防治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa4bd11ffd86_13 : Rule :=
  ⟨"血防区县级以上人民政府", "血防区县级以上人民政府", "", "根据国家血吸虫病预防控制标准，将血防区划分为重点防治区和一般防治区，实行分类指导、科学防治", .duty⟩
theorem rule_aa4bd11ffd86_13 (e : Evidence) :
    review check_aa4bd11ffd86_13 e = outcome check_aa4bd11ffd86_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4bd11ffd86_13.context = .yes ∧ e.party check_aa4bd11ffd86_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4bd11ffd86_13.action = .yes ∧ qualification check_aa4bd11ffd86_13 e = .yes :=
  review_iff check_aa4bd11ffd86_13 e
example : tests check_aa4bd11ffd86_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第十六条（节选）　有关单位和个人应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa4bd11ffd86_16 : Rule :=
  ⟨"有关单位和个人", "有关单位和个人", "", "予以配合", .duty⟩
theorem rule_aa4bd11ffd86_16 (e : Evidence) :
    review check_aa4bd11ffd86_16 e = outcome check_aa4bd11ffd86_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4bd11ffd86_16.context = .yes ∧ e.party check_aa4bd11ffd86_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4bd11ffd86_16.action = .yes ∧ qualification check_aa4bd11ffd86_16 e = .yes :=
  review_iff check_aa4bd11ffd86_16 e
example : tests check_aa4bd11ffd86_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第二十一条（节选）　血防区有钉螺的草洲实行封洲禁牧，任何单位和个人不得在封洲禁牧区放牧。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa4bd11ffd86_21 : Rule :=
  ⟨"血防区有钉螺的草洲实行封洲禁牧", "任何单位和个人", "", "在封洲禁牧区放牧", .ban⟩
theorem rule_aa4bd11ffd86_21 (e : Evidence) :
    review check_aa4bd11ffd86_21 e = outcome check_aa4bd11ffd86_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4bd11ffd86_21.context = .yes ∧ e.party check_aa4bd11ffd86_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4bd11ffd86_21.action = .yes ∧ qualification check_aa4bd11ffd86_21 e = .yes :=
  review_iff check_aa4bd11ffd86_21 e
example : tests check_aa4bd11ffd86_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第二十九条（节选）　血防区各级人民政府、有关部门应当关心从事血防工作的人员，采取措施改善血防工作人员的工作条件和生活条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa4bd11ffd86_29 : Rule :=
  ⟨"血防区各级人民政府、有关部门", "血防区各级人民政府、有关部门", "", "关心从事血防工作的人员，采取措施改善血防工作人员的工作条件和生活条件", .duty⟩
theorem rule_aa4bd11ffd86_29 (e : Evidence) :
    review check_aa4bd11ffd86_29 e = outcome check_aa4bd11ffd86_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4bd11ffd86_29.context = .yes ∧ e.party check_aa4bd11ffd86_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4bd11ffd86_29.action = .yes ∧ qualification check_aa4bd11ffd86_29 e = .yes :=
  review_iff check_aa4bd11ffd86_29 e
example : tests check_aa4bd11ffd86_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第十三条（节选）　县级以上人民政府财政主管部门开展财政监督检查，应当于三个工作日前向被监督对象送达检查通知书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_423aa4a7cf33_13 : Rule :=
  ⟨"县级以上人民政府财政主管部门开展财政监督检查，", "本分句依上下文确定的适用主体", "", "于三个工作日前向被监督对象送达检查通知书", .duty⟩
theorem rule_423aa4a7cf33_13 (e : Evidence) :
    review check_423aa4a7cf33_13 e = outcome check_423aa4a7cf33_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_423aa4a7cf33_13.context = .yes ∧ e.party check_423aa4a7cf33_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423aa4a7cf33_13.action = .yes ∧ qualification check_423aa4a7cf33_13 e = .yes :=
  review_iff check_423aa4a7cf33_13 e
example : tests check_423aa4a7cf33_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第二十二条（节选）　资源综合利用企业从优惠政策中获得的减免税(费)款，应当专项用于企业资源综合利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2df9c29578e6_22 : Rule :=
  ⟨"资源综合利用企业从优惠政策中获得的减免税(费)款，", "本分句依上下文确定的适用主体", "", "专项用于企业资源综合利用", .duty⟩
theorem rule_2df9c29578e6_22 (e : Evidence) :
    review check_2df9c29578e6_22 e = outcome check_2df9c29578e6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2df9c29578e6_22.context = .yes ∧ e.party check_2df9c29578e6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2df9c29578e6_22.action = .yes ∧ qualification check_2df9c29578e6_22 e = .yes :=
  review_iff check_2df9c29578e6_22 e
example : tests check_2df9c29578e6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十九条（节选）　道路危险货物运输经营者应当按照国家规定使用道路危险货物电子运单管理系统，进行运输组织和业务管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27675f8628bd_39 : Rule :=
  ⟨"道路危险货物运输经营者", "道路危险货物运输经营者", "", "按照国家规定使用道路危险货物电子运单管理系统，进行运输组织和业务管理", .duty⟩
theorem rule_27675f8628bd_39 (e : Evidence) :
    review check_27675f8628bd_39 e = outcome check_27675f8628bd_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_27675f8628bd_39.context = .yes ∧ e.party check_27675f8628bd_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27675f8628bd_39.action = .yes ∧ qualification check_27675f8628bd_39 e = .yes :=
  review_iff check_27675f8628bd_39 e
example : tests check_27675f8628bd_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第四十四条（节选）　货运站(场)经营者应当按照货物的性质、保管要求对货物进行登记，并分类存放，保证货物完好无损。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27675f8628bd_44 : Rule :=
  ⟨"货运站(场)经营者", "货运站(场)经营者", "", "按照货物的性质、保管要求对货物进行登记，并分类存放，保证货物完好无损", .duty⟩
theorem rule_27675f8628bd_44 (e : Evidence) :
    review check_27675f8628bd_44 e = outcome check_27675f8628bd_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_27675f8628bd_44.context = .yes ∧ e.party check_27675f8628bd_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27675f8628bd_44.action = .yes ∧ qualification check_27675f8628bd_44 e = .yes :=
  review_iff check_27675f8628bd_44 e
example : tests check_27675f8628bd_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第五十四条（节选）　道路运输及相关业务经营者是道路运输安全生产的责任主体，应当建立和落实道路运输安全生产制度，开展从业人员安全教育培训，排查事故隐患，采取有效预防和治理措施，保证道路运输安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27675f8628bd_54 : Rule :=
  ⟨"道路运输及相关业务经营者是道路运输安全生产的责任主体，", "本分句依上下文确定的适用主体", "", "建立和落实道路运输安全生产制度，开展从业人员安全教育培训，排查事故隐患，采取有效预防和治理措施，保证道路运输安全", .duty⟩
theorem rule_27675f8628bd_54 (e : Evidence) :
    review check_27675f8628bd_54 e = outcome check_27675f8628bd_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_27675f8628bd_54.context = .yes ∧ e.party check_27675f8628bd_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27675f8628bd_54.action = .yes ∧ qualification check_27675f8628bd_54 e = .yes :=
  review_iff check_27675f8628bd_54 e
example : tests check_27675f8628bd_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第十七条（节选）　县级以上人民政府自然资源主管部门和其他相关部门应当及时将其注销或者吊销的采石取土企业证照的情况向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_def7f30fb3e0_17 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门和其他相关部门", "县级以上人民政府自然资源主管部门和其他相关部门", "及时", "将其注销或者吊销的采石取土企业证照的情况向社会公告", .duty⟩
theorem rule_def7f30fb3e0_17 (e : Evidence) :
    review check_def7f30fb3e0_17 e = outcome check_def7f30fb3e0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_def7f30fb3e0_17.context = .yes ∧ e.party check_def7f30fb3e0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_def7f30fb3e0_17.action = .yes ∧ qualification check_def7f30fb3e0_17 e = .yes :=
  review_iff check_def7f30fb3e0_17 e
example : tests check_def7f30fb3e0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第三十二条（节选）　省人民政府交通运输、生态环境、住房城乡建设等部门应当加强与国家海事管理机构和长江江西段相邻省份有关部门的船舶污染防治执法协作，共享船舶污染监测预警、污染事故处置、船舶污染防治信用等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9105903affcf_32 : Rule :=
  ⟨"省人民政府交通运输、生态环境、住房城乡建设等部门", "省人民政府交通运输、生态环境、住房城乡建设等部门", "", "加强与国家海事管理机构和长江江西段相邻省份有关部门的船舶污染防治执法协作，共享船舶污染监测预警、污染事故处置、船舶污染防治信用等信息", .duty⟩
theorem rule_9105903affcf_32 (e : Evidence) :
    review check_9105903affcf_32 e = outcome check_9105903affcf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9105903affcf_32.context = .yes ∧ e.party check_9105903affcf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9105903affcf_32.action = .yes ∧ qualification check_9105903affcf_32 e = .yes :=
  review_iff check_9105903affcf_32 e
example : tests check_9105903affcf_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第十四条（节选）　县级以上人民政府负责管理地震工作的部门或者机构，应当加强对地震活动与地震前兆信息的检测、传递、分析、处理和对可能发生的地震地点、时间和震级的预测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee0c0e3e8790_14 : Rule :=
  ⟨"县级以上人民政府负责管理地震工作的部门或者机构，", "本分句依上下文确定的适用主体", "", "加强对地震活动与地震前兆信息的检测、传递、分析、处理和对可能发生的地震地点、时间和震级的预测", .duty⟩
theorem rule_ee0c0e3e8790_14 (e : Evidence) :
    review check_ee0c0e3e8790_14 e = outcome check_ee0c0e3e8790_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0c0e3e8790_14.context = .yes ∧ e.party check_ee0c0e3e8790_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0c0e3e8790_14.action = .yes ∧ qualification check_ee0c0e3e8790_14 e = .yes :=
  review_iff check_ee0c0e3e8790_14 e
example : tests check_ee0c0e3e8790_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第十七条（节选）　新建、扩建、改建建设工程，应当避免对地震监测设施和地震观测环境造成危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee0c0e3e8790_17 : Rule :=
  ⟨"新建、扩建、改建建设工程，", "本分句依上下文确定的适用主体", "", "避免对地震监测设施和地震观测环境造成危害", .duty⟩
theorem rule_ee0c0e3e8790_17 (e : Evidence) :
    review check_ee0c0e3e8790_17 e = outcome check_ee0c0e3e8790_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0c0e3e8790_17.context = .yes ∧ e.party check_ee0c0e3e8790_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0c0e3e8790_17.action = .yes ∧ qualification check_ee0c0e3e8790_17 e = .yes :=
  review_iff check_ee0c0e3e8790_17 e
example : tests check_ee0c0e3e8790_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四条（节选）　非物质文化遗产保护、保存工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与，注重非物质文化遗产的真实性、整体性和传承性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_116bace29055_4 : Rule :=
  ⟨"非物质文化遗产保护、保存工作", "非物质文化遗产保护、保存工作", "", "贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与，注重非物质文化遗产的真实性、整体性和传承性", .duty⟩
theorem rule_116bace29055_4 (e : Evidence) :
    review check_116bace29055_4 e = outcome check_116bace29055_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_116bace29055_4.context = .yes ∧ e.party check_116bace29055_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_116bace29055_4.action = .yes ∧ qualification check_116bace29055_4 e = .yes :=
  review_iff check_116bace29055_4 e
example : tests check_116bace29055_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第五十条（节选）　隐瞒真实情况或者以提交虚假材料等不正当手段取得食品小作坊、小餐饮、小食杂店和食品小摊贩登记备案的，或者涂改、倒卖、出租、出借登记证或者备案卡的，由登记或者备案机关吊销登记证或者备案卡，有违法所得的予以没收，当事人在一年内不得再次申请登记备案。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b335a1bc4d0c_50 : Rule :=
  ⟨"隐瞒真实情况或者以提交虚假材料等不正当手段取得食品小作坊、小餐饮、小食杂店和食品小摊贩登记备案的，或者涂改、倒卖、出租、出借登记证或者备案卡的，由登记或者备案机关吊销登记证或者备案卡，有违法所得的予以没收，当事人在一年内", "本分句依上下文确定的适用主体", "", "再次申请登记备案", .ban⟩
theorem rule_b335a1bc4d0c_50 (e : Evidence) :
    review check_b335a1bc4d0c_50 e = outcome check_b335a1bc4d0c_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_b335a1bc4d0c_50.context = .yes ∧ e.party check_b335a1bc4d0c_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b335a1bc4d0c_50.action = .yes ∧ qualification check_b335a1bc4d0c_50 e = .yes :=
  review_iff check_b335a1bc4d0c_50 e
example : tests check_b335a1bc4d0c_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十六条（节选）　在龙虎山和龟峰风景名胜区及其外围保护地带内不得建设污染环境的项目；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f49e4e0b1b01_16 : Rule :=
  ⟨"在龙虎山和龟峰风景名胜区及其外围保护地带内", "本分句依上下文确定的适用主体", "", "建设污染环境的项目", .ban⟩
theorem rule_f49e4e0b1b01_16 (e : Evidence) :
    review check_f49e4e0b1b01_16 e = outcome check_f49e4e0b1b01_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49e4e0b1b01_16.context = .yes ∧ e.party check_f49e4e0b1b01_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49e4e0b1b01_16.action = .yes ∧ qualification check_f49e4e0b1b01_16 e = .yes :=
  review_iff check_f49e4e0b1b01_16 e
example : tests check_f49e4e0b1b01_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十九条（节选）　龙虎山管委会和龟峰管委会应当加强治安、消防管理工作，及时制止、处理破坏风景名胜区资源，危害游客人身、财产安全的行为，确保良好的社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f49e4e0b1b01_29 : Rule :=
  ⟨"龙虎山管委会和龟峰管委会", "本分句依上下文确定的适用主体", "", "加强治安、消防管理工作，及时制止、处理破坏风景名胜区资源，危害游客人身、财产安全的行为，确保良好的社会秩序", .duty⟩
theorem rule_f49e4e0b1b01_29 (e : Evidence) :
    review check_f49e4e0b1b01_29 e = outcome check_f49e4e0b1b01_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49e4e0b1b01_29.context = .yes ∧ e.party check_f49e4e0b1b01_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49e4e0b1b01_29.action = .yes ∧ qualification check_f49e4e0b1b01_29 e = .yes :=
  review_iff check_f49e4e0b1b01_29 e
example : tests check_f49e4e0b1b01_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二十六条（节选）　在滨湖控制开发带内，各级人民政府应当因地制宜植树造林，构建生态屏障；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec50cc93b5b7_26 : Rule :=
  ⟨"在滨湖控制开发带内", "各级人民政府", "", "因地制宜植树造林，构建生态屏障", .duty⟩
theorem rule_ec50cc93b5b7_26 (e : Evidence) :
    review check_ec50cc93b5b7_26 e = outcome check_ec50cc93b5b7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec50cc93b5b7_26.context = .yes ∧ e.party check_ec50cc93b5b7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec50cc93b5b7_26.action = .yes ∧ qualification check_ec50cc93b5b7_26 e = .yes :=
  review_iff check_ec50cc93b5b7_26 e
example : tests check_ec50cc93b5b7_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十五条（节选）　在鄱阳湖生态经济区内，县（市、区）、乡镇人民政府应当统筹安排建设城乡垃圾收集、运输、处置设施，在村庄逐步设置垃圾收集点，对垃圾分类收集，对化肥、农药、除草剂等包装物分类处理，提高垃圾处理的减量化、无害化和资源化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec50cc93b5b7_45 : Rule :=
  ⟨"在鄱阳湖生态经济区内", "县（市、区）、乡镇人民政府", "", "统筹安排建设城乡垃圾收集、运输、处置设施，在村庄逐步设置垃圾收集点，对垃圾分类收集，对化肥、农药、除草剂等包装物分类处理，提高垃圾处理的减量化、无害化和资源化水平", .duty⟩
theorem rule_ec50cc93b5b7_45 (e : Evidence) :
    review check_ec50cc93b5b7_45 e = outcome check_ec50cc93b5b7_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec50cc93b5b7_45.context = .yes ∧ e.party check_ec50cc93b5b7_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec50cc93b5b7_45.action = .yes ∧ qualification check_ec50cc93b5b7_45 e = .yes :=
  review_iff check_ec50cc93b5b7_45 e
example : tests check_ec50cc93b5b7_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
