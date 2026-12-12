import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第三十一条（节选）　鼓励企业将自身余热、余压、余气或者转化后的能源通过市场化方式提供给周边企业和居民。
鼓励事项
-/
def check_e3de8dab7a2d_31 : Rule := ⟨.encourage, "", none, "企业将自身余热、余压、余气或者转化后的能源通过市场化方式提供给周边企业和居民"⟩
theorem rule_e3de8dab7a2d_31 (e : Evidence) (c : Claim) :
    review check_e3de8dab7a2d_31 e c = .matchesText ↔ applies check_e3de8dab7a2d_31 e c :=
  matches_iff check_e3de8dab7a2d_31 e c
example : tests check_e3de8dab7a2d_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第四十条（节选）　鼓励废弃物处置的新技术、新工艺、新材料、新设备的研究、开发和使用。
鼓励事项
-/
def check_e3de8dab7a2d_40 : Rule := ⟨.encourage, "", none, "废弃物处置的新技术、新工艺、新材料、新设备的研究、开发和使用"⟩
theorem rule_e3de8dab7a2d_40 (e : Evidence) (c : Claim) :
    review check_e3de8dab7a2d_40 e c = .matchesText ↔ applies check_e3de8dab7a2d_40 e c :=
  matches_iff check_e3de8dab7a2d_40 e c
example : tests check_e3de8dab7a2d_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第四十二条（节选）　鼓励通过以旧换新、押金等方式回收废弃电器电子产品。
鼓励事项
-/
def check_e3de8dab7a2d_42 : Rule := ⟨.encourage, "", none, "通过以旧换新、押金等方式回收废弃电器电子产品"⟩
theorem rule_e3de8dab7a2d_42 (e : Evidence) (c : Claim) :
    review check_e3de8dab7a2d_42 e c = .matchesText ↔ applies check_e3de8dab7a2d_42 e c :=
  matches_iff check_e3de8dab7a2d_42 e c
example : tests check_e3de8dab7a2d_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第四十四条（节选）　鼓励垃圾焚烧厂、水泥厂、燃煤电厂、有机肥厂等单位协同处理处置污泥。
鼓励事项
-/
def check_e3de8dab7a2d_44 : Rule := ⟨.encourage, "", none, "垃圾焚烧厂、水泥厂、燃煤电厂、有机肥厂等单位协同处理处置污泥"⟩
theorem rule_e3de8dab7a2d_44 (e : Evidence) (c : Claim) :
    review check_e3de8dab7a2d_44 e c = .matchesText ↔ applies check_e3de8dab7a2d_44 e c :=
  matches_iff check_e3de8dab7a2d_44 e c
example : tests check_e3de8dab7a2d_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第五十条（节选）　支持符合条件的资源循环利用企业发行企业债券、公司债券、中期票据、中小微企业私募债和短期融资券等进行直接融资。
支持事项
-/
def check_e3de8dab7a2d_50 : Rule := ⟨.support, "", some "符合条件的", "资源循环利用企业发行企业债券、公司债券、中期票据、中小微企业私募债和短期融资券等进行直接融资"⟩
theorem rule_e3de8dab7a2d_50 (e : Evidence) (c : Claim) :
    review check_e3de8dab7a2d_50 e c = .matchesText ↔ applies check_e3de8dab7a2d_50 e c :=
  matches_iff check_e3de8dab7a2d_50 e c
example : tests check_e3de8dab7a2d_50 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第九条（节选）　鼓励和支持自然人、法人和非法人组织积极参与志愿服务活动。
鼓励与支持事项
-/
def check_1baaeea07f40_9 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织积极参与志愿服务活动"⟩
theorem rule_1baaeea07f40_9 (e : Evidence) (c : Claim) :
    review check_1baaeea07f40_9 e c = .matchesText ↔ applies check_1baaeea07f40_9 e c :=
  matches_iff check_1baaeea07f40_9 e c
example : tests check_1baaeea07f40_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三十二条（节选）　鼓励自然人、法人和非法人组织对志愿服务组织和志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_1baaeea07f40_32 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织对志愿服务组织和志愿服务活动进行捐赠、资助"⟩
theorem rule_1baaeea07f40_32 (e : Evidence) (c : Claim) :
    review check_1baaeea07f40_32 e c = .matchesText ↔ applies check_1baaeea07f40_32 e c :=
  matches_iff check_1baaeea07f40_32 e c
example : tests check_1baaeea07f40_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三十五条（节选）　鼓励和支持企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
鼓励与支持事项
-/
def check_1baaeea07f40_35 : Rule := ⟨.both, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_1baaeea07f40_35 (e : Evidence) (c : Claim) :
    review check_1baaeea07f40_35 e c = .matchesText ↔ applies check_1baaeea07f40_35 e c :=
  matches_iff check_1baaeea07f40_35 e c
example : tests check_1baaeea07f40_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十条（节选）　鼓励公共服务机构等为有良好志愿服务记录的志愿者提供优待。
鼓励事项
-/
def check_1baaeea07f40_40 : Rule := ⟨.encourage, "", none, "公共服务机构等为有良好志愿服务记录的志愿者提供优待"⟩
theorem rule_1baaeea07f40_40 (e : Evidence) (c : Claim) :
    review check_1baaeea07f40_40 e c = .matchesText ↔ applies check_1baaeea07f40_40 e c :=
  matches_iff check_1baaeea07f40_40 e c
example : tests check_1baaeea07f40_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十一条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_1baaeea07f40_41 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_1baaeea07f40_41 (e : Evidence) (c : Claim) :
    review check_1baaeea07f40_41 e c = .matchesText ↔ applies check_1baaeea07f40_41 e c :=
  matches_iff check_1baaeea07f40_41 e c
example : tests check_1baaeea07f40_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第十八条（节选）　鼓励招标代理机构主动向省招标投标公共服务平台提供机构、从业人员、业务开展等信息。
鼓励事项
-/
def check_1f012bf1d8d5_18 : Rule := ⟨.encourage, "", none, "招标代理机构主动向省招标投标公共服务平台提供机构、从业人员、业务开展等信息"⟩
theorem rule_1f012bf1d8d5_18 (e : Evidence) (c : Claim) :
    review check_1f012bf1d8d5_18 e c = .matchesText ↔ applies check_1f012bf1d8d5_18 e c :=
  matches_iff check_1f012bf1d8d5_18 e c
example : tests check_1f012bf1d8d5_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十八条（节选）　鼓励招标人接受担保机构的保函、保险机构的保单等其他非现金交易担保方式。
鼓励事项
-/
def check_1f012bf1d8d5_28 : Rule := ⟨.encourage, "", none, "招标人接受担保机构的保函、保险机构的保单等其他非现金交易担保方式"⟩
theorem rule_1f012bf1d8d5_28 (e : Evidence) (c : Claim) :
    review check_1f012bf1d8d5_28 e c = .matchesText ↔ applies check_1f012bf1d8d5_28 e c :=
  matches_iff check_1f012bf1d8d5_28 e c
example : tests check_1f012bf1d8d5_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第五条（节选）　鼓励和支持学生及其家长、教师、社会组织、社会公众以及人大代表、政协委员、政府参事、专家学者等依法有序参与教育督导相关活动。
鼓励与支持事项
-/
def check_762e8b9b192b_5 : Rule := ⟨.both, "", none, "学生及其家长、教师、社会组织、社会公众以及人大代表、政协委员、政府参事、专家学者等依法有序参与教育督导相关活动"⟩
theorem rule_762e8b9b192b_5 (e : Evidence) (c : Claim) :
    review check_762e8b9b192b_5 e c = .matchesText ↔ applies check_762e8b9b192b_5 e c :=
  matches_iff check_762e8b9b192b_5 e c
example : tests check_762e8b9b192b_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第七条（节选）　鼓励和支持各类市场主体参与数字基础设施投资建设、数字产业化发展、产业数字化转型、治理和服务数字化以及数据开发利用。
鼓励与支持事项
-/
def check_fbaa91550a49_7 : Rule := ⟨.both, "", none, "各类市场主体参与数字基础设施投资建设、数字产业化发展、产业数字化转型、治理和服务数字化以及数据开发利用"⟩
theorem rule_fbaa91550a49_7 (e : Evidence) (c : Claim) :
    review check_fbaa91550a49_7 e c = .matchesText ↔ applies check_fbaa91550a49_7 e c :=
  matches_iff check_fbaa91550a49_7 e c
example : tests check_fbaa91550a49_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第三十五条（节选）　鼓励第三方专业化服务机构为数字产业相关企业引进落地、融资增资、股改上市、平台化转型、并购和合作等提供服务。
鼓励事项
-/
def check_fbaa91550a49_35 : Rule := ⟨.encourage, "", none, "第三方专业化服务机构为数字产业相关企业引进落地、融资增资、股改上市、平台化转型、并购和合作等提供服务"⟩
theorem rule_fbaa91550a49_35 (e : Evidence) (c : Claim) :
    review check_fbaa91550a49_35 e c = .matchesText ↔ applies check_fbaa91550a49_35 e c :=
  matches_iff check_fbaa91550a49_35 e c
example : tests check_fbaa91550a49_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十条（节选）　鼓励企业等经营主体在依法设立的数据交易场所开展数据交易。
鼓励事项
-/
def check_6b8312be9606_40 : Rule := ⟨.encourage, "", none, "企业等经营主体在依法设立的数据交易场所开展数据交易"⟩
theorem rule_6b8312be9606_40 (e : Evidence) (c : Claim) :
    review check_6b8312be9606_40 e c = .matchesText ↔ applies check_6b8312be9606_40 e c :=
  matches_iff check_6b8312be9606_40 e c
