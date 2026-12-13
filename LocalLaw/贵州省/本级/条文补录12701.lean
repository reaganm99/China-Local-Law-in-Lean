import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第三条（节选）　本条例所称义务植树，是指适龄公民为国土绿化无报酬地完成一定劳动量的与绿化有关的任务。
本法规术语与完整定义的双向比对
-/
def check_2893ef6bba5b_3 : Rule :=
  ⟨"义务植树", "适龄公民为国土绿化无报酬地完成一定劳动量的与绿化有关的任务"⟩
theorem rule_2893ef6bba5b_3 (e : Review) :
    assess check_2893ef6bba5b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2893ef6bba5b_3.term = .yes ∧
      ((e.description check_2893ef6bba5b_3.meaning = .yes ∧ e.usage check_2893ef6bba5b_3.term = .no) ∨
       (e.description check_2893ef6bba5b_3.meaning = .no ∧ e.usage check_2893ef6bba5b_3.term = .yes)) :=
  conflict_iff check_2893ef6bba5b_3 e
example : tests check_2893ef6bba5b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第三条（节选）　本条例所称信息基础设施，是指公用电信网、广播电视网、互联网，以及基于新一代信息技术演化生成的移动通信网络、数据中心、物联网、空间信息等基础设施及其配套设施。
本法规术语与完整定义的双向比对
-/
def check_ab2b47c563df_3 : Rule :=
  ⟨"信息基础设施", "公用电信网、广播电视网、互联网，以及基于新一代信息技术演化生成的移动通信网络、数据中心、物联网、空间信息等基础设施及其配套设施"⟩
theorem rule_ab2b47c563df_3 (e : Review) :
    assess check_ab2b47c563df_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ab2b47c563df_3.term = .yes ∧
      ((e.description check_ab2b47c563df_3.meaning = .yes ∧ e.usage check_ab2b47c563df_3.term = .no) ∨
       (e.description check_ab2b47c563df_3.meaning = .no ∧ e.usage check_ab2b47c563df_3.term = .yes)) :=
  conflict_iff check_ab2b47c563df_3 e
example : tests check_ab2b47c563df_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第四十七条（节选）　本条例所称信息基础设施运营者，是指信息基础设施的所有者、管理者和信息服务提供者。
本法规术语与完整定义的双向比对
-/
def check_ab2b47c563df_47 : Rule :=
  ⟨"信息基础设施运营者", "信息基础设施的所有者、管理者和信息服务提供者"⟩
theorem rule_ab2b47c563df_47 (e : Review) :
    assess check_ab2b47c563df_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ab2b47c563df_47.term = .yes ∧
      ((e.description check_ab2b47c563df_47.meaning = .yes ∧ e.usage check_ab2b47c563df_47.term = .no) ∨
       (e.description check_ab2b47c563df_47.meaning = .no ∧ e.usage check_ab2b47c563df_47.term = .yes)) :=
  conflict_iff check_ab2b47c563df_47 e
example : tests check_ab2b47c563df_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第四十三条（节选）　本条例所称全民阅读设施，是指各级人民政府或者社会力量举办的，向公众开放，提供阅读服务的公共图书馆、青少年宫、乡镇（街道）和村（社区）综合性文化服务中心、社区书屋、农家书屋、阅报栏（屏）等场所和设备。
本法规术语与完整定义的双向比对
-/
def check_7fc973665ef2_43 : Rule :=
  ⟨"全民阅读设施", "各级人民政府或者社会力量举办的，向公众开放，提供阅读服务的公共图书馆、青少年宫、乡镇（街道）和村（社区）综合性文化服务中心、社区书屋、农家书屋、阅报栏（屏）等场所和设备"⟩
theorem rule_7fc973665ef2_43 (e : Review) :
    assess check_7fc973665ef2_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7fc973665ef2_43.term = .yes ∧
      ((e.description check_7fc973665ef2_43.meaning = .yes ∧ e.usage check_7fc973665ef2_43.term = .no) ∨
       (e.description check_7fc973665ef2_43.meaning = .no ∧ e.usage check_7fc973665ef2_43.term = .yes)) :=
  conflict_iff check_7fc973665ef2_43 e
example : tests check_7fc973665ef2_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第五十七条（节选）　本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及相关服务。
本法规术语与完整定义的双向比对
-/
def check_9e8339ab0789_57 : Rule :=
  ⟨"公共文化服务", "由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及相关服务"⟩
