import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十五条（节选）　鼓励支持具备条件的市场主体按照有关规定配建人才和职工公寓等生活服务设施。
鼓励与支持事项
-/
def check_3f81740941e3_55 : Rule := ⟨.both, "", some "具备条件的", "市场主体按照有关规定配建人才和职工公寓等生活服务设施"⟩
theorem rule_3f81740941e3_55 (e : Evidence) (c : Claim) :
    review check_3f81740941e3_55 e c = .matchesText ↔ applies check_3f81740941e3_55 e c :=
  matches_iff check_3f81740941e3_55 e c
example : tests check_3f81740941e3_55 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第九条（节选）　鼓励乡镇企业开展自营进出口业务,按照国家有关规定对符合外贸发展基金使用方向和条件的出口项目融资给予财政贴息。
鼓励事项
-/
def check_e36ff1fd41be_9 : Rule := ⟨.encourage, "", none, "乡镇企业开展自营进出口业务,按照国家有关规定对符合外贸发展基金使用方向和条件的出口项目融资给予财政贴息"⟩
theorem rule_e36ff1fd41be_9 (e : Evidence) (c : Claim) :
    review check_e36ff1fd41be_9 e c = .matchesText ↔ applies check_e36ff1fd41be_9 e c :=
  matches_iff check_e36ff1fd41be_9 e c
example : tests check_e36ff1fd41be_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第八条（节选）　鼓励和支持高等院校、科研机构、行业协会、产业联盟、新型智库等组织和个人参与企业技术进步活动。
鼓励与支持事项
-/
def check_0a7fa5f7b162_8 : Rule := ⟨.both, "", none, "高等院校、科研机构、行业协会、产业联盟、新型智库等组织和个人参与企业技术进步活动"⟩
theorem rule_0a7fa5f7b162_8 (e : Evidence) (c : Claim) :
    review check_0a7fa5f7b162_8 e c = .matchesText ↔ applies check_0a7fa5f7b162_8 e c :=
  matches_iff check_0a7fa5f7b162_8 e c
example : tests check_0a7fa5f7b162_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第二十九条（节选）　鼓励住宅小区周边商业、办公等区域的停车场经营者或者管理者与住宅小区居民共享停车资源。
鼓励事项
-/
def check_097c51d32d21_29 : Rule := ⟨.encourage, "", none, "住宅小区周边商业、办公等区域的停车场经营者或者管理者与住宅小区居民共享停车资源"⟩
theorem rule_097c51d32d21_29 (e : Evidence) (c : Claim) :
    review check_097c51d32d21_29 e c = .matchesText ↔ applies check_097c51d32d21_29 e c :=
  matches_iff check_097c51d32d21_29 e c
example : tests check_097c51d32d21_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第四十条（节选）　支持引导成立停车行业协会。
支持事项
-/
def check_097c51d32d21_40 : Rule := ⟨.support, "", none, "引导成立停车行业协会"⟩
theorem rule_097c51d32d21_40 (e : Evidence) (c : Claim) :
    review check_097c51d32d21_40 e c = .matchesText ↔ applies check_097c51d32d21_40 e c :=
  matches_iff check_097c51d32d21_40 e c
example : tests check_097c51d32d21_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第十五条（节选）　各级人民政府鼓励城市教师、干部、科技工作者、工程技术人员志愿到农村从事成人教育。
鼓励事项
-/
def check_90ac9de26bfd_15 : Rule := ⟨.encourage, "各级人民政府", none, "城市教师、干部、科技工作者、工程技术人员志愿到农村从事成人教育"⟩
theorem rule_90ac9de26bfd_15 (e : Evidence) (c : Claim) :
    review check_90ac9de26bfd_15 e c = .matchesText ↔ applies check_90ac9de26bfd_15 e c :=
  matches_iff check_90ac9de26bfd_15 e c
