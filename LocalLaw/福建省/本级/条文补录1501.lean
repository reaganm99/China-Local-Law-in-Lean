import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三十一条（节选）　支持企业开展国际商业贷款等各类境外融资活动。
支持事项
-/
def check_8238a70eabf2_31 : Rule := ⟨.support, "", none, "企业开展国际商业贷款等各类境外融资活动"⟩
theorem rule_8238a70eabf2_31 (e : Evidence) (c : Claim) :
    review check_8238a70eabf2_31 e c = .matchesText ↔ applies check_8238a70eabf2_31 e c :=
  matches_iff check_8238a70eabf2_31 e c
example : tests check_8238a70eabf2_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十六条（节选）　鼓励和支持自贸试验区内国家机关、事业单位以聘任制等形式引进高层次人才和急需人才。
鼓励与支持事项
-/
def check_8238a70eabf2_56 : Rule := ⟨.both, "", none, "自贸试验区内国家机关、事业单位以聘任制等形式引进高层次人才和急需人才"⟩
theorem rule_8238a70eabf2_56 (e : Evidence) (c : Claim) :
    review check_8238a70eabf2_56 e c = .matchesText ↔ applies check_8238a70eabf2_56 e c :=
  matches_iff check_8238a70eabf2_56 e c
example : tests check_8238a70eabf2_56 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十七条（节选）　支持实验区内企业上市。
支持事项
-/
def check_f566009be44a_37 : Rule := ⟨.support, "", none, "实验区内企业上市"⟩
theorem rule_f566009be44a_37 (e : Evidence) (c : Claim) :
    review check_f566009be44a_37 e c = .matchesText ↔ applies check_f566009be44a_37 e c :=
  matches_iff check_f566009be44a_37 e c
example : tests check_f566009be44a_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十九条（节选）　支持两岸仲裁机构在实验区开展合作。
支持事项
-/
def check_f566009be44a_59 : Rule := ⟨.support, "", none, "两岸仲裁机构在实验区开展合作"⟩
theorem rule_f566009be44a_59 (e : Evidence) (c : Claim) :
    review check_f566009be44a_59 e c = .matchesText ↔ applies check_f566009be44a_59 e c :=
  matches_iff check_f566009be44a_59 e c
example : tests check_f566009be44a_59 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第二十三条（节选）　鼓励企业事业单位、社会组织和个人为居家老年人提供社会化、专业化、多样化的居家养老服务。
鼓励事项
-/
def check_d74f3835b931_23 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人为居家老年人提供社会化、专业化、多样化的居家养老服务"⟩
theorem rule_d74f3835b931_23 (e : Evidence) (c : Claim) :
    review check_d74f3835b931_23 e c = .matchesText ↔ applies check_d74f3835b931_23 e c :=
  matches_iff check_d74f3835b931_23 e c
example : tests check_d74f3835b931_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十二条（节选）　支持符合条件的企业、职业（技工）院校、社会组织等依法开展养老护理人才职业技能等级评价。
支持事项
-/
def check_d74f3835b931_32 : Rule := ⟨.support, "", some "符合条件的", "企业、职业（技工）院校、社会组织等依法开展养老护理人才职业技能等级评价"⟩
theorem rule_d74f3835b931_32 (e : Evidence) (c : Claim) :
    review check_d74f3835b931_32 e c = .matchesText ↔ applies check_d74f3835b931_32 e c :=
  matches_iff check_d74f3835b931_32 e c
example : tests check_d74f3835b931_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第十四条（节选）　鼓励企业、事业单位增加研究开发专利的投入。
鼓励事项
-/
def check_cb3d125c8f0f_14 : Rule := ⟨.encourage, "", none, "企业、事业单位增加研究开发专利的投入"⟩
theorem rule_cb3d125c8f0f_14 (e : Evidence) (c : Claim) :
    review check_cb3d125c8f0f_14 e c = .matchesText ↔ applies check_cb3d125c8f0f_14 e c :=
  matches_iff check_cb3d125c8f0f_14 e c
example : tests check_cb3d125c8f0f_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十五条（节选）　支持有条件的地方开展孤独症儿童、少年特殊教育。
支持事项
-/
def check_6d460a97e7f6_15 : Rule := ⟨.support, "", some "有条件的", "地方开展孤独症儿童、少年特殊教育"⟩
theorem rule_6d460a97e7f6_15 (e : Evidence) (c : Claim) :
    review check_6d460a97e7f6_15 e c = .matchesText ↔ applies check_6d460a97e7f6_15 e c :=
  matches_iff check_6d460a97e7f6_15 e c
example : tests check_6d460a97e7f6_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第十六条（节选）　支持闽台高等学校、科研院所和企业开展多种形式的农业科技交流合作。
支持事项
-/
def check_08a28d5b3716_16 : Rule := ⟨.support, "", none, "闽台高等学校、科研院所和企业开展多种形式的农业科技交流合作"⟩
theorem rule_08a28d5b3716_16 (e : Evidence) (c : Claim) :
    review check_08a28d5b3716_16 e c = .matchesText ↔ applies check_08a28d5b3716_16 e c :=
  matches_iff check_08a28d5b3716_16 e c
example : tests check_08a28d5b3716_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第四十六条（节选）　支持国家工作人员和城市教育、医疗卫生、科技、文化和旅游等专业人才到乡村定期服务。
支持事项
-/
def check_08a28d5b3716_46 : Rule := ⟨.support, "", none, "国家工作人员和城市教育、医疗卫生、科技、文化和旅游等专业人才到乡村定期服务"⟩
theorem rule_08a28d5b3716_46 (e : Evidence) (c : Claim) :
    review check_08a28d5b3716_46 e c = .matchesText ↔ applies check_08a28d5b3716_46 e c :=
  matches_iff check_08a28d5b3716_46 e c
example : tests check_08a28d5b3716_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第四十三条（节选）　鼓励经营性人力资源服务机构发布人力资源供求、流动和薪酬数据报告。
鼓励事项
-/
def check_863a85107256_43 : Rule := ⟨.encourage, "", none, "经营性人力资源服务机构发布人力资源供求、流动和薪酬数据报告"⟩
theorem rule_863a85107256_43 (e : Evidence) (c : Claim) :
    review check_863a85107256_43 e c = .matchesText ↔ applies check_863a85107256_43 e c :=
  matches_iff check_863a85107256_43 e c
example : tests check_863a85107256_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第十五条（节选）　支持行业协会、企业依据国家职业技能标准或者企业评价规范自主开展技能人才评价。
支持事项
-/
def check_4cd3ec951b68_15 : Rule := ⟨.support, "", none, "行业协会、企业依据国家职业技能标准或者企业评价规范自主开展技能人才评价"⟩
theorem rule_4cd3ec951b68_15 (e : Evidence) (c : Claim) :
    review check_4cd3ec951b68_15 e c = .matchesText ↔ applies check_4cd3ec951b68_15 e c :=
  matches_iff check_4cd3ec951b68_15 e c
example : tests check_4cd3ec951b68_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第六条（节选）　鼓励经营者参与实施全民健身计划、奥运争光计划。
鼓励事项
-/
def check_a3a2749317dd_6 : Rule := ⟨.encourage, "", none, "经营者参与实施全民健身计划、奥运争光计划"⟩
theorem rule_a3a2749317dd_6 (e : Evidence) (c : Claim) :
    review check_a3a2749317dd_6 e c = .matchesText ↔ applies check_a3a2749317dd_6 e c :=
  matches_iff check_a3a2749317dd_6 e c
example : tests check_a3a2749317dd_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第十条（节选）　支持本省其他地区促进具有地域特色的两岸标准共通试点。
支持事项
-/
def check_2447ad7fab9c_10 : Rule := ⟨.support, "", none, "本省其他地区促进具有地域特色的两岸标准共通试点"⟩
theorem rule_2447ad7fab9c_10 (e : Evidence) (c : Claim) :
    review check_2447ad7fab9c_10 e c = .matchesText ↔ applies check_2447ad7fab9c_10 e c :=
  matches_iff check_2447ad7fab9c_10 e c
example : tests check_2447ad7fab9c_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第十七条（节选）　鼓励第三方机构为参与两岸标准共通的组织和个人提供政策咨询、技术指导、法律服务、科技交流、评价评估等相关服务。
鼓励事项
-/
def check_2447ad7fab9c_17 : Rule := ⟨.encourage, "", none, "第三方机构为参与两岸标准共通的组织和个人提供政策咨询、技术指导、法律服务、科技交流、评价评估等相关服务"⟩
theorem rule_2447ad7fab9c_17 (e : Evidence) (c : Claim) :
    review check_2447ad7fab9c_17 e c = .matchesText ↔ applies check_2447ad7fab9c_17 e c :=
  matches_iff check_2447ad7fab9c_17 e c
example : tests check_2447ad7fab9c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第十二条（节选）　鼓励中小企业引进境外投资者进行股权并购、资产重组；
鼓励事项
-/
def check_26a4d8af53d9_12 : Rule := ⟨.encourage, "", none, "中小企业引进境外投资者进行股权并购、资产重组"⟩
theorem rule_26a4d8af53d9_12 (e : Evidence) (c : Claim) :
    review check_26a4d8af53d9_12 e c = .matchesText ↔ applies check_26a4d8af53d9_12 e c :=
  matches_iff check_26a4d8af53d9_12 e c
example : tests check_26a4d8af53d9_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第十五条（节选）　支持在境外投资经营的本省中小企业在境外融资发行人民币债券。
支持事项
-/
def check_26a4d8af53d9_15 : Rule := ⟨.support, "", none, "在境外投资经营的本省中小企业在境外融资发行人民币债券"⟩
theorem rule_26a4d8af53d9_15 (e : Evidence) (c : Claim) :
    review check_26a4d8af53d9_15 e c = .matchesText ↔ applies check_26a4d8af53d9_15 e c :=
  matches_iff check_26a4d8af53d9_15 e c