example : tests check_6b8312be9606_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十九条（节选）　鼓励社会资本采取风险投资、创业投资、股权投资等方式投向数据产业。
鼓励事项
-/
def check_6b8312be9606_49 : Rule := ⟨.encourage, "", none, "社会资本采取风险投资、创业投资、股权投资等方式投向数据产业"⟩
theorem rule_6b8312be9606_49 (e : Evidence) (c : Claim) :
    review check_6b8312be9606_49 e c = .matchesText ↔ applies check_6b8312be9606_49 e c :=
  matches_iff check_6b8312be9606_49 e c
example : tests check_6b8312be9606_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十五条（节选）　支持数据安全检测评估、认证等专业服务机构依法开展数据安全相关服务。
支持事项
-/
def check_6b8312be9606_65 : Rule := ⟨.support, "", none, "数据安全检测评估、认证等专业服务机构依法开展数据安全相关服务"⟩
theorem rule_6b8312be9606_65 (e : Evidence) (c : Claim) :
    review check_6b8312be9606_65 e c = .matchesText ↔ applies check_6b8312be9606_65 e c :=
  matches_iff check_6b8312be9606_65 e c
example : tests check_6b8312be9606_65 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十八条（节选）　支持高等学校、科研机构与企业联合培养复合型数字人才。
支持事项
-/
def check_6b8312be9606_68 : Rule := ⟨.support, "", none, "高等学校、科研机构与企业联合培养复合型数字人才"⟩
theorem rule_6b8312be9606_68 (e : Evidence) (c : Claim) :
    review check_6b8312be9606_68 e c = .matchesText ↔ applies check_6b8312be9606_68 e c :=
  matches_iff check_6b8312be9606_68 e c
example : tests check_6b8312be9606_68 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第四条（节选）　鼓励公民、法人和其他组织对文物保护事业进行捐赠。
鼓励事项
-/
def check_42e7901bd425_4 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织对文物保护事业进行捐赠"⟩
theorem rule_42e7901bd425_4 (e : Evidence) (c : Claim) :
    review check_42e7901bd425_4 e c = .matchesText ↔ applies check_42e7901bd425_4 e c :=
  matches_iff check_42e7901bd425_4 e c
example : tests check_42e7901bd425_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第三十八条（节选）　鼓励社会团体、企业事业单位和个人等社会力量兴办或者提供适合未成年人活动的场所和设施。
鼓励事项
-/
def check_46d6ebc11c89_38 : Rule := ⟨.encourage, "", none, "社会团体、企业事业单位和个人等社会力量兴办或者提供适合未成年人活动的场所和设施"⟩
theorem rule_46d6ebc11c89_38 (e : Evidence) (c : Claim) :
    review check_46d6ebc11c89_38 e c = .matchesText ↔ applies check_46d6ebc11c89_38 e c :=
  matches_iff check_46d6ebc11c89_38 e c
example : tests check_46d6ebc11c89_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第七条（节选）　鼓励使用节能环保型、新能源机动车。
鼓励事项
-/
def check_8efdf5b0b9d4_7 : Rule := ⟨.encourage, "", none, "使用节能环保型、新能源机动车"⟩
theorem rule_8efdf5b0b9d4_7 (e : Evidence) (c : Claim) :
    review check_8efdf5b0b9d4_7 e c = .matchesText ↔ applies check_8efdf5b0b9d4_7 e c :=
  matches_iff check_8efdf5b0b9d4_7 e c
example : tests check_8efdf5b0b9d4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二十一条（节选）　鼓励使用优质的机动车和非道路移动机械用燃料。
鼓励事项
-/
def check_8efdf5b0b9d4_21 : Rule := ⟨.encourage, "", none, "使用优质的机动车和非道路移动机械用燃料"⟩
theorem rule_8efdf5b0b9d4_21 (e : Evidence) (c : Claim) :
    review check_8efdf5b0b9d4_21 e c = .matchesText ↔ applies check_8efdf5b0b9d4_21 e c :=
  matches_iff check_8efdf5b0b9d4_21 e c
example : tests check_8efdf5b0b9d4_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第四十条（节选）　鼓励检验检测机构参与制定检验检测相关国际标准、国家标准、行业标准、地方标准和团体标准。
鼓励事项
-/
def check_b8e7e3acf88d_40 : Rule := ⟨.encourage, "", none, "检验检测机构参与制定检验检测相关国际标准、国家标准、行业标准、地方标准和团体标准"⟩
theorem rule_b8e7e3acf88d_40 (e : Evidence) (c : Claim) :
    review check_b8e7e3acf88d_40 e c = .matchesText ↔ applies check_b8e7e3acf88d_40 e c :=
  matches_iff check_b8e7e3acf88d_40 e c
example : tests check_b8e7e3acf88d_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第四十二条（节选）　支持符合条件的检验检测机构申报高新技术企业、专精特新企业、服务业领军企业、服务贸易重点企业等。
支持事项
-/
def check_b8e7e3acf88d_42 : Rule := ⟨.support, "", some "符合条件的", "检验检测机构申报高新技术企业、专精特新企业、服务业领军企业、服务贸易重点企业等"⟩
theorem rule_b8e7e3acf88d_42 (e : Evidence) (c : Claim) :
    review check_b8e7e3acf88d_42 e c = .matchesText ↔ applies check_b8e7e3acf88d_42 e c :=
  matches_iff check_b8e7e3acf88d_42 e c
example : tests check_b8e7e3acf88d_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第八条（节选）　鼓励志愿服务组织为残疾人提供志愿服务。
鼓励事项
-/
def check_fa87354493a0_8 : Rule := ⟨.encourage, "", none, "志愿服务组织为残疾人提供志愿服务"⟩
theorem rule_fa87354493a0_8 (e : Evidence) (c : Claim) :
    review check_fa87354493a0_8 e c = .matchesText ↔ applies check_fa87354493a0_8 e c :=
  matches_iff check_fa87354493a0_8 e c
example : tests check_fa87354493a0_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第二十条（节选）　鼓励和支持社会组织和个人创办残疾人康复机构。
鼓励与支持事项
-/
def check_fa87354493a0_20 : Rule := ⟨.both, "", none, "社会组织和个人创办残疾人康复机构"⟩
theorem rule_fa87354493a0_20 (e : Evidence) (c : Claim) :
    review check_fa87354493a0_20 e c = .matchesText ↔ applies check_fa87354493a0_20 e c :=
  matches_iff check_fa87354493a0_20 e c
example : tests check_fa87354493a0_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第三十八条（节选）　鼓励和支持社会组织、个人开展残疾人职业技能教育、培训。
鼓励与支持事项
-/
def check_fa87354493a0_38 : Rule := ⟨.both, "", none, "社会组织、个人开展残疾人职业技能教育、培训"⟩
theorem rule_fa87354493a0_38 (e : Evidence) (c : Claim) :
    review check_fa87354493a0_38 e c = .matchesText ↔ applies check_fa87354493a0_38 e c :=
  matches_iff check_fa87354493a0_38 e c
example : tests check_fa87354493a0_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第五十三条（节选）　支持有条件的残疾人参加商业保险。
支持事项
-/
def check_fa87354493a0_53 : Rule := ⟨.support, "", some "有条件的", "残疾人参加商业保险"⟩
theorem rule_fa87354493a0_53 (e : Evidence) (c : Claim) :
    review check_fa87354493a0_53 e c = .matchesText ↔ applies check_fa87354493a0_53 e c :=
  matches_iff check_fa87354493a0_53 e c
example : tests check_fa87354493a0_53 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第三十七条（节选）　鼓励丧事承办人在殡仪馆、殡仪服务站等殡仪服务专门场所举办丧事活动。
鼓励事项
-/
def check_13b1277af2ef_37 : Rule := ⟨.encourage, "", none, "丧事承办人在殡仪馆、殡仪服务站等殡仪服务专门场所举办丧事活动"⟩
theorem rule_13b1277af2ef_37 (e : Evidence) (c : Claim) :
    review check_13b1277af2ef_37 e c = .matchesText ↔ applies check_13b1277af2ef_37 e c :=
  matches_iff check_13b1277af2ef_37 e c
example : tests check_13b1277af2ef_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第七条（节选）　鼓励和支持企业、个人依法投资民用航空。
鼓励与支持事项
-/
def check_7995fee0d640_7 : Rule := ⟨.both, "", none, "企业、个人依法投资民用航空"⟩
theorem rule_7995fee0d640_7 (e : Evidence) (c : Claim) :
    review check_7995fee0d640_7 e c = .matchesText ↔ applies check_7995fee0d640_7 e c :=
  matches_iff check_7995fee0d640_7 e c
example : tests check_7995fee0d640_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第四十条（节选）　支持通用航空单位开展农业、林业、工业、环境监测等生产类通用航空服务。
支持事项
-/
def check_7995fee0d640_40 : Rule := ⟨.support, "", none, "通用航空单位开展农业、林业、工业、环境监测等生产类通用航空服务"⟩
theorem rule_7995fee0d640_40 (e : Evidence) (c : Claim) :
    review check_7995fee0d640_40 e c = .matchesText ↔ applies check_7995fee0d640_40 e c :=
  matches_iff check_7995fee0d640_40 e c