theorem rule_9e8339ab0789_57 (e : Review) :
    assess check_9e8339ab0789_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9e8339ab0789_57.term = .yes ∧
      ((e.description check_9e8339ab0789_57.meaning = .yes ∧ e.usage check_9e8339ab0789_57.term = .no) ∨
       (e.description check_9e8339ab0789_57.meaning = .no ∧ e.usage check_9e8339ab0789_57.term = .yes)) :=
  conflict_iff check_9e8339ab0789_57 e
example : tests check_9e8339ab0789_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_ab3ae86e2ad9_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_ab3ae86e2ad9_2 (e : Review) :
    assess check_ab3ae86e2ad9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ab3ae86e2ad9_2.term = .yes ∧
      ((e.description check_ab3ae86e2ad9_2.meaning = .yes ∧ e.usage check_ab3ae86e2ad9_2.term = .no) ∨
       (e.description check_ab3ae86e2ad9_2.meaning = .no ∧ e.usage check_ab3ae86e2ad9_2.term = .yes)) :=
  conflict_iff check_ab3ae86e2ad9_2 e
example : tests check_ab3ae86e2ad9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第三条（节选）　本条例所称古茶树，是指本省行政区域内树龄一百年以上的原生地天然生长和栽培型茶树。
本法规术语与完整定义的双向比对
-/
def check_6ef9cc845d8f_3 : Rule :=
  ⟨"古茶树", "本省行政区域内树龄一百年以上的原生地天然生长和栽培型茶树"⟩
theorem rule_6ef9cc845d8f_3 (e : Review) :
    assess check_6ef9cc845d8f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6ef9cc845d8f_3.term = .yes ∧
      ((e.description check_6ef9cc845d8f_3.meaning = .yes ∧ e.usage check_6ef9cc845d8f_3.term = .no) ∨
       (e.description check_6ef9cc845d8f_3.meaning = .no ∧ e.usage check_6ef9cc845d8f_3.term = .yes)) :=
  conflict_iff check_6ef9cc845d8f_3 e
example : tests check_6ef9cc845d8f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十五条（节选）　本条例所称格式条款，是指当事人为了重复使用而预先拟定，并在订立合同时未与对方协商的条款。
本法规术语与完整定义的双向比对
-/
def check_a9fce0a19e17_15 : Rule :=
  ⟨"格式条款", "当事人为了重复使用而预先拟定，并在订立合同时未与对方协商的条款"⟩
theorem rule_a9fce0a19e17_15 (e : Review) :
    assess check_a9fce0a19e17_15 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a9fce0a19e17_15.term = .yes ∧
      ((e.description check_a9fce0a19e17_15.meaning = .yes ∧ e.usage check_a9fce0a19e17_15.term = .no) ∨
       (e.description check_a9fce0a19e17_15.meaning = .no ∧ e.usage check_a9fce0a19e17_15.term = .yes)) :=
  conflict_iff check_a9fce0a19e17_15 e
example : tests check_a9fce0a19e17_15 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第三十四条（节选）　本条例所称的土地整治从业单位，是指涉及的项目测绘单位、项目可行性研究报告编制单位、项目规划设计及预算编制单位、项目施工招标代理单位、项目施工单位、项目施工监理单位和项目竣工决算审核单位。
本法规术语与完整定义的双向比对
-/
def check_02ae5f3ccc9d_34 : Rule :=
  ⟨"土地整治从业单位", "涉及的项目测绘单位、项目可行性研究报告编制单位、项目规划设计及预算编制单位、项目施工招标代理单位、项目施工单位、项目施工监理单位和项目竣工决算审核单位"⟩
theorem rule_02ae5f3ccc9d_34 (e : Review) :
    assess check_02ae5f3ccc9d_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_02ae5f3ccc9d_34.term = .yes ∧
      ((e.description check_02ae5f3ccc9d_34.meaning = .yes ∧ e.usage check_02ae5f3ccc9d_34.term = .no) ∨
       (e.description check_02ae5f3ccc9d_34.meaning = .no ∧ e.usage check_02ae5f3ccc9d_34.term = .yes)) :=
  conflict_iff check_02ae5f3ccc9d_34 e
example : tests check_02ae5f3ccc9d_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第四十五条（节选）　本条例所称学校，是指国家或者社会力量举办的全日制中小学（含特殊教育学校）、中等职业学校（含技工学校）、高等学校。
本法规术语与完整定义的双向比对
-/
def check_df810be7c986_45 : Rule :=
  ⟨"学校", "国家或者社会力量举办的全日制中小学（含特殊教育学校）、中等职业学校（含技工学校）、高等学校"⟩