example : tests check_26a4d8af53d9_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第十八条（节选）　支持设立面向中小企业的区域性中小银行、农村金融机构。
支持事项
-/
def check_26a4d8af53d9_18 : Rule := ⟨.support, "", none, "设立面向中小企业的区域性中小银行、农村金融机构"⟩
theorem rule_26a4d8af53d9_18 (e : Evidence) (c : Claim) :
    review check_26a4d8af53d9_18 e c = .matchesText ↔ applies check_26a4d8af53d9_18 e c :=
  matches_iff check_26a4d8af53d9_18 e c
example : tests check_26a4d8af53d9_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第三十条（节选）　鼓励中小企业参与制定国际标准、国家标准和行业技术标准。
鼓励事项
-/
def check_26a4d8af53d9_30 : Rule := ⟨.encourage, "", none, "中小企业参与制定国际标准、国家标准和行业技术标准"⟩
theorem rule_26a4d8af53d9_30 (e : Evidence) (c : Claim) :
    review check_26a4d8af53d9_30 e c = .matchesText ↔ applies check_26a4d8af53d9_30 e c :=
  matches_iff check_26a4d8af53d9_30 e c
example : tests check_26a4d8af53d9_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第三十五条（节选）　鼓励和支持中小企业与大企业建立协作关系。
鼓励与支持事项
-/
def check_26a4d8af53d9_35 : Rule := ⟨.both, "", none, "中小企业与大企业建立协作关系"⟩
theorem rule_26a4d8af53d9_35 (e : Evidence) (c : Claim) :
    review check_26a4d8af53d9_35 e c = .matchesText ↔ applies check_26a4d8af53d9_35 e c :=
  matches_iff check_26a4d8af53d9_35 e c
example : tests check_26a4d8af53d9_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第八条（节选）　鼓励预拌混凝土和预拌砂浆生产企业在生产过程使用粉煤灰等工业固体废弃物。
鼓励事项
-/
def check_c40d9fef15ef_8 : Rule := ⟨.encourage, "", none, "预拌混凝土和预拌砂浆生产企业在生产过程使用粉煤灰等工业固体废弃物"⟩
theorem rule_c40d9fef15ef_8 (e : Evidence) (c : Claim) :
    review check_c40d9fef15ef_8 e c = .matchesText ↔ applies check_c40d9fef15ef_8 e c :=
  matches_iff check_c40d9fef15ef_8 e c
example : tests check_c40d9fef15ef_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第二十条（节选）　鼓励物流企业引进现代物流高级技术、管理人才。
鼓励事项
-/
def check_63bd457f2811_20 : Rule := ⟨.encourage, "", none, "物流企业引进现代物流高级技术、管理人才"⟩
theorem rule_63bd457f2811_20 (e : Evidence) (c : Claim) :
    review check_63bd457f2811_20 e c = .matchesText ↔ applies check_63bd457f2811_20 e c :=
  matches_iff check_63bd457f2811_20 e c
example : tests check_63bd457f2811_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第二十二条（节选）　支持在台商投资区和台资企业集中区设立海关保税物流中心。
支持事项
-/
def check_63bd457f2811_22 : Rule := ⟨.support, "", none, "在台商投资区和台资企业集中区设立海关保税物流中心"⟩
theorem rule_63bd457f2811_22 (e : Evidence) (c : Claim) :
    review check_63bd457f2811_22 e c = .matchesText ↔ applies check_63bd457f2811_22 e c :=
  matches_iff check_63bd457f2811_22 e c
example : tests check_63bd457f2811_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第二十三条（节选）　鼓励、支持本省物流企业赴台湾设立办事机构及营业性机构。
鼓励与支持事项
-/
def check_63bd457f2811_23 : Rule := ⟨.both, "", none, "本省物流企业赴台湾设立办事机构及营业性机构"⟩
theorem rule_63bd457f2811_23 (e : Evidence) (c : Claim) :
    review check_63bd457f2811_23 e c = .matchesText ↔ applies check_63bd457f2811_23 e c :=
  matches_iff check_63bd457f2811_23 e c
example : tests check_63bd457f2811_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十六条（节选）　鼓励企业承接研究开发机构、高等院校等事业单位的科技成果并实施转化。
鼓励事项
-/
def check_36b1793e431f_16 : Rule := ⟨.encourage, "", none, "企业承接研究开发机构、高等院校等事业单位的科技成果并实施转化"⟩
theorem rule_36b1793e431f_16 (e : Evidence) (c : Claim) :
    review check_36b1793e431f_16 e c = .matchesText ↔ applies check_36b1793e431f_16 e c :=
  matches_iff check_36b1793e431f_16 e c
example : tests check_36b1793e431f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十八条（节选）　支持企业和企业联合承担科技重大专项、科技基础设施建设、高新技术产业化项目和其他重大科技计划项目。
支持事项
-/
def check_36b1793e431f_18 : Rule := ⟨.support, "", none, "企业和企业联合承担科技重大专项、科技基础设施建设、高新技术产业化项目和其他重大科技计划项目"⟩
theorem rule_36b1793e431f_18 (e : Evidence) (c : Claim) :
    review check_36b1793e431f_18 e c = .matchesText ↔ applies check_36b1793e431f_18 e c :=
  matches_iff check_36b1793e431f_18 e c
example : tests check_36b1793e431f_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十九条（节选）　支持中小微企业承接研究开发机构、高等院校等事业单位持有的科技成果并实施转化。
支持事项
-/
def check_36b1793e431f_19 : Rule := ⟨.support, "", none, "中小微企业承接研究开发机构、高等院校等事业单位持有的科技成果并实施转化"⟩
theorem rule_36b1793e431f_19 (e : Evidence) (c : Claim) :
    review check_36b1793e431f_19 e c = .matchesText ↔ applies check_36b1793e431f_19 e c :=
  matches_iff check_36b1793e431f_19 e c
example : tests check_36b1793e431f_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第二十二条（节选）　鼓励研究开发机构、高等院校等事业单位聘请企业及其他组织的科技人员兼职从事科研工作。
鼓励事项
-/
def check_36b1793e431f_22 : Rule := ⟨.encourage, "", none, "研究开发机构、高等院校等事业单位聘请企业及其他组织的科技人员兼职从事科研工作"⟩
theorem rule_36b1793e431f_22 (e : Evidence) (c : Claim) :
    review check_36b1793e431f_22 e c = .matchesText ↔ applies check_36b1793e431f_22 e c :=
  matches_iff check_36b1793e431f_22 e c
example : tests check_36b1793e431f_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第二十五条（节选）　鼓励和支持跨境、跨区域开展科技成果转化和产业化合作。
鼓励与支持事项
-/
def check_36b1793e431f_25 : Rule := ⟨.both, "", none, "跨境、跨区域开展科技成果转化和产业化合作"⟩
theorem rule_36b1793e431f_25 (e : Evidence) (c : Claim) :
    review check_36b1793e431f_25 e c = .matchesText ↔ applies check_36b1793e431f_25 e c :=
  matches_iff check_36b1793e431f_25 e c
example : tests check_36b1793e431f_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十八条（节选）　鼓励国有科技型企业对在科技成果转化中做出重要贡献的技术人员和经营管理人员实施股权和分红激励。
鼓励事项
-/
def check_36b1793e431f_48 : Rule := ⟨.encourage, "", none, "国有科技型企业对在科技成果转化中做出重要贡献的技术人员和经营管理人员实施股权和分红激励"⟩
theorem rule_36b1793e431f_48 (e : Evidence) (c : Claim) :
    review check_36b1793e431f_48 e c = .matchesText ↔ applies check_36b1793e431f_48 e c :=
  matches_iff check_36b1793e431f_48 e c
example : tests check_36b1793e431f_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十二条（节选）　鼓励企业、教学科研机构和个人开展闽台农业合作与交流。
鼓励事项
-/
def check_ef0f175013c2_12 : Rule := ⟨.encourage, "", none, "企业、教学科研机构和个人开展闽台农业合作与交流"⟩
theorem rule_ef0f175013c2_12 (e : Evidence) (c : Claim) :
    review check_ef0f175013c2_12 e c = .matchesText ↔ applies check_ef0f175013c2_12 e c :=
  matches_iff check_ef0f175013c2_12 e c
example : tests check_ef0f175013c2_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十五条（节选）　鼓励台湾同胞开展闽台农业合作与交流的信息服务。
鼓励事项
-/
def check_ef0f175013c2_15 : Rule := ⟨.encourage, "", none, "台湾同胞开展闽台农业合作与交流的信息服务"⟩
theorem rule_ef0f175013c2_15 (e : Evidence) (c : Claim) :
    review check_ef0f175013c2_15 e c = .matchesText ↔ applies check_ef0f175013c2_15 e c :=
  matches_iff check_ef0f175013c2_15 e c
example : tests check_ef0f175013c2_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第二十六条（节选）　鼓励金融机构在闽台农业合作集中地区设立分支机构。
鼓励事项
-/
def check_ef0f175013c2_26 : Rule := ⟨.encourage, "", none, "金融机构在闽台农业合作集中地区设立分支机构"⟩
theorem rule_ef0f175013c2_26 (e : Evidence) (c : Claim) :
    review check_ef0f175013c2_26 e c = .matchesText ↔ applies check_ef0f175013c2_26 e c :=
  matches_iff check_ef0f175013c2_26 e c
example : tests check_ef0f175013c2_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十一条（节选）　鼓励企业、社会团体和个人以参股、租赁、托管等形式参与闽台职业教育合作办学与管理。
鼓励事项
-/
def check_52a10519b3e4_11 : Rule := ⟨.encourage, "", none, "企业、社会团体和个人以参股、租赁、托管等形式参与闽台职业教育合作办学与管理"⟩
theorem rule_52a10519b3e4_11 (e : Evidence) (c : Claim) :
    review check_52a10519b3e4_11 e c = .matchesText ↔ applies check_52a10519b3e4_11 e c :=
  matches_iff check_52a10519b3e4_11 e c