example : tests check_7995fee0d640_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五十三条（节选）　鼓励以财政性资金设立的创业投资资金和风险投资机构加大对民用航空发展的投资力度；
鼓励事项
-/
def check_7995fee0d640_53 : Rule := ⟨.encourage, "", none, "以财政性资金设立的创业投资资金和风险投资机构加大对民用航空发展的投资力度"⟩
theorem rule_7995fee0d640_53 (e : Evidence) (c : Claim) :
    review check_7995fee0d640_53 e c = .matchesText ↔ applies check_7995fee0d640_53 e c :=
  matches_iff check_7995fee0d640_53 e c
example : tests check_7995fee0d640_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五十七条（节选）　鼓励设立民用航空相关行业协会。
鼓励事项
-/
def check_7995fee0d640_57 : Rule := ⟨.encourage, "", none, "设立民用航空相关行业协会"⟩
theorem rule_7995fee0d640_57 (e : Evidence) (c : Claim) :
    review check_7995fee0d640_57 e c = .matchesText ↔ applies check_7995fee0d640_57 e c :=
  matches_iff check_7995fee0d640_57 e c
example : tests check_7995fee0d640_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第十七条（节选）　鼓励单位和个人进行气象灾害互救活动。
鼓励事项
-/
def check_4eaed6f18972_17 : Rule := ⟨.encourage, "", none, "单位和个人进行气象灾害互救活动"⟩
theorem rule_4eaed6f18972_17 (e : Evidence) (c : Claim) :
    review check_4eaed6f18972_17 e c = .matchesText ↔ applies check_4eaed6f18972_17 e c :=
  matches_iff check_4eaed6f18972_17 e c
example : tests check_4eaed6f18972_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第十六条（节选）　鼓励社会组织和个人向水上搜寻救助事业捐赠财物。
鼓励事项
-/
def check_87c1b1e47fd8_16 : Rule := ⟨.encourage, "", none, "社会组织和个人向水上搜寻救助事业捐赠财物"⟩
theorem rule_87c1b1e47fd8_16 (e : Evidence) (c : Claim) :
    review check_87c1b1e47fd8_16 e c = .matchesText ↔ applies check_87c1b1e47fd8_16 e c :=
  matches_iff check_87c1b1e47fd8_16 e c
example : tests check_87c1b1e47fd8_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第四十八条（节选）　鼓励以政府投资或者购买服务的方式开展流动收集船舶污染物。
鼓励事项
-/
def check_68c7c935e7ba_48 : Rule := ⟨.encourage, "", none, "以政府投资或者购买服务的方式开展流动收集船舶污染物"⟩
theorem rule_68c7c935e7ba_48 (e : Evidence) (c : Claim) :
    review check_68c7c935e7ba_48 e c = .matchesText ↔ applies check_68c7c935e7ba_48 e c :=
  matches_iff check_68c7c935e7ba_48 e c
example : tests check_68c7c935e7ba_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第十一条（节选）　鼓励用水单位使用中水。
鼓励事项
-/
def check_2ec49ccdef84_11 : Rule := ⟨.encourage, "", none, "用水单位使用中水"⟩
theorem rule_2ec49ccdef84_11 (e : Evidence) (c : Claim) :
    review check_2ec49ccdef84_11 e c = .matchesText ↔ applies check_2ec49ccdef84_11 e c :=
  matches_iff check_2ec49ccdef84_11 e c
example : tests check_2ec49ccdef84_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第七条（节选）　鼓励和支持开展洪泽湖集水汇水区域防洪排涝、污染防治、生态修复、绿色发展的科学研究与技术开发、成果转化与应用。
鼓励与支持事项
-/
def check_5e510dac9013_7 : Rule := ⟨.both, "", none, "开展洪泽湖集水汇水区域防洪排涝、污染防治、生态修复、绿色发展的科学研究与技术开发、成果转化与应用"⟩
theorem rule_5e510dac9013_7 (e : Evidence) (c : Claim) :
    review check_5e510dac9013_7 e c = .matchesText ↔ applies check_5e510dac9013_7 e c :=
  matches_iff check_5e510dac9013_7 e c
example : tests check_5e510dac9013_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第十一条（节选）　鼓励和支持行业协会、科技学会、产业联盟、中介机构等在海洋经济发展中发挥技术指导和服务作用。
鼓励与支持事项
-/
def check_0a7fe08d0cdf_11 : Rule := ⟨.both, "", none, "行业协会、科技学会、产业联盟、中介机构等在海洋经济发展中发挥技术指导和服务作用"⟩
theorem rule_0a7fe08d0cdf_11 (e : Evidence) (c : Claim) :
    review check_0a7fe08d0cdf_11 e c = .matchesText ↔ applies check_0a7fe08d0cdf_11 e c :=
  matches_iff check_0a7fe08d0cdf_11 e c
example : tests check_0a7fe08d0cdf_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第三十九条（节选）　鼓励有条件的涉海高等院校在海外建立合作机构或者与海外高校联合培养海洋人才。
鼓励事项
-/
def check_0a7fe08d0cdf_39 : Rule := ⟨.encourage, "", some "有条件的", "涉海高等院校在海外建立合作机构或者与海外高校联合培养海洋人才"⟩
theorem rule_0a7fe08d0cdf_39 (e : Evidence) (c : Claim) :
    review check_0a7fe08d0cdf_39 e c = .matchesText ↔ applies check_0a7fe08d0cdf_39 e c :=
  matches_iff check_0a7fe08d0cdf_39 e c
example : tests check_0a7fe08d0cdf_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第四十四条（节选）　支持符合条件的海洋工程装备企业、大型船舶企业依法按程序发起设立财务公司、金融租赁公司、科技小额贷款公司等。
支持事项
-/
def check_0a7fe08d0cdf_44 : Rule := ⟨.support, "", some "符合条件的", "海洋工程装备企业、大型船舶企业依法按程序发起设立财务公司、金融租赁公司、科技小额贷款公司等"⟩
theorem rule_0a7fe08d0cdf_44 (e : Evidence) (c : Claim) :
    review check_0a7fe08d0cdf_44 e c = .matchesText ↔ applies check_0a7fe08d0cdf_44 e c :=
  matches_iff check_0a7fe08d0cdf_44 e c
example : tests check_0a7fe08d0cdf_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第五十六条（节选）　鼓励经营者与消费者采用协商和解的方式解决消费争议。
鼓励事项
-/
def check_5105daa0642a_56 : Rule := ⟨.encourage, "", none, "经营者与消费者采用协商和解的方式解决消费争议"⟩
theorem rule_5105daa0642a_56 (e : Evidence) (c : Claim) :
    review check_5105daa0642a_56 e c = .matchesText ↔ applies check_5105daa0642a_56 e c :=
  matches_iff check_5105daa0642a_56 e c
example : tests check_5105daa0642a_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第九条（节选）　鼓励国内外经济组织和个人依法投资建设、经营渔业港口。
鼓励事项
-/
def check_8b440ac3f355_9 : Rule := ⟨.encourage, "", none, "国内外经济组织和个人依法投资建设、经营渔业港口"⟩
theorem rule_8b440ac3f355_9 (e : Evidence) (c : Claim) :
    review check_8b440ac3f355_9 e c = .matchesText ↔ applies check_8b440ac3f355_9 e c :=
  matches_iff check_8b440ac3f355_9 e c
example : tests check_8b440ac3f355_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第八条（节选）　鼓励、支持单位和个人依法通过捐赠、资助、志愿服务等多种形式参与湿地保护活动。
鼓励与支持事项
-/
def check_76bd6ac33b75_8 : Rule := ⟨.both, "", none, "单位和个人依法通过捐赠、资助、志愿服务等多种形式参与湿地保护活动"⟩
theorem rule_76bd6ac33b75_8 (e : Evidence) (c : Claim) :
    review check_76bd6ac33b75_8 e c = .matchesText ↔ applies check_76bd6ac33b75_8 e c :=
  matches_iff check_76bd6ac33b75_8 e c
example : tests check_76bd6ac33b75_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第三十三条（节选）　鼓励湿地生态保护地区与湿地生态受益地区人民政府通过协商或者市场机制进行地区间生态保护补偿。
鼓励事项
-/
def check_76bd6ac33b75_33 : Rule := ⟨.encourage, "", none, "湿地生态保护地区与湿地生态受益地区人民政府通过协商或者市场机制进行地区间生态保护补偿"⟩
theorem rule_76bd6ac33b75_33 (e : Evidence) (c : Claim) :
    review check_76bd6ac33b75_33 e c = .matchesText ↔ applies check_76bd6ac33b75_33 e c :=
  matches_iff check_76bd6ac33b75_33 e c
example : tests check_76bd6ac33b75_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第三十六条（节选）　鼓励餐饮场所使用管道燃气。
鼓励事项
-/
def check_bd58f25bb91e_36 : Rule := ⟨.encourage, "", none, "餐饮场所使用管道燃气"⟩
theorem rule_bd58f25bb91e_36 (e : Evidence) (c : Claim) :
    review check_bd58f25bb91e_36 e c = .matchesText ↔ applies check_bd58f25bb91e_36 e c :=
  matches_iff check_bd58f25bb91e_36 e c
example : tests check_bd58f25bb91e_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第十五条（节选）　鼓励单位和个人对献血事业进行捐赠。
鼓励事项
-/
def check_1d40a7474914_15 : Rule := ⟨.encourage, "", none, "单位和个人对献血事业进行捐赠"⟩
theorem rule_1d40a7474914_15 (e : Evidence) (c : Claim) :
    review check_1d40a7474914_15 e c = .matchesText ↔ applies check_1d40a7474914_15 e c :=
  matches_iff check_1d40a7474914_15 e c
