import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第七条（节选）　县级以上人民政府农村能源主管部门主管本行政区域内的农村能源建设与管理工作，所属管理机构具体负责日常管理工作，其主要职责是：（一）宣传贯彻实施有关农村能源建设与管理的法律、法规；（二）编报农村能源建设规划、计划并组织实施，负责农村能源统计工作；
列举前两项归类核对
-/
def check_4d620c48defe_7 : Rule :=
  ⟨"县级以上人民政府农村能源主管部门主管本行政区域内的农村能源建设与管理工作，所属管理机构具体负责日常管理工作，其主要职责是", .member, "宣传贯彻实施有关农村能源建设与管理的法律、法规", "编报农村能源建设规划、计划并组织实施，负责农村能源统计工作"⟩
theorem rule_4d620c48defe_7 (e : Evidence) (i : Position) :
    review check_4d620c48defe_7 e i = .listed ↔
    e.applies check_4d620c48defe_7 i (words check_4d620c48defe_7 i) = .yes ∧
    e.fact check_4d620c48defe_7 i (words check_4d620c48defe_7 i) = .yes :=
  positive_iff check_4d620c48defe_7 e i
example : tests check_4d620c48defe_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第八条（节选）　凌家滩遗址保护对象包括：（一）遗址的历史风貌和自然环境；（二）房址、环壕、祭坛、墓葬区等古人类生产生活场所；
列举前两项归类核对
-/
def check_a3468dc7078a_8 : Rule :=
  ⟨"凌家滩遗址保护对象包括", .member, "遗址的历史风貌和自然环境", "房址、环壕、祭坛、墓葬区等古人类生产生活场所"⟩
theorem rule_a3468dc7078a_8 (e : Evidence) (i : Position) :
    review check_a3468dc7078a_8 e i = .listed ↔
    e.applies check_a3468dc7078a_8 i (words check_a3468dc7078a_8 i) = .yes ∧
    e.fact check_a3468dc7078a_8 i (words check_a3468dc7078a_8 i) = .yes :=
  positive_iff check_a3468dc7078a_8 e i
example : tests check_a3468dc7078a_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第九条（节选）　常务委员会对本级人民代表大会及其常务委员会选举、任命的国家机关工作人员进行监督的主要内容：（一）遵守和执行宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定情况；（二）履行职责情况；
列举前两项归类核对
-/
def check_4c700194e7f5_9 : Rule :=
  ⟨"常务委员会对本级人民代表大会及其常务委员会选举、任命的国家机关工作人员进行监督的主要内容", .member, "遵守和执行宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定情况", "履行职责情况"⟩
theorem rule_4c700194e7f5_9 (e : Evidence) (i : Position) :
    review check_4c700194e7f5_9 e i = .listed ↔
    e.applies check_4c700194e7f5_9 i (words check_4c700194e7f5_9 i) = .yes ∧
    e.fact check_4c700194e7f5_9 i (words check_4c700194e7f5_9 i) = .yes :=
  positive_iff check_4c700194e7f5_9 e i
example : tests check_4c700194e7f5_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十条（节选）　下列规范性文件，应当报送本级常务委员会备案：（一）人民政府制定的规章以及其他规范性文件；（二）监察委员会、人民法院、人民检察院制定的规范性文件；
列举前两项分别核对
-/
def check_4c700194e7f5_30 : Rule :=
  ⟨"下列规范性文件，应当报送本级常务委员会备案", .must, "人民政府制定的规章以及其他规范性文件", "监察委员会、人民法院、人民检察院制定的规范性文件"⟩
theorem rule_4c700194e7f5_30 (e : Evidence) (i : Position) :
    review check_4c700194e7f5_30 e i = .fulfilled ↔
    e.applies check_4c700194e7f5_30 i (words check_4c700194e7f5_30 i) = .yes ∧
    e.fact check_4c700194e7f5_30 i (words check_4c700194e7f5_30 i) = .yes :=
  positive_iff check_4c700194e7f5_30 e i
example : tests check_4c700194e7f5_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十一条（节选）　下列规范性文件，应当报送上一级常务委员会备案：（一）人民代表大会制定的规范性文件；（二）常务委员会制定的规范性文件；
列举前两项分别核对
-/
def check_4c700194e7f5_31 : Rule :=
  ⟨"下列规范性文件，应当报送上一级常务委员会备案", .must, "人民代表大会制定的规范性文件", "常务委员会制定的规范性文件"⟩