example : tests check_52a10519b3e4_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第二十二条（节选）　支持在革命老区发展涉农普惠保险、支农支小融资担保业务。
支持事项
-/
def check_c2f246ebaae2_22 : Rule := ⟨.support, "", none, "在革命老区发展涉农普惠保险、支农支小融资担保业务"⟩
theorem rule_c2f246ebaae2_22 (e : Evidence) (c : Claim) :
    review check_c2f246ebaae2_22 e c = .matchesText ↔ applies check_c2f246ebaae2_22 e c :=
  matches_iff check_c2f246ebaae2_22 e c
example : tests check_c2f246ebaae2_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第五条（节选）　鼓励使用单位为制造企业提供产品使用数据和改进意见。
鼓励事项
-/
def check_adacbab48a8b_5 : Rule := ⟨.encourage, "", none, "使用单位为制造企业提供产品使用数据和改进意见"⟩
theorem rule_adacbab48a8b_5 (e : Evidence) (c : Claim) :
    review check_adacbab48a8b_5 e c = .matchesText ↔ applies check_adacbab48a8b_5 e c :=
  matches_iff check_adacbab48a8b_5 e c
example : tests check_adacbab48a8b_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第十二条（节选）　鼓励保险机构开发适用于首台（套）技术装备的保险产品；
鼓励事项
-/
def check_adacbab48a8b_12 : Rule := ⟨.encourage, "", none, "保险机构开发适用于首台（套）技术装备的保险产品"⟩
theorem rule_adacbab48a8b_12 (e : Evidence) (c : Claim) :
    review check_adacbab48a8b_12 e c = .matchesText ↔ applies check_adacbab48a8b_12 e c :=
  matches_iff check_adacbab48a8b_12 e c
example : tests check_adacbab48a8b_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第九条（节选）　鼓励体育设施、体育旅游景区在全民健身周向公众免费开放。
鼓励事项
-/
def check_5c63d7728e3c_9 : Rule := ⟨.encourage, "", none, "体育设施、体育旅游景区在全民健身周向公众免费开放"⟩
theorem rule_5c63d7728e3c_9 (e : Evidence) (c : Claim) :
    review check_5c63d7728e3c_9 e c = .matchesText ↔ applies check_5c63d7728e3c_9 e c :=
  matches_iff check_5c63d7728e3c_9 e c
example : tests check_5c63d7728e3c_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第三十五条（节选）　鼓励体育主管部门管理的训练中心、基地、体育运动学校的体育设施以及运动康复等服务向公众开放。
鼓励事项
-/
def check_5c63d7728e3c_35 : Rule := ⟨.encourage, "", none, "体育主管部门管理的训练中心、基地、体育运动学校的体育设施以及运动康复等服务向公众开放"⟩
theorem rule_5c63d7728e3c_35 (e : Evidence) (c : Claim) :
    review check_5c63d7728e3c_35 e c = .matchesText ↔ applies check_5c63d7728e3c_35 e c :=
  matches_iff check_5c63d7728e3c_35 e c
example : tests check_5c63d7728e3c_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第五十一条（节选）　鼓励全民健身活动组织者和健身场所管理者依法投保有关责任保险。
鼓励事项
-/
def check_5c63d7728e3c_51 : Rule := ⟨.encourage, "", none, "全民健身活动组织者和健身场所管理者依法投保有关责任保险"⟩
theorem rule_5c63d7728e3c_51 (e : Evidence) (c : Claim) :
    review check_5c63d7728e3c_51 e c = .matchesText ↔ applies check_5c63d7728e3c_51 e c :=
  matches_iff check_5c63d7728e3c_51 e c
example : tests check_5c63d7728e3c_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第三十七条（节选）　鼓励合理利用文化广场、公共服务大厅、商业综合体、产业园区、教育机构、医疗机构、养老机构、遗址公园等场所提供公共文化服务。
鼓励事项
-/
def check_21e41f5ac9d3_37 : Rule := ⟨.encourage, "", none, "合理利用文化广场、公共服务大厅、商业综合体、产业园区、教育机构、医疗机构、养老机构、遗址公园等场所提供公共文化服务"⟩
theorem rule_21e41f5ac9d3_37 (e : Evidence) (c : Claim) :
    review check_21e41f5ac9d3_37 e c = .matchesText ↔ applies check_21e41f5ac9d3_37 e c :=
  matches_iff check_21e41f5ac9d3_37 e c
example : tests check_21e41f5ac9d3_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第四条（节选）　鼓励国内外单位和个人投资开发农业；
鼓励事项
-/
def check_f9c95c2d7e41_4 : Rule := ⟨.encourage, "", none, "国内外单位和个人投资开发农业"⟩
theorem rule_f9c95c2d7e41_4 (e : Evidence) (c : Claim) :
    review check_f9c95c2d7e41_4 e c = .matchesText ↔ applies check_f9c95c2d7e41_4 e c :=
  matches_iff check_f9c95c2d7e41_4 e c
example : tests check_f9c95c2d7e41_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十条（节选）　鼓励和支持闽台等地区间以及对外农业机械化技术合作与交流。
鼓励与支持事项
-/
def check_258f51bbffcd_10 : Rule := ⟨.both, "", none, "闽台等地区间以及对外农业机械化技术合作与交流"⟩
theorem rule_258f51bbffcd_10 (e : Evidence) (c : Claim) :
    review check_258f51bbffcd_10 e c = .matchesText ↔ applies check_258f51bbffcd_10 e c :=
  matches_iff check_258f51bbffcd_10 e c
example : tests check_258f51bbffcd_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十四条（节选）　鼓励和支持农产品产地冷链物流基础设施建设。
鼓励与支持事项
-/
def check_7638779670e2_24 : Rule := ⟨.both, "", none, "农产品产地冷链物流基础设施建设"⟩
theorem rule_7638779670e2_24 (e : Evidence) (c : Claim) :
    review check_7638779670e2_24 e c = .matchesText ↔ applies check_7638779670e2_24 e c :=
  matches_iff check_7638779670e2_24 e c
example : tests check_7638779670e2_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十八条（节选）　鼓励食用农产品经营者在柜台、摊位或者产品销售网页的显著位置展示追溯凭证。
鼓励事项
-/
def check_7638779670e2_28 : Rule := ⟨.encourage, "", none, "食用农产品经营者在柜台、摊位或者产品销售网页的显著位置展示追溯凭证"⟩
theorem rule_7638779670e2_28 (e : Evidence) (c : Claim) :
    review check_7638779670e2_28 e c = .matchesText ↔ applies check_7638779670e2_28 e c :=
  matches_iff check_7638779670e2_28 e c
example : tests check_7638779670e2_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第二十三条（节选）　鼓励民营融资性担保机构为农民专业合作社贷款提供担保服务。
鼓励事项
-/
def check_a8884e08eb54_23 : Rule := ⟨.encourage, "", none, "民营融资性担保机构为农民专业合作社贷款提供担保服务"⟩
theorem rule_a8884e08eb54_23 (e : Evidence) (c : Claim) :
    review check_a8884e08eb54_23 e c = .matchesText ↔ applies check_a8884e08eb54_23 e c :=
  matches_iff check_a8884e08eb54_23 e c
example : tests check_a8884e08eb54_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第二十五条（节选）　鼓励商业性保险机构开发适合农民专业合作社特点的保险产品。
鼓励事项
-/
def check_a8884e08eb54_25 : Rule := ⟨.encourage, "", none, "商业性保险机构开发适合农民专业合作社特点的保险产品"⟩
theorem rule_a8884e08eb54_25 (e : Evidence) (c : Claim) :
    review check_a8884e08eb54_25 e c = .matchesText ↔ applies check_a8884e08eb54_25 e c :=
  matches_iff check_a8884e08eb54_25 e c
example : tests check_a8884e08eb54_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第二十八条（节选）　鼓励高等院校、中等职业技术学校毕业生到农民专业合作社工作。
鼓励事项
-/
def check_a8884e08eb54_28 : Rule := ⟨.encourage, "", none, "高等院校、中等职业技术学校毕业生到农民专业合作社工作"⟩
theorem rule_a8884e08eb54_28 (e : Evidence) (c : Claim) :
    review check_a8884e08eb54_28 e c = .matchesText ↔ applies check_a8884e08eb54_28 e c :=
  matches_iff check_a8884e08eb54_28 e c
example : tests check_a8884e08eb54_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十一条（节选）　鼓励乡村经济组织对农村合作医疗给予资助。
鼓励事项
-/
def check_476a402fd75c_11 : Rule := ⟨.encourage, "", none, "乡村经济组织对农村合作医疗给予资助"⟩
theorem rule_476a402fd75c_11 (e : Evidence) (c : Claim) :
    review check_476a402fd75c_11 e c = .matchesText ↔ applies check_476a402fd75c_11 e c :=
  matches_iff check_476a402fd75c_11 e c
example : tests check_476a402fd75c_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十七条（节选）　鼓励国内外的团体、组织或个人资助初级卫生保健事业。
鼓励事项
-/
def check_476a402fd75c_17 : Rule := ⟨.encourage, "", none, "国内外的团体、组织或个人资助初级卫生保健事业"⟩
theorem rule_476a402fd75c_17 (e : Evidence) (c : Claim) :
    review check_476a402fd75c_17 e c = .matchesText ↔ applies check_476a402fd75c_17 e c :=
  matches_iff check_476a402fd75c_17 e c
example : tests check_476a402fd75c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第二十一条（节选）　鼓励运用数字化手段进行展示。
鼓励事项
-/
def check_b7c73e090ffa_21 : Rule := ⟨.encourage, "", none, "运用数字化手段进行展示"⟩
theorem rule_b7c73e090ffa_21 (e : Evidence) (c : Claim) :
    review check_b7c73e090ffa_21 e c = .matchesText ↔ applies check_b7c73e090ffa_21 e c :=
  matches_iff check_b7c73e090ffa_21 e c
