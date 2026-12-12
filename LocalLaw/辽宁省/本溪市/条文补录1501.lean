import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十一条（节选）　鼓励和支持中小企业进入资本市场。
鼓励与支持事项
-/
def check_3f46e00aabba_11 : Rule := ⟨.both, "", none, "中小企业进入资本市场"⟩
theorem rule_3f46e00aabba_11 (e : Evidence) (c : Claim) :
    review check_3f46e00aabba_11 e c = .matchesText ↔ applies check_3f46e00aabba_11 e c :=
  matches_iff check_3f46e00aabba_11 e c
example : tests check_3f46e00aabba_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二十二条（节选）　支持各类商会、行业协会组织中小企业参加全国性或者区域性的商品展览展销推介活动。
支持事项
-/
def check_3f46e00aabba_22 : Rule := ⟨.support, "", none, "各类商会、行业协会组织中小企业参加全国性或者区域性的商品展览展销推介活动"⟩
theorem rule_3f46e00aabba_22 (e : Evidence) (c : Claim) :
    review check_3f46e00aabba_22 e c = .matchesText ↔ applies check_3f46e00aabba_22 e c :=
  matches_iff check_3f46e00aabba_22 e c
example : tests check_3f46e00aabba_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二十三条（节选）　支持中小企业与国内外大企业协作配套。
支持事项
-/
def check_3f46e00aabba_23 : Rule := ⟨.support, "", none, "中小企业与国内外大企业协作配套"⟩
theorem rule_3f46e00aabba_23 (e : Evidence) (c : Claim) :
    review check_3f46e00aabba_23 e c = .matchesText ↔ applies check_3f46e00aabba_23 e c :=
  matches_iff check_3f46e00aabba_23 e c
example : tests check_3f46e00aabba_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第二十三条（节选）　鼓励供热单位对管理范围内共用供热设施投保责任险。
鼓励事项
-/
def check_d01c37a854c2_23 : Rule := ⟨.encourage, "", none, "供热单位对管理范围内共用供热设施投保责任险"⟩
theorem rule_d01c37a854c2_23 (e : Evidence) (c : Claim) :
    review check_d01c37a854c2_23 e c = .matchesText ↔ applies check_d01c37a854c2_23 e c :=
  matches_iff check_d01c37a854c2_23 e c
example : tests check_d01c37a854c2_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第六条（节选）　鼓励社会资本参与公共交通建设、运营。
鼓励事项
-/
def check_85417078c8b3_6 : Rule := ⟨.encourage, "", none, "社会资本参与公共交通建设、运营"⟩
theorem rule_85417078c8b3_6 (e : Evidence) (c : Claim) :
    review check_85417078c8b3_6 e c = .matchesText ↔ applies check_85417078c8b3_6 e c :=
  matches_iff check_85417078c8b3_6 e c
example : tests check_85417078c8b3_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第四条（节选）　鼓励采用环保节能的新技术、新材料、新工艺。
鼓励事项
-/
def check_41179af19f2f_4 : Rule := ⟨.encourage, "", none, "采用环保节能的新技术、新材料、新工艺"⟩
theorem rule_41179af19f2f_4 (e : Evidence) (c : Claim) :
    review check_41179af19f2f_4 e c = .matchesText ↔ applies check_41179af19f2f_4 e c :=
  matches_iff check_41179af19f2f_4 e c
example : tests check_41179af19f2f_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第五条（节选）　鼓励单位和个人以投资、捐资、认养等形式参与城市绿化建设。
鼓励事项
-/
def check_ccc165c7283c_5 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐资、认养等形式参与城市绿化建设"⟩
theorem rule_ccc165c7283c_5 (e : Evidence) (c : Claim) :
    review check_ccc165c7283c_5 e c = .matchesText ↔ applies check_ccc165c7283c_5 e c :=
  matches_iff check_ccc165c7283c_5 e c
example : tests check_ccc165c7283c_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十九条（节选）　鼓励和支持幼儿园、特教学校、康复（福利）机构及社会力量和家庭开展残疾儿童学前教育。
鼓励与支持事项
-/
def check_c08150552c65_19 : Rule := ⟨.both, "", none, "幼儿园、特教学校、康复（福利）机构及社会力量和家庭开展残疾儿童学前教育"⟩
theorem rule_c08150552c65_19 (e : Evidence) (c : Claim) :
    review check_c08150552c65_19 e c = .matchesText ↔ applies check_c08150552c65_19 e c :=
  matches_iff check_c08150552c65_19 e c
