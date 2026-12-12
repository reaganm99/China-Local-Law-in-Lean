import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十三条（节选）　支持外国投资者全面参与自贸试验区建设，保护外国投资者和外商投资企业合法权益。
单项政策用词核对
-/
def check_3add263d9e0c_23 : Rule :=
  ⟨"", "外国投资者全面参与自贸试验区建设，保护外国投资者和外商投资企业合法权益", .support, none⟩
theorem rule_3add263d9e0c_23 (e : Evidence) (t : Term) :
    review check_3add263d9e0c_23 e t = .stated ↔
    e.applies check_3add263d9e0c_23 = .yes ∧ e.matchesTopic check_3add263d9e0c_23 = .yes ∧
    (t = check_3add263d9e0c_23.main ∨ check_3add263d9e0c_23.paired = some t) :=
  stated_iff check_3add263d9e0c_23 e t
example : tests check_3add263d9e0c_23 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十四条（节选）　支持自贸试验区完善对外投资综合服务体系，加快建设国家级境外投资服务示范平台。
单项政策用词核对
-/
def check_3add263d9e0c_24 : Rule :=
  ⟨"", "自贸试验区完善对外投资综合服务体系，加快建设国家级境外投资服务示范平台", .support, none⟩
theorem rule_3add263d9e0c_24 (e : Evidence) (t : Term) :
    review check_3add263d9e0c_24 e t = .stated ↔
    e.applies check_3add263d9e0c_24 = .yes ∧ e.matchesTopic check_3add263d9e0c_24 = .yes ∧
    (t = check_3add263d9e0c_24.main ∨ check_3add263d9e0c_24.paired = some t) :=
  stated_iff check_3add263d9e0c_24 e t
example : tests check_3add263d9e0c_24 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十四条（节选）　支持龙头企业提升技术标准研制能力，参与国际国内标准化活动，参与制定或者修订国际、国家和行业标准。
单项政策用词核对
-/
def check_3add263d9e0c_44 : Rule :=
  ⟨"", "龙头企业提升技术标准研制能力，参与国际国内标准化活动，参与制定或者修订国际、国家和行业标准", .support, none⟩
theorem rule_3add263d9e0c_44 (e : Evidence) (t : Term) :
    review check_3add263d9e0c_44 e t = .stated ↔
    e.applies check_3add263d9e0c_44 = .yes ∧ e.matchesTopic check_3add263d9e0c_44 = .yes ∧
    (t = check_3add263d9e0c_44.main ∨ check_3add263d9e0c_44.paired = some t) :=
  stated_iff check_3add263d9e0c_44 e t
example : tests check_3add263d9e0c_44 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十六条（节选）　支持自贸试验区内国家机关、事业单位以聘任制等形式引进高层次人才，探索实行年薪制、协议工资制。
单项政策用词核对
-/
def check_3add263d9e0c_46 : Rule :=
  ⟨"", "自贸试验区内国家机关、事业单位以聘任制等形式引进高层次人才，探索实行年薪制、协议工资制", .support, none⟩
theorem rule_3add263d9e0c_46 (e : Evidence) (t : Term) :
    review check_3add263d9e0c_46 e t = .stated ↔
    e.applies check_3add263d9e0c_46 = .yes ∧ e.matchesTopic check_3add263d9e0c_46 = .yes ∧
    (t = check_3add263d9e0c_46.main ∨ check_3add263d9e0c_46.paired = some t) :=
  stated_iff check_3add263d9e0c_46 e t
example : tests check_3add263d9e0c_46 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十五条（节选）　支持政府投资基金投向区内种子期、初创期科技企业，建立政府出资让利和退出机制。
单项政策用词核对
-/
def check_3add263d9e0c_55 : Rule :=
  ⟨"", "政府投资基金投向区内种子期、初创期科技企业，建立政府出资让利和退出机制", .support, none⟩