example : tests check_90ac9de26bfd_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第六条（节选）　鼓励市场主体参与投资、建设、运营城市更新项目。
鼓励事项
-/
def check_ee104240cedd_6 : Rule := ⟨.encourage, "", none, "市场主体参与投资、建设、运营城市更新项目"⟩
theorem rule_ee104240cedd_6 (e : Evidence) (c : Claim) :
    review check_ee104240cedd_6 e c = .matchesText ↔ applies check_ee104240cedd_6 e c :=
  matches_iff check_ee104240cedd_6 e c
example : tests check_ee104240cedd_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第六条（节选）　鼓励社会资金依法参与城市轨道交通建设和运营。
鼓励事项
-/
def check_43b306a64e48_6 : Rule := ⟨.encourage, "", none, "社会资金依法参与城市轨道交通建设和运营"⟩
theorem rule_43b306a64e48_6 (e : Evidence) (c : Claim) :
    review check_43b306a64e48_6 e c = .matchesText ↔ applies check_43b306a64e48_6 e c :=
  matches_iff check_43b306a64e48_6 e c
example : tests check_43b306a64e48_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第八条（节选）　鼓励国内外投资者依法建设城市集中供热设施和从事城市集中供热的生产经营活动。
鼓励事项
-/
def check_85792f03d51e_8 : Rule := ⟨.encourage, "", none, "国内外投资者依法建设城市集中供热设施和从事城市集中供热的生产经营活动"⟩
theorem rule_85792f03d51e_8 (e : Evidence) (c : Claim) :
    review check_85792f03d51e_8 e c = .matchesText ↔ applies check_85792f03d51e_8 e c :=
  matches_iff check_85792f03d51e_8 e c
example : tests check_85792f03d51e_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第六条（节选）　鼓励、支持第三方以市场化方式参与大气污染防治。
鼓励与支持事项
-/
def check_c779bbecc27a_6 : Rule := ⟨.both, "", none, "第三方以市场化方式参与大气污染防治"⟩
theorem rule_c779bbecc27a_6 (e : Evidence) (c : Claim) :
    review check_c779bbecc27a_6 e c = .matchesText ↔ applies check_c779bbecc27a_6 e c :=
  matches_iff check_c779bbecc27a_6 e c
example : tests check_c779bbecc27a_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第六条（节选）　鼓励红十字志愿工作者参加红十字会组织的人道主义救助活动。
鼓励事项
-/
def check_f609506ae778_6 : Rule := ⟨.encourage, "", none, "红十字志愿工作者参加红十字会组织的人道主义救助活动"⟩
theorem rule_f609506ae778_6 (e : Evidence) (c : Claim) :
    review check_f609506ae778_6 e c = .matchesText ↔ applies check_f609506ae778_6 e c :=
  matches_iff check_f609506ae778_6 e c
example : tests check_f609506ae778_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二十五条（节选）　鼓励个人、法人和其他组织对志愿服务组织和志愿服务活动进行捐赠。
鼓励事项
-/
def check_11dc18d790f9_25 : Rule := ⟨.encourage, "", none, "个人、法人和其他组织对志愿服务组织和志愿服务活动进行捐赠"⟩
theorem rule_11dc18d790f9_25 (e : Evidence) (c : Claim) :
    review check_11dc18d790f9_25 e c = .matchesText ↔ applies check_11dc18d790f9_25 e c :=
  matches_iff check_11dc18d790f9_25 e c
example : tests check_11dc18d790f9_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第七条（节选）　鼓励和支持企业、高等院校、科研机构、行业协会、学术团体、产业联盟、基金会、新型智库等组织和个人参与数字经济发展活动。
鼓励与支持事项
-/
def check_bc4d8377eac5_7 : Rule := ⟨.both, "", none, "企业、高等院校、科研机构、行业协会、学术团体、产业联盟、基金会、新型智库等组织和个人参与数字经济发展活动"⟩
theorem rule_bc4d8377eac5_7 (e : Evidence) (c : Claim) :
    review check_bc4d8377eac5_7 e c = .matchesText ↔ applies check_bc4d8377eac5_7 e c :=
  matches_iff check_bc4d8377eac5_7 e c