example : tests check_1d40a7474914_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第三十条（节选）　鼓励临床用血新技术的研究和推广。
鼓励事项
-/
def check_1d40a7474914_30 : Rule := ⟨.encourage, "", none, "临床用血新技术的研究和推广"⟩
theorem rule_1d40a7474914_30 (e : Evidence) (c : Claim) :
    review check_1d40a7474914_30 e c = .matchesText ↔ applies check_1d40a7474914_30 e c :=
  matches_iff check_1d40a7474914_30 e c
example : tests check_1d40a7474914_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十六条（节选）　鼓励单位和个人以认种、认养等方式参与生态公益林的建设和保护。
鼓励事项
-/
def check_d0f5e6a79d4f_16 : Rule := ⟨.encourage, "", none, "单位和个人以认种、认养等方式参与生态公益林的建设和保护"⟩
theorem rule_d0f5e6a79d4f_16 (e : Evidence) (c : Claim) :
    review check_d0f5e6a79d4f_16 e c = .matchesText ↔ applies check_d0f5e6a79d4f_16 e c :=
  matches_iff check_d0f5e6a79d4f_16 e c
example : tests check_d0f5e6a79d4f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第七条（节选）　鼓励将生态环境保护的相关内容纳入村规民约、居民公约、管理规约等。
鼓励事项
-/
def check_494db03361b4_7 : Rule := ⟨.encourage, "", none, "将生态环境保护的相关内容纳入村规民约、居民公约、管理规约等"⟩
theorem rule_494db03361b4_7 (e : Evidence) (c : Claim) :
    review check_494db03361b4_7 e c = .matchesText ↔ applies check_494db03361b4_7 e c :=
  matches_iff check_494db03361b4_7 e c
example : tests check_494db03361b4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第二十九条（节选）　鼓励和支持符合法律规定的社会组织依法提起生态环境公益诉讼。
鼓励与支持事项
-/
def check_494db03361b4_29 : Rule := ⟨.both, "", none, "符合法律规定的社会组织依法提起生态环境公益诉讼"⟩
theorem rule_494db03361b4_29 (e : Evidence) (c : Claim) :
    review check_494db03361b4_29 e c = .matchesText ↔ applies check_494db03361b4_29 e c :=
  matches_iff check_494db03361b4_29 e c
example : tests check_494db03361b4_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十六条（节选）　鼓励社会资本以投资、与政府合作等方式参与生态产品经营开发。
鼓励事项
-/
def check_494db03361b4_46 : Rule := ⟨.encourage, "", none, "社会资本以投资、与政府合作等方式参与生态产品经营开发"⟩
theorem rule_494db03361b4_46 (e : Evidence) (c : Claim) :
    review check_494db03361b4_46 e c = .matchesText ↔ applies check_494db03361b4_46 e c :=
  matches_iff check_494db03361b4_46 e c
example : tests check_494db03361b4_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第六十六条（节选）　鼓励园区外已建排放重点污染物的工业项目通过搬迁等方式进入符合规划的园区。
鼓励事项
-/
def check_494db03361b4_66 : Rule := ⟨.encourage, "", none, "园区外已建排放重点污染物的工业项目通过搬迁等方式进入符合规划的园区"⟩
theorem rule_494db03361b4_66 (e : Evidence) (c : Claim) :
    review check_494db03361b4_66 e c = .matchesText ↔ applies check_494db03361b4_66 e c :=
  matches_iff check_494db03361b4_66 e c
example : tests check_494db03361b4_66 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第七十二条（节选）　鼓励和支持保险企业开发环境污染责任保险。
鼓励与支持事项
-/
def check_494db03361b4_72 : Rule := ⟨.both, "", none, "保险企业开发环境污染责任保险"⟩
theorem rule_494db03361b4_72 (e : Evidence) (c : Claim) :
    review check_494db03361b4_72 e c = .matchesText ↔ applies check_494db03361b4_72 e c :=
  matches_iff check_494db03361b4_72 e c
example : tests check_494db03361b4_72 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第五条（节选）　鼓励各种所有制经济主体依法参与电力设施和电力市场的建设。
鼓励事项
-/
def check_f19cabe5c762_5 : Rule := ⟨.encourage, "", none, "各种所有制经济主体依法参与电力设施和电力市场的建设"⟩
theorem rule_f19cabe5c762_5 (e : Evidence) (c : Claim) :
    review check_f19cabe5c762_5 e c = .matchesText ↔ applies check_f19cabe5c762_5 e c :=
  matches_iff check_f19cabe5c762_5 e c
example : tests check_f19cabe5c762_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第五十七条（节选）　鼓励已投入使用的住宅小区、办公楼和商业综合体建设充电设施。
鼓励事项
-/
def check_f19cabe5c762_57 : Rule := ⟨.encourage, "", none, "已投入使用的住宅小区、办公楼和商业综合体建设充电设施"⟩
theorem rule_f19cabe5c762_57 (e : Evidence) (c : Claim) :
    review check_f19cabe5c762_57 e c = .matchesText ↔ applies check_f19cabe5c762_57 e c :=
  matches_iff check_f19cabe5c762_57 e c
example : tests check_f19cabe5c762_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第八条（节选）　鼓励企业、高等学校、科研院所、社会组织等依法依规开展知识产权国际合作与交流。
鼓励事项
-/
def check_62f02681b3e1_8 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研院所、社会组织等依法依规开展知识产权国际合作与交流"⟩
theorem rule_62f02681b3e1_8 (e : Evidence) (c : Claim) :
    review check_62f02681b3e1_8 e c = .matchesText ↔ applies check_62f02681b3e1_8 e c :=
  matches_iff check_62f02681b3e1_8 e c
example : tests check_62f02681b3e1_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十一条（节选）　支持金融机构为中小企业提供知识产权质押融资、保险、风险投资、证券化、信托等金融服务。
支持事项
-/
def check_62f02681b3e1_21 : Rule := ⟨.support, "", none, "金融机构为中小企业提供知识产权质押融资、保险、风险投资、证券化、信托等金融服务"⟩
theorem rule_62f02681b3e1_21 (e : Evidence) (c : Claim) :
    review check_62f02681b3e1_21 e c = .matchesText ↔ applies check_62f02681b3e1_21 e c :=
  matches_iff check_62f02681b3e1_21 e c
example : tests check_62f02681b3e1_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第五十七条（节选）　鼓励知识产权服务机构参与制定知识产权服务国家标准、行业标准、地方标准。
鼓励事项
-/
def check_62f02681b3e1_57 : Rule := ⟨.encourage, "", none, "知识产权服务机构参与制定知识产权服务国家标准、行业标准、地方标准"⟩
theorem rule_62f02681b3e1_57 (e : Evidence) (c : Claim) :
    review check_62f02681b3e1_57 e c = .matchesText ↔ applies check_62f02681b3e1_57 e c :=
  matches_iff check_62f02681b3e1_57 e c
example : tests check_62f02681b3e1_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第五十八条（节选）　支持知识产权服务机构向社会提供知识产权公益性服务。
支持事项
-/
def check_62f02681b3e1_58 : Rule := ⟨.support, "", none, "知识产权服务机构向社会提供知识产权公益性服务"⟩
theorem rule_62f02681b3e1_58 (e : Evidence) (c : Claim) :
    review check_62f02681b3e1_58 e c = .matchesText ↔ applies check_62f02681b3e1_58 e c :=
  matches_iff check_62f02681b3e1_58 e c
example : tests check_62f02681b3e1_58 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第五十九条（节选）　鼓励组织和个人在合同中就不侵犯他人知识产权作出约定。
鼓励事项
-/
def check_62f02681b3e1_59 : Rule := ⟨.encourage, "", none, "组织和个人在合同中就不侵犯他人知识产权作出约定"⟩
theorem rule_62f02681b3e1_59 (e : Evidence) (c : Claim) :
    review check_62f02681b3e1_59 e c = .matchesText ↔ applies check_62f02681b3e1_59 e c :=
  matches_iff check_62f02681b3e1_59 e c
example : tests check_62f02681b3e1_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第二十四条（节选）　鼓励行业协会商会、市场主体在行业自律、生产经营活动中应用信用信息。
鼓励事项
-/
def check_1e7b9c7ee0a1_24 : Rule := ⟨.encourage, "", none, "行业协会商会、市场主体在行业自律、生产经营活动中应用信用信息"⟩
theorem rule_1e7b9c7ee0a1_24 (e : Evidence) (c : Claim) :
    review check_1e7b9c7ee0a1_24 e c = .matchesText ↔ applies check_1e7b9c7ee0a1_24 e c :=
  matches_iff check_1e7b9c7ee0a1_24 e c
example : tests check_1e7b9c7ee0a1_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第五十二条（节选）　鼓励信用服务机构主动向社会信用综合管理部门提供登记信息、业务开展信息等。
鼓励事项
-/
def check_1e7b9c7ee0a1_52 : Rule := ⟨.encourage, "", none, "信用服务机构主动向社会信用综合管理部门提供登记信息、业务开展信息等"⟩
theorem rule_1e7b9c7ee0a1_52 (e : Evidence) (c : Claim) :
    review check_1e7b9c7ee0a1_52 e c = .matchesText ↔ applies check_1e7b9c7ee0a1_52 e c :=
  matches_iff check_1e7b9c7ee0a1_52 e c