theorem rule_4c700194e7f5_31 (e : Evidence) (i : Position) :
    review check_4c700194e7f5_31 e i = .fulfilled ↔
    e.applies check_4c700194e7f5_31 i (words check_4c700194e7f5_31 i) = .yes ∧
    e.fact check_4c700194e7f5_31 i (words check_4c700194e7f5_31 i) = .yes :=
  positive_iff check_4c700194e7f5_31 e i
example : tests check_4c700194e7f5_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第五条（节选）　县级以上人民政府地方志工作机构主管本行政区域的地方志工作，其主要职责是：（一）组织、指导、督促和检查地方志工作；（二）拟定地方志工作规划和编纂方案；
列举前两项归类核对
-/
def check_bb83bd2a6dde_5 : Rule :=
  ⟨"县级以上人民政府地方志工作机构主管本行政区域的地方志工作，其主要职责是", .member, "组织、指导、督促和检查地方志工作", "拟定地方志工作规划和编纂方案"⟩
theorem rule_bb83bd2a6dde_5 (e : Evidence) (i : Position) :
    review check_bb83bd2a6dde_5 e i = .listed ↔
    e.applies check_bb83bd2a6dde_5 i (words check_bb83bd2a6dde_5 i) = .yes ∧
    e.fact check_bb83bd2a6dde_5 i (words check_bb83bd2a6dde_5 i) = .yes :=
  positive_iff check_bb83bd2a6dde_5 e i
example : tests check_bb83bd2a6dde_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第八条（节选）　其主要职责是：（一）宣传有关法律、法规以及政策；（二）制定居民委员会换届选举工作计划，并组织实施；
列举前两项归类核对
-/
def check_3dc27f4d1066_8 : Rule :=
  ⟨"其主要职责是", .member, "宣传有关法律、法规以及政策", "制定居民委员会换届选举工作计划，并组织实施"⟩
theorem rule_3dc27f4d1066_8 (e : Evidence) (i : Position) :
    review check_3dc27f4d1066_8 e i = .listed ↔
    e.applies check_3dc27f4d1066_8 i (words check_3dc27f4d1066_8 i) = .yes ∧
    e.fact check_3dc27f4d1066_8 i (words check_3dc27f4d1066_8 i) = .yes :=
  positive_iff check_3dc27f4d1066_8 e i
example : tests check_3dc27f4d1066_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第五条（节选）　市、县负责房地产交易的管理部门的主要职责是：（一）贯彻实施房地产交易法律、法规；（二）负责房地产交易审核、登记；
列举前两项归类核对
-/
def check_3134aba95732_5 : Rule :=
  ⟨"市、县负责房地产交易的管理部门的主要职责是", .member, "贯彻实施房地产交易法律、法规", "负责房地产交易审核、登记"⟩
theorem rule_3134aba95732_5 (e : Evidence) (i : Position) :
    review check_3134aba95732_5 e i = .listed ↔
    e.applies check_3134aba95732_5 i (words check_3134aba95732_5 i) = .yes ∧
    e.fact check_3134aba95732_5 i (words check_3134aba95732_5 i) = .yes :=
  positive_iff check_3134aba95732_5 e i
example : tests check_3134aba95732_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十五条（节选）　主要包括：（一）就业和选择职业；（二）依法签订劳动合同；
列举前两项归类核对
-/
def check_f70dffa541a2_25 : Rule :=
  ⟨"主要包括", .member, "就业和选择职业", "依法签订劳动合同"⟩
theorem rule_f70dffa541a2_25 (e : Evidence) (i : Position) :
    review check_f70dffa541a2_25 e i = .listed ↔
    e.applies check_f70dffa541a2_25 i (words check_f70dffa541a2_25 i) = .yes ∧
    e.fact check_f70dffa541a2_25 i (words check_f70dffa541a2_25 i) = .yes :=
  positive_iff check_f70dffa541a2_25 e i
example : tests check_f70dffa541a2_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第六条（节选）　烟草专卖行政主管部门应当履行以下职责：（一）宣传、贯彻、实施烟草专卖管理法律、法规；（二）依法查处违反烟草专卖法律、法规的案件；
列举前两项分别核对
-/
def check_88171c16cdfe_6 : Rule :=
  ⟨"烟草专卖行政主管部门应当履行以下职责", .must, "宣传、贯彻、实施烟草专卖管理法律、法规", "依法查处违反烟草专卖法律、法规的案件"⟩
