import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第十八条（节选）　鼓励、支持有关院校和科研机构开展农业机械化相关学科建设，培养农业机械化专业技术人才，推动产教融合、校企协同与国际合作。
两项政策用词核对
-/
def check_546193f402a3_18 : Rule :=
  ⟨"", "有关院校和科研机构开展农业机械化相关学科建设，培养农业机械化专业技术人才，推动产教融合、校企协同与国际合作", .encourage, (some .support)⟩
theorem rule_546193f402a3_18 (e : Evidence) (t : Term) :
    review check_546193f402a3_18 e t = .stated ↔
    e.applies check_546193f402a3_18 = .yes ∧ e.matchesTopic check_546193f402a3_18 = .yes ∧
    (t = check_546193f402a3_18.main ∨ check_546193f402a3_18.paired = some t) :=
  stated_iff check_546193f402a3_18 e t
example : tests check_546193f402a3_18 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第十二条（节选）　鼓励商品房现售。
单项政策用词核对
-/
def check_5ac1555f3637_12 : Rule :=
  ⟨"", "商品房现售", .encourage, none⟩
theorem rule_5ac1555f3637_12 (e : Evidence) (t : Term) :
    review check_5ac1555f3637_12 e t = .stated ↔
    e.applies check_5ac1555f3637_12 = .yes ∧ e.matchesTopic check_5ac1555f3637_12 = .yes ∧
    (t = check_5ac1555f3637_12.main ∨ check_5ac1555f3637_12.paired = some t) :=
  stated_iff check_5ac1555f3637_12 e t
example : tests check_5ac1555f3637_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第三十一条（节选）　鼓励和支持机关、企业事业单位以及其他社会组织参与分馆、流动服务点建设。
两项政策用词核对
-/
def check_e5e70d0fa486_31 : Rule :=
  ⟨"", "机关、企业事业单位以及其他社会组织参与分馆、流动服务点建设", .encourage, (some .support)⟩
theorem rule_e5e70d0fa486_31 (e : Evidence) (t : Term) :
    review check_e5e70d0fa486_31 e t = .stated ↔
    e.applies check_e5e70d0fa486_31 = .yes ∧ e.matchesTopic check_e5e70d0fa486_31 = .yes ∧
    (t = check_e5e70d0fa486_31.main ∨ check_e5e70d0fa486_31.paired = some t) :=
  stated_iff check_e5e70d0fa486_31 e t
example : tests check_e5e70d0fa486_31 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第三十条（节选）　鼓励农业技术推广机构根据农村经济发展需要，兴办优质粮油等农副产品加工企业及其他为农业服务的企业，并享受有关税收、信贷等优惠政策。
单项政策用词核对
-/
def check_103868b70616_30 : Rule :=
  ⟨"", "农业技术推广机构根据农村经济发展需要，兴办优质粮油等农副产品加工企业及其他为农业服务的企业，并享受有关税收、信贷等优惠政策", .encourage, none⟩
theorem rule_103868b70616_30 (e : Evidence) (t : Term) :
    review check_103868b70616_30 e t = .stated ↔
    e.applies check_103868b70616_30 = .yes ∧ e.matchesTopic check_103868b70616_30 = .yes ∧
    (t = check_103868b70616_30.main ∨ check_103868b70616_30.paired = some t) :=
  stated_iff check_103868b70616_30 e t
example : tests check_103868b70616_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第二十条（节选）　鼓励单位组织职工观看川剧演出，根据需要购买川剧相关产品和服务。
单项政策用词核对
-/
def check_4efb20da22f9_20 : Rule :=
  ⟨"", "单位组织职工观看川剧演出，根据需要购买川剧相关产品和服务", .encourage, none⟩
theorem rule_4efb20da22f9_20 (e : Evidence) (t : Term) :
    review check_4efb20da22f9_20 e t = .stated ↔
    e.applies check_4efb20da22f9_20 = .yes ∧ e.matchesTopic check_4efb20da22f9_20 = .yes ∧
    (t = check_4efb20da22f9_20.main ∨ check_4efb20da22f9_20.paired = some t) :=
  stated_iff check_4efb20da22f9_20 e t
example : tests check_4efb20da22f9_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十六条（节选）　鼓励科技含量高、投资强度大、产出效益好、产业关联度强、具有自主知识产权的项目进入开发区。
单项政策用词核对
-/
def check_319d75fe0530_36 : Rule :=
  ⟨"", "科技含量高、投资强度大、产出效益好、产业关联度强、具有自主知识产权的项目进入开发区", .encourage, none⟩
theorem rule_319d75fe0530_36 (e : Evidence) (t : Term) :
    review check_319d75fe0530_36 e t = .stated ↔
    e.applies check_319d75fe0530_36 = .yes ∧ e.matchesTopic check_319d75fe0530_36 = .yes ∧
    (t = check_319d75fe0530_36.main ∨ check_319d75fe0530_36.paired = some t) :=
  stated_iff check_319d75fe0530_36 e t