theorem rule_3add263d9e0c_55 (e : Evidence) (t : Term) :
    review check_3add263d9e0c_55 e t = .stated ↔
    e.applies check_3add263d9e0c_55 = .yes ∧ e.matchesTopic check_3add263d9e0c_55 = .yes ∧
    (t = check_3add263d9e0c_55.main ∨ check_3add263d9e0c_55.paired = some t) :=
  stated_iff check_3add263d9e0c_55 e t
example : tests check_3add263d9e0c_55 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十六条（节选）　支持国内外知识产权服务机构在自贸试验区依法设立办事机构，开展相关业务。
单项政策用词核对
-/
def check_3add263d9e0c_66 : Rule :=
  ⟨"", "国内外知识产权服务机构在自贸试验区依法设立办事机构，开展相关业务", .support, none⟩
theorem rule_3add263d9e0c_66 (e : Evidence) (t : Term) :
    review check_3add263d9e0c_66 e t = .stated ↔
    e.applies check_3add263d9e0c_66 = .yes ∧ e.matchesTopic check_3add263d9e0c_66 = .yes ∧
    (t = check_3add263d9e0c_66.main ∨ check_3add263d9e0c_66.paired = some t) :=
  stated_iff check_3add263d9e0c_66 e t
example : tests check_3add263d9e0c_66 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十七条（节选）　支持仲裁机构借鉴国际商事仲裁惯例，完善仲裁规则，提高区内商事纠纷仲裁的国际化程度；
单项政策用词核对
-/
def check_3add263d9e0c_67 : Rule :=
  ⟨"", "仲裁机构借鉴国际商事仲裁惯例，完善仲裁规则，提高区内商事纠纷仲裁的国际化程度", .support, none⟩
theorem rule_3add263d9e0c_67 (e : Evidence) (t : Term) :
    review check_3add263d9e0c_67 e t = .stated ↔
    e.applies check_3add263d9e0c_67 = .yes ∧ e.matchesTopic check_3add263d9e0c_67 = .yes ∧
    (t = check_3add263d9e0c_67.main ∨ check_3add263d9e0c_67.paired = some t) :=
  stated_iff check_3add263d9e0c_67 e t
example : tests check_3add263d9e0c_67 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十八条（节选）　支持在境外园区设立海外法务中心，提供高质量涉外法律服务。
单项政策用词核对
-/
def check_3add263d9e0c_68 : Rule :=
  ⟨"", "在境外园区设立海外法务中心，提供高质量涉外法律服务", .support, none⟩
theorem rule_3add263d9e0c_68 (e : Evidence) (t : Term) :
    review check_3add263d9e0c_68 e t = .stated ↔
    e.applies check_3add263d9e0c_68 = .yes ∧ e.matchesTopic check_3add263d9e0c_68 = .yes ∧
    (t = check_3add263d9e0c_68.main ∨ check_3add263d9e0c_68.paired = some t) :=
  stated_iff check_3add263d9e0c_68 e t
example : tests check_3add263d9e0c_68 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十九条（节选）　支持试验区创新发展数字贸易，有序扩大数字领域开放，加强数据安全监管。
单项政策用词核对
-/
def check_7fc69fc23cde_19 : Rule :=
  ⟨"", "试验区创新发展数字贸易，有序扩大数字领域开放，加强数据安全监管", .support, none⟩
theorem rule_7fc69fc23cde_19 (e : Evidence) (t : Term) :
    review check_7fc69fc23cde_19 e t = .stated ↔
    e.applies check_7fc69fc23cde_19 = .yes ∧ e.matchesTopic check_7fc69fc23cde_19 = .yes ∧
    (t = check_7fc69fc23cde_19.main ∨ check_7fc69fc23cde_19.paired = some t) :=
  stated_iff check_7fc69fc23cde_19 e t
example : tests check_7fc69fc23cde_19 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第七条（节选）　鼓励和支持各类行业协会制定、实施与专利促进工作有关的管理制度，开展同业交流、跨行业协作和市场开拓等活动，推动专利的申请、保护和应用。
两项政策用词核对
-/
def check_7a93a91a588b_7 : Rule :=
  ⟨"", "各类行业协会制定、实施与专利促进工作有关的管理制度，开展同业交流、跨行业协作和市场开拓等活动，推动专利的申请、保护和应用", .encourage, (some .support)⟩
