import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第三十条（节选）　鼓励在具有展示空间和条件的公园、机场、车站、广场等公共场所宣传、展示泉州世界遗产。
鼓励事项
-/
def check_706626cb4662_30 : Rule := ⟨.encourage, "", none, "在具有展示空间和条件的公园、机场、车站、广场等公共场所宣传、展示泉州世界遗产"⟩
theorem rule_706626cb4662_30 (e : Evidence) (c : Claim) :
    review check_706626cb4662_30 e c = .matchesText ↔ applies check_706626cb4662_30 e c :=
  matches_iff check_706626cb4662_30 e c
example : tests check_706626cb4662_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第十九条（节选）　鼓励、支持民营经济组织参与国有企业改制重组、合资经营和混合所有制改革。
鼓励与支持事项
-/
def check_57af5347c9e1_19 : Rule := ⟨.both, "", none, "民营经济组织参与国有企业改制重组、合资经营和混合所有制改革"⟩
theorem rule_57af5347c9e1_19 (e : Evidence) (c : Claim) :
    review check_57af5347c9e1_19 e c = .matchesText ↔ applies check_57af5347c9e1_19 e c :=
  matches_iff check_57af5347c9e1_19 e c
example : tests check_57af5347c9e1_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二十二条（节选）　鼓励单位和个人参与侨批档案数据库建设以及共享利用等相关工作。
鼓励事项
-/
def check_498a603c3610_22 : Rule := ⟨.encourage, "", none, "单位和个人参与侨批档案数据库建设以及共享利用等相关工作"⟩
theorem rule_498a603c3610_22 (e : Evidence) (c : Claim) :
    review check_498a603c3610_22 e c = .matchesText ↔ applies check_498a603c3610_22 e c :=
  matches_iff check_498a603c3610_22 e c
example : tests check_498a603c3610_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二十七条（节选）　鼓励、支持单位和个人开展与华侨历史遗存相关的文学、影视、音乐、美术等作品创作。
鼓励与支持事项
-/
def check_498a603c3610_27 : Rule := ⟨.both, "", none, "单位和个人开展与华侨历史遗存相关的文学、影视、音乐、美术等作品创作"⟩
theorem rule_498a603c3610_27 (e : Evidence) (c : Claim) :
    review check_498a603c3610_27 e c = .matchesText ↔ applies check_498a603c3610_27 e c :=
  matches_iff check_498a603c3610_27 e c
example : tests check_498a603c3610_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第三十一条（节选）　鼓励华人华侨新生代参与华侨历史遗存保护传承。
鼓励事项
-/
def check_498a603c3610_31 : Rule := ⟨.encourage, "", none, "华人华侨新生代参与华侨历史遗存保护传承"⟩
theorem rule_498a603c3610_31 (e : Evidence) (c : Claim) :
    review check_498a603c3610_31 e c = .matchesText ↔ applies check_498a603c3610_31 e c :=
  matches_iff check_498a603c3610_31 e c
example : tests check_498a603c3610_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第八条（节选）　鼓励和支持学校开展与历史文化名城保护相关的实践教育活动。
鼓励与支持事项
-/
def check_5233eeaf1b03_8 : Rule := ⟨.both, "", none, "学校开展与历史文化名城保护相关的实践教育活动"⟩
theorem rule_5233eeaf1b03_8 (e : Evidence) (c : Claim) :
    review check_5233eeaf1b03_8 e c = .matchesText ↔ applies check_5233eeaf1b03_8 e c :=
  matches_iff check_5233eeaf1b03_8 e c
example : tests check_5233eeaf1b03_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十三条（节选）　支持发展文化旅游、文化创意以及传统制作技艺等与传统文化相协调的业态。
支持事项
-/
def check_5233eeaf1b03_33 : Rule := ⟨.support, "", none, "发展文化旅游、文化创意以及传统制作技艺等与传统文化相协调的业态"⟩
theorem rule_5233eeaf1b03_33 (e : Evidence) (c : Claim) :
    review check_5233eeaf1b03_33 e c = .matchesText ↔ applies check_5233eeaf1b03_33 e c :=
  matches_iff check_5233eeaf1b03_33 e c
example : tests check_5233eeaf1b03_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十八条（节选）　鼓励中小学校、幼儿园在课后推广闽南语教育。
鼓励事项
-/
def check_5233eeaf1b03_38 : Rule := ⟨.encourage, "", none, "中小学校、幼儿园在课后推广闽南语教育"⟩
theorem rule_5233eeaf1b03_38 (e : Evidence) (c : Claim) :
    review check_5233eeaf1b03_38 e c = .matchesText ↔ applies check_5233eeaf1b03_38 e c :=
  matches_iff check_5233eeaf1b03_38 e c