example : tests check_bc4d8377eac5_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十三条（节选）　鼓励无偿献血和自愿捐献遗体、人体器官、人体组织。
鼓励事项
-/
def check_4a785150e67e_13 : Rule := ⟨.encourage, "", none, "无偿献血和自愿捐献遗体、人体器官、人体组织"⟩
theorem rule_4a785150e67e_13 (e : Evidence) (c : Claim) :
    review check_4a785150e67e_13 e c = .matchesText ↔ applies check_4a785150e67e_13 e c :=
  matches_iff check_4a785150e67e_13 e c
example : tests check_4a785150e67e_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十八条（节选）　鼓励和支持保险机构创新旅游保险产品和服务。
鼓励与支持事项
-/
def check_ea6bed7598ef_28 : Rule := ⟨.both, "", none, "保险机构创新旅游保险产品和服务"⟩
theorem rule_ea6bed7598ef_28 (e : Evidence) (c : Claim) :
    review check_ea6bed7598ef_28 e c = .matchesText ↔ applies check_ea6bed7598ef_28 e c :=
  matches_iff check_ea6bed7598ef_28 e c
example : tests check_ea6bed7598ef_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二十八条（节选）　支持财会人员依法履行职责。
支持事项
-/
def check_d3bbc6e4d1fc_28 : Rule := ⟨.support, "", none, "财会人员依法履行职责"⟩
theorem rule_d3bbc6e4d1fc_28 (e : Evidence) (c : Claim) :
    review check_d3bbc6e4d1fc_28 e c = .matchesText ↔ applies check_d3bbc6e4d1fc_28 e c :=
  matches_iff check_d3bbc6e4d1fc_28 e c
example : tests check_d3bbc6e4d1fc_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十三条（节选）　鼓励个体工商户、科技示范户收集、保存生产经营活动中形成的档案资料。
鼓励事项
-/
def check_ccc88742b8a6_13 : Rule := ⟨.encourage, "", none, "个体工商户、科技示范户收集、保存生产经营活动中形成的档案资料"⟩
theorem rule_ccc88742b8a6_13 (e : Evidence) (c : Claim) :
    review check_ccc88742b8a6_13 e c = .matchesText ↔ applies check_ccc88742b8a6_13 e c :=
  matches_iff check_ccc88742b8a6_13 e c
example : tests check_ccc88742b8a6_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十五条（节选）　鼓励捐赠档案史料。
鼓励事项
-/
def check_ccc88742b8a6_15 : Rule := ⟨.encourage, "", none, "捐赠档案史料"⟩
theorem rule_ccc88742b8a6_15 (e : Evidence) (c : Claim) :
    review check_ccc88742b8a6_15 e c = .matchesText ↔ applies check_ccc88742b8a6_15 e c :=
  matches_iff check_ccc88742b8a6_15 e c
example : tests check_ccc88742b8a6_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十一条（节选）　鼓励单位和个人建设集雨工程。
鼓励事项
-/
def check_c2dd07cbd482_11 : Rule := ⟨.encourage, "", none, "单位和个人建设集雨工程"⟩
theorem rule_c2dd07cbd482_11 (e : Evidence) (c : Claim) :
    review check_c2dd07cbd482_11 e c = .matchesText ↔ applies check_c2dd07cbd482_11 e c :=
  matches_iff check_c2dd07cbd482_11 e c
example : tests check_c2dd07cbd482_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第二条（节选）　鼓励国家工作人员、现役军人和高等学校在校学生率先献血。
鼓励事项
-/
def check_f680082836e5_2 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人和高等学校在校学生率先献血"⟩
theorem rule_f680082836e5_2 (e : Evidence) (c : Claim) :
    review check_f680082836e5_2 e c = .matchesText ↔ applies check_f680082836e5_2 e c :=
  matches_iff check_f680082836e5_2 e c
example : tests check_f680082836e5_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第十条（节选）　鼓励有条件的住宅小区、单位在楼宇电梯安装电动自行车智能阻止系统。
鼓励事项
-/
def check_34e99ad760b3_10 : Rule := ⟨.encourage, "", some "有条件的", "住宅小区、单位在楼宇电梯安装电动自行车智能阻止系统"⟩
theorem rule_34e99ad760b3_10 (e : Evidence) (c : Claim) :
    review check_34e99ad760b3_10 e c = .matchesText ↔ applies check_34e99ad760b3_10 e c :=
  matches_iff check_34e99ad760b3_10 e c