example : tests check_1e7b9c7ee0a1_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第七条（节选）　鼓励对禁毒工作进行捐赠。
鼓励事项
-/
def check_e3534dd3b7ce_7 : Rule := ⟨.encourage, "", none, "对禁毒工作进行捐赠"⟩
theorem rule_e3534dd3b7ce_7 (e : Evidence) (c : Claim) :
    review check_e3534dd3b7ce_7 e c = .matchesText ↔ applies check_e3534dd3b7ce_7 e c :=
  matches_iff check_e3534dd3b7ce_7 e c
example : tests check_e3534dd3b7ce_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第九条（节选）　鼓励、支持志愿者、志愿者服务组织和其他社会组织参与禁毒宣传教育和戒毒社会服务。
鼓励与支持事项
-/
def check_e3534dd3b7ce_9 : Rule := ⟨.both, "", none, "志愿者、志愿者服务组织和其他社会组织参与禁毒宣传教育和戒毒社会服务"⟩
theorem rule_e3534dd3b7ce_9 (e : Evidence) (c : Claim) :
    review check_e3534dd3b7ce_9 e c = .matchesText ↔ applies check_e3534dd3b7ce_9 e c :=
  matches_iff check_e3534dd3b7ce_9 e c
example : tests check_e3534dd3b7ce_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第四十三条（节选）　鼓励科学技术研究开发机构、高等学校、企业等采取股权、期权、分红等方式激励科学技术人员。
鼓励事项
-/
def check_1ee820d50066_43 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等学校、企业等采取股权、期权、分红等方式激励科学技术人员"⟩
theorem rule_1ee820d50066_43 (e : Evidence) (c : Claim) :
    review check_1ee820d50066_43 e c = .matchesText ↔ applies check_1ee820d50066_43 e c :=
  matches_iff check_1ee820d50066_43 e c
example : tests check_1ee820d50066_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第四十七条（节选）　鼓励老年科学技术人员在科学技术进步中发挥积极作用。
鼓励事项
-/
def check_1ee820d50066_47 : Rule := ⟨.encourage, "", none, "老年科学技术人员在科学技术进步中发挥积极作用"⟩
theorem rule_1ee820d50066_47 (e : Evidence) (c : Claim) :
    review check_1ee820d50066_47 e c = .matchesText ↔ applies check_1ee820d50066_47 e c :=
  matches_iff check_1ee820d50066_47 e c
example : tests check_1ee820d50066_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第五十六条（节选）　支持省级科技园区建设成为国家级科技园区。
支持事项
-/
def check_1ee820d50066_56 : Rule := ⟨.support, "", none, "省级科技园区建设成为国家级科技园区"⟩
theorem rule_1ee820d50066_56 (e : Evidence) (c : Claim) :
    review check_1ee820d50066_56 e c = .matchesText ↔ applies check_1ee820d50066_56 e c :=
  matches_iff check_1ee820d50066_56 e c
example : tests check_1ee820d50066_56 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第六十二条（节选）　鼓励和支持外资企业、跨国公司在本省依法设立或者与其他组织、个人联合设立科学技术研究开发机构、技术服务机构。
鼓励与支持事项
-/
def check_1ee820d50066_62 : Rule := ⟨.both, "", none, "外资企业、跨国公司在本省依法设立或者与其他组织、个人联合设立科学技术研究开发机构、技术服务机构"⟩
theorem rule_1ee820d50066_62 (e : Evidence) (c : Claim) :
    review check_1ee820d50066_62 e c = .matchesText ↔ applies check_1ee820d50066_62 e c :=
  matches_iff check_1ee820d50066_62 e c
example : tests check_1ee820d50066_62 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第六十三条（节选）　支持科学技术研究开发机构、高等学校、企业和科学技术人员发起或者参与国际大科学计划和大科学工程。
支持事项
-/
def check_1ee820d50066_63 : Rule := ⟨.support, "", none, "科学技术研究开发机构、高等学校、企业和科学技术人员发起或者参与国际大科学计划和大科学工程"⟩
theorem rule_1ee820d50066_63 (e : Evidence) (c : Claim) :
    review check_1ee820d50066_63 e c = .matchesText ↔ applies check_1ee820d50066_63 e c :=
  matches_iff check_1ee820d50066_63 e c
example : tests check_1ee820d50066_63 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第六十八条（节选）　鼓励和支持科技型企业在上交所、深交所、北交所、新三板和区域性股权市场等多层次资本市场进行融资。
鼓励与支持事项
-/
def check_1ee820d50066_68 : Rule := ⟨.both, "", none, "科技型企业在上交所、深交所、北交所、新三板和区域性股权市场等多层次资本市场进行融资"⟩
theorem rule_1ee820d50066_68 (e : Evidence) (c : Claim) :
    review check_1ee820d50066_68 e c = .matchesText ↔ applies check_1ee820d50066_68 e c :=
  matches_iff check_1ee820d50066_68 e c
example : tests check_1ee820d50066_68 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第三十一条（节选）　支持省内地区间建立长期稳定的粮食产销合作关系和利益补偿机制。
支持事项
-/
def check_41ab8e815aa6_31 : Rule := ⟨.support, "", none, "省内地区间建立长期稳定的粮食产销合作关系和利益补偿机制"⟩
theorem rule_41ab8e815aa6_31 (e : Evidence) (c : Claim) :
    review check_41ab8e815aa6_31 e c = .matchesText ↔ applies check_41ab8e815aa6_31 e c :=
  matches_iff check_41ab8e815aa6_31 e c
example : tests check_41ab8e815aa6_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第十六条（节选）　鼓励有条件的单位提供综合性的员工心理援助项目服务。
鼓励事项
-/
def check_ac36e71ba5c1_16 : Rule := ⟨.encourage, "", some "有条件的", "单位提供综合性的员工心理援助项目服务"⟩
theorem rule_ac36e71ba5c1_16 (e : Evidence) (c : Claim) :
    review check_ac36e71ba5c1_16 e c = .matchesText ↔ applies check_ac36e71ba5c1_16 e c :=
  matches_iff check_ac36e71ba5c1_16 e c
example : tests check_ac36e71ba5c1_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第四十八条（节选）　鼓励具备条件的二级以上综合医院、基层医疗卫生机构和儿童专科医院、妇幼保健院、康复医院开设精神科或者心理科。
鼓励事项
-/
def check_ac36e71ba5c1_48 : Rule := ⟨.encourage, "", some "具备条件的", "二级以上综合医院、基层医疗卫生机构和儿童专科医院、妇幼保健院、康复医院开设精神科或者心理科"⟩
theorem rule_ac36e71ba5c1_48 (e : Evidence) (c : Claim) :
    review check_ac36e71ba5c1_48 e c = .matchesText ↔ applies check_ac36e71ba5c1_48 e c :=
  matches_iff check_ac36e71ba5c1_48 e c
example : tests check_ac36e71ba5c1_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第八条（节选）　鼓励支持组织和个人参与红色资源保护利用工作。
鼓励与支持事项
-/
def check_0b778cd6cc46_8 : Rule := ⟨.both, "", none, "组织和个人参与红色资源保护利用工作"⟩
theorem rule_0b778cd6cc46_8 (e : Evidence) (c : Claim) :
    review check_0b778cd6cc46_8 e c = .matchesText ↔ applies check_0b778cd6cc46_8 e c :=
  matches_iff check_0b778cd6cc46_8 e c
example : tests check_0b778cd6cc46_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十七条（节选）　鼓励组织和个人依法向国家捐赠、出借红色资源。
鼓励事项
-/
def check_0b778cd6cc46_27 : Rule := ⟨.encourage, "", none, "组织和个人依法向国家捐赠、出借红色资源"⟩
theorem rule_0b778cd6cc46_27 (e : Evidence) (c : Claim) :
    review check_0b778cd6cc46_27 e c = .matchesText ↔ applies check_0b778cd6cc46_27 e c :=
  matches_iff check_0b778cd6cc46_27 e c
example : tests check_0b778cd6cc46_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第三十二条（节选）　鼓励档案馆、博物馆、美术馆、图书馆以及其他组织和个人将其所有或者保管的红色物质资源向社会开放。
鼓励事项
-/
def check_0b778cd6cc46_32 : Rule := ⟨.encourage, "", none, "档案馆、博物馆、美术馆、图书馆以及其他组织和个人将其所有或者保管的红色物质资源向社会开放"⟩
theorem rule_0b778cd6cc46_32 (e : Evidence) (c : Claim) :
    review check_0b778cd6cc46_32 e c = .matchesText ↔ applies check_0b778cd6cc46_32 e c :=
  matches_iff check_0b778cd6cc46_32 e c
example : tests check_0b778cd6cc46_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第三十三条（节选）　鼓励各地利用当地红色资源开展宣传教育。
鼓励事项
-/
def check_0b778cd6cc46_33 : Rule := ⟨.encourage, "", none, "各地利用当地红色资源开展宣传教育"⟩
theorem rule_0b778cd6cc46_33 (e : Evidence) (c : Claim) :
    review check_0b778cd6cc46_33 e c = .matchesText ↔ applies check_0b778cd6cc46_33 e c :=
  matches_iff check_0b778cd6cc46_33 e c
example : tests check_0b778cd6cc46_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第三十六条（节选）　鼓励组织和个人创作以红色资源为素材的文学、影视、音乐、舞蹈、戏剧、美术、书法等文艺作品。
鼓励事项
-/
def check_0b778cd6cc46_36 : Rule := ⟨.encourage, "", none, "组织和个人创作以红色资源为素材的文学、影视、音乐、舞蹈、戏剧、美术、书法等文艺作品"⟩
theorem rule_0b778cd6cc46_36 (e : Evidence) (c : Claim) :
    review check_0b778cd6cc46_36 e c = .matchesText ↔ applies check_0b778cd6cc46_36 e c :=
  matches_iff check_0b778cd6cc46_36 e c