example : tests check_c08150552c65_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第三十一条（节选）　鼓励有关专家、学者义务培养和扶持残疾人人才。
鼓励事项
-/
def check_c08150552c65_31 : Rule := ⟨.encourage, "", none, "有关专家、学者义务培养和扶持残疾人人才"⟩
theorem rule_c08150552c65_31 (e : Evidence) (c : Claim) :
    review check_c08150552c65_31 e c = .matchesText ↔ applies check_c08150552c65_31 e c :=
  matches_iff check_c08150552c65_31 e c
example : tests check_c08150552c65_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第七条（节选）　鼓励和支持气象灾害防御的科学技术研究。
鼓励与支持事项
-/
def check_85c3ef75d930_7 : Rule := ⟨.both, "", none, "气象灾害防御的科学技术研究"⟩
theorem rule_85c3ef75d930_7 (e : Evidence) (c : Claim) :
    review check_85c3ef75d930_7 e c = .matchesText ↔ applies check_85c3ef75d930_7 e c :=
  matches_iff check_85c3ef75d930_7 e c
example : tests check_85c3ef75d930_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第八条（节选）　鼓励公民、法人和社会组织依法参加气象灾害防御志愿服务活动。
鼓励事项
-/
def check_85c3ef75d930_8 : Rule := ⟨.encourage, "", none, "公民、法人和社会组织依法参加气象灾害防御志愿服务活动"⟩
theorem rule_85c3ef75d930_8 (e : Evidence) (c : Claim) :
    review check_85c3ef75d930_8 e c = .matchesText ↔ applies check_85c3ef75d930_8 e c :=
  matches_iff check_85c3ef75d930_8 e c
example : tests check_85c3ef75d930_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第十三条（节选）　鼓励人民团体、企事业单位和其他社会组织运用微信、微视频、移动客户端等新技术新媒体开展法治宣传教育活动。
鼓励事项
-/
def check_8e2d0f0f9375_13 : Rule := ⟨.encourage, "", none, "人民团体、企事业单位和其他社会组织运用微信、微视频、移动客户端等新技术新媒体开展法治宣传教育活动"⟩
theorem rule_8e2d0f0f9375_13 (e : Evidence) (c : Claim) :
    review check_8e2d0f0f9375_13 e c = .matchesText ↔ applies check_8e2d0f0f9375_13 e c :=
  matches_iff check_8e2d0f0f9375_13 e c
example : tests check_8e2d0f0f9375_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第十六条（节选）　鼓励法官、检察官、行政执法人员、律师、法学专家学者、大专院校法律专业师生、基层法律服务工作者等开展普法志愿服务。
鼓励事项
-/
def check_8e2d0f0f9375_16 : Rule := ⟨.encourage, "", none, "法官、检察官、行政执法人员、律师、法学专家学者、大专院校法律专业师生、基层法律服务工作者等开展普法志愿服务"⟩
theorem rule_8e2d0f0f9375_16 (e : Evidence) (c : Claim) :
    review check_8e2d0f0f9375_16 e c = .matchesText ↔ applies check_8e2d0f0f9375_16 e c :=
  matches_iff check_8e2d0f0f9375_16 e c
example : tests check_8e2d0f0f9375_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十四条（节选）　鼓励社会各界开展世界地球日、环境日、气象日、低碳日以及全国节能、节水宣传周等主题活动。
鼓励事项
-/
def check_bc8565d3c73d_34 : Rule := ⟨.encourage, "", none, "社会各界开展世界地球日、环境日、气象日、低碳日以及全国节能、节水宣传周等主题活动"⟩
theorem rule_bc8565d3c73d_34 (e : Evidence) (c : Claim) :
    review check_bc8565d3c73d_34 e c = .matchesText ↔ applies check_bc8565d3c73d_34 e c :=
  matches_iff check_bc8565d3c73d_34 e c