theorem rule_7a93a91a588b_7 (e : Evidence) (t : Term) :
    review check_7a93a91a588b_7 e t = .stated ↔
    e.applies check_7a93a91a588b_7 = .yes ∧ e.matchesTopic check_7a93a91a588b_7 = .yes ∧
    (t = check_7a93a91a588b_7.main ∨ check_7a93a91a588b_7.paired = some t) :=
  stated_iff check_7a93a91a588b_7 e t
example : tests check_7a93a91a588b_7 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第十三条（节选）　鼓励和支持高等院校、科研院所和生产企业开展多渠道、多形式的合作，共同研究开发和实施专利技术。
两项政策用词核对
-/
def check_7a93a91a588b_13 : Rule :=
  ⟨"", "高等院校、科研院所和生产企业开展多渠道、多形式的合作，共同研究开发和实施专利技术", .encourage, (some .support)⟩
theorem rule_7a93a91a588b_13 (e : Evidence) (t : Term) :
    review check_7a93a91a588b_13 e t = .stated ↔
    e.applies check_7a93a91a588b_13 = .yes ∧ e.matchesTopic check_7a93a91a588b_13 = .yes ∧
    (t = check_7a93a91a588b_13.main ∨ check_7a93a91a588b_13.paired = some t) :=
  stated_iff check_7a93a91a588b_13 e t
example : tests check_7a93a91a588b_13 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第十五条（节选）　鼓励高等院校通过将专利知识纳入课程教育体系、设立知识产权专业教育机构等方式，普及专利知识，培养专利人才。
单项政策用词核对
-/
def check_7a93a91a588b_15 : Rule :=
  ⟨"", "高等院校通过将专利知识纳入课程教育体系、设立知识产权专业教育机构等方式，普及专利知识，培养专利人才", .encourage, none⟩
theorem rule_7a93a91a588b_15 (e : Evidence) (t : Term) :
    review check_7a93a91a588b_15 e t = .stated ↔
    e.applies check_7a93a91a588b_15 = .yes ∧ e.matchesTopic check_7a93a91a588b_15 = .yes ∧
    (t = check_7a93a91a588b_15.main ∨ check_7a93a91a588b_15.paired = some t) :=
  stated_iff check_7a93a91a588b_15 e t
example : tests check_7a93a91a588b_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第二十三条（节选）　支持保险机构开发适应中小企业需求的保险产品，提高中小企业信用保险和贷款保证保险覆盖率。
单项政策用词核对
-/
def check_9d2013bf8d66_23 : Rule :=
  ⟨"", "保险机构开发适应中小企业需求的保险产品，提高中小企业信用保险和贷款保证保险覆盖率", .support, none⟩
theorem rule_9d2013bf8d66_23 (e : Evidence) (t : Term) :
    review check_9d2013bf8d66_23 e t = .stated ↔
    e.applies check_9d2013bf8d66_23 = .yes ∧ e.matchesTopic check_9d2013bf8d66_23 = .yes ∧
    (t = check_9d2013bf8d66_23.main ∨ check_9d2013bf8d66_23.paired = some t) :=
  stated_iff check_9d2013bf8d66_23 e t
example : tests check_9d2013bf8d66_23 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第二十六条（节选）　鼓励中小企业在符合规划的前提下，通过厂房加层、厂区改造、内部用地整理等途径提高土地利用率。
单项政策用词核对
-/
def check_9d2013bf8d66_26 : Rule :=
  ⟨"", "中小企业在符合规划的前提下，通过厂房加层、厂区改造、内部用地整理等途径提高土地利用率", .encourage, none⟩
theorem rule_9d2013bf8d66_26 (e : Evidence) (t : Term) :
    review check_9d2013bf8d66_26 e t = .stated ↔
    e.applies check_9d2013bf8d66_26 = .yes ∧ e.matchesTopic check_9d2013bf8d66_26 = .yes ∧
    (t = check_9d2013bf8d66_26.main ∨ check_9d2013bf8d66_26.paired = some t) :=
  stated_iff check_9d2013bf8d66_26 e t