theorem rule_df810be7c986_45 (e : Review) :
    assess check_df810be7c986_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_df810be7c986_45.term = .yes ∧
      ((e.description check_df810be7c986_45.meaning = .yes ∧ e.usage check_df810be7c986_45.term = .no) ∨
       (e.description check_df810be7c986_45.meaning = .no ∧ e.usage check_df810be7c986_45.term = .yes)) :=
  conflict_iff check_df810be7c986_45 e
example : tests check_df810be7c986_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三条（节选）　本条例所称的安顺屯堡文化遗产是指主要由明代军屯、明清以来商屯、民屯移民及其后裔和当地居民在社会活动中创造，带有明代江南地域特点，流传至今的地域文化遗存。
本法规术语与完整定义的双向比对
-/
def check_f0a9db752601_3 : Rule :=
  ⟨"安顺屯堡文化遗产", "主要由明代军屯、明清以来商屯、民屯移民及其后裔和当地居民在社会活动中创造，带有明代江南地域特点，流传至今的地域文化遗存"⟩
theorem rule_f0a9db752601_3 (e : Review) :
    assess check_f0a9db752601_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f0a9db752601_3.term = .yes ∧
      ((e.description check_f0a9db752601_3.meaning = .yes ∧ e.usage check_f0a9db752601_3.term = .no) ∨
       (e.description check_f0a9db752601_3.meaning = .no ∧ e.usage check_f0a9db752601_3.term = .yes)) :=
  conflict_iff check_f0a9db752601_3 e
example : tests check_f0a9db752601_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二条（节选）　本条例所称开发区是指经国务院、省人民政府批准成立的本省行政区域内的国家级、省级经济开发区和高新技术产业开发区。
本法规术语与完整定义的双向比对
-/
def check_0a3fa4418af9_2 : Rule :=
  ⟨"开发区", "经国务院、省人民政府批准成立的本省行政区域内的国家级、省级经济开发区和高新技术产业开发区"⟩
theorem rule_0a3fa4418af9_2 (e : Review) :
    assess check_0a3fa4418af9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0a3fa4418af9_2.term = .yes ∧
      ((e.description check_0a3fa4418af9_2.meaning = .yes ∧ e.usage check_0a3fa4418af9_2.term = .no) ∨
       (e.description check_0a3fa4418af9_2.meaning = .no ∧ e.usage check_0a3fa4418af9_2.term = .yes)) :=
  conflict_iff check_0a3fa4418af9_2 e
example : tests check_0a3fa4418af9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二条（节选）　本条例所称政务服务，是指行政机关和其他负有政务服务职责的机构（以下统称政务服务机构）为自然人、法人和非法人组织（以下统称申请人）依法办理政务服务事项的活动。
本法规术语与完整定义的双向比对
-/
def check_8c04426c8c57_2 : Rule :=
  ⟨"政务服务", "行政机关和其他负有政务服务职责的机构（以下统称政务服务机构）为自然人、法人和非法人组织（以下统称申请人）依法办理政务服务事项的活动"⟩
theorem rule_8c04426c8c57_2 (e : Review) :
    assess check_8c04426c8c57_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8c04426c8c57_2.term = .yes ∧
      ((e.description check_8c04426c8c57_2.meaning = .yes ∧ e.usage check_8c04426c8c57_2.term = .no) ∨
       (e.description check_8c04426c8c57_2.meaning = .no ∧ e.usage check_8c04426c8c57_2.term = .yes)) :=
  conflict_iff check_8c04426c8c57_2 e
example : tests check_8c04426c8c57_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第三条（节选）　本条例所称教师，是指在各级各类学校或者其他教育机构中专门从事教育教学的人员和具备教师资格、具有教师职务的管理人员或者为教育教学服务的其他专业技术人员。
本法规术语与完整定义的双向比对
-/
def check_94309a0da2f0_3 : Rule :=
  ⟨"教师", "在各级各类学校或者其他教育机构中专门从事教育教学的人员和具备教师资格、具有教师职务的管理人员或者为教育教学服务的其他专业技术人员"⟩
theorem rule_94309a0da2f0_3 (e : Review) :
    assess check_94309a0da2f0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_94309a0da2f0_3.term = .yes ∧
      ((e.description check_94309a0da2f0_3.meaning = .yes ∧ e.usage check_94309a0da2f0_3.term = .no) ∨
       (e.description check_94309a0da2f0_3.meaning = .no ∧ e.usage check_94309a0da2f0_3.term = .yes)) :=
  conflict_iff check_94309a0da2f0_3 e