example : tests check_b7c73e090ffa_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第二十五条（节选）　鼓励有条件的村镇、街区依法申报历史文化名镇、名村、街区和传统村落。
鼓励事项
-/
def check_b7c73e090ffa_25 : Rule := ⟨.encourage, "", some "有条件的", "村镇、街区依法申报历史文化名镇、名村、街区和传统村落"⟩
theorem rule_b7c73e090ffa_25 (e : Evidence) (c : Claim) :
    review check_b7c73e090ffa_25 e c = .matchesText ↔ applies check_b7c73e090ffa_25 e c :=
  matches_iff check_b7c73e090ffa_25 e c
example : tests check_b7c73e090ffa_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第三十二条（节选）　鼓励、支持单位和个人开展与华侨历史文化遗存相关的文学、影视、音乐、美术、戏剧等作品创作。
鼓励与支持事项
-/
def check_b7c73e090ffa_32 : Rule := ⟨.both, "", none, "单位和个人开展与华侨历史文化遗存相关的文学、影视、音乐、美术、戏剧等作品创作"⟩
theorem rule_b7c73e090ffa_32 (e : Evidence) (c : Claim) :
    review check_b7c73e090ffa_32 e c = .matchesText ↔ applies check_b7c73e090ffa_32 e c :=
  matches_iff check_b7c73e090ffa_32 e c
example : tests check_b7c73e090ffa_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第四条（节选）　鼓励华侨捐赠兴办公益事业。
鼓励事项
-/
def check_6549541c9c36_4 : Rule := ⟨.encourage, "", none, "华侨捐赠兴办公益事业"⟩
theorem rule_6549541c9c36_4 (e : Evidence) (c : Claim) :
    review check_6549541c9c36_4 e c = .matchesText ↔ applies check_6549541c9c36_4 e c :=
  matches_iff check_6549541c9c36_4 e c
example : tests check_6549541c9c36_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第十七条（节选）　鼓励工业固体废物利用单位自主开展清洁生产审核。
鼓励事项
-/
def check_6ab292aad60d_17 : Rule := ⟨.encourage, "", none, "工业固体废物利用单位自主开展清洁生产审核"⟩
theorem rule_6ab292aad60d_17 (e : Evidence) (c : Claim) :
    review check_6ab292aad60d_17 e c = .matchesText ↔ applies check_6ab292aad60d_17 e c :=
  matches_iff check_6ab292aad60d_17 e c
example : tests check_6ab292aad60d_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第二十四条（节选）　鼓励开展国防教育志愿者服务活动。
鼓励事项
-/
def check_05f9d2d1a38a_24 : Rule := ⟨.encourage, "", none, "开展国防教育志愿者服务活动"⟩
theorem rule_05f9d2d1a38a_24 (e : Evidence) (c : Claim) :
    review check_05f9d2d1a38a_24 e c = .matchesText ↔ applies check_05f9d2d1a38a_24 e c :=
  matches_iff check_05f9d2d1a38a_24 e c
example : tests check_05f9d2d1a38a_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三十六条（节选）　鼓励专业化供水单位投资运营管理农村集中供水工程。
鼓励事项
-/
def check_0188c5294eeb_36 : Rule := ⟨.encourage, "", none, "专业化供水单位投资运营管理农村集中供水工程"⟩
theorem rule_0188c5294eeb_36 (e : Evidence) (c : Claim) :
    review check_0188c5294eeb_36 e c = .matchesText ↔ applies check_0188c5294eeb_36 e c :=
  matches_iff check_0188c5294eeb_36 e c
example : tests check_0188c5294eeb_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十五条（节选）　鼓励律师事务所、司法鉴定机构和基层法律服务所等法律服务组织提供调解服务。
鼓励事项
-/
def check_9f21feb486e4_35 : Rule := ⟨.encourage, "", none, "律师事务所、司法鉴定机构和基层法律服务所等法律服务组织提供调解服务"⟩
theorem rule_9f21feb486e4_35 (e : Evidence) (c : Claim) :
    review check_9f21feb486e4_35 e c = .matchesText ↔ applies check_9f21feb486e4_35 e c :=
  matches_iff check_9f21feb486e4_35 e c
example : tests check_9f21feb486e4_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第四十七条（节选）　鼓励和支持优秀人民调解员、法律专家和法律服务工作者等依托相应调解组织设立个人调解工作室。
鼓励与支持事项
-/
def check_9f21feb486e4_47 : Rule := ⟨.both, "", none, "优秀人民调解员、法律专家和法律服务工作者等依托相应调解组织设立个人调解工作室"⟩
theorem rule_9f21feb486e4_47 (e : Evidence) (c : Claim) :
    review check_9f21feb486e4_47 e c = .matchesText ↔ applies check_9f21feb486e4_47 e c :=
  matches_iff check_9f21feb486e4_47 e c
example : tests check_9f21feb486e4_47 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第四十九条（节选）　鼓励基层人民法院在纠纷易发多发的行业、区域设立巡回办案点或者社区法官工作联系点。
鼓励事项
-/
def check_9f21feb486e4_49 : Rule := ⟨.encourage, "", none, "基层人民法院在纠纷易发多发的行业、区域设立巡回办案点或者社区法官工作联系点"⟩
theorem rule_9f21feb486e4_49 (e : Evidence) (c : Claim) :
    review check_9f21feb486e4_49 e c = .matchesText ↔ applies check_9f21feb486e4_49 e c :=
  matches_iff check_9f21feb486e4_49 e c
example : tests check_9f21feb486e4_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十三条（节选）　鼓励生产、使用低挥发性有机物含量的原料和产品。
鼓励事项
-/
def check_451fcd34a361_43 : Rule := ⟨.encourage, "", none, "生产、使用低挥发性有机物含量的原料和产品"⟩
theorem rule_451fcd34a361_43 (e : Evidence) (c : Claim) :
    review check_451fcd34a361_43 e c = .matchesText ↔ applies check_451fcd34a361_43 e c :=
  matches_iff check_451fcd34a361_43 e c
example : tests check_451fcd34a361_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十九条（节选）　鼓励社会组织和个人向见义勇为基金会或者工作协会、见义勇为人员进行捐赠或者捐助。
鼓励事项
-/
def check_0f8ef197873c_29 : Rule := ⟨.encourage, "", none, "社会组织和个人向见义勇为基金会或者工作协会、见义勇为人员进行捐赠或者捐助"⟩
theorem rule_0f8ef197873c_29 (e : Evidence) (c : Claim) :
    review check_0f8ef197873c_29 e c = .matchesText ↔ applies check_0f8ef197873c_29 e c :=
  matches_iff check_0f8ef197873c_29 e c
example : tests check_0f8ef197873c_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第十二条（节选）　鼓励和支持用人单位为职工提供三周岁以下婴幼儿专门照护服务场所。
鼓励与支持事项
-/
def check_6c1afcf18f76_12 : Rule := ⟨.both, "", none, "用人单位为职工提供三周岁以下婴幼儿专门照护服务场所"⟩
theorem rule_6c1afcf18f76_12 (e : Evidence) (c : Claim) :
    review check_6c1afcf18f76_12 e c = .matchesText ↔ applies check_6c1afcf18f76_12 e c :=
  matches_iff check_6c1afcf18f76_12 e c
example : tests check_6c1afcf18f76_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第七条（节选）　支持和鼓励社会组织为妇女提供专业化、个性化服务。
鼓励与支持事项
-/
def check_6b6067f62677_7 : Rule := ⟨.both, "", none, "社会组织为妇女提供专业化、个性化服务"⟩
theorem rule_6b6067f62677_7 (e : Evidence) (c : Claim) :
    review check_6b6067f62677_7 e c = .matchesText ↔ applies check_6b6067f62677_7 e c :=
  matches_iff check_6b6067f62677_7 e c
example : tests check_6b6067f62677_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十二条（节选）　鼓励台湾同胞投资综合实验区、台商投资区、台湾农民创业园、高新技术产业园区等。
鼓励事项
-/
def check_c72ec35c080a_12 : Rule := ⟨.encourage, "", none, "台湾同胞投资综合实验区、台商投资区、台湾农民创业园、高新技术产业园区等"⟩
theorem rule_c72ec35c080a_12 (e : Evidence) (c : Claim) :
    review check_c72ec35c080a_12 e c = .matchesText ↔ applies check_c72ec35c080a_12 e c :=
  matches_iff check_c72ec35c080a_12 e c
example : tests check_c72ec35c080a_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十八条（节选）　鼓励编制城市设计。
鼓励事项
-/
def check_8bb9819fece5_18 : Rule := ⟨.encourage, "", none, "编制城市设计"⟩
theorem rule_8bb9819fece5_18 (e : Evidence) (c : Claim) :
    review check_8bb9819fece5_18 e c = .matchesText ↔ applies check_8bb9819fece5_18 e c :=
  matches_iff check_8bb9819fece5_18 e c
example : tests check_8bb9819fece5_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十九条（节选）　鼓励开展婴幼儿早期教育和智能开发科学研究。
鼓励事项
-/
def check_66e0ce365311_19 : Rule := ⟨.encourage, "", none, "开展婴幼儿早期教育和智能开发科学研究"⟩
theorem rule_66e0ce365311_19 (e : Evidence) (c : Claim) :
    review check_66e0ce365311_19 e c = .matchesText ↔ applies check_66e0ce365311_19 e c :=
  matches_iff check_66e0ce365311_19 e c
example : tests check_66e0ce365311_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第二十四条（节选）　鼓励发展远洋捕捞。
鼓励事项
-/
def check_8324ad2d5752_24 : Rule := ⟨.encourage, "", none, "发展远洋捕捞"⟩
theorem rule_8324ad2d5752_24 (e : Evidence) (c : Claim) :
    review check_8324ad2d5752_24 e c = .matchesText ↔ applies check_8324ad2d5752_24 e c :=
  matches_iff check_8324ad2d5752_24 e c