example : tests check_9d2013bf8d66_26 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第三十条（节选）　鼓励大型企业通过生产协作、开放平台、共享资源、建设创新产业化基地等方式，扶持中小企业和创业者发展。
单项政策用词核对
-/
def check_9d2013bf8d66_30 : Rule :=
  ⟨"", "大型企业通过生产协作、开放平台、共享资源、建设创新产业化基地等方式，扶持中小企业和创业者发展", .encourage, none⟩
theorem rule_9d2013bf8d66_30 (e : Evidence) (t : Term) :
    review check_9d2013bf8d66_30 e t = .stated ↔
    e.applies check_9d2013bf8d66_30 = .yes ∧ e.matchesTopic check_9d2013bf8d66_30 = .yes ∧
    (t = check_9d2013bf8d66_30.main ∨ check_9d2013bf8d66_30.paired = some t) :=
  stated_iff check_9d2013bf8d66_30 e t
example : tests check_9d2013bf8d66_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第三十四条（节选）　支持大型企业与产业链上下游中小企业组建创新联合体，开展产业链共性技术研发和核心技术攻关，构建大型企业和中小企业协同创新、资源共享、融合发展的产业生态。
单项政策用词核对
-/
def check_9d2013bf8d66_34 : Rule :=
  ⟨"", "大型企业与产业链上下游中小企业组建创新联合体，开展产业链共性技术研发和核心技术攻关，构建大型企业和中小企业协同创新、资源共享、融合发展的产业生态", .support, none⟩
theorem rule_9d2013bf8d66_34 (e : Evidence) (t : Term) :
    review check_9d2013bf8d66_34 e t = .stated ↔
    e.applies check_9d2013bf8d66_34 = .yes ∧ e.matchesTopic check_9d2013bf8d66_34 = .yes ∧
    (t = check_9d2013bf8d66_34.main ∨ check_9d2013bf8d66_34.paired = some t) :=
  stated_iff check_9d2013bf8d66_34 e t
example : tests check_9d2013bf8d66_34 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第四十五条（节选）　支持中小企业建立境外仓储和境外运营中心，运用跨境电商等贸易方式拓宽销售渠道。
单项政策用词核对
-/
def check_9d2013bf8d66_45 : Rule :=
  ⟨"", "中小企业建立境外仓储和境外运营中心，运用跨境电商等贸易方式拓宽销售渠道", .support, none⟩
theorem rule_9d2013bf8d66_45 (e : Evidence) (t : Term) :
    review check_9d2013bf8d66_45 e t = .stated ↔
    e.applies check_9d2013bf8d66_45 = .yes ∧ e.matchesTopic check_9d2013bf8d66_45 = .yes ∧
    (t = check_9d2013bf8d66_45.main ∨ check_9d2013bf8d66_45.paired = some t) :=
  stated_iff check_9d2013bf8d66_45 e t
example : tests check_9d2013bf8d66_45 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第七条（节选）　鼓励和支持从业单位等开展质量和安全生产管理新技术、新工艺、新材料、新设备的研究、推广和应用，提高交通建设工程质量和安全生产管理水平。
两项政策用词核对
-/
def check_9b3bd28c1598_7 : Rule :=
  ⟨"", "从业单位等开展质量和安全生产管理新技术、新工艺、新材料、新设备的研究、推广和应用，提高交通建设工程质量和安全生产管理水平", .encourage, (some .support)⟩
theorem rule_9b3bd28c1598_7 (e : Evidence) (t : Term) :
    review check_9b3bd28c1598_7 e t = .stated ↔
    e.applies check_9b3bd28c1598_7 = .yes ∧ e.matchesTopic check_9b3bd28c1598_7 = .yes ∧
    (t = check_9b3bd28c1598_7.main ∨ check_9b3bd28c1598_7.paired = some t) :=
  stated_iff check_9b3bd28c1598_7 e t