theorem rule_88171c16cdfe_6 (e : Evidence) (i : Position) :
    review check_88171c16cdfe_6 e i = .fulfilled ↔
    e.applies check_88171c16cdfe_6 i (words check_88171c16cdfe_6 i) = .yes ∧
    e.fact check_88171c16cdfe_6 i (words check_88171c16cdfe_6 i) = .yes :=
  positive_iff check_88171c16cdfe_6 e i
example : tests check_88171c16cdfe_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第十七条（节选）　审计机关对地方国有金融机构和企业，以及国有资产占控股地位的地方金融机构和企业的财务收支进行审计监督的主要内容：（一）资产、负债、所有者权益和损益情况；（二）收入、成本费用，利润及其分配、使用情况；
列举前两项归类核对
-/
def check_21f3867fc71d_17 : Rule :=
  ⟨"审计机关对地方国有金融机构和企业，以及国有资产占控股地位的地方金融机构和企业的财务收支进行审计监督的主要内容", .member, "资产、负债、所有者权益和损益情况", "收入、成本费用，利润及其分配、使用情况"⟩
theorem rule_21f3867fc71d_17 (e : Evidence) (i : Position) :
    review check_21f3867fc71d_17 e i = .listed ↔
    e.applies check_21f3867fc71d_17 i (words check_21f3867fc71d_17 i) = .yes ∧
    e.fact check_21f3867fc71d_17 i (words check_21f3867fc71d_17 i) = .yes :=
  positive_iff check_21f3867fc71d_17 e i
example : tests check_21f3867fc71d_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十条（节选）　审计机关对与本级财政部门直接发生预算缴款、拨款关系的事业单位的财务收支进行审计监督的主要内容：（一）预算经费收支、结余和专项资金管理、使用情况；（二）非税收入收支情况；
列举前两项归类核对
-/
def check_21f3867fc71d_20 : Rule :=
  ⟨"审计机关对与本级财政部门直接发生预算缴款、拨款关系的事业单位的财务收支进行审计监督的主要内容", .member, "预算经费收支、结余和专项资金管理、使用情况", "非税收入收支情况"⟩
theorem rule_21f3867fc71d_20 (e : Evidence) (i : Position) :
    review check_21f3867fc71d_20 e i = .listed ↔
    e.applies check_21f3867fc71d_20 i (words check_21f3867fc71d_20 i) = .yes ∧
    e.fact check_21f3867fc71d_20 i (words check_21f3867fc71d_20 i) = .yes :=
  positive_iff check_21f3867fc71d_20 e i
example : tests check_21f3867fc71d_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十二条（节选）　审计机关对建设项目进行审计监督的主要内容：（一）招投标活动的财务收支情况；（二）资金的来源、管理和使用情况；
列举前两项归类核对
-/
def check_21f3867fc71d_22 : Rule :=
  ⟨"审计机关对建设项目进行审计监督的主要内容", .member, "招投标活动的财务收支情况", "资金的来源、管理和使用情况"⟩
theorem rule_21f3867fc71d_22 (e : Evidence) (i : Position) :
    review check_21f3867fc71d_22 e i = .listed ↔
    e.applies check_21f3867fc71d_22 i (words check_21f3867fc71d_22 i) = .yes ∧
    e.fact check_21f3867fc71d_22 i (words check_21f3867fc71d_22 i) = .yes :=
  positive_iff check_21f3867fc71d_22 e i
example : tests check_21f3867fc71d_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第十七条（节选）　工会劳动法律监督的内容包括：（一）执行国家有关平等就业、劳务派遣用工规定的情况；（二）执行国家有关劳动合同订立、履行、变更、解除和终止规定的情况；
列举前两项归类核对
-/
def check_eb2a0b9854ef_17 : Rule :=
  ⟨"工会劳动法律监督的内容包括", .member, "执行国家有关平等就业、劳务派遣用工规定的情况", "执行国家有关劳动合同订立、履行、变更、解除和终止规定的情况"⟩