example : tests check_8324ad2d5752_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十八条（节选）　鼓励企业、事业单位向社会开放其停车场和停车泊位。
鼓励事项
-/
def check_cfc84faa2a5f_28 : Rule := ⟨.encourage, "", none, "企业、事业单位向社会开放其停车场和停车泊位"⟩
theorem rule_cfc84faa2a5f_28 (e : Evidence) (c : Claim) :
    review check_cfc84faa2a5f_28 e c = .matchesText ↔ applies check_cfc84faa2a5f_28 e c :=
  matches_iff check_cfc84faa2a5f_28 e c
example : tests check_cfc84faa2a5f_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十六条（节选）　鼓励和支持高等院校、职业技术学校、培训机构等开展家庭教育指导人才培训。
鼓励与支持事项
-/
def check_a6192947366f_36 : Rule := ⟨.both, "", none, "高等院校、职业技术学校、培训机构等开展家庭教育指导人才培训"⟩
theorem rule_a6192947366f_36 (e : Evidence) (c : Claim) :
    review check_a6192947366f_36 e c = .matchesText ↔ applies check_a6192947366f_36 e c :=
  matches_iff check_a6192947366f_36 e c
example : tests check_a6192947366f_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十七条（节选）　鼓励单位、个人向家庭教育基金会、家庭教育基金以及其他家庭教育社会组织捐赠。
鼓励事项
-/
def check_a6192947366f_37 : Rule := ⟨.encourage, "", none, "单位、个人向家庭教育基金会、家庭教育基金以及其他家庭教育社会组织捐赠"⟩
theorem rule_a6192947366f_37 (e : Evidence) (c : Claim) :
    review check_a6192947366f_37 e c = .matchesText ↔ applies check_a6192947366f_37 e c :=
  matches_iff check_a6192947366f_37 e c
example : tests check_a6192947366f_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十三条（节选）　鼓励普通高等学校毕业生应征入伍。
鼓励事项
-/
def check_39a786f2b6fd_23 : Rule := ⟨.encourage, "", none, "普通高等学校毕业生应征入伍"⟩
theorem rule_39a786f2b6fd_23 (e : Evidence) (c : Claim) :
    review check_39a786f2b6fd_23 e c = .matchesText ↔ applies check_39a786f2b6fd_23 e c :=
  matches_iff check_39a786f2b6fd_23 e c
example : tests check_39a786f2b6fd_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第七条（节选）　鼓励通信运营商、广告发布者、互联网信息服务提供者向社会免费发布志愿服务公益宣传信息。
鼓励事项
-/
def check_6a930fcade2b_7 : Rule := ⟨.encourage, "", none, "通信运营商、广告发布者、互联网信息服务提供者向社会免费发布志愿服务公益宣传信息"⟩
theorem rule_6a930fcade2b_7 (e : Evidence) (c : Claim) :
    review check_6a930fcade2b_7 e c = .matchesText ↔ applies check_6a930fcade2b_7 e c :=
  matches_iff check_6a930fcade2b_7 e c
example : tests check_6a930fcade2b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第十六条（节选）　鼓励志愿服务组织、志愿者到革命老区、少数民族地区、欠发达地区开展志愿服务活动。
鼓励事项
-/
def check_6a930fcade2b_16 : Rule := ⟨.encourage, "", none, "志愿服务组织、志愿者到革命老区、少数民族地区、欠发达地区开展志愿服务活动"⟩
theorem rule_6a930fcade2b_16 (e : Evidence) (c : Claim) :
    review check_6a930fcade2b_16 e c = .matchesText ↔ applies check_6a930fcade2b_16 e c :=
  matches_iff check_6a930fcade2b_16 e c
example : tests check_6a930fcade2b_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第二十五条（节选）　鼓励自然人、法人和非法人组织对志愿服务组织和志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_6a930fcade2b_25 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织对志愿服务组织和志愿服务活动进行捐赠、资助"⟩
theorem rule_6a930fcade2b_25 (e : Evidence) (c : Claim) :
    review check_6a930fcade2b_25 e c = .matchesText ↔ applies check_6a930fcade2b_25 e c :=
  matches_iff check_6a930fcade2b_25 e c
example : tests check_6a930fcade2b_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十四条（节选）　鼓励对优秀志愿者和优秀志愿服务组织予以表彰、奖励。
鼓励事项
-/
def check_6a930fcade2b_34 : Rule := ⟨.encourage, "", none, "对优秀志愿者和优秀志愿服务组织予以表彰、奖励"⟩
theorem rule_6a930fcade2b_34 (e : Evidence) (c : Claim) :
    review check_6a930fcade2b_34 e c = .matchesText ↔ applies check_6a930fcade2b_34 e c :=
  matches_iff check_6a930fcade2b_34 e c
example : tests check_6a930fcade2b_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十九条（节选）　鼓励商业银行、会计师事务所、律师事务所等专业机构为志愿服务组织免费提供资金证明、审计、法律咨询等服务。
鼓励事项
-/
def check_6a930fcade2b_39 : Rule := ⟨.encourage, "", none, "商业银行、会计师事务所、律师事务所等专业机构为志愿服务组织免费提供资金证明、审计、法律咨询等服务"⟩
theorem rule_6a930fcade2b_39 (e : Evidence) (c : Claim) :
    review check_6a930fcade2b_39 e c = .matchesText ↔ applies check_6a930fcade2b_39 e c :=
  matches_iff check_6a930fcade2b_39 e c
example : tests check_6a930fcade2b_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十一条（节选）　鼓励建立商业保险、风险基金等多种形式相结合的房屋使用安全风险管理机制。
鼓励事项
-/
def check_acc8978a5a84_51 : Rule := ⟨.encourage, "", none, "建立商业保险、风险基金等多种形式相结合的房屋使用安全风险管理机制"⟩
theorem rule_acc8978a5a84_51 (e : Evidence) (c : Claim) :
    review check_acc8978a5a84_51 e c = .matchesText ↔ applies check_acc8978a5a84_51 e c :=
  matches_iff check_acc8978a5a84_51 e c
example : tests check_acc8978a5a84_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第八条（节选）　鼓励和支持学生及其家长、社会组织、社会公众依法有序参与教育督导活动。
鼓励与支持事项
-/
def check_96bc2f7f8a28_8 : Rule := ⟨.both, "", none, "学生及其家长、社会组织、社会公众依法有序参与教育督导活动"⟩
theorem rule_96bc2f7f8a28_8 (e : Evidence) (c : Claim) :
    review check_96bc2f7f8a28_8 e c = .matchesText ↔ applies check_96bc2f7f8a28_8 e c :=
  matches_iff check_96bc2f7f8a28_8 e c
example : tests check_96bc2f7f8a28_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第二十二条（节选）　鼓励依法开发海洋旅游资源。
鼓励事项
-/
def check_50df47bf24e8_22 : Rule := ⟨.encourage, "", none, "依法开发海洋旅游资源"⟩
theorem rule_50df47bf24e8_22 (e : Evidence) (c : Claim) :
    review check_50df47bf24e8_22 e c = .matchesText ↔ applies check_50df47bf24e8_22 e c :=
  matches_iff check_50df47bf24e8_22 e c
example : tests check_50df47bf24e8_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第二十八条（节选）　鼓励符合资质条件的旅游运输企业申请跨区域旅游包车运营。
鼓励事项
-/
def check_50df47bf24e8_28 : Rule := ⟨.encourage, "", none, "符合资质条件的旅游运输企业申请跨区域旅游包车运营"⟩
theorem rule_50df47bf24e8_28 (e : Evidence) (c : Claim) :
    review check_50df47bf24e8_28 e c = .matchesText ↔ applies check_50df47bf24e8_28 e c :=
  matches_iff check_50df47bf24e8_28 e c
example : tests check_50df47bf24e8_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十条（节选）　鼓励医疗机构、医务人员、相关社会组织等开展未成年人健康科普活动。
鼓励事项
-/
def check_db4030f7699c_30 : Rule := ⟨.encourage, "", none, "医疗机构、医务人员、相关社会组织等开展未成年人健康科普活动"⟩
theorem rule_db4030f7699c_30 (e : Evidence) (c : Claim) :
    review check_db4030f7699c_30 e c = .matchesText ↔ applies check_db4030f7699c_30 e c :=
  matches_iff check_db4030f7699c_30 e c
example : tests check_db4030f7699c_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十二条（节选）　支持共产主义青年团、妇女联合会、残疾人联合会等群团组织和社会工作服务机构、志愿服务组织等社会组织对流动未成年人、留守未成年人、困境未成年人开展心理、情感、行为和安全自护的指导服务。
支持事项
-/
def check_db4030f7699c_32 : Rule := ⟨.support, "", none, "共产主义青年团、妇女联合会、残疾人联合会等群团组织和社会工作服务机构、志愿服务组织等社会组织对流动未成年人、留守未成年人、困境未成年人开展心理、情感、行为和安全自护的指导服务"⟩
theorem rule_db4030f7699c_32 (e : Evidence) (c : Claim) :
    review check_db4030f7699c_32 e c = .matchesText ↔ applies check_db4030f7699c_32 e c :=
  matches_iff check_db4030f7699c_32 e c
example : tests check_db4030f7699c_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第十九条（节选）　支持民营经济组织通过产权交易、并购重组等方式盘活自身存量资产。
支持事项
-/
def check_7598e0f34fdd_19 : Rule := ⟨.support, "", none, "民营经济组织通过产权交易、并购重组等方式盘活自身存量资产"⟩
theorem rule_7598e0f34fdd_19 (e : Evidence) (c : Claim) :
    review check_7598e0f34fdd_19 e c = .matchesText ↔ applies check_7598e0f34fdd_19 e c :=
  matches_iff check_7598e0f34fdd_19 e c
example : tests check_7598e0f34fdd_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第五十条（节选）　鼓励民营经济组织以独资、合资、合作等方式依法参与举办高等教育、职业教育。
鼓励事项
-/
def check_7598e0f34fdd_50 : Rule := ⟨.encourage, "", none, "民营经济组织以独资、合资、合作等方式依法参与举办高等教育、职业教育"⟩
theorem rule_7598e0f34fdd_50 (e : Evidence) (c : Claim) :
    review check_7598e0f34fdd_50 e c = .matchesText ↔ applies check_7598e0f34fdd_50 e c :=
  matches_iff check_7598e0f34fdd_50 e c