example : tests check_9b3bd28c1598_7 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第十九条（节选）　支持省产研院以及省产研院公司、专业研究机构、产业技术创新项目公司建设概念验证中心、中试基地，为科技成果转化提供概念验证、中试生产、工程化等服务。
单项政策用词核对
-/
def check_ac22b8742974_19 : Rule :=
  ⟨"", "省产研院以及省产研院公司、专业研究机构、产业技术创新项目公司建设概念验证中心、中试基地，为科技成果转化提供概念验证、中试生产、工程化等服务", .support, none⟩
theorem rule_ac22b8742974_19 (e : Evidence) (t : Term) :
    review check_ac22b8742974_19 e t = .stated ↔
    e.applies check_ac22b8742974_19 = .yes ∧ e.matchesTopic check_ac22b8742974_19 = .yes ∧
    (t = check_ac22b8742974_19.main ∨ check_ac22b8742974_19.paired = some t) :=
  stated_iff check_ac22b8742974_19 e t
example : tests check_ac22b8742974_19 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十三条（节选）　支持省产研院加强与国内其他地区的科技交流合作，推动创新人才交流、创新资源流动和科技项目合作。
单项政策用词核对
-/
def check_ac22b8742974_23 : Rule :=
  ⟨"", "省产研院加强与国内其他地区的科技交流合作，推动创新人才交流、创新资源流动和科技项目合作", .support, none⟩
theorem rule_ac22b8742974_23 (e : Evidence) (t : Term) :
    review check_ac22b8742974_23 e t = .stated ↔
    e.applies check_ac22b8742974_23 = .yes ∧ e.matchesTopic check_ac22b8742974_23 = .yes ∧
    (t = check_ac22b8742974_23.main ∨ check_ac22b8742974_23.paired = some t) :=
  stated_iff check_ac22b8742974_23 e t
example : tests check_ac22b8742974_23 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第十四条（节选）　鼓励依法设立经营性人力资源服务机构，提供市场化、专业化人力资源服务。
单项政策用词核对
-/
def check_4ca68e2d3199_14 : Rule :=
  ⟨"", "依法设立经营性人力资源服务机构，提供市场化、专业化人力资源服务", .encourage, none⟩
theorem rule_4ca68e2d3199_14 (e : Evidence) (t : Term) :
    review check_4ca68e2d3199_14 e t = .stated ↔
    e.applies check_4ca68e2d3199_14 = .yes ∧ e.matchesTopic check_4ca68e2d3199_14 = .yes ∧
    (t = check_4ca68e2d3199_14.main ∨ check_4ca68e2d3199_14.paired = some t) :=
  stated_iff check_4ca68e2d3199_14 e t
example : tests check_4ca68e2d3199_14 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第十五条（节选）　鼓励人力资源服务机构拓展服务领域、丰富服务产品，根据市场需求，创新开展职业中介、人力资源供求信息的收集和发布、就业和创业指导、人力资源管理咨询、人力资源测评、人力资源培训、承接人力资源服务外包、区域劳务协作等业务。
单项政策用词核对
-/
def check_4ca68e2d3199_15 : Rule :=
  ⟨"", "人力资源服务机构拓展服务领域、丰富服务产品，根据市场需求，创新开展职业中介、人力资源供求信息的收集和发布、就业和创业指导、人力资源管理咨询、人力资源测评、人力资源培训、承接人力资源服务外包、区域劳务协作等业务", .encourage, none⟩
theorem rule_4ca68e2d3199_15 (e : Evidence) (t : Term) :
    review check_4ca68e2d3199_15 e t = .stated ↔
    e.applies check_4ca68e2d3199_15 = .yes ∧ e.matchesTopic check_4ca68e2d3199_15 = .yes ∧
    (t = check_4ca68e2d3199_15.main ∨ check_4ca68e2d3199_15.paired = some t) :=
  stated_iff check_4ca68e2d3199_15 e t