theorem rule_eb2a0b9854ef_17 (e : Evidence) (i : Position) :
    review check_eb2a0b9854ef_17 e i = .listed ↔
    e.applies check_eb2a0b9854ef_17 i (words check_eb2a0b9854ef_17 i) = .yes ∧
    e.fact check_eb2a0b9854ef_17 i (words check_eb2a0b9854ef_17 i) = .yes :=
  positive_iff check_eb2a0b9854ef_17 e i
example : tests check_eb2a0b9854ef_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第七条（节选）　省科学技术行政部门管理技术市场的职责是：（一）宣传、组织实施有关技术市场的法律、法规；（二）依法查处技术交易活动中的违法行为；
列举前两项归类核对
-/
def check_ddacd40fa304_7 : Rule :=
  ⟨"省科学技术行政部门管理技术市场的职责是", .member, "宣传、组织实施有关技术市场的法律、法规", "依法查处技术交易活动中的违法行为"⟩
theorem rule_ddacd40fa304_7 (e : Evidence) (i : Position) :
    review check_ddacd40fa304_7 e i = .listed ↔
    e.applies check_ddacd40fa304_7 i (words check_ddacd40fa304_7 i) = .yes ∧
    e.fact check_ddacd40fa304_7 i (words check_ddacd40fa304_7 i) = .yes :=
  positive_iff check_ddacd40fa304_7 e i
example : tests check_ddacd40fa304_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第八条（节选）　其主要职责是：（一）宣传有关法律、法规以及政策；（二）制定村民委员会换届选举工作计划，并组织实施；
列举前两项归类核对
-/
def check_c9e3feb27a86_8 : Rule :=
  ⟨"其主要职责是", .member, "宣传有关法律、法规以及政策", "制定村民委员会换届选举工作计划，并组织实施"⟩
theorem rule_c9e3feb27a86_8 (e : Evidence) (i : Position) :
    review check_c9e3feb27a86_8 e i = .listed ↔
    e.applies check_c9e3feb27a86_8 i (words check_c9e3feb27a86_8 i) = .yes ∧
    e.fact check_c9e3feb27a86_8 i (words check_c9e3feb27a86_8 i) = .yes :=
  positive_iff check_c9e3feb27a86_8 e i
example : tests check_c9e3feb27a86_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第六条（节选）　非国家统一布局，专为当地经济建设和人民生活服务的地方气象事业项目主要包括：（一）建立气象探测站点及其探测情报的传输网络；（二）建立气象卫星遥感接收处理系统、森林火险天气预报系统、电视天气预报制作系统、雷电监测系统、气象灾害监测和预警系统；
列举前两项归类核对
-/
def check_76b96af48ee4_6 : Rule :=
  ⟨"非国家统一布局，专为当地经济建设和人民生活服务的地方气象事业项目主要包括", .member, "建立气象探测站点及其探测情报的传输网络", "建立气象卫星遥感接收处理系统、森林火险天气预报系统、电视天气预报制作系统、雷电监测系统、气象灾害监测和预警系统"⟩
theorem rule_76b96af48ee4_6 (e : Evidence) (i : Position) :
    review check_76b96af48ee4_6 e i = .listed ↔
    e.applies check_76b96af48ee4_6 i (words check_76b96af48ee4_6 i) = .yes ∧
    e.fact check_76b96af48ee4_6 i (words check_76b96af48ee4_6 i) = .yes :=
  positive_iff check_76b96af48ee4_6 e i
example : tests check_76b96af48ee4_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第二十七条（节选）　专业、专项气象服务项目包括：（一）专业、专项天气预报、情报和气象资料；（二）现场大气测试、大气环境影响评价、气候资源开发和气候可行性论证；
列举前两项归类核对
-/
def check_76b96af48ee4_27 : Rule :=
  ⟨"专业、专项气象服务项目包括", .member, "专业、专项天气预报、情报和气象资料", "现场大气测试、大气环境影响评价、气候资源开发和气候可行性论证"⟩
theorem rule_76b96af48ee4_27 (e : Evidence) (i : Position) :
    review check_76b96af48ee4_27 e i = .listed ↔
    e.applies check_76b96af48ee4_27 i (words check_76b96af48ee4_27 i) = .yes ∧
    e.fact check_76b96af48ee4_27 i (words check_76b96af48ee4_27 i) = .yes :=
  positive_iff check_76b96af48ee4_27 e i