example : tests check_0b778cd6cc46_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第四十二条（节选）　鼓励红色旧址、遗址、纪念地、纪念设施等管理单位（以下称红色资源管理单位）与国家机关、群团组织、企业事业单位、基层群众性自治组织、驻地部队等开展合作共建。
鼓励事项
-/
def check_0b778cd6cc46_42 : Rule := ⟨.encourage, "", none, "红色旧址、遗址、纪念地、纪念设施等管理单位（以下称红色资源管理单位）与国家机关、群团组织、企业事业单位、基层群众性自治组织、驻地部队等开展合作共建"⟩
theorem rule_0b778cd6cc46_42 (e : Evidence) (c : Claim) :
    review check_0b778cd6cc46_42 e c = .matchesText ↔ applies check_0b778cd6cc46_42 e c :=
  matches_iff check_0b778cd6cc46_42 e c
example : tests check_0b778cd6cc46_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第四十八条（节选）　鼓励在建筑的外立面、结构层、屋面、地下空间和城市立交桥、护坡等构筑物上进行立体绿化。
鼓励事项
-/
def check_8714c60de370_48 : Rule := ⟨.encourage, "", none, "在建筑的外立面、结构层、屋面、地下空间和城市立交桥、护坡等构筑物上进行立体绿化"⟩
theorem rule_8714c60de370_48 (e : Evidence) (c : Claim) :
    review check_8714c60de370_48 e c = .matchesText ↔ applies check_8714c60de370_48 e c :=
  matches_iff check_8714c60de370_48 e c
example : tests check_8714c60de370_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第四十九条（节选）　鼓励既有建筑按照绿色建筑标准进行改造。
鼓励事项
-/
def check_8714c60de370_49 : Rule := ⟨.encourage, "", none, "既有建筑按照绿色建筑标准进行改造"⟩
theorem rule_8714c60de370_49 (e : Evidence) (c : Claim) :
    review check_8714c60de370_49 e c = .matchesText ↔ applies check_8714c60de370_49 e c :=
  matches_iff check_8714c60de370_49 e c
example : tests check_8714c60de370_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第四十三条（节选）　鼓励义务为老年人提供服务。
鼓励事项
-/
def check_a0eebf2a4b94_43 : Rule := ⟨.encourage, "", none, "义务为老年人提供服务"⟩
theorem rule_a0eebf2a4b94_43 (e : Evidence) (c : Claim) :
    review check_a0eebf2a4b94_43 e c = .matchesText ↔ applies check_a0eebf2a4b94_43 e c :=
  matches_iff check_a0eebf2a4b94_43 e c
example : tests check_a0eebf2a4b94_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第十六条（节选）　鼓励企业接纳学校学生实习。
鼓励事项
-/
def check_0b90049f13c7_16 : Rule := ⟨.encourage, "", none, "企业接纳学校学生实习"⟩
theorem rule_0b90049f13c7_16 (e : Evidence) (c : Claim) :
    review check_0b90049f13c7_16 e c = .matchesText ↔ applies check_0b90049f13c7_16 e c :=
  matches_iff check_0b90049f13c7_16 e c
example : tests check_0b90049f13c7_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第二十条（节选）　鼓励企业优先录用合作学校的毕业生。
鼓励事项
-/
def check_0b90049f13c7_20 : Rule := ⟨.encourage, "", none, "企业优先录用合作学校的毕业生"⟩
theorem rule_0b90049f13c7_20 (e : Evidence) (c : Claim) :
    review check_0b90049f13c7_20 e c = .matchesText ↔ applies check_0b90049f13c7_20 e c :=
  matches_iff check_0b90049f13c7_20 e c
example : tests check_0b90049f13c7_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第二十二条（节选）　鼓励有条件的地方建立健全企业参与校企合作的成本补偿机制。
鼓励事项
-/
def check_0b90049f13c7_22 : Rule := ⟨.encourage, "", some "有条件的", "地方建立健全企业参与校企合作的成本补偿机制"⟩
theorem rule_0b90049f13c7_22 (e : Evidence) (c : Claim) :
    review check_0b90049f13c7_22 e c = .matchesText ↔ applies check_0b90049f13c7_22 e c :=
  matches_iff check_0b90049f13c7_22 e c
example : tests check_0b90049f13c7_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第三十条（节选）　鼓励兼职教师依法取得教师资格、教师系列专业技术职务职称。
鼓励事项
-/
def check_0b90049f13c7_30 : Rule := ⟨.encourage, "", none, "兼职教师依法取得教师资格、教师系列专业技术职务职称"⟩
theorem rule_0b90049f13c7_30 (e : Evidence) (c : Claim) :
    review check_0b90049f13c7_30 e c = .matchesText ↔ applies check_0b90049f13c7_30 e c :=
  matches_iff check_0b90049f13c7_30 e c
example : tests check_0b90049f13c7_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第三十一条（节选）　鼓励设计日处理能力五万立方米以下的污水处理厂配套建设再生水利用系统。
鼓励事项
-/
def check_9398348b5efe_31 : Rule := ⟨.encourage, "", none, "设计日处理能力五万立方米以下的污水处理厂配套建设再生水利用系统"⟩
theorem rule_9398348b5efe_31 (e : Evidence) (c : Claim) :
    review check_9398348b5efe_31 e c = .matchesText ↔ applies check_9398348b5efe_31 e c :=
  matches_iff check_9398348b5efe_31 e c
example : tests check_9398348b5efe_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第二十七条（节选）　鼓励利用余热、余压、垃圾、农作物秸秆和低热值废弃物生产电力、热力；
鼓励事项
-/
def check_aab5993d91c1_27 : Rule := ⟨.encourage, "", none, "利用余热、余压、垃圾、农作物秸秆和低热值废弃物生产电力、热力"⟩
theorem rule_aab5993d91c1_27 (e : Evidence) (c : Claim) :
    review check_aab5993d91c1_27 e c = .matchesText ↔ applies check_aab5993d91c1_27 e c :=
  matches_iff check_aab5993d91c1_27 e c
example : tests check_aab5993d91c1_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第二十八条（节选）　鼓励、支持发展高附加值、低能耗的产业和产品。
鼓励与支持事项
-/
def check_aab5993d91c1_28 : Rule := ⟨.both, "", none, "发展高附加值、低能耗的产业和产品"⟩
theorem rule_aab5993d91c1_28 (e : Evidence) (c : Claim) :
    review check_aab5993d91c1_28 e c = .matchesText ↔ applies check_aab5993d91c1_28 e c :=
  matches_iff check_aab5993d91c1_28 e c
example : tests check_aab5993d91c1_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十四条（节选）　支持依法制定软件产业相关团体标准、企业标准。
支持事项
-/
def check_07f71b14e6f5_14 : Rule := ⟨.support, "", none, "依法制定软件产业相关团体标准、企业标准"⟩
theorem rule_07f71b14e6f5_14 (e : Evidence) (c : Claim) :
    review check_07f71b14e6f5_14 e c = .matchesText ↔ applies check_07f71b14e6f5_14 e c :=
  matches_iff check_07f71b14e6f5_14 e c
example : tests check_07f71b14e6f5_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十七条（节选）　鼓励使用单位为软件企业提供产品使用数据和改进意见。
鼓励事项
-/
def check_07f71b14e6f5_17 : Rule := ⟨.encourage, "", none, "使用单位为软件企业提供产品使用数据和改进意见"⟩
theorem rule_07f71b14e6f5_17 (e : Evidence) (c : Claim) :
    review check_07f71b14e6f5_17 e c = .matchesText ↔ applies check_07f71b14e6f5_17 e c :=
  matches_iff check_07f71b14e6f5_17 e c
example : tests check_07f71b14e6f5_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第二十七条（节选）　鼓励有条件的地方设立软件产业投资基金。
鼓励事项
-/
def check_07f71b14e6f5_27 : Rule := ⟨.encourage, "", some "有条件的", "地方设立软件产业投资基金"⟩
theorem rule_07f71b14e6f5_27 (e : Evidence) (c : Claim) :
    review check_07f71b14e6f5_27 e c = .matchesText ↔ applies check_07f71b14e6f5_27 e c :=
  matches_iff check_07f71b14e6f5_27 e c
example : tests check_07f71b14e6f5_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第二十八条（节选）　支持有条件的软件企业通过发行企业债券、公司债券、短期融资券、中期票据等方式进行融资。
支持事项
-/
def check_07f71b14e6f5_28 : Rule := ⟨.support, "", some "有条件的", "软件企业通过发行企业债券、公司债券、短期融资券、中期票据等方式进行融资"⟩
theorem rule_07f71b14e6f5_28 (e : Evidence) (c : Claim) :
    review check_07f71b14e6f5_28 e c = .matchesText ↔ applies check_07f71b14e6f5_28 e c :=
  matches_iff check_07f71b14e6f5_28 e c
example : tests check_07f71b14e6f5_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第四十二条（节选）　支持软件企业加强从业人员的继续教育和职业培训。
支持事项
-/
def check_07f71b14e6f5_42 : Rule := ⟨.support, "", none, "软件企业加强从业人员的继续教育和职业培训"⟩
theorem rule_07f71b14e6f5_42 (e : Evidence) (c : Claim) :
    review check_07f71b14e6f5_42 e c = .matchesText ↔ applies check_07f71b14e6f5_42 e c :=
  matches_iff check_07f71b14e6f5_42 e c