example : tests check_4ca68e2d3199_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第十六条（节选）　鼓励经营性人力资源服务机构通过互联网等信息网络，以网络招聘服务平台、平台内经营、自建网站或者其他网络服务方式，为求职者和用人单位提供求职、招聘服务。
单项政策用词核对
-/
def check_4ca68e2d3199_16 : Rule :=
  ⟨"", "经营性人力资源服务机构通过互联网等信息网络，以网络招聘服务平台、平台内经营、自建网站或者其他网络服务方式，为求职者和用人单位提供求职、招聘服务", .encourage, none⟩
theorem rule_4ca68e2d3199_16 (e : Evidence) (t : Term) :
    review check_4ca68e2d3199_16 e t = .stated ↔
    e.applies check_4ca68e2d3199_16 = .yes ∧ e.matchesTopic check_4ca68e2d3199_16 = .yes ∧
    (t = check_4ca68e2d3199_16.main ∨ check_4ca68e2d3199_16.paired = some t) :=
  stated_iff check_4ca68e2d3199_16 e t
example : tests check_4ca68e2d3199_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第十九条（节选）　支持人力资源服务机构开发适合大龄劳动者、老年人力资源的就业岗位、技术产品和服务模式，提供职业介绍、职业技能培训和创新创业指导等服务。
单项政策用词核对
-/
def check_4ca68e2d3199_19 : Rule :=
  ⟨"", "人力资源服务机构开发适合大龄劳动者、老年人力资源的就业岗位、技术产品和服务模式，提供职业介绍、职业技能培训和创新创业指导等服务", .support, none⟩
theorem rule_4ca68e2d3199_19 (e : Evidence) (t : Term) :
    review check_4ca68e2d3199_19 e t = .stated ↔
    e.applies check_4ca68e2d3199_19 = .yes ∧ e.matchesTopic check_4ca68e2d3199_19 = .yes ∧
    (t = check_4ca68e2d3199_19.main ∨ check_4ca68e2d3199_19.paired = some t) :=
  stated_iff check_4ca68e2d3199_19 e t
example : tests check_4ca68e2d3199_19 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第二十四条（节选）　支持人力资源服务机构专业化、特色化、品牌化、规模化发展，培育有核心产品、成长性好、竞争力强的人力资源服务机构。
单项政策用词核对
-/
def check_4ca68e2d3199_24 : Rule :=
  ⟨"", "人力资源服务机构专业化、特色化、品牌化、规模化发展，培育有核心产品、成长性好、竞争力强的人力资源服务机构", .support, none⟩
theorem rule_4ca68e2d3199_24 (e : Evidence) (t : Term) :
    review check_4ca68e2d3199_24 e t = .stated ↔
    e.applies check_4ca68e2d3199_24 = .yes ∧ e.matchesTopic check_4ca68e2d3199_24 = .yes ∧
    (t = check_4ca68e2d3199_24.main ∨ check_4ca68e2d3199_24.paired = some t) :=
  stated_iff check_4ca68e2d3199_24 e t
example : tests check_4ca68e2d3199_24 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第八条（节选）　倡导公民、法人和其他组织优先选择人民调解解决民间纠纷。
单项政策用词核对
-/
def check_1ea037ef26d3_8 : Rule :=
  ⟨"", "公民、法人和其他组织优先选择人民调解解决民间纠纷", .advocate, none⟩
theorem rule_1ea037ef26d3_8 (e : Evidence) (t : Term) :
    review check_1ea037ef26d3_8 e t = .stated ↔
    e.applies check_1ea037ef26d3_8 = .yes ∧ e.matchesTopic check_1ea037ef26d3_8 = .yes ∧
    (t = check_1ea037ef26d3_8.main ∨ check_1ea037ef26d3_8.paired = some t) :=
  stated_iff check_1ea037ef26d3_8 e t
example : tests check_1ea037ef26d3_8 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第十二条（节选）　支持市场主体发展对外贸易，参与境外投资活动。
单项政策用词核对
-/
def check_db1269d466ad_12 : Rule :=
  ⟨"", "市场主体发展对外贸易，参与境外投资活动", .support, none⟩