example : tests check_76b96af48ee4_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第二十三条（节选）　水文监测资料包括：（一）地表水的水位、流量、水质、水温及泥沙、冰情、水下地形的监测资料；（二）地下水的水位、水量、水压、水温、水质的监测资料；
列举前两项归类核对
-/
def check_bca1ff00ceb9_23 : Rule :=
  ⟨"水文监测资料包括", .member, "地表水的水位、流量、水质、水温及泥沙、冰情、水下地形的监测资料", "地下水的水位、水量、水压、水温、水质的监测资料"⟩
theorem rule_bca1ff00ceb9_23 (e : Evidence) (i : Position) :
    review check_bca1ff00ceb9_23 e i = .listed ↔
    e.applies check_bca1ff00ceb9_23 i (words check_bca1ff00ceb9_23 i) = .yes ∧
    e.fact check_bca1ff00ceb9_23 i (words check_bca1ff00ceb9_23 i) = .yes :=
  positive_iff check_bca1ff00ceb9_23 e i
example : tests check_bca1ff00ceb9_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第十条（节选）　省及淮河流域县级以上人民政府生态环境行政主管部门对淮河流域水污染防治实施统一监督管理，主要职责是：（一）组织编制本行政区域内水污染防治规划和实施方案，报同级人民政府审批；（二）会同有关部门编制水功能区划，报有关人民政府批准，按相应水质标准监督管理；
列举前两项归类核对
-/
def check_4cf22a455649_10 : Rule :=
  ⟨"省及淮河流域县级以上人民政府生态环境行政主管部门对淮河流域水污染防治实施统一监督管理，主要职责是", .member, "组织编制本行政区域内水污染防治规划和实施方案，报同级人民政府审批", "会同有关部门编制水功能区划，报有关人民政府批准，按相应水质标准监督管理"⟩
theorem rule_4cf22a455649_10 (e : Evidence) (i : Position) :
    review check_4cf22a455649_10 e i = .listed ↔
    e.applies check_4cf22a455649_10 i (words check_4cf22a455649_10 i) = .yes ∧
    e.fact check_4cf22a455649_10 i (words check_4cf22a455649_10 i) = .yes :=
  positive_iff check_4cf22a455649_10 e i
example : tests check_4cf22a455649_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第三十三条（节选）　管理规约应当包括以下内容：（一）物业基本情况；（二）公共场所及共用设施设备状况；
列举前两项分别核对
-/
def check_4e5abe519af4_33 : Rule :=
  ⟨"管理规约应当包括以下内容", .must, "物业基本情况", "公共场所及共用设施设备状况"⟩
theorem rule_4e5abe519af4_33 (e : Evidence) (i : Position) :
    review check_4e5abe519af4_33 e i = .fulfilled ↔
    e.applies check_4e5abe519af4_33 i (words check_4e5abe519af4_33 i) = .yes ∧
    e.fact check_4e5abe519af4_33 i (words check_4e5abe519af4_33 i) = .yes :=
  positive_iff check_4e5abe519af4_33 e i
example : tests check_4e5abe519af4_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第五十六条（节选）　物业服务企业享有以下权利：（一）根据有关法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理；（二）依照国家、省有关规定和物业服务合同约定收取物业费；
列举前两项归类核对
-/
def check_4e5abe519af4_56 : Rule :=
  ⟨"物业服务企业享有以下权利", .member, "根据有关法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理", "依照国家、省有关规定和物业服务合同约定收取物业费"⟩
theorem rule_4e5abe519af4_56 (e : Evidence) (i : Position) :
    review check_4e5abe519af4_56 e i = .listed ↔
    e.applies check_4e5abe519af4_56 i (words check_4e5abe519af4_56 i) = .yes ∧
    e.fact check_4e5abe519af4_56 i (words check_4e5abe519af4_56 i) = .yes :=
  positive_iff check_4e5abe519af4_56 e i
example : tests check_4e5abe519af4_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十三条（节选）　涉及自建房屋主体和承重结构变动的维修、加固应当符合以下规定：（一）由相应资质的设计、施工单位编制方案；（二）由相应资质的施工单位组织实施；
列举前两项分别核对
-/
def check_79468768a60d_13 : Rule :=
  ⟨"涉及自建房屋主体和承重结构变动的维修、加固应当符合以下规定", .must, "由相应资质的设计、施工单位编制方案", "由相应资质的施工单位组织实施"⟩