example : tests check_34e99ad760b3_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十条（节选）　鼓励当事人优先通过协商自行达成和解；
鼓励事项
-/
def check_dab875d950e5_20 : Rule := ⟨.encourage, "", none, "当事人优先通过协商自行达成和解"⟩
theorem rule_dab875d950e5_20 (e : Evidence) (c : Claim) :
    review check_dab875d950e5_20 e c = .matchesText ↔ applies check_dab875d950e5_20 e c :=
  matches_iff check_dab875d950e5_20 e c
example : tests check_dab875d950e5_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第四十五条（节选）　鼓励和支持公道正派、热心调解、群众认可的社会人士和律师、公证员、仲裁员、基层法律服务工作者、医生、教师、专家学者、退休政法干警等专业人士担任调解员。
鼓励与支持事项
-/
def check_dab875d950e5_45 : Rule := ⟨.both, "", none, "公道正派、热心调解、群众认可的社会人士和律师、公证员、仲裁员、基层法律服务工作者、医生、教师、专家学者、退休政法干警等专业人士担任调解员"⟩
theorem rule_dab875d950e5_45 (e : Evidence) (c : Claim) :
    review check_dab875d950e5_45 e c = .matchesText ↔ applies check_dab875d950e5_45 e c :=
  matches_iff check_dab875d950e5_45 e c
example : tests check_dab875d950e5_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十七条（节选）　鼓励创办各类民营研究开发机构和民营科技企业。
鼓励事项
-/
def check_a73b39daba73_17 : Rule := ⟨.encourage, "", none, "创办各类民营研究开发机构和民营科技企业"⟩
theorem rule_a73b39daba73_17 (e : Evidence) (c : Claim) :
    review check_a73b39daba73_17 e c = .matchesText ↔ applies check_a73b39daba73_17 e c :=
  matches_iff check_a73b39daba73_17 e c
example : tests check_a73b39daba73_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十二条（节选）　鼓励适宜立体绿化的建筑物、构筑物、公共空间及边坡等实施多种形式的立体绿化。
鼓励事项
-/
def check_d875caf8823f_22 : Rule := ⟨.encourage, "", none, "适宜立体绿化的建筑物、构筑物、公共空间及边坡等实施多种形式的立体绿化"⟩
theorem rule_d875caf8823f_22 (e : Evidence) (c : Claim) :
    review check_d875caf8823f_22 e c = .matchesText ↔ applies check_d875caf8823f_22 e c :=
  matches_iff check_d875caf8823f_22 e c
example : tests check_d875caf8823f_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十九条（节选）　鼓励村民委员会或者村集体经济组织将绿化工作纳入村规民约、居民公约。
鼓励事项
-/
def check_d875caf8823f_29 : Rule := ⟨.encourage, "", none, "村民委员会或者村集体经济组织将绿化工作纳入村规民约、居民公约"⟩
theorem rule_d875caf8823f_29 (e : Evidence) (c : Claim) :
    review check_d875caf8823f_29 e c = .matchesText ↔ applies check_d875caf8823f_29 e c :=
  matches_iff check_d875caf8823f_29 e c
example : tests check_d875caf8823f_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第四十四条（节选）　鼓励个人参加所在地区的义务植树活动。
鼓励事项
-/
def check_d875caf8823f_44 : Rule := ⟨.encourage, "", none, "个人参加所在地区的义务植树活动"⟩
theorem rule_d875caf8823f_44 (e : Evidence) (c : Claim) :
    review check_d875caf8823f_44 e c = .matchesText ↔ applies check_d875caf8823f_44 e c :=
  matches_iff check_d875caf8823f_44 e c