theorem rule_db1269d466ad_12 (e : Evidence) (t : Term) :
    review check_db1269d466ad_12 e t = .stated ↔
    e.applies check_db1269d466ad_12 = .yes ∧ e.matchesTopic check_db1269d466ad_12 = .yes ∧
    (t = check_db1269d466ad_12.main ∨ check_db1269d466ad_12.paired = some t) :=
  stated_iff check_db1269d466ad_12 e t
example : tests check_db1269d466ad_12 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第二十一条（节选）　支持各类符合条件的市场主体，通过挂牌上市、发行债券或者非金融企业债务融资工具等直接融资渠道，扩大融资规模。
单项政策用词核对
-/
def check_db1269d466ad_21 : Rule :=
  ⟨"", "各类符合条件的市场主体，通过挂牌上市、发行债券或者非金融企业债务融资工具等直接融资渠道，扩大融资规模", .support, none⟩
theorem rule_db1269d466ad_21 (e : Evidence) (t : Term) :
    review check_db1269d466ad_21 e t = .stated ↔
    e.applies check_db1269d466ad_21 = .yes ∧ e.matchesTopic check_db1269d466ad_21 = .yes ∧
    (t = check_db1269d466ad_21.main ∨ check_db1269d466ad_21.paired = some t) :=
  stated_iff check_db1269d466ad_21 e t
example : tests check_db1269d466ad_21 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第四十二条（节选）　支持发展投入主体多元化、运行机制市场化、管理制度现代化、用人机制灵活化的新型研发机构，引导新型研发机构开展科学研究、技术创新和研发服务，加速科技成果转化和产业化。
单项政策用词核对
-/
def check_dffa907e08c8_42 : Rule :=
  ⟨"", "发展投入主体多元化、运行机制市场化、管理制度现代化、用人机制灵活化的新型研发机构，引导新型研发机构开展科学研究、技术创新和研发服务，加速科技成果转化和产业化", .support, none⟩
theorem rule_dffa907e08c8_42 (e : Evidence) (t : Term) :
    review check_dffa907e08c8_42 e t = .stated ↔
    e.applies check_dffa907e08c8_42 = .yes ∧ e.matchesTopic check_dffa907e08c8_42 = .yes ∧
    (t = check_dffa907e08c8_42.main ∨ check_dffa907e08c8_42.paired = some t) :=
  stated_iff check_dffa907e08c8_42 e t
example : tests check_dffa907e08c8_42 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十五条（节选）　鼓励港澳投资者依法在本省参与非义务教育阶段合作办学和设立以职业技能为主的职业培训机构，提供教育服务。
单项政策用词核对
-/
def check_9387840c209b_15 : Rule :=
  ⟨"", "港澳投资者依法在本省参与非义务教育阶段合作办学和设立以职业技能为主的职业培训机构，提供教育服务", .encourage, none⟩
theorem rule_9387840c209b_15 (e : Evidence) (t : Term) :
    review check_9387840c209b_15 e t = .stated ↔
    e.applies check_9387840c209b_15 = .yes ∧ e.matchesTopic check_9387840c209b_15 = .yes ∧
    (t = check_9387840c209b_15.main ∨ check_9387840c209b_15.paired = some t) :=
  stated_iff check_9387840c209b_15 e t
example : tests check_9387840c209b_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十六条（节选）　支持哲学社会科学机构和研究人员在传承弘扬中华优秀传统文化中发挥重要作用，加强对中华优秀传统文化蕴含的思想观念、人文精神、道德规范等的挖掘和阐发，推动优秀传统文化创造性转化、创新性发展。
单项政策用词核对
-/
def check_2d0a2d9c3018_16 : Rule :=
  ⟨"", "哲学社会科学机构和研究人员在传承弘扬中华优秀传统文化中发挥重要作用，加强对中华优秀传统文化蕴含的思想观念、人文精神、道德规范等的挖掘和阐发，推动优秀传统文化创造性转化、创新性发展", .support, none⟩