example : tests check_94309a0da2f0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二条（节选）　本条例所称森林公园，是指以森林资源为依托，具有一定规模和质量的森林风景与环境条件，可供人们游览、休闲和进行科研教育、文化体育等活动的地域。
本法规术语与完整定义的双向比对
-/
def check_3449659e2555_2 : Rule :=
  ⟨"森林公园", "以森林资源为依托，具有一定规模和质量的森林风景与环境条件，可供人们游览、休闲和进行科研教育、文化体育等活动的地域"⟩
theorem rule_3449659e2555_2 (e : Review) :
    assess check_3449659e2555_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3449659e2555_2.term = .yes ∧
      ((e.description check_3449659e2555_2.meaning = .yes ∧ e.usage check_3449659e2555_2.term = .no) ∨
       (e.description check_3449659e2555_2.meaning = .no ∧ e.usage check_3449659e2555_2.term = .yes)) :=
  conflict_iff check_3449659e2555_2 e
example : tests check_3449659e2555_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第五十一条（节选）　本条例所称人工水道，指人工修建的每秒五立方米流量以上的水道。
本法规术语与完整定义的双向比对
-/
def check_e26f067e61cc_51 : Rule :=
  ⟨"人工水道", "人工修建的每秒五立方米流量以上的水道"⟩
theorem rule_e26f067e61cc_51 (e : Review) :
    assess check_e26f067e61cc_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e26f067e61cc_51.term = .yes ∧
      ((e.description check_e26f067e61cc_51.meaning = .yes ∧ e.usage check_e26f067e61cc_51.term = .no) ∨
       (e.description check_e26f067e61cc_51.meaning = .no ∧ e.usage check_e26f067e61cc_51.term = .yes)) :=
  conflict_iff check_e26f067e61cc_51 e
example : tests check_e26f067e61cc_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第八十四条（节选）　本条例所称维修资金，是指建筑物及其附属设施的维修资金。
本法规术语与完整定义的双向比对
-/
def check_6294190bf7d2_84 : Rule :=
  ⟨"维修资金", "建筑物及其附属设施的维修资金"⟩
theorem rule_6294190bf7d2_84 (e : Review) :
    assess check_6294190bf7d2_84 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6294190bf7d2_84.term = .yes ∧
      ((e.description check_6294190bf7d2_84.meaning = .yes ∧ e.usage check_6294190bf7d2_84.term = .no) ∨
       (e.description check_6294190bf7d2_84.meaning = .no ∧ e.usage check_6294190bf7d2_84.term = .yes)) :=
  conflict_iff check_6294190bf7d2_84 e
example : tests check_6294190bf7d2_84 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（本条例统称信用主体）在社会和经济活动中履行法定义务或者约定义务的状态。
本法规术语与完整定义的双向比对
-/
def check_12718b360098_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（本条例统称信用主体）在社会和经济活动中履行法定义务或者约定义务的状态"⟩
theorem rule_12718b360098_3 (e : Review) :
    assess check_12718b360098_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_12718b360098_3.term = .yes ∧
      ((e.description check_12718b360098_3.meaning = .yes ∧ e.usage check_12718b360098_3.term = .no) ∨
       (e.description check_12718b360098_3.meaning = .no ∧ e.usage check_12718b360098_3.term = .yes)) :=
  conflict_iff check_12718b360098_3 e
example : tests check_12718b360098_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十二条（节选）　本条例所称科普组织是指以科普工作为主要职责的各级科学技术社会团体、各类群众性组织和有关单位。
本法规术语与完整定义的双向比对
-/
def check_6256590e2fc5_12 : Rule :=
  ⟨"科普组织", "以科普工作为主要职责的各级科学技术社会团体、各类群众性组织和有关单位"⟩
theorem rule_6256590e2fc5_12 (e : Review) :
    assess check_6256590e2fc5_12 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6256590e2fc5_12.term = .yes ∧
      ((e.description check_6256590e2fc5_12.meaning = .yes ∧ e.usage check_6256590e2fc5_12.term = .no) ∨
       (e.description check_6256590e2fc5_12.meaning = .no ∧ e.usage check_6256590e2fc5_12.term = .yes)) :=
  conflict_iff check_6256590e2fc5_12 e
example : tests check_6256590e2fc5_12 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三条（节选）　本条例所称的红色资源，是指中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的物质资源和精神资源。
本法规术语与完整定义的双向比对
-/
def check_de3c6091d0b1_3 : Rule :=
  ⟨"红色资源", "中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的物质资源和精神资源"⟩