example : tests check_d875caf8823f_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第五十条（节选）　鼓励单位和个人以捐赠、认建、认养和自愿服务等形式参与绿化。
鼓励事项
-/
def check_d875caf8823f_50 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、认建、认养和自愿服务等形式参与绿化"⟩
theorem rule_d875caf8823f_50 (e : Evidence) (c : Claim) :
    review check_d875caf8823f_50 e c = .matchesText ↔ applies check_d875caf8823f_50 e c :=
  matches_iff check_d875caf8823f_50 e c
example : tests check_d875caf8823f_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十六条（节选）　鼓励尾水回收利用。
鼓励事项
-/
def check_284707f7a9b2_26 : Rule := ⟨.encourage, "", none, "尾水回收利用"⟩
theorem rule_284707f7a9b2_26 (e : Evidence) (c : Claim) :
    review check_284707f7a9b2_26 e c = .matchesText ↔ applies check_284707f7a9b2_26 e c :=
  matches_iff check_284707f7a9b2_26 e c
example : tests check_284707f7a9b2_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十五条（节选）　鼓励每个家庭常备地震应急包。
鼓励事项
-/
def check_6130f85cc416_35 : Rule := ⟨.encourage, "", none, "每个家庭常备地震应急包"⟩
theorem rule_6130f85cc416_35 (e : Evidence) (c : Claim) :
    review check_6130f85cc416_35 e c = .matchesText ↔ applies check_6130f85cc416_35 e c :=
  matches_iff check_6130f85cc416_35 e c
example : tests check_6130f85cc416_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第十八条（节选）　鼓励和支持学校、体育场馆、展览场馆、文化娱乐场所、养老机构、政务服务大厅、大型商场、景区（点）、大型工业企业等场所和单位配备自动体外除颤仪。
鼓励与支持事项
-/
def check_cbf5d8cc7190_18 : Rule := ⟨.both, "", none, "学校、体育场馆、展览场馆、文化娱乐场所、养老机构、政务服务大厅、大型商场、景区（点）、大型工业企业等场所和单位配备自动体外除颤仪"⟩
theorem rule_cbf5d8cc7190_18 (e : Evidence) (c : Claim) :
    review check_cbf5d8cc7190_18 e c = .matchesText ↔ applies check_cbf5d8cc7190_18 e c :=
  matches_iff check_cbf5d8cc7190_18 e c
example : tests check_cbf5d8cc7190_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十五条（节选）　鼓励境内外专家在高新区长期或者短期从事技术创新、讲学、学术交流活动。
鼓励事项
-/
def check_83f3af86cb9d_25 : Rule := ⟨.encourage, "", none, "境内外专家在高新区长期或者短期从事技术创新、讲学、学术交流活动"⟩
theorem rule_83f3af86cb9d_25 (e : Evidence) (c : Claim) :
    review check_83f3af86cb9d_25 e c = .matchesText ↔ applies check_83f3af86cb9d_25 e c :=
  matches_iff check_83f3af86cb9d_25 e c
example : tests check_83f3af86cb9d_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十一条（节选）　鼓励境内外创业资本在高新区设立风险投资机构。
鼓励事项
-/
def check_83f3af86cb9d_31 : Rule := ⟨.encourage, "", none, "境内外创业资本在高新区设立风险投资机构"⟩
theorem rule_83f3af86cb9d_31 (e : Evidence) (c : Claim) :
    review check_83f3af86cb9d_31 e c = .matchesText ↔ applies check_83f3af86cb9d_31 e c :=
  matches_iff check_83f3af86cb9d_31 e c
example : tests check_83f3af86cb9d_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十四条（节选）　鼓励风险投资机构重点投资处于初创阶段的有高科技含量和发展前景的企业和项目。
鼓励事项
-/
def check_83f3af86cb9d_34 : Rule := ⟨.encourage, "", none, "风险投资机构重点投资处于初创阶段的有高科技含量和发展前景的企业和项目"⟩
theorem rule_83f3af86cb9d_34 (e : Evidence) (c : Claim) :
    review check_83f3af86cb9d_34 e c = .matchesText ↔ applies check_83f3af86cb9d_34 e c :=
  matches_iff check_83f3af86cb9d_34 e c
example : tests check_83f3af86cb9d_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