theorem rule_79468768a60d_13 (e : Evidence) (i : Position) :
    review check_79468768a60d_13 e i = .fulfilled ↔
    e.applies check_79468768a60d_13 i (words check_79468768a60d_13 i) = .yes ∧
    e.fact check_79468768a60d_13 i (words check_79468768a60d_13 i) = .yes :=
  positive_iff check_79468768a60d_13 e i
example : tests check_79468768a60d_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十九条（节选）　自然保护区管理机构的主要职责是：（一）贯彻执行有关自然保护的法律、法规和方针、政策；（二）制定自然保护区的管理制度，统一管理自然保护区；
列举前两项归类核对
-/
def check_49216ee8e179_19 : Rule :=
  ⟨"自然保护区管理机构的主要职责是", .member, "贯彻执行有关自然保护的法律、法规和方针、政策", "制定自然保护区的管理制度，统一管理自然保护区"⟩
theorem rule_49216ee8e179_19 (e : Evidence) (i : Position) :
    review check_49216ee8e179_19 e i = .listed ↔
    e.applies check_49216ee8e179_19 i (words check_49216ee8e179_19 i) = .yes ∧
    e.fact check_49216ee8e179_19 i (words check_49216ee8e179_19 i) = .yes :=
  positive_iff check_49216ee8e179_19 e i
example : tests check_49216ee8e179_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第十一条（节选）　节能主管部门监督管理节能工作的主要职责：（一）组织实施节能法律、法规；（二）提出节能政策、措施；
列举前两项归类核对
-/
def check_2b082d3eb167_11 : Rule :=
  ⟨"节能主管部门监督管理节能工作的主要职责", .member, "组织实施节能法律、法规", "提出节能政策、措施"⟩
theorem rule_2b082d3eb167_11 (e : Evidence) (i : Position) :
    review check_2b082d3eb167_11 e i = .listed ↔
    e.applies check_2b082d3eb167_11 i (words check_2b082d3eb167_11 i) = .yes ∧
    e.fact check_2b082d3eb167_11 i (words check_2b082d3eb167_11 i) = .yes :=
  positive_iff check_2b082d3eb167_11 e i
example : tests check_2b082d3eb167_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十六条（节选）　见义勇为基金会的基金来源主要包括：（一）财政拨款；（二）募捐收入；
列举前两项归类核对
-/
def check_24a5bc6495e9_36 : Rule :=
  ⟨"见义勇为基金会的基金来源主要包括", .member, "财政拨款", "募捐收入"⟩
theorem rule_24a5bc6495e9_36 (e : Evidence) (i : Position) :
    review check_24a5bc6495e9_36 e i = .listed ↔
    e.applies check_24a5bc6495e9_36 i (words check_24a5bc6495e9_36 i) = .yes ∧
    e.fact check_24a5bc6495e9_36 i (words check_24a5bc6495e9_36 i) = .yes :=
  positive_iff check_24a5bc6495e9_36 e i
example : tests check_24a5bc6495e9_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第四条（节选）　各级计量行政部门负责计量监督工作的主要职责是：（一）贯彻执行计量监督的法律、法规和规章；（二）制定计量事业发展规划，推行国家法定计量单位，建立社会公用计量标准，组织量值传递；
列举前两项归类核对
-/
def check_e8ba5ef856ed_4 : Rule :=
  ⟨"各级计量行政部门负责计量监督工作的主要职责是", .member, "贯彻执行计量监督的法律、法规和规章", "制定计量事业发展规划，推行国家法定计量单位，建立社会公用计量标准，组织量值传递"⟩
theorem rule_e8ba5ef856ed_4 (e : Evidence) (i : Position) :
    review check_e8ba5ef856ed_4 e i = .listed ↔
    e.applies check_e8ba5ef856ed_4 i (words check_e8ba5ef856ed_4 i) = .yes ∧
    e.fact check_e8ba5ef856ed_4 i (words check_e8ba5ef856ed_4 i) = .yes :=
  positive_iff check_e8ba5ef856ed_4 e i
example : tests check_e8ba5ef856ed_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第二十一条（节选）　工作时间、休息休假主要包括：（一）执行标准工时制度、非标准工时制度的岗位及办法；（二）加班、加点办法；
列举前两项归类核对
-/
def check_cd8f31594cfb_21 : Rule :=
  ⟨"工作时间、休息休假主要包括", .member, "执行标准工时制度、非标准工时制度的岗位及办法", "加班、加点办法"⟩