example : tests check_5233eeaf1b03_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十条（节选）　支持开设医学专业或者从事医学研究的高等院校和科研、医疗等机构开展孤独症谱系障碍的流行病学调查和溯源研究。
支持事项
-/
def check_1cb202aeb7f6_10 : Rule := ⟨.support, "", none, "开设医学专业或者从事医学研究的高等院校和科研、医疗等机构开展孤独症谱系障碍的流行病学调查和溯源研究"⟩
theorem rule_1cb202aeb7f6_10 (e : Evidence) (c : Claim) :
    review check_1cb202aeb7f6_10 e c = .matchesText ↔ applies check_1cb202aeb7f6_10 e c :=
  matches_iff check_1cb202aeb7f6_10 e c
example : tests check_1cb202aeb7f6_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十条（节选）　鼓励助残服务机构、企业等培育开发职业体验、岗位实践、就业锻炼等社会适应性公益项目。
鼓励事项
-/
def check_1cb202aeb7f6_20 : Rule := ⟨.encourage, "", none, "助残服务机构、企业等培育开发职业体验、岗位实践、就业锻炼等社会适应性公益项目"⟩
theorem rule_1cb202aeb7f6_20 (e : Evidence) (c : Claim) :
    review check_1cb202aeb7f6_20 e c = .matchesText ↔ applies check_1cb202aeb7f6_20 e c :=
  matches_iff check_1cb202aeb7f6_20 e c
example : tests check_1cb202aeb7f6_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十五条（节选）　支持普通学校教师参加特殊教育培训。
支持事项
-/
def check_1cb202aeb7f6_25 : Rule := ⟨.support, "", none, "普通学校教师参加特殊教育培训"⟩
theorem rule_1cb202aeb7f6_25 (e : Evidence) (c : Claim) :
    review check_1cb202aeb7f6_25 e c = .matchesText ↔ applies check_1cb202aeb7f6_25 e c :=
  matches_iff check_1cb202aeb7f6_25 e c
example : tests check_1cb202aeb7f6_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十六条（节选）　支持志愿服务组织、社会工作服务机构等社会力量为孤独症儿童家庭提供临时照护服务。
支持事项
-/
def check_1cb202aeb7f6_26 : Rule := ⟨.support, "", none, "志愿服务组织、社会工作服务机构等社会力量为孤独症儿童家庭提供临时照护服务"⟩
theorem rule_1cb202aeb7f6_26 (e : Evidence) (c : Claim) :
    review check_1cb202aeb7f6_26 e c = .matchesText ↔ applies check_1cb202aeb7f6_26 e c :=
  matches_iff check_1cb202aeb7f6_26 e c
example : tests check_1cb202aeb7f6_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第七条（节选）　鼓励企业、社会组织和个人捐赠财物。
鼓励事项
-/
def check_e0bd56d29013_7 : Rule := ⟨.encourage, "", none, "企业、社会组织和个人捐赠财物"⟩
theorem rule_e0bd56d29013_7 (e : Evidence) (c : Claim) :
    review check_e0bd56d29013_7 e c = .matchesText ↔ applies check_e0bd56d29013_7 e c :=
  matches_iff check_e0bd56d29013_7 e c
example : tests check_e0bd56d29013_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十九条（节选）　鼓励机关、企事业单位和沿街商铺、宾馆、酒店等行业的内部厕所向社会免费开放。
鼓励事项
-/
def check_b6387b71898a_39 : Rule := ⟨.encourage, "", none, "机关、企事业单位和沿街商铺、宾馆、酒店等行业的内部厕所向社会免费开放"⟩
theorem rule_b6387b71898a_39 (e : Evidence) (c : Claim) :
    review check_b6387b71898a_39 e c = .matchesText ↔ applies check_b6387b71898a_39 e c :=
  matches_iff check_b6387b71898a_39 e c
example : tests check_b6387b71898a_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第七条（节选）　鼓励运用网络直播、短视频等方式进行文化旅游形象推广。
鼓励事项
-/
def check_046eb2027b2f_7 : Rule := ⟨.encourage, "", none, "运用网络直播、短视频等方式进行文化旅游形象推广"⟩
theorem rule_046eb2027b2f_7 (e : Evidence) (c : Claim) :
    review check_046eb2027b2f_7 e c = .matchesText ↔ applies check_046eb2027b2f_7 e c :=
  matches_iff check_046eb2027b2f_7 e c
example : tests check_046eb2027b2f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十一条（节选）　鼓励开发互动式、体验式综合性文化旅游项目。
鼓励事项
-/
def check_046eb2027b2f_11 : Rule := ⟨.encourage, "", none, "开发互动式、体验式综合性文化旅游项目"⟩
theorem rule_046eb2027b2f_11 (e : Evidence) (c : Claim) :
    review check_046eb2027b2f_11 e c = .matchesText ↔ applies check_046eb2027b2f_11 e c :=
  matches_iff check_046eb2027b2f_11 e c