example : tests check_bc8565d3c73d_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十五条（节选）　鼓励幼儿园开展生态文明养成教育。
鼓励事项
-/
def check_bc8565d3c73d_35 : Rule := ⟨.encourage, "", none, "幼儿园开展生态文明养成教育"⟩
theorem rule_bc8565d3c73d_35 (e : Evidence) (c : Claim) :
    review check_bc8565d3c73d_35 e c = .matchesText ↔ applies check_bc8565d3c73d_35 e c :=
  matches_iff check_bc8565d3c73d_35 e c
example : tests check_bc8565d3c73d_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十二条（节选）　鼓励市民参与制定《公民生态环境行为规范》。
鼓励事项
-/
def check_bc8565d3c73d_42 : Rule := ⟨.encourage, "", none, "市民参与制定《公民生态环境行为规范》"⟩
theorem rule_bc8565d3c73d_42 (e : Evidence) (c : Claim) :
    review check_bc8565d3c73d_42 e c = .matchesText ↔ applies check_bc8565d3c73d_42 e c :=
  matches_iff check_bc8565d3c73d_42 e c
example : tests check_bc8565d3c73d_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十一条（节选）　支持社会组织和个人到农村搞科学技术、资金、物资等相结合的集团性科学技术承包。
支持事项
-/
def check_01507dc4aa16_11 : Rule := ⟨.support, "", none, "社会组织和个人到农村搞科学技术、资金、物资等相结合的集团性科学技术承包"⟩
theorem rule_01507dc4aa16_11 (e : Evidence) (c : Claim) :
    review check_01507dc4aa16_11 e c = .matchesText ↔ applies check_01507dc4aa16_11 e c :=
  matches_iff check_01507dc4aa16_11 e c
example : tests check_01507dc4aa16_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第八条（节选）　鼓励组织和个人将收藏的红色物质资源捐赠或者出借给档案馆、博物馆、纪念馆、图书馆和地方志馆等收集、收藏、研究单位进行保管、展览和研究。
鼓励事项
-/
def check_1358dffe842e_8 : Rule := ⟨.encourage, "", none, "组织和个人将收藏的红色物质资源捐赠或者出借给档案馆、博物馆、纪念馆、图书馆和地方志馆等收集、收藏、研究单位进行保管、展览和研究"⟩
theorem rule_1358dffe842e_8 (e : Evidence) (c : Claim) :
    review check_1358dffe842e_8 e c = .matchesText ↔ applies check_1358dffe842e_8 e c :=
  matches_iff check_1358dffe842e_8 e c
example : tests check_1358dffe842e_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十九条（节选）　鼓励档案馆、博物馆、美术馆、图书馆以及其他组织和个人将其所有或者保管的红色物质资源向社会开放。
鼓励事项
-/
def check_1358dffe842e_19 : Rule := ⟨.encourage, "", none, "档案馆、博物馆、美术馆、图书馆以及其他组织和个人将其所有或者保管的红色物质资源向社会开放"⟩
theorem rule_1358dffe842e_19 (e : Evidence) (c : Claim) :
    review check_1358dffe842e_19 e c = .matchesText ↔ applies check_1358dffe842e_19 e c :=
  matches_iff check_1358dffe842e_19 e c
example : tests check_1358dffe842e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第二十二条（节选）　鼓励文艺工作者、文艺团体、演出经营单位和各类媒体开展东北抗联等红色主题文艺作品创作、展演展映展播等活动。
鼓励事项
-/
def check_1358dffe842e_22 : Rule := ⟨.encourage, "", none, "文艺工作者、文艺团体、演出经营单位和各类媒体开展东北抗联等红色主题文艺作品创作、展演展映展播等活动"⟩
theorem rule_1358dffe842e_22 (e : Evidence) (c : Claim) :
    review check_1358dffe842e_22 e c = .matchesText ↔ applies check_1358dffe842e_22 e c :=
  matches_iff check_1358dffe842e_22 e c
example : tests check_1358dffe842e_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第十七条（节选）　鼓励绿色矿山示范区建设。
鼓励事项
-/
def check_04824f619835_17 : Rule := ⟨.encourage, "", none, "绿色矿山示范区建设"⟩
theorem rule_04824f619835_17 (e : Evidence) (c : Claim) :
    review check_04824f619835_17 e c = .matchesText ↔ applies check_04824f619835_17 e c :=
  matches_iff check_04824f619835_17 e c
example : tests check_04824f619835_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