theorem rule_de3c6091d0b1_3 (e : Review) :
    assess check_de3c6091d0b1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_de3c6091d0b1_3.term = .yes ∧
      ((e.description check_de3c6091d0b1_3.meaning = .yes ∧ e.usage check_de3c6091d0b1_3.term = .no) ∨
       (e.description check_de3c6091d0b1_3.meaning = .no ∧ e.usage check_de3c6091d0b1_3.term = .yes)) :=
  conflict_iff check_de3c6091d0b1_3 e
example : tests check_de3c6091d0b1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第二条（节选）　本条例所称绿化，是指在宜林、宜竹、宜花、宜草的区域和地段，因地制宜种植树竹花草，保护和扩大植被。
本法规术语与完整定义的双向比对
-/
def check_e9f8a6ff89a5_2 : Rule :=
  ⟨"绿化", "在宜林、宜竹、宜花、宜草的区域和地段，因地制宜种植树竹花草，保护和扩大植被"⟩
theorem rule_e9f8a6ff89a5_2 (e : Review) :
    assess check_e9f8a6ff89a5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e9f8a6ff89a5_2.term = .yes ∧
      ((e.description check_e9f8a6ff89a5_2.meaning = .yes ∧ e.usage check_e9f8a6ff89a5_2.term = .no) ∨
       (e.description check_e9f8a6ff89a5_2.meaning = .no ∧ e.usage check_e9f8a6ff89a5_2.term = .yes)) :=
  conflict_iff check_e9f8a6ff89a5_2 e
example : tests check_e9f8a6ff89a5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第三十七条（节选）　本条例所称高等级公路是指本省行政区域内按照国家标准和规范建设的二级以上全封闭和半封闭公路。
本法规术语与完整定义的双向比对
-/
def check_38af5d638033_37 : Rule :=
  ⟨"高等级公路", "本省行政区域内按照国家标准和规范建设的二级以上全封闭和半封闭公路"⟩
theorem rule_38af5d638033_37 (e : Review) :
    assess check_38af5d638033_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_38af5d638033_37.term = .yes ∧
      ((e.description check_38af5d638033_37.meaning = .yes ∧ e.usage check_38af5d638033_37.term = .no) ∨
       (e.description check_38af5d638033_37.meaning = .no ∧ e.usage check_38af5d638033_37.term = .yes)) :=
  conflict_iff check_38af5d638033_37 e
example : tests check_38af5d638033_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第五十八条（节选）　本条例所称道路货运站（场），是指以场地设施为依托，为社会提供有偿服务的具有仓储、保管、配载、信息服务、装卸、理货等功能的综合货运站（场）、零担货运站、集装箱中转站、物流中心等经营场所。
本法规术语与完整定义的双向比对
-/
def check_af7c70afe5e8_58 : Rule :=
  ⟨"道路货运站（场）", "以场地设施为依托，为社会提供有偿服务的具有仓储、保管、配载、信息服务、装卸、理货等功能的综合货运站（场）、零担货运站、集装箱中转站、物流中心等经营场所"⟩
theorem rule_af7c70afe5e8_58 (e : Review) :
    assess check_af7c70afe5e8_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_af7c70afe5e8_58.term = .yes ∧
      ((e.description check_af7c70afe5e8_58.meaning = .yes ∧ e.usage check_af7c70afe5e8_58.term = .no) ∨
       (e.description check_af7c70afe5e8_58.meaning = .no ∧ e.usage check_af7c70afe5e8_58.term = .yes)) :=
  conflict_iff check_af7c70afe5e8_58 e
example : tests check_af7c70afe5e8_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第五十一条（节选）　本条例所称的县级以上人民政府，是指长征国家文化公园所在地人民政府。
本法规术语与完整定义的双向比对
-/
def check_19b0f537fac5_51 : Rule :=
  ⟨"县级以上人民政府", "长征国家文化公园所在地人民政府"⟩
theorem rule_19b0f537fac5_51 (e : Review) :
    assess check_19b0f537fac5_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_19b0f537fac5_51.term = .yes ∧
      ((e.description check_19b0f537fac5_51.meaning = .yes ∧ e.usage check_19b0f537fac5_51.term = .no) ∨
       (e.description check_19b0f537fac5_51.meaning = .no ∧ e.usage check_19b0f537fac5_51.term = .yes)) :=
  conflict_iff check_19b0f537fac5_51 e
example : tests check_19b0f537fac5_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