example : tests check_046eb2027b2f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十九条（节选）　支持创意设计、广播影视、出版传媒、工艺美术、动漫游戏等文化产业和旅游产业融合发展。
支持事项
-/
def check_046eb2027b2f_19 : Rule := ⟨.support, "", none, "创意设计、广播影视、出版传媒、工艺美术、动漫游戏等文化产业和旅游产业融合发展"⟩
theorem rule_046eb2027b2f_19 (e : Evidence) (c : Claim) :
    review check_046eb2027b2f_19 e c = .matchesText ↔ applies check_046eb2027b2f_19 e c :=
  matches_iff check_046eb2027b2f_19 e c
example : tests check_046eb2027b2f_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十一条（节选）　鼓励依法利用红砖厝、番仔楼、骑楼建筑等传统特色建筑开办民宿。
鼓励事项
-/
def check_046eb2027b2f_21 : Rule := ⟨.encourage, "", none, "依法利用红砖厝、番仔楼、骑楼建筑等传统特色建筑开办民宿"⟩
theorem rule_046eb2027b2f_21 (e : Evidence) (c : Claim) :
    review check_046eb2027b2f_21 e c = .matchesText ↔ applies check_046eb2027b2f_21 e c :=
  matches_iff check_046eb2027b2f_21 e c
example : tests check_046eb2027b2f_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十八条（节选）　鼓励利用荒地、荒山、荒滩依法开发建设文化旅游项目。
鼓励事项
-/
def check_046eb2027b2f_28 : Rule := ⟨.encourage, "", none, "利用荒地、荒山、荒滩依法开发建设文化旅游项目"⟩
theorem rule_046eb2027b2f_28 (e : Evidence) (c : Claim) :
    review check_046eb2027b2f_28 e c = .matchesText ↔ applies check_046eb2027b2f_28 e c :=
  matches_iff check_046eb2027b2f_28 e c
example : tests check_046eb2027b2f_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第二十一条（节选）　鼓励社会资本投资建设、改造、经营公共停车场。
鼓励事项
-/
def check_e27151783690_21 : Rule := ⟨.encourage, "", none, "社会资本投资建设、改造、经营公共停车场"⟩
theorem rule_e27151783690_21 (e : Evidence) (c : Claim) :
    review check_e27151783690_21 e c = .matchesText ↔ applies check_e27151783690_21 e c :=
  matches_iff check_e27151783690_21 e c
example : tests check_e27151783690_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第八条（节选）　鼓励公民、法人和其他组织依法设立海丝史迹保护社会基金。
鼓励事项
-/
def check_65606d3832da_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法设立海丝史迹保护社会基金"⟩
theorem rule_65606d3832da_8 (e : Evidence) (c : Claim) :
    review check_65606d3832da_8 e c = .matchesText ↔ applies check_65606d3832da_8 e c :=
  matches_iff check_65606d3832da_8 e c
example : tests check_65606d3832da_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第二十五条（节选）　鼓励向社会公众免费或者优惠开放海丝史迹。
鼓励事项
-/
def check_65606d3832da_25 : Rule := ⟨.encourage, "", none, "向社会公众免费或者优惠开放海丝史迹"⟩
theorem rule_65606d3832da_25 (e : Evidence) (c : Claim) :
    review check_65606d3832da_25 e c = .matchesText ↔ applies check_65606d3832da_25 e c :=
  matches_iff check_65606d3832da_25 e c
example : tests check_65606d3832da_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第十一条（节选）　鼓励、支持社会资本参与历史遗留的废弃矿区生态修复。
鼓励与支持事项
-/
def check_e959b7525f4b_11 : Rule := ⟨.both, "", none, "社会资本参与历史遗留的废弃矿区生态修复"⟩
theorem rule_e959b7525f4b_11 (e : Evidence) (c : Claim) :
    review check_e959b7525f4b_11 e c = .matchesText ↔ applies check_e959b7525f4b_11 e c :=
  matches_iff check_e959b7525f4b_11 e c
example : tests check_e959b7525f4b_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第十九条（节选）　支持金融机构对守信主体在融资授信、费率利率、贷款偿还、担保措施等方面给予优惠或者提供便利。
支持事项
-/
def check_c3f7e276aea0_19 : Rule := ⟨.support, "", none, "金融机构对守信主体在融资授信、费率利率、贷款偿还、担保措施等方面给予优惠或者提供便利"⟩
theorem rule_c3f7e276aea0_19 (e : Evidence) (c : Claim) :
    review check_c3f7e276aea0_19 e c = .matchesText ↔ applies check_c3f7e276aea0_19 e c :=
  matches_iff check_c3f7e276aea0_19 e c
example : tests check_c3f7e276aea0_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