example : tests check_7598e0f34fdd_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第五十五条（节选）　支持仲裁机构、商事调解组织、律师事务所、公证机构等为民营经济组织提供调解服务。
支持事项
-/
def check_7598e0f34fdd_55 : Rule := ⟨.support, "", none, "仲裁机构、商事调解组织、律师事务所、公证机构等为民营经济组织提供调解服务"⟩
theorem rule_7598e0f34fdd_55 (e : Evidence) (c : Claim) :
    review check_7598e0f34fdd_55 e c = .matchesText ↔ applies check_7598e0f34fdd_55 e c :=
  matches_iff check_7598e0f34fdd_55 e c
example : tests check_7598e0f34fdd_55 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第二十四条（节选）　鼓励、支持对具有历史、文化价值的水利工程加强管理和保护。
鼓励与支持事项
-/
def check_9d12f80c5e90_24 : Rule := ⟨.both, "", none, "对具有历史、文化价值的水利工程加强管理和保护"⟩
theorem rule_9d12f80c5e90_24 (e : Evidence) (c : Claim) :
    review check_9d12f80c5e90_24 e c = .matchesText ↔ applies check_9d12f80c5e90_24 e c :=
  matches_iff check_9d12f80c5e90_24 e c
example : tests check_9d12f80c5e90_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第七条（节选）　鼓励和支持高等院校、科研单位、社会团体开展水土保持人才培养、科学研究、试验示范、成果推广和技术服务。
鼓励与支持事项
-/
def check_2b2492101078_7 : Rule := ⟨.both, "", none, "高等院校、科研单位、社会团体开展水土保持人才培养、科学研究、试验示范、成果推广和技术服务"⟩
theorem rule_2b2492101078_7 (e : Evidence) (c : Claim) :
    review check_2b2492101078_7 e c = .matchesText ↔ applies check_2b2492101078_7 e c :=
  matches_iff check_2b2492101078_7 e c
example : tests check_2b2492101078_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第八条（节选）　鼓励和支持水生态修复、藻类防控、氮磷控制、废水深度处理等水污染防治的科学技术研究和先进适用技术的推广应用。
鼓励与支持事项
-/
def check_b68f96ee18c7_8 : Rule := ⟨.both, "", none, "水生态修复、藻类防控、氮磷控制、废水深度处理等水污染防治的科学技术研究和先进适用技术的推广应用"⟩
theorem rule_b68f96ee18c7_8 (e : Evidence) (c : Claim) :
    review check_b68f96ee18c7_8 e c = .matchesText ↔ applies check_b68f96ee18c7_8 e c :=
  matches_iff check_b68f96ee18c7_8 e c
example : tests check_b68f96ee18c7_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第三十九条（节选）　鼓励城乡居民使用节水设备、器具。
鼓励事项
-/
def check_2cd644869775_39 : Rule := ⟨.encourage, "", none, "城乡居民使用节水设备、器具"⟩
theorem rule_2cd644869775_39 (e : Evidence) (c : Claim) :
    review check_2cd644869775_39 e c = .matchesText ↔ applies check_2cd644869775_39 e c :=
  matches_iff check_2cd644869775_39 e c
example : tests check_2cd644869775_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十三条（节选）　鼓励建设景观优美、具有休闲旅游与公众游憩功能、集生态保护与旅游开发为一体的海湾和海岸带。
鼓励事项
-/
def check_f2574a4b8563_33 : Rule := ⟨.encourage, "", none, "建设景观优美、具有休闲旅游与公众游憩功能、集生态保护与旅游开发为一体的海湾和海岸带"⟩
theorem rule_f2574a4b8563_33 (e : Evidence) (c : Claim) :
    review check_f2574a4b8563_33 e c = .matchesText ↔ applies check_f2574a4b8563_33 e c :=
  matches_iff check_f2574a4b8563_33 e c
example : tests check_f2574a4b8563_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第八条（节选）　鼓励和支持企业等各类市场主体参与海洋经济领域投资建设和运营。
鼓励与支持事项
-/
def check_94ce44fbded7_8 : Rule := ⟨.both, "", none, "企业等各类市场主体参与海洋经济领域投资建设和运营"⟩
theorem rule_94ce44fbded7_8 (e : Evidence) (c : Claim) :
    review check_94ce44fbded7_8 e c = .matchesText ↔ applies check_94ce44fbded7_8 e c :=
  matches_iff check_94ce44fbded7_8 e c
example : tests check_94ce44fbded7_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第二十二条（节选）　鼓励涉海企业、高等学校、科研机构单独或者合作建立各类海洋产业科技创新平台。
鼓励事项
-/
def check_94ce44fbded7_22 : Rule := ⟨.encourage, "", none, "涉海企业、高等学校、科研机构单独或者合作建立各类海洋产业科技创新平台"⟩
theorem rule_94ce44fbded7_22 (e : Evidence) (c : Claim) :
    review check_94ce44fbded7_22 e c = .matchesText ↔ applies check_94ce44fbded7_22 e c :=
  matches_iff check_94ce44fbded7_22 e c
example : tests check_94ce44fbded7_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第五十一条（节选）　支持符合条件的海洋工程装备企业、大型船舶企业依法设立财务公司、金融租赁公司、科技小额贷款公司等。
支持事项
-/
def check_94ce44fbded7_51 : Rule := ⟨.support, "", some "符合条件的", "海洋工程装备企业、大型船舶企业依法设立财务公司、金融租赁公司、科技小额贷款公司等"⟩
theorem rule_94ce44fbded7_51 (e : Evidence) (c : Claim) :
    review check_94ce44fbded7_51 e c = .matchesText ↔ applies check_94ce44fbded7_51 e c :=
  matches_iff check_94ce44fbded7_51 e c
example : tests check_94ce44fbded7_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第五十二条（节选）　支持符合条件的发展海洋经济的企业发行债券、上市融资和再融资。
支持事项
-/
def check_94ce44fbded7_52 : Rule := ⟨.support, "", some "符合条件的", "发展海洋经济的企业发行债券、上市融资和再融资"⟩
theorem rule_94ce44fbded7_52 (e : Evidence) (c : Claim) :
    review check_94ce44fbded7_52 e c = .matchesText ↔ applies check_94ce44fbded7_52 e c :=
  matches_iff check_94ce44fbded7_52 e c
example : tests check_94ce44fbded7_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第七条（节选）　鼓励、支持社会力量开展消防志愿服务等公益活动。
鼓励与支持事项
-/
def check_ef8e53219b83_7 : Rule := ⟨.both, "", none, "社会力量开展消防志愿服务等公益活动"⟩
theorem rule_ef8e53219b83_7 (e : Evidence) (c : Claim) :
    review check_ef8e53219b83_7 e c = .matchesText ↔ applies check_ef8e53219b83_7 e c :=
  matches_iff check_ef8e53219b83_7 e c
example : tests check_ef8e53219b83_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四十三条（节选）　鼓励和支持所在地村（居）民委员会建立志愿消防队。
鼓励与支持事项
-/
def check_ef8e53219b83_43 : Rule := ⟨.both, "", none, "所在地村（居）民委员会建立志愿消防队"⟩
theorem rule_ef8e53219b83_43 (e : Evidence) (c : Claim) :
    review check_ef8e53219b83_43 e c = .matchesText ↔ applies check_ef8e53219b83_43 e c :=
  matches_iff check_ef8e53219b83_43 e c
example : tests check_ef8e53219b83_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第七条（节选）　鼓励社会组织和个人以捐赠、捐资、志愿服务等方式参与生态公益林的建设和保护。
鼓励事项
-/
def check_f4396bc09c9d_7 : Rule := ⟨.encourage, "", none, "社会组织和个人以捐赠、捐资、志愿服务等方式参与生态公益林的建设和保护"⟩
theorem rule_f4396bc09c9d_7 (e : Evidence) (c : Claim) :
    review check_f4396bc09c9d_7 e c = .matchesText ↔ applies check_f4396bc09c9d_7 e c :=
  matches_iff check_f4396bc09c9d_7 e c
example : tests check_f4396bc09c9d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第三十八条（节选）　县级以上地方人民政府鼓励排放污染物的企业事业单位和其他生产经营者持续削减污染物排放总量。
鼓励事项
-/
def check_476cf185ee3b_38 : Rule := ⟨.encourage, "县级以上地方人民政府", none, "排放污染物的企业事业单位和其他生产经营者持续削减污染物排放总量"⟩
theorem rule_476cf185ee3b_38 (e : Evidence) (c : Claim) :
    review check_476cf185ee3b_38 e c = .matchesText ↔ applies check_476cf185ee3b_38 e c :=
  matches_iff check_476cf185ee3b_38 e c
example : tests check_476cf185ee3b_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第二十七条（节选）　支持有条件的地方设立知识产权司法协同中心。
支持事项
-/
def check_1a181ee11d8c_27 : Rule := ⟨.support, "", some "有条件的", "地方设立知识产权司法协同中心"⟩
theorem rule_1a181ee11d8c_27 (e : Evidence) (c : Claim) :
    review check_1a181ee11d8c_27 e c = .matchesText ↔ applies check_1a181ee11d8c_27 e c :=
  matches_iff check_1a181ee11d8c_27 e c
example : tests check_1a181ee11d8c_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第二十八条（节选）　鼓励自然人、法人和非法人组织在交易、投资、合作等市场活动中作出未侵犯他人知识产权的书面承诺。
鼓励事项
-/
def check_1a181ee11d8c_28 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织在交易、投资、合作等市场活动中作出未侵犯他人知识产权的书面承诺"⟩
theorem rule_1a181ee11d8c_28 (e : Evidence) (c : Claim) :
    review check_1a181ee11d8c_28 e c = .matchesText ↔ applies check_1a181ee11d8c_28 e c :=
  matches_iff check_1a181ee11d8c_28 e c