theorem rule_2d0a2d9c3018_16 (e : Evidence) (t : Term) :
    review check_2d0a2d9c3018_16 e t = .stated ↔
    e.applies check_2d0a2d9c3018_16 = .yes ∧ e.matchesTopic check_2d0a2d9c3018_16 = .yes ∧
    (t = check_2d0a2d9c3018_16.main ∨ check_2d0a2d9c3018_16.paired = some t) :=
  stated_iff check_2d0a2d9c3018_16 e t
example : tests check_2d0a2d9c3018_16 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第五十二条（节选）　支持工会、共产主义青年团、妇女联合会、残疾人联合会以及社会组织，举办公益性人力资源服务活动，提供就业观念引导、政策咨询、岗位信息、职业指导、技能培训等服务。
单项政策用词核对
-/
def check_496d2491ef89_52 : Rule :=
  ⟨"", "工会、共产主义青年团、妇女联合会、残疾人联合会以及社会组织，举办公益性人力资源服务活动，提供就业观念引导、政策咨询、岗位信息、职业指导、技能培训等服务", .support, none⟩
theorem rule_496d2491ef89_52 (e : Evidence) (t : Term) :
    review check_496d2491ef89_52 e t = .stated ↔
    e.applies check_496d2491ef89_52 = .yes ∧ e.matchesTopic check_496d2491ef89_52 = .yes ∧
    (t = check_496d2491ef89_52.main ∨ check_496d2491ef89_52.paired = some t) :=
  stated_iff check_496d2491ef89_52 e t
example : tests check_496d2491ef89_52 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第三十八条（节选）　鼓励社会公众参加旅游志愿者活动，从事文明引导、游览讲解、旅游咨询等公益服务。
单项政策用词核对
-/
def check_744ed1c0d3b9_38 : Rule :=
  ⟨"", "社会公众参加旅游志愿者活动，从事文明引导、游览讲解、旅游咨询等公益服务", .encourage, none⟩
theorem rule_744ed1c0d3b9_38 (e : Evidence) (t : Term) :
    review check_744ed1c0d3b9_38 e t = .stated ↔
    e.applies check_744ed1c0d3b9_38 = .yes ∧ e.matchesTopic check_744ed1c0d3b9_38 = .yes ∧
    (t = check_744ed1c0d3b9_38.main ∨ check_744ed1c0d3b9_38.paired = some t) :=
  stated_iff check_744ed1c0d3b9_38 e t
example : tests check_744ed1c0d3b9_38 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第七十九条（节选）　鼓励地方各级人民政府建立促进绿色低碳发展的激励机制，发挥政府投资引导作用，构建与碳达峰碳中和相适应的投融资体系；
单项政策用词核对
-/
def check_494db03361b4_79 : Rule :=
  ⟨"", "地方各级人民政府建立促进绿色低碳发展的激励机制，发挥政府投资引导作用，构建与碳达峰碳中和相适应的投融资体系", .encourage, none⟩
theorem rule_494db03361b4_79 (e : Evidence) (t : Term) :
    review check_494db03361b4_79 e t = .stated ↔
    e.applies check_494db03361b4_79 = .yes ∧ e.matchesTopic check_494db03361b4_79 = .yes ∧
    (t = check_494db03361b4_79.main ∨ check_494db03361b4_79.paired = some t) :=
  stated_iff check_494db03361b4_79 e t
example : tests check_494db03361b4_79 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四十九条（节选）　支持示范区内符合条件的企业在境内外证券市场公开发行股票、债券。
单项政策用词核对
-/
def check_b469cd6bb122_49 : Rule :=
  ⟨"", "示范区内符合条件的企业在境内外证券市场公开发行股票、债券", .support, none⟩
theorem rule_b469cd6bb122_49 (e : Evidence) (t : Term) :
    review check_b469cd6bb122_49 e t = .stated ↔
    e.applies check_b469cd6bb122_49 = .yes ∧ e.matchesTopic check_b469cd6bb122_49 = .yes ∧
    (t = check_b469cd6bb122_49.main ∨ check_b469cd6bb122_49.paired = some t) :=
  stated_iff check_b469cd6bb122_49 e t
example : tests check_b469cd6bb122_49 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