example : tests check_07f71b14e6f5_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第五十条（节选）　支持开展软件行业学术交流、创新合作、产业论坛等活动。
支持事项
-/
def check_07f71b14e6f5_50 : Rule := ⟨.support, "", none, "开展软件行业学术交流、创新合作、产业论坛等活动"⟩
theorem rule_07f71b14e6f5_50 (e : Evidence) (c : Claim) :
    review check_07f71b14e6f5_50 e c = .matchesText ↔ applies check_07f71b14e6f5_50 e c :=
  matches_iff check_07f71b14e6f5_50 e c
example : tests check_07f71b14e6f5_50 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第九条（节选）　鼓励和支持通榆河水生态环境保护科学技术研究、开发和应用。
鼓励与支持事项
-/
def check_0da37261e464_9 : Rule := ⟨.both, "", none, "通榆河水生态环境保护科学技术研究、开发和应用"⟩
theorem rule_0da37261e464_9 (e : Evidence) (c : Claim) :
    review check_0da37261e464_9 e c = .matchesText ↔ applies check_0da37261e464_9 e c :=
  matches_iff check_0da37261e464_9 e c
example : tests check_0da37261e464_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第三十三条（节选）　鼓励非机动车所有人购买第三者责任险以及驾驶人、乘车人人身意外伤害险等商业保险；
鼓励事项
-/
def check_ea992f929534_33 : Rule := ⟨.encourage, "", none, "非机动车所有人购买第三者责任险以及驾驶人、乘车人人身意外伤害险等商业保险"⟩
theorem rule_ea992f929534_33 (e : Evidence) (c : Claim) :
    review check_ea992f929534_33 e c = .matchesText ↔ applies check_ea992f929534_33 e c :=
  matches_iff check_ea992f929534_33 e c
example : tests check_ea992f929534_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第四十一条（节选）　鼓励机关、团体、企业事业单位和居住区设置新能源车充电停车位。
鼓励事项
-/
def check_ea992f929534_41 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和居住区设置新能源车充电停车位"⟩
theorem rule_ea992f929534_41 (e : Evidence) (c : Claim) :
    review check_ea992f929534_41 e c = .matchesText ↔ applies check_ea992f929534_41 e c :=
  matches_iff check_ea992f929534_41 e c
example : tests check_ea992f929534_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第九条（节选）　鼓励道路运输以及相关业务经营者实行规模化、集约化、绿色化经营。
鼓励事项
-/
def check_11c787d5efb1_9 : Rule := ⟨.encourage, "", none, "道路运输以及相关业务经营者实行规模化、集约化、绿色化经营"⟩
theorem rule_11c787d5efb1_9 (e : Evidence) (c : Claim) :
    review check_11c787d5efb1_9 e c = .matchesText ↔ applies check_11c787d5efb1_9 e c :=
  matches_iff check_11c787d5efb1_9 e c
example : tests check_11c787d5efb1_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第四十一条（节选）　鼓励将农村客运站拓展为具备客运、货运、邮政、快递、旅游等功能的乡村运输服务站（点）。
鼓励事项
-/
def check_11c787d5efb1_41 : Rule := ⟨.encourage, "", none, "将农村客运站拓展为具备客运、货运、邮政、快递、旅游等功能的乡村运输服务站（点）"⟩
theorem rule_11c787d5efb1_41 (e : Evidence) (c : Claim) :
    review check_11c787d5efb1_41 e c = .matchesText ↔ applies check_11c787d5efb1_41 e c :=
  matches_iff check_11c787d5efb1_41 e c
example : tests check_11c787d5efb1_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第五十六条（节选）　鼓励相关行业协会、商会、保险公司等为从事道路运输经营的小微企业、个体工商户提供安全技术装备改造升级相关服务。
鼓励事项
-/
def check_11c787d5efb1_56 : Rule := ⟨.encourage, "", none, "相关行业协会、商会、保险公司等为从事道路运输经营的小微企业、个体工商户提供安全技术装备改造升级相关服务"⟩
theorem rule_11c787d5efb1_56 (e : Evidence) (c : Claim) :
    review check_11c787d5efb1_56 e c = .matchesText ↔ applies check_11c787d5efb1_56 e c :=
  matches_iff check_11c787d5efb1_56 e c
example : tests check_11c787d5efb1_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第三十六条（节选）　鼓励快递从业人员取得相应的职业技能等级证书。
鼓励事项
-/
def check_9bfbcb0f3f29_36 : Rule := ⟨.encourage, "", none, "快递从业人员取得相应的职业技能等级证书"⟩
theorem rule_9bfbcb0f3f29_36 (e : Evidence) (c : Claim) :
    review check_9bfbcb0f3f29_36 e c = .matchesText ↔ applies check_9bfbcb0f3f29_36 e c :=
  matches_iff check_9bfbcb0f3f29_36 e c
example : tests check_9bfbcb0f3f29_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十七条（节选）　鼓励使用智能污水柜、智能垃圾桶等智能化设施设备准确计量、自动实时记录船舶污染物信息。
鼓励事项
-/
def check_f7c43b52ef60_27 : Rule := ⟨.encourage, "", none, "使用智能污水柜、智能垃圾桶等智能化设施设备准确计量、自动实时记录船舶污染物信息"⟩
theorem rule_f7c43b52ef60_27 (e : Evidence) (c : Claim) :
    review check_f7c43b52ef60_27 e c = .matchesText ↔ applies check_f7c43b52ef60_27 e c :=
  matches_iff check_f7c43b52ef60_27 e c
example : tests check_f7c43b52ef60_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第八条（节选）　鼓励和支持高校、科研机构、企业研究开发用于防震减灾的新技术、新装备、新材料。
鼓励与支持事项
-/
def check_63d1cbdae674_8 : Rule := ⟨.both, "", none, "高校、科研机构、企业研究开发用于防震减灾的新技术、新装备、新材料"⟩
theorem rule_63d1cbdae674_8 (e : Evidence) (c : Claim) :
    review check_63d1cbdae674_8 e c = .matchesText ↔ applies check_63d1cbdae674_8 e c :=
  matches_iff check_63d1cbdae674_8 e c
example : tests check_63d1cbdae674_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第三十二条（节选）　鼓励农村村民对未达到抗震设防要求的已有自建房屋进行抗震加固。
鼓励事项
-/
def check_63d1cbdae674_32 : Rule := ⟨.encourage, "", none, "农村村民对未达到抗震设防要求的已有自建房屋进行抗震加固"⟩
theorem rule_63d1cbdae674_32 (e : Evidence) (c : Claim) :
    review check_63d1cbdae674_32 e c = .matchesText ↔ applies check_63d1cbdae674_32 e c :=
  matches_iff check_63d1cbdae674_32 e c
example : tests check_63d1cbdae674_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第七条（节选）　鼓励、支持社会团体、高等学校、研究机构、企业事业单位和个人等社会各方面力量参与非物质文化遗产保护工作。
鼓励与支持事项
-/
def check_3790a84de09f_7 : Rule := ⟨.both, "", none, "社会团体、高等学校、研究机构、企业事业单位和个人等社会各方面力量参与非物质文化遗产保护工作"⟩
theorem rule_3790a84de09f_7 (e : Evidence) (c : Claim) :
    review check_3790a84de09f_7 e c = .matchesText ↔ applies check_3790a84de09f_7 e c :=
  matches_iff check_3790a84de09f_7 e c
example : tests check_3790a84de09f_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三十七条（节选）　鼓励和支持科研机构、教育机构开展非物质文化遗产保护的研究和培养专门人才。
鼓励与支持事项
-/
def check_3790a84de09f_37 : Rule := ⟨.both, "", none, "科研机构、教育机构开展非物质文化遗产保护的研究和培养专门人才"⟩
theorem rule_3790a84de09f_37 (e : Evidence) (c : Claim) :
    review check_3790a84de09f_37 e c = .matchesText ↔ applies check_3790a84de09f_37 e c :=
  matches_iff check_3790a84de09f_37 e c
example : tests check_3790a84de09f_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第四十条（节选）　鼓励和支持公民、法人和其他组织将其所有的非物质文化遗产资料、实物、建（构）筑物、场所等捐赠或者委托给人民政府设立的非物质文化遗产收藏、研究机构以及其他文化机构收藏、保管、展出或者使用。
鼓励与支持事项
-/
def check_3790a84de09f_40 : Rule := ⟨.both, "", none, "公民、法人和其他组织将其所有的非物质文化遗产资料、实物、建（构）筑物、场所等捐赠或者委托给人民政府设立的非物质文化遗产收藏、研究机构以及其他文化机构收藏、保管、展出或者使用"⟩
theorem rule_3790a84de09f_40 (e : Evidence) (c : Claim) :
    review check_3790a84de09f_40 e c = .matchesText ↔ applies check_3790a84de09f_40 e c :=
  matches_iff check_3790a84de09f_40 e c
example : tests check_3790a84de09f_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十二条（节选）　鼓励在民商事合同示范文本中将仲裁作为合同争议解决方式的选项。
鼓励事项
-/
def check_bfddedf5b047_32 : Rule := ⟨.encourage, "", none, "在民商事合同示范文本中将仲裁作为合同争议解决方式的选项"⟩
theorem rule_bfddedf5b047_32 (e : Evidence) (c : Claim) :
    review check_bfddedf5b047_32 e c = .matchesText ↔ applies check_bfddedf5b047_32 e c :=
  matches_iff check_bfddedf5b047_32 e c