example : tests check_1a181ee11d8c_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第三十六条（节选）　鼓励企业、高等院校、科研机构等在企业战略规划、金融投资、生产经营、产品研发中运用专利导航成果。
鼓励事项
-/
def check_1a181ee11d8c_36 : Rule := ⟨.encourage, "", none, "企业、高等院校、科研机构等在企业战略规划、金融投资、生产经营、产品研发中运用专利导航成果"⟩
theorem rule_1a181ee11d8c_36 (e : Evidence) (c : Claim) :
    review check_1a181ee11d8c_36 e c = .matchesText ↔ applies check_1a181ee11d8c_36 e c :=
  matches_iff check_1a181ee11d8c_36 e c
example : tests check_1a181ee11d8c_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第四十四条（节选）　鼓励自由贸易试验区在知识产权培育创造、转化运用、保护机制、公共服务、涉外维权等方面开展探索创新。
鼓励事项
-/
def check_1a181ee11d8c_44 : Rule := ⟨.encourage, "", none, "自由贸易试验区在知识产权培育创造、转化运用、保护机制、公共服务、涉外维权等方面开展探索创新"⟩
theorem rule_1a181ee11d8c_44 (e : Evidence) (c : Claim) :
    review check_1a181ee11d8c_44 e c = .matchesText ↔ applies check_1a181ee11d8c_44 e c :=
  matches_iff check_1a181ee11d8c_44 e c
example : tests check_1a181ee11d8c_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第四十七条（节选）　鼓励当事人运用仲裁方式解决知识产权纠纷。
鼓励事项
-/
def check_1a181ee11d8c_47 : Rule := ⟨.encourage, "", none, "当事人运用仲裁方式解决知识产权纠纷"⟩
theorem rule_1a181ee11d8c_47 (e : Evidence) (c : Claim) :
    review check_1a181ee11d8c_47 e c = .matchesText ↔ applies check_1a181ee11d8c_47 e c :=
  matches_iff check_1a181ee11d8c_47 e c
example : tests check_1a181ee11d8c_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三十六条（节选）　鼓励信用服务机构主动向省社会信用综合管理部门提供登记信息、业务开展信息等。
鼓励事项
-/
def check_57dff31da651_36 : Rule := ⟨.encourage, "", none, "信用服务机构主动向省社会信用综合管理部门提供登记信息、业务开展信息等"⟩
theorem rule_57dff31da651_36 (e : Evidence) (c : Claim) :
    review check_57dff31da651_36 e c = .matchesText ↔ applies check_57dff31da651_36 e c :=
  matches_iff check_57dff31da651_36 e c
example : tests check_57dff31da651_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二十二条（节选）　鼓励公民、法人和其他组织捐赠财产资助社会科学普及事业；
鼓励事项
-/
def check_aa9f8bfcad5f_22 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织捐赠财产资助社会科学普及事业"⟩
theorem rule_aa9f8bfcad5f_22 (e : Evidence) (c : Claim) :
    review check_aa9f8bfcad5f_22 e c = .matchesText ↔ applies check_aa9f8bfcad5f_22 e c :=
  matches_iff check_aa9f8bfcad5f_22 e c
example : tests check_aa9f8bfcad5f_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第十七条（节选）　鼓励和支持社会志愿者、老年科技工作者发挥自身专长开展科普活动。
鼓励与支持事项
-/
def check_d253e906b541_17 : Rule := ⟨.both, "", none, "社会志愿者、老年科技工作者发挥自身专长开展科普活动"⟩
theorem rule_d253e906b541_17 (e : Evidence) (c : Claim) :
    review check_d253e906b541_17 e c = .matchesText ↔ applies check_d253e906b541_17 e c :=
  matches_iff check_d253e906b541_17 e c
example : tests check_d253e906b541_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第二十四条（节选）　鼓励多渠道筹措资金开展多种形式的科普活动。
鼓励事项
-/
def check_d253e906b541_24 : Rule := ⟨.encourage, "", none, "多渠道筹措资金开展多种形式的科普活动"⟩
theorem rule_d253e906b541_24 (e : Evidence) (c : Claim) :
    review check_d253e906b541_24 e c = .matchesText ↔ applies check_d253e906b541_24 e c :=
  matches_iff check_d253e906b541_24 e c
example : tests check_d253e906b541_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十五条（节选）　鼓励企业自建或者与科学技术研究开发机构、高等学校合作建设科学技术创新平台。
鼓励事项
-/
def check_4463078aba46_15 : Rule := ⟨.encourage, "", none, "企业自建或者与科学技术研究开发机构、高等学校合作建设科学技术创新平台"⟩
theorem rule_4463078aba46_15 (e : Evidence) (c : Claim) :
    review check_4463078aba46_15 e c = .matchesText ↔ applies check_4463078aba46_15 e c :=
  matches_iff check_4463078aba46_15 e c
example : tests check_4463078aba46_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十六条（节选）　鼓励企业与科学技术研究开发机构、高等学校建立产业技术创新战略联盟。
鼓励事项
-/
def check_4463078aba46_16 : Rule := ⟨.encourage, "", none, "企业与科学技术研究开发机构、高等学校建立产业技术创新战略联盟"⟩
theorem rule_4463078aba46_16 (e : Evidence) (c : Claim) :
    review check_4463078aba46_16 e c = .matchesText ↔ applies check_4463078aba46_16 e c :=
  matches_iff check_4463078aba46_16 e c
example : tests check_4463078aba46_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第二十七条（节选）　鼓励国外、省外科学技术研究开发机构、高等学校、企业在本省设立研究开发机构。
鼓励事项
-/
def check_4463078aba46_27 : Rule := ⟨.encourage, "", none, "国外、省外科学技术研究开发机构、高等学校、企业在本省设立研究开发机构"⟩
theorem rule_4463078aba46_27 (e : Evidence) (c : Claim) :
    review check_4463078aba46_27 e c = .matchesText ↔ applies check_4463078aba46_27 e c :=
  matches_iff check_4463078aba46_27 e c
example : tests check_4463078aba46_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第二十八条（节选）　鼓励社会力量依法创办科学技术研究开发机构。
鼓励事项
-/
def check_4463078aba46_28 : Rule := ⟨.encourage, "", none, "社会力量依法创办科学技术研究开发机构"⟩
theorem rule_4463078aba46_28 (e : Evidence) (c : Claim) :
    review check_4463078aba46_28 e c = .matchesText ↔ applies check_4463078aba46_28 e c :=
  matches_iff check_4463078aba46_28 e c
example : tests check_4463078aba46_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第三十八条（节选）　鼓励科学技术人员自由探索、勇于承担风险。
鼓励事项
-/
def check_4463078aba46_38 : Rule := ⟨.encourage, "", none, "科学技术人员自由探索、勇于承担风险"⟩
theorem rule_4463078aba46_38 (e : Evidence) (c : Claim) :
    review check_4463078aba46_38 e c = .matchesText ↔ applies check_4463078aba46_38 e c :=
  matches_iff check_4463078aba46_38 e c
example : tests check_4463078aba46_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二十四条（节选）　鼓励单位和个人将收藏的可移动红色文化遗存捐赠或者出借给政府设立的收藏、研究机构。
鼓励事项
-/
def check_3e274fecfd86_24 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的可移动红色文化遗存捐赠或者出借给政府设立的收藏、研究机构"⟩
theorem rule_3e274fecfd86_24 (e : Evidence) (c : Claim) :
    review check_3e274fecfd86_24 e c = .matchesText ↔ applies check_3e274fecfd86_24 e c :=
  matches_iff check_3e274fecfd86_24 e c
example : tests check_3e274fecfd86_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第二十三条（节选）　鼓励节能服务机构为既有建筑绿色改造和运行提供合同能源管理服务。
鼓励事项
-/
def check_86fe564a3c5e_23 : Rule := ⟨.encourage, "", none, "节能服务机构为既有建筑绿色改造和运行提供合同能源管理服务"⟩
theorem rule_86fe564a3c5e_23 (e : Evidence) (c : Claim) :
    review check_86fe564a3c5e_23 e c = .matchesText ↔ applies check_86fe564a3c5e_23 e c :=
  matches_iff check_86fe564a3c5e_23 e c
example : tests check_86fe564a3c5e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第二十五条（节选）　鼓励发展超低能耗、近零能耗建筑。
鼓励事项
-/
def check_86fe564a3c5e_25 : Rule := ⟨.encourage, "", none, "发展超低能耗、近零能耗建筑"⟩
theorem rule_86fe564a3c5e_25 (e : Evidence) (c : Claim) :
    review check_86fe564a3c5e_25 e c = .matchesText ↔ applies check_86fe564a3c5e_25 e c :=
  matches_iff check_86fe564a3c5e_25 e c
example : tests check_86fe564a3c5e_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第二十七条（节选）　鼓励国家机关、学校、医院、大型商场、交通场站等单位在其建筑屋面安装分布式光伏发电系统。
鼓励事项
-/
def check_86fe564a3c5e_27 : Rule := ⟨.encourage, "", none, "国家机关、学校、医院、大型商场、交通场站等单位在其建筑屋面安装分布式光伏发电系统"⟩
theorem rule_86fe564a3c5e_27 (e : Evidence) (c : Claim) :
    review check_86fe564a3c5e_27 e c = .matchesText ↔ applies check_86fe564a3c5e_27 e c :=
  matches_iff check_86fe564a3c5e_27 e c
example : tests check_86fe564a3c5e_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十条（节选）　鼓励新建民用建筑的基础垫层、围墙、管井、管沟、挡土坡以及市政道路的路基垫层等工程部位使用再生建筑材料。
鼓励事项
-/
def check_86fe564a3c5e_30 : Rule := ⟨.encourage, "", none, "新建民用建筑的基础垫层、围墙、管井、管沟、挡土坡以及市政道路的路基垫层等工程部位使用再生建筑材料"⟩
theorem rule_86fe564a3c5e_30 (e : Evidence) (c : Claim) :
    review check_86fe564a3c5e_30 e c = .matchesText ↔ applies check_86fe564a3c5e_30 e c :=
  matches_iff check_86fe564a3c5e_30 e c