theorem rule_cd8f31594cfb_21 (e : Evidence) (i : Position) :
    review check_cd8f31594cfb_21 e i = .listed ↔
    e.applies check_cd8f31594cfb_21 i (words check_cd8f31594cfb_21 i) = .yes ∧
    e.fact check_cd8f31594cfb_21 i (words check_cd8f31594cfb_21 i) = .yes :=
  positive_iff check_cd8f31594cfb_21 e i
example : tests check_cd8f31594cfb_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第二十二条（节选）　劳动保护、劳动条件和职业危害防护主要包括：（一）劳动安全卫生责任制；（二）劳动环境、劳动条件和安全卫生技术措施；
列举前两项归类核对
-/
def check_cd8f31594cfb_22 : Rule :=
  ⟨"劳动保护、劳动条件和职业危害防护主要包括", .member, "劳动安全卫生责任制", "劳动环境、劳动条件和安全卫生技术措施"⟩
theorem rule_cd8f31594cfb_22 (e : Evidence) (i : Position) :
    review check_cd8f31594cfb_22 e i = .listed ↔
    e.applies check_cd8f31594cfb_22 i (words check_cd8f31594cfb_22 i) = .yes ∧
    e.fact check_cd8f31594cfb_22 i (words check_cd8f31594cfb_22 i) = .yes :=
  positive_iff check_cd8f31594cfb_22 e i
example : tests check_cd8f31594cfb_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第二十四条（节选）　女职工和未成年工特殊保护主要包括：（一）女职工和未成年工禁忌从事的劳动；（二）女职工的经期、孕期、产期和哺乳期的劳动保护；
列举前两项归类核对
-/
def check_cd8f31594cfb_24 : Rule :=
  ⟨"女职工和未成年工特殊保护主要包括", .member, "女职工和未成年工禁忌从事的劳动", "女职工的经期、孕期、产期和哺乳期的劳动保护"⟩
theorem rule_cd8f31594cfb_24 (e : Evidence) (i : Position) :
    review check_cd8f31594cfb_24 e i = .listed ↔
    e.applies check_cd8f31594cfb_24 i (words check_cd8f31594cfb_24 i) = .yes ∧
    e.fact check_cd8f31594cfb_24 i (words check_cd8f31594cfb_24 i) = .yes :=
  positive_iff check_cd8f31594cfb_24 e i
example : tests check_cd8f31594cfb_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四十四条（节选）　订立、履行、变更、解除和终止集体合同发生的争议包括：（一）对协商代表资格有异议的；（二）对集体合同约定的劳动条件、劳动报酬等标准有异议的；
列举前两项归类核对
-/
def check_cd8f31594cfb_44 : Rule :=
  ⟨"订立、履行、变更、解除和终止集体合同发生的争议包括", .member, "对协商代表资格有异议的", "对集体合同约定的劳动条件、劳动报酬等标准有异议的"⟩
theorem rule_cd8f31594cfb_44 (e : Evidence) (i : Position) :
    review check_cd8f31594cfb_44 e i = .listed ↔
    e.applies check_cd8f31594cfb_44 i (words check_cd8f31594cfb_44 i) = .yes ∧
    e.fact check_cd8f31594cfb_44 i (words check_cd8f31594cfb_44 i) = .yes :=
  positive_iff check_cd8f31594cfb_44 e i
example : tests check_cd8f31594cfb_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三十八条（节选）　申请食品小作坊登记证，应当向所在地县级人民政府食品安全监督管理部门或者其派出机构提交下列材料：（一）申请书；（二）生产加工场所平面图及其使用证明；
列举前两项分别核对
-/
def check_fc44524b33ec_38 : Rule :=
  ⟨"申请食品小作坊登记证，应当向所在地县级人民政府食品安全监督管理部门或者其派出机构提交下列材料", .must, "申请书", "生产加工场所平面图及其使用证明"⟩
theorem rule_fc44524b33ec_38 (e : Evidence) (i : Position) :
    review check_fc44524b33ec_38 e i = .fulfilled ↔
    e.applies check_fc44524b33ec_38 i (words check_fc44524b33ec_38 i) = .yes ∧
    e.fact check_fc44524b33ec_38 i (words check_fc44524b33ec_38 i) = .yes :=
  positive_iff check_fc44524b33ec_38 e i
example : tests check_fc44524b33ec_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