example : tests check_bfddedf5b047_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十五条（节选）　鼓励专业咨询机构为复杂疑难矛盾纠纷化解提供咨询意见。
鼓励事项
-/
def check_bfddedf5b047_35 : Rule := ⟨.encourage, "", none, "专业咨询机构为复杂疑难矛盾纠纷化解提供咨询意见"⟩
theorem rule_bfddedf5b047_35 (e : Evidence) (c : Claim) :
    review check_bfddedf5b047_35 e c = .matchesText ↔ applies check_bfddedf5b047_35 e c :=
  matches_iff check_bfddedf5b047_35 e c
example : tests check_bfddedf5b047_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十三条（节选）　支持和鼓励社会组织、有关机构参与观护教育工作。
鼓励与支持事项
-/
def check_e484e80ff537_43 : Rule := ⟨.both, "", none, "社会组织、有关机构参与观护教育工作"⟩
theorem rule_e484e80ff537_43 (e : Evidence) (c : Claim) :
    review check_e484e80ff537_43 e c = .matchesText ↔ applies check_e484e80ff537_43 e c :=
  matches_iff check_e484e80ff537_43 e c
example : tests check_e484e80ff537_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第二十条（节选）　鼓励销售者在销售场所明显位置展示食用农产品的承诺达标合格证。
鼓励事项
-/
def check_62d68ff1a1b0_20 : Rule := ⟨.encourage, "", none, "销售者在销售场所明显位置展示食用农产品的承诺达标合格证"⟩
theorem rule_62d68ff1a1b0_20 (e : Evidence) (c : Claim) :
    review check_62d68ff1a1b0_20 e c = .matchesText ↔ applies check_62d68ff1a1b0_20 e c :=
  matches_iff check_62d68ff1a1b0_20 e c
example : tests check_62d68ff1a1b0_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第四十六条（节选）　鼓励入网餐饮服务提供者在网络食品交易第三方平台、自建网站的经营活动主页面显著位置以视频形式实时公开食品加工制作现场。
鼓励事项
-/
def check_62d68ff1a1b0_46 : Rule := ⟨.encourage, "", none, "入网餐饮服务提供者在网络食品交易第三方平台、自建网站的经营活动主页面显著位置以视频形式实时公开食品加工制作现场"⟩
theorem rule_62d68ff1a1b0_46 (e : Evidence) (c : Claim) :
    review check_62d68ff1a1b0_46 e c = .matchesText ↔ applies check_62d68ff1a1b0_46 e c :=
  matches_iff check_62d68ff1a1b0_46 e c
example : tests check_62d68ff1a1b0_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第八条（节选）　鼓励食品小作坊、食品摊贩组建行业协会或者加入相关食品行业协会。
鼓励事项
-/
def check_2a254412145f_8 : Rule := ⟨.encourage, "", none, "食品小作坊、食品摊贩组建行业协会或者加入相关食品行业协会"⟩
theorem rule_2a254412145f_8 (e : Evidence) (c : Claim) :
    review check_2a254412145f_8 e c = .matchesText ↔ applies check_2a254412145f_8 e c :=
  matches_iff check_2a254412145f_8 e c
example : tests check_2a254412145f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第二十九条（节选）　鼓励食品摊贩采取提升改造、联合经营等方式改进经营条件、提高经营水平。
鼓励事项
-/
def check_2a254412145f_29 : Rule := ⟨.encourage, "", none, "食品摊贩采取提升改造、联合经营等方式改进经营条件、提高经营水平"⟩
theorem rule_2a254412145f_29 (e : Evidence) (c : Claim) :
    review check_2a254412145f_29 e c = .matchesText ↔ applies check_2a254412145f_29 e c :=
  matches_iff check_2a254412145f_29 e c
example : tests check_2a254412145f_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第二十条（节选）　支持培育发展高新技术企业。
支持事项
-/
def check_b469cd6bb122_20 : Rule := ⟨.support, "", none, "培育发展高新技术企业"⟩
theorem rule_b469cd6bb122_20 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_20 e c = .matchesText ↔ applies check_b469cd6bb122_20 e c :=
  matches_iff check_b469cd6bb122_20 e c
example : tests check_b469cd6bb122_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第二十一条（节选）　支持企业、高等院校、研究开发机构以及其他组织和个人在示范区内设立创新创业孵化载体。
支持事项
-/
def check_b469cd6bb122_21 : Rule := ⟨.support, "", none, "企业、高等院校、研究开发机构以及其他组织和个人在示范区内设立创新创业孵化载体"⟩
theorem rule_b469cd6bb122_21 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_21 e c = .matchesText ↔ applies check_b469cd6bb122_21 e c :=
  matches_iff check_b469cd6bb122_21 e c
example : tests check_b469cd6bb122_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三十四条（节选）　支持产业技术研究开发机构与企业、高等院校、研究开发机构联合承担国家和省级科技计划项目。
支持事项
-/
def check_b469cd6bb122_34 : Rule := ⟨.support, "", none, "产业技术研究开发机构与企业、高等院校、研究开发机构联合承担国家和省级科技计划项目"⟩
theorem rule_b469cd6bb122_34 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_34 e c = .matchesText ↔ applies check_b469cd6bb122_34 e c :=
  matches_iff check_b469cd6bb122_34 e c
example : tests check_b469cd6bb122_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三十六条（节选）　鼓励企业博士后工作站从优秀外籍博士和留学博士中招收博士后研究人员。
鼓励事项
-/
def check_b469cd6bb122_36 : Rule := ⟨.encourage, "", none, "企业博士后工作站从优秀外籍博士和留学博士中招收博士后研究人员"⟩
theorem rule_b469cd6bb122_36 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_36 e c = .matchesText ↔ applies check_b469cd6bb122_36 e c :=
  matches_iff check_b469cd6bb122_36 e c
example : tests check_b469cd6bb122_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四十条（节选）　鼓励高等院校、研究开发机构和企业及其他组织之间实行人才双向流动。
鼓励事项
-/
def check_b469cd6bb122_40 : Rule := ⟨.encourage, "", none, "高等院校、研究开发机构和企业及其他组织之间实行人才双向流动"⟩
theorem rule_b469cd6bb122_40 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_40 e c = .matchesText ↔ applies check_b469cd6bb122_40 e c :=
  matches_iff check_b469cd6bb122_40 e c
example : tests check_b469cd6bb122_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四十五条（节选）　鼓励民间资本创办或者参与投资科技创业投资机构；
鼓励事项
-/
def check_b469cd6bb122_45 : Rule := ⟨.encourage, "", none, "民间资本创办或者参与投资科技创业投资机构"⟩
theorem rule_b469cd6bb122_45 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_45 e c = .matchesText ↔ applies check_b469cd6bb122_45 e c :=
  matches_iff check_b469cd6bb122_45 e c
example : tests check_b469cd6bb122_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四十七条（节选）　鼓励在示范区内依法设立信用担保机构、再担保机构；
鼓励事项
-/
def check_b469cd6bb122_47 : Rule := ⟨.encourage, "", none, "在示范区内依法设立信用担保机构、再担保机构"⟩
theorem rule_b469cd6bb122_47 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_47 e c = .matchesText ↔ applies check_b469cd6bb122_47 e c :=
  matches_iff check_b469cd6bb122_47 e c
example : tests check_b469cd6bb122_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四十八条（节选）　支持创业投资机构、银行业金融机构、小额贷款公司、商业保险机构、信用担保机构等在示范区内开展金融服务创新。
支持事项
-/
def check_b469cd6bb122_48 : Rule := ⟨.support, "", none, "创业投资机构、银行业金融机构、小额贷款公司、商业保险机构、信用担保机构等在示范区内开展金融服务创新"⟩
theorem rule_b469cd6bb122_48 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_48 e c = .matchesText ↔ applies check_b469cd6bb122_48 e c :=
  matches_iff check_b469cd6bb122_48 e c
example : tests check_b469cd6bb122_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第五十一条（节选）　支持境外高等院校、研究开发机构、跨国公司在示范区设立符合产业发展方向的国际性或者区域性研究开发机构、技术转移机构。
支持事项
-/
def check_b469cd6bb122_51 : Rule := ⟨.support, "", none, "境外高等院校、研究开发机构、跨国公司在示范区设立符合产业发展方向的国际性或者区域性研究开发机构、技术转移机构"⟩
theorem rule_b469cd6bb122_51 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_51 e c = .matchesText ↔ applies check_b469cd6bb122_51 e c :=
  matches_iff check_b469cd6bb122_51 e c
example : tests check_b469cd6bb122_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第五十二条（节选）　支持示范区内的企业境外参展和产品国际认证、申请境外专利、注册境外商标、境外投（议）标、收购或者许可实施境外先进专利技术、许可使用境外商标。
支持事项
-/
def check_b469cd6bb122_52 : Rule := ⟨.support, "", none, "示范区内的企业境外参展和产品国际认证、申请境外专利、注册境外商标、境外投（议）标、收购或者许可实施境外先进专利技术、许可使用境外商标"⟩
theorem rule_b469cd6bb122_52 (e : Evidence) (c : Claim) :
    review check_b469cd6bb122_52 e c = .matchesText ↔ applies check_b469cd6bb122_52 e c :=
  matches_iff check_b469cd6bb122_52 e c
example : tests check_b469cd6bb122_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