example : tests check_319d75fe0530_36 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第二十六条（节选）　鼓励和支持业主中符合条件的中国共产党党员、公职人员通过法定程序成为业主委员会成员，依法履行职责。
两项政策用词核对
-/
def check_53b44a05d5c7_26 : Rule :=
  ⟨"", "业主中符合条件的中国共产党党员、公职人员通过法定程序成为业主委员会成员，依法履行职责", .encourage, (some .support)⟩
theorem rule_53b44a05d5c7_26 (e : Evidence) (t : Term) :
    review check_53b44a05d5c7_26 e t = .stated ↔
    e.applies check_53b44a05d5c7_26 = .yes ∧ e.matchesTopic check_53b44a05d5c7_26 = .yes ∧
    (t = check_53b44a05d5c7_26.main ∨ check_53b44a05d5c7_26.paired = some t) :=
  stated_iff check_53b44a05d5c7_26 e t
example : tests check_53b44a05d5c7_26 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第七条（节选）　支持重庆两江新区、重庆高新技术产业开发区等有条件的开发区和区县（自治县）在知识产权与科技创新、产业创新深度融合，知识产权综合管理服务等方面开展先行先试，探索形成可复制、可推广的改革创新经验和成果。
单项政策用词核对
-/
def check_cadb0a146849_7 : Rule :=
  ⟨"", "重庆两江新区、重庆高新技术产业开发区等有条件的开发区和区县（自治县）在知识产权与科技创新、产业创新深度融合，知识产权综合管理服务等方面开展先行先试，探索形成可复制、可推广的改革创新经验和成果", .support, none⟩
theorem rule_cadb0a146849_7 (e : Evidence) (t : Term) :
    review check_cadb0a146849_7 e t = .stated ↔
    e.applies check_cadb0a146849_7 = .yes ∧ e.matchesTopic check_cadb0a146849_7 = .yes ∧
    (t = check_cadb0a146849_7.main ∨ check_cadb0a146849_7.paired = some t) :=
  stated_iff check_cadb0a146849_7 e t
example : tests check_cadb0a146849_7 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十六条（节选）　支持红色文艺精品、红色文化创意产品创作生产。
单项政策用词核对
-/
def check_460a103c8bc2_16 : Rule :=
  ⟨"", "红色文艺精品、红色文化创意产品创作生产", .support, none⟩
theorem rule_460a103c8bc2_16 (e : Evidence) (t : Term) :
    review check_460a103c8bc2_16 e t = .stated ↔
    e.applies check_460a103c8bc2_16 = .yes ∧ e.matchesTopic check_460a103c8bc2_16 = .yes ∧
    (t = check_460a103c8bc2_16.main ∨ check_460a103c8bc2_16.paired = some t) :=
  stated_iff check_460a103c8bc2_16 e t
example : tests check_460a103c8bc2_16 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十条（节选）　提倡再婚老年人对婚前财产进行公证或者书面约定。
单项政策用词核对
-/
def check_829fc067c267_20 : Rule :=
  ⟨"", "再婚老年人对婚前财产进行公证或者书面约定", .promote, none⟩
theorem rule_829fc067c267_20 (e : Evidence) (t : Term) :
    review check_829fc067c267_20 e t = .stated ↔
    e.applies check_829fc067c267_20 = .yes ∧ e.matchesTopic check_829fc067c267_20 = .yes ∧
    (t = check_829fc067c267_20.main ∨ check_829fc067c267_20.paired = some t) :=
  stated_iff check_829fc067c267_20 e t
example : tests check_829fc067c267_20 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十三条（节选）　鼓励轨道交通周边建（构）筑物与轨道交通设施连通。
单项政策用词核对
-/
def check_ffbbccced29c_23 : Rule :=
  ⟨"", "轨道交通周边建（构）筑物与轨道交通设施连通", .encourage, none⟩
theorem rule_ffbbccced29c_23 (e : Evidence) (t : Term) :
    review check_ffbbccced29c_23 e t = .stated ↔
    e.applies check_ffbbccced29c_23 = .yes ∧ e.matchesTopic check_ffbbccced29c_23 = .yes ∧
    (t = check_ffbbccced29c_23.main ∨ check_ffbbccced29c_23.paired = some t) :=
  stated_iff check_ffbbccced29c_23 e t
example : tests check_ffbbccced29c_23 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四条（节选）　提倡和鼓励自然人捐献遗体和人体器官，捐献人的捐献意愿、捐献行为和人格尊严依法受到保护。
两项政策用词核对
-/
def check_68808a260b78_4 : Rule :=
  ⟨"", "自然人捐献遗体和人体器官，捐献人的捐献意愿、捐献行为和人格尊严依法受到保护", .promote, (some .encourage)⟩
theorem rule_68808a260b78_4 (e : Evidence) (t : Term) :
    review check_68808a260b78_4 e t = .stated ↔
    e.applies check_68808a260b78_4 = .yes ∧ e.matchesTopic check_68808a260b78_4 = .yes ∧
    (t = check_68808a260b78_4.main ∨ check_68808a260b78_4.paired = some t) :=
  stated_iff check_68808a260b78_4 e t
example : tests check_68808a260b78_4 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