example : tests check_86fe564a3c5e_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十七条（节选）　鼓励高等院校开设绿色建筑相关课程。
鼓励事项
-/
def check_86fe564a3c5e_37 : Rule := ⟨.encourage, "", none, "高等院校开设绿色建筑相关课程"⟩
theorem rule_86fe564a3c5e_37 (e : Evidence) (c : Claim) :
    review check_86fe564a3c5e_37 e c = .matchesText ↔ applies check_86fe564a3c5e_37 e c :=
  matches_iff check_86fe564a3c5e_37 e c
example : tests check_86fe564a3c5e_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二十一条（节选）　支持老年人个人或者家庭成员自愿投保。
支持事项
-/
def check_852b3b54a213_21 : Rule := ⟨.support, "", none, "老年人个人或者家庭成员自愿投保"⟩
theorem rule_852b3b54a213_21 (e : Evidence) (c : Claim) :
    review check_852b3b54a213_21 e c = .matchesText ↔ applies check_852b3b54a213_21 e c :=
  matches_iff check_852b3b54a213_21 e c
example : tests check_852b3b54a213_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十九条（节选）　鼓励养老机构投保责任保险。
鼓励事项
-/
def check_852b3b54a213_49 : Rule := ⟨.encourage, "", none, "养老机构投保责任保险"⟩
theorem rule_852b3b54a213_49 (e : Evidence) (c : Claim) :
    review check_852b3b54a213_49 e c = .matchesText ↔ applies check_852b3b54a213_49 e c :=
  matches_iff check_852b3b54a213_49 e c
example : tests check_852b3b54a213_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十一条（节选）　鼓励老年人依法开展优良传统教育、关心下一代成长、传授文化科技知识、维护社会治安、调解民间纠纷、科技开发应用、咨询服务、生产经营、社会公益活动等。
鼓励事项
-/
def check_852b3b54a213_61 : Rule := ⟨.encourage, "", none, "老年人依法开展优良传统教育、关心下一代成长、传授文化科技知识、维护社会治安、调解民间纠纷、科技开发应用、咨询服务、生产经营、社会公益活动等"⟩
theorem rule_852b3b54a213_61 (e : Evidence) (c : Claim) :
    review check_852b3b54a213_61 e c = .matchesText ↔ applies check_852b3b54a213_61 e c :=
  matches_iff check_852b3b54a213_61 e c
example : tests check_852b3b54a213_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第十二条（节选）　鼓励社会各界参与海蚌资源增殖保护活动。
鼓励事项
-/
def check_fe853cffe6c2_12 : Rule := ⟨.encourage, "", none, "社会各界参与海蚌资源增殖保护活动"⟩
theorem rule_fe853cffe6c2_12 (e : Evidence) (c : Claim) :
    review check_fe853cffe6c2_12 e c = .matchesText ↔ applies check_fe853cffe6c2_12 e c :=
  matches_iff check_fe853cffe6c2_12 e c
example : tests check_fe853cffe6c2_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第七条（节选）　鼓励、支持闽台宗亲、乡亲、姻亲利用闽台关系档案开展寻根谒祖、族谱对接等活动。
鼓励与支持事项
-/
def check_ed8422b99659_7 : Rule := ⟨.both, "", none, "闽台宗亲、乡亲、姻亲利用闽台关系档案开展寻根谒祖、族谱对接等活动"⟩
theorem rule_ed8422b99659_7 (e : Evidence) (c : Claim) :
    review check_ed8422b99659_7 e c = .matchesText ↔ applies check_ed8422b99659_7 e c :=
  matches_iff check_ed8422b99659_7 e c
example : tests check_ed8422b99659_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第十三条（节选）　鼓励非国有收藏机构通过收集、整理、展示等方式积极参与闽台关系档案保护利用工作。
鼓励事项
-/
def check_ed8422b99659_13 : Rule := ⟨.encourage, "", none, "非国有收藏机构通过收集、整理、展示等方式积极参与闽台关系档案保护利用工作"⟩
theorem rule_ed8422b99659_13 (e : Evidence) (c : Claim) :
    review check_ed8422b99659_13 e c = .matchesText ↔ applies check_ed8422b99659_13 e c :=
  matches_iff check_ed8422b99659_13 e c
example : tests check_ed8422b99659_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第五十三条（节选）　支持检察机关以及法律规定的机关和有关组织对破坏闽江、九龙江流域生态环境和资源保护的案件提起公益诉讼。
支持事项
-/
def check_c69bb6a47609_53 : Rule := ⟨.support, "", none, "检察机关以及法律规定的机关和有关组织对破坏闽江、九龙江流域生态环境和资源保护的案件提起公益诉讼"⟩
theorem rule_c69bb6a47609_53 (e : Evidence) (c : Claim) :
    review check_c69bb6a47609_53 e c = .matchesText ↔ applies check_c69bb6a47609_53 e c :=
  matches_iff check_c69bb6a47609_53 e c
example : tests check_c69bb6a47609_53 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第六条（节选）　鼓励、支持境内外企业、其他组织和个人参与防洪减灾体系建设。
鼓励与支持事项
-/
def check_f0948cd3f72e_6 : Rule := ⟨.both, "", none, "境内外企业、其他组织和个人参与防洪减灾体系建设"⟩
theorem rule_f0948cd3f72e_6 (e : Evidence) (c : Claim) :
    review check_f0948cd3f72e_6 e c = .matchesText ↔ applies check_f0948cd3f72e_6 e c :=
  matches_iff check_f0948cd3f72e_6 e c
example : tests check_f0948cd3f72e_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第十四条（节选）　鼓励和支持先进地震监测技术的推广应用。
鼓励与支持事项
-/
def check_184ed64d7549_14 : Rule := ⟨.both, "", none, "先进地震监测技术的推广应用"⟩
theorem rule_184ed64d7549_14 (e : Evidence) (c : Claim) :
    review check_184ed64d7549_14 e c = .matchesText ↔ applies check_184ed64d7549_14 e c :=
  matches_iff check_184ed64d7549_14 e c
example : tests check_184ed64d7549_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第二十一条（节选）　鼓励和支持开展地震监测预报基础性工作。
鼓励与支持事项
-/
def check_184ed64d7549_21 : Rule := ⟨.both, "", none, "开展地震监测预报基础性工作"⟩
theorem rule_184ed64d7549_21 (e : Evidence) (c : Claim) :
    review check_184ed64d7549_21 e c = .matchesText ↔ applies check_184ed64d7549_21 e c :=
  matches_iff check_184ed64d7549_21 e c
example : tests check_184ed64d7549_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第三十二条（节选）　鼓励利用地震遗迹、学生素质教育基地、地震科研单位等场所建设防震减灾科普教育展馆。
鼓励事项
-/
def check_184ed64d7549_32 : Rule := ⟨.encourage, "", none, "利用地震遗迹、学生素质教育基地、地震科研单位等场所建设防震减灾科普教育展馆"⟩
theorem rule_184ed64d7549_32 (e : Evidence) (c : Claim) :
    review check_184ed64d7549_32 e c = .matchesText ↔ applies check_184ed64d7549_32 e c :=
  matches_iff check_184ed64d7549_32 e c
example : tests check_184ed64d7549_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第二十八条（节选）　鼓励和支持代表性传承人、保护单位参与学校开展的非物质文化遗产教育活动。
鼓励与支持事项
-/
def check_a7b32e078eb1_28 : Rule := ⟨.both, "", none, "代表性传承人、保护单位参与学校开展的非物质文化遗产教育活动"⟩
theorem rule_a7b32e078eb1_28 (e : Evidence) (c : Claim) :
    review check_a7b32e078eb1_28 e c = .matchesText ↔ applies check_a7b32e078eb1_28 e c :=
  matches_iff check_a7b32e078eb1_28 e c
example : tests check_a7b32e078eb1_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第三十五条（节选）　本省鼓励和支持食用农产品生产者申请无公害农产品、绿色食品、有机食品认证以及农产品地理标志登记。
鼓励与支持事项
-/
def check_13c31f72871c_35 : Rule := ⟨.both, "本省", none, "食用农产品生产者申请无公害农产品、绿色食品、有机食品认证以及农产品地理标志登记"⟩
theorem rule_13c31f72871c_35 (e : Evidence) (c : Claim) :
    review check_13c31f72871c_35 e c = .matchesText ↔ applies check_13c31f72871c_35 e c :=
  matches_iff check_13c31f72871c_35 e c
example : tests check_13c31f72871c_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第四十五条（节选）　鼓励食用农产品销售者采取附加标签、标示带、说明书等方式对未包装的食用农产品标注名称、产地、生产者、贮存条件等信息；
鼓励事项
-/
def check_13c31f72871c_45 : Rule := ⟨.encourage, "", none, "食用农产品销售者采取附加标签、标示带、说明书等方式对未包装的食用农产品标注名称、产地、生产者、贮存条件等信息"⟩
theorem rule_13c31f72871c_45 (e : Evidence) (c : Claim) :
    review check_13c31f72871c_45 e c = .matchesText ↔ applies check_13c31f72871c_45 e c :=
  matches_iff check_13c31f72871c_45 e c
example : tests check_13c31f72871c_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第二十一条（节选）　鼓励重大投资项目、各类基础设施建设吸纳农村劳动力参与。
鼓励事项
-/
def check_b5b6bf305be7_21 : Rule := ⟨.encourage, "", none, "重大投资项目、各类基础设施建设吸纳农村劳动力参与"⟩
theorem rule_b5b6bf305be7_21 (e : Evidence) (c : Claim) :
    review check_b5b6bf305be7_21 e c = .matchesText ↔ applies check_b5b6bf305be7_21 e c :=
  matches_iff check_b5b6bf305be7_21 e c
example : tests check_b5b6bf305be7_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
