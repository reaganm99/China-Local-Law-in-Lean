import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二十一条（节选）　鼓励投资者在开发区投资兴办高新技术企业、先进技术企业和产品出口企业。
鼓励事项
-/
def check_da0d7566ae59_21 : Rule := ⟨.encourage, "", none, "投资者在开发区投资兴办高新技术企业、先进技术企业和产品出口企业"⟩
theorem rule_da0d7566ae59_21 (e : Evidence) (c : Claim) :
    review check_da0d7566ae59_21 e c = .matchesText ↔ applies check_da0d7566ae59_21 e c :=
  matches_iff check_da0d7566ae59_21 e c
example : tests check_da0d7566ae59_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二十二条（节选）　鼓励投资者发展信息、咨询、技术、法律、会计、审计、公证等中介服务业。
鼓励事项
-/
def check_da0d7566ae59_22 : Rule := ⟨.encourage, "", none, "投资者发展信息、咨询、技术、法律、会计、审计、公证等中介服务业"⟩
theorem rule_da0d7566ae59_22 (e : Evidence) (c : Claim) :
    review check_da0d7566ae59_22 e c = .matchesText ↔ applies check_da0d7566ae59_22 e c :=
  matches_iff check_da0d7566ae59_22 e c
example : tests check_da0d7566ae59_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二十三条（节选）　鼓励和支持国内外企业、科研机构、高等院校和技术人员在开发区进行各种方式的技术合作。
鼓励与支持事项
-/
def check_da0d7566ae59_23 : Rule := ⟨.both, "", none, "国内外企业、科研机构、高等院校和技术人员在开发区进行各种方式的技术合作"⟩
theorem rule_da0d7566ae59_23 (e : Evidence) (c : Claim) :
    review check_da0d7566ae59_23 e c = .matchesText ↔ applies check_da0d7566ae59_23 e c :=
  matches_iff check_da0d7566ae59_23 e c
example : tests check_da0d7566ae59_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第二十九条（节选）　鼓励社会组织和个人投资建设中小学校、幼儿园。
鼓励事项
-/
def check_b0480dd66ff8_29 : Rule := ⟨.encourage, "", none, "社会组织和个人投资建设中小学校、幼儿园"⟩
theorem rule_b0480dd66ff8_29 (e : Evidence) (c : Claim) :
    review check_b0480dd66ff8_29 e c = .matchesText ↔ applies check_b0480dd66ff8_29 e c :=
  matches_iff check_b0480dd66ff8_29 e c
example : tests check_b0480dd66ff8_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十条（节选）　鼓励和支持利用工业遗产打造工业旅游项目。
鼓励与支持事项
-/
def check_3a54d505a63c_20 : Rule := ⟨.both, "", none, "利用工业遗产打造工业旅游项目"⟩
theorem rule_3a54d505a63c_20 (e : Evidence) (c : Claim) :
    review check_3a54d505a63c_20 e c = .matchesText ↔ applies check_3a54d505a63c_20 e c :=
  matches_iff check_3a54d505a63c_20 e c
example : tests check_3a54d505a63c_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三十条（节选）　鼓励和支持依法利用荒地、荒坡、荒滩、废弃矿山、荒废厂区等进行旅游项目开发。
鼓励与支持事项
-/
def check_3a54d505a63c_30 : Rule := ⟨.both, "", none, "依法利用荒地、荒坡、荒滩、废弃矿山、荒废厂区等进行旅游项目开发"⟩
theorem rule_3a54d505a63c_30 (e : Evidence) (c : Claim) :
    review check_3a54d505a63c_30 e c = .matchesText ↔ applies check_3a54d505a63c_30 e c :=
  matches_iff check_3a54d505a63c_30 e c
example : tests check_3a54d505a63c_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三十四条（节选）　鼓励和支持旅游景区等旅游车流密集地周边的机关团体、企业事业单位的停车场对外开放。
鼓励与支持事项
-/
def check_3a54d505a63c_34 : Rule := ⟨.both, "", none, "旅游景区等旅游车流密集地周边的机关团体、企业事业单位的停车场对外开放"⟩
theorem rule_3a54d505a63c_34 (e : Evidence) (c : Claim) :
    review check_3a54d505a63c_34 e c = .matchesText ↔ applies check_3a54d505a63c_34 e c :=
  matches_iff check_3a54d505a63c_34 e c
example : tests check_3a54d505a63c_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第七条（节选）　鼓励社会力量以投资、捐赠和认养等方式参与公园建设、保护和管理。
鼓励事项
-/
def check_53f630ee850d_7 : Rule := ⟨.encourage, "", none, "社会力量以投资、捐赠和认养等方式参与公园建设、保护和管理"⟩
theorem rule_53f630ee850d_7 (e : Evidence) (c : Claim) :
    review check_53f630ee850d_7 e c = .matchesText ↔ applies check_53f630ee850d_7 e c :=
  matches_iff check_53f630ee850d_7 e c
example : tests check_53f630ee850d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第六条（节选）　鼓励出租汽车经营者使用新能源车辆从事出租汽车经营。
鼓励事项
-/
def check_402b60b11e76_6 : Rule := ⟨.encourage, "", none, "出租汽车经营者使用新能源车辆从事出租汽车经营"⟩
theorem rule_402b60b11e76_6 (e : Evidence) (c : Claim) :
    review check_402b60b11e76_6 e c = .matchesText ↔ applies check_402b60b11e76_6 e c :=
  matches_iff check_402b60b11e76_6 e c
example : tests check_402b60b11e76_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第十条（节选）　鼓励高等学校、科研机构等开展历史文化街区和历史建筑的科学研究。
鼓励事项
-/
def check_341b2698eb44_10 : Rule := ⟨.encourage, "", none, "高等学校、科研机构等开展历史文化街区和历史建筑的科学研究"⟩
theorem rule_341b2698eb44_10 (e : Evidence) (c : Claim) :
    review check_341b2698eb44_10 e c = .matchesText ↔ applies check_341b2698eb44_10 e c :=
  matches_iff check_341b2698eb44_10 e c
example : tests check_341b2698eb44_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第五条（节选）　鼓励管线产权单位、管理单位（以下简称管线单位）参与管廊投资建设和运营管理。
鼓励事项
-/
def check_a61a62e2ed06_5 : Rule := ⟨.encourage, "", none, "管线产权单位、管理单位（以下简称管线单位）参与管廊投资建设和运营管理"⟩
theorem rule_a61a62e2ed06_5 (e : Evidence) (c : Claim) :
    review check_a61a62e2ed06_5 e c = .matchesText ↔ applies check_a61a62e2ed06_5 e c :=
  matches_iff check_a61a62e2ed06_5 e c
example : tests check_a61a62e2ed06_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第二十七条（节选）　鼓励将自建的排水与污水处理设施委托城镇排水与污水处理设施维护运营单位进行管理。
鼓励事项
-/
def check_67da9d6cf326_27 : Rule := ⟨.encourage, "", none, "将自建的排水与污水处理设施委托城镇排水与污水处理设施维护运营单位进行管理"⟩
theorem rule_67da9d6cf326_27 (e : Evidence) (c : Claim) :
    review check_67da9d6cf326_27 e c = .matchesText ↔ applies check_67da9d6cf326_27 e c :=
  matches_iff check_67da9d6cf326_27 e c
example : tests check_67da9d6cf326_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第六条（节选）　鼓励社会组织和个人积极参与大明山生态保护公益活动。
鼓励事项
-/
def check_594d0714b7a3_6 : Rule := ⟨.encourage, "", none, "社会组织和个人积极参与大明山生态保护公益活动"⟩
theorem rule_594d0714b7a3_6 (e : Evidence) (c : Claim) :
    review check_594d0714b7a3_6 e c = .matchesText ↔ applies check_594d0714b7a3_6 e c :=
  matches_iff check_594d0714b7a3_6 e c
example : tests check_594d0714b7a3_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第十一条（节选）　鼓励志愿者、志愿服务组织和其他组织为见义勇为人员及其家庭提供志愿服务。
鼓励事项
-/
def check_d3a0b07802f0_11 : Rule := ⟨.encourage, "", none, "志愿者、志愿服务组织和其他组织为见义勇为人员及其家庭提供志愿服务"⟩
theorem rule_d3a0b07802f0_11 (e : Evidence) (c : Claim) :
    review check_d3a0b07802f0_11 e c = .matchesText ↔ applies check_d3a0b07802f0_11 e c :=
  matches_iff check_d3a0b07802f0_11 e c
example : tests check_d3a0b07802f0_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第十条（节选）　鼓励和支持宾阳炮龙文化保护行业协会、各级非物质文化遗产代表性项目的代表性传承人依法开展对外交流与合作。
鼓励与支持事项
-/
def check_b451cc6968c0_10 : Rule := ⟨.both, "", none, "宾阳炮龙文化保护行业协会、各级非物质文化遗产代表性项目的代表性传承人依法开展对外交流与合作"⟩
theorem rule_b451cc6968c0_10 (e : Evidence) (c : Claim) :
    review check_b451cc6968c0_10 e c = .matchesText ↔ applies check_b451cc6968c0_10 e c :=
  matches_iff check_b451cc6968c0_10 e c
example : tests check_b451cc6968c0_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第十五条（节选）　鼓励和支持单位、个人创作反映宾阳炮龙文化元素的诗歌、舞蹈、小说、影视作品、戏剧等优秀文艺作品。
鼓励与支持事项
-/
def check_b451cc6968c0_15 : Rule := ⟨.both, "", none, "单位、个人创作反映宾阳炮龙文化元素的诗歌、舞蹈、小说、影视作品、戏剧等优秀文艺作品"⟩
theorem rule_b451cc6968c0_15 (e : Evidence) (c : Claim) :
    review check_b451cc6968c0_15 e c = .matchesText ↔ applies check_b451cc6968c0_15 e c :=
  matches_iff check_b451cc6968c0_15 e c
example : tests check_b451cc6968c0_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十九条（节选）　支持和鼓励符合条件的企业、职业（技工）学校、社会组织等依法开展居家养老护理人才职业技能等级评价。
鼓励与支持事项
-/
def check_ee41caa27c41_19 : Rule := ⟨.both, "", some "符合条件的", "企业、职业（技工）学校、社会组织等依法开展居家养老护理人才职业技能等级评价"⟩
theorem rule_ee41caa27c41_19 (e : Evidence) (c : Claim) :
    review check_ee41caa27c41_19 e c = .matchesText ↔ applies check_ee41caa27c41_19 e c :=
  matches_iff check_ee41caa27c41_19 e c
example : tests check_ee41caa27c41_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第七条（节选）　鼓励和支持建设单位、业主依法委托城市公共供水企业统一负责二次供水设施的建设、改造。
鼓励与支持事项
-/
def check_add27807f3fc_7 : Rule := ⟨.both, "", none, "建设单位、业主依法委托城市公共供水企业统一负责二次供水设施的建设、改造"⟩
theorem rule_add27807f3fc_7 (e : Evidence) (c : Claim) :
    review check_add27807f3fc_7 e c = .matchesText ↔ applies check_add27807f3fc_7 e c :=
  matches_iff check_add27807f3fc_7 e c
example : tests check_add27807f3fc_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第七条（节选）　鼓励志愿服务组织、志愿服务团队通过志愿服务信息系统开展志愿者招募、项目发布、服务记录等工作。
鼓励事项
-/
def check_7f8e15064049_7 : Rule := ⟨.encourage, "", none, "志愿服务组织、志愿服务团队通过志愿服务信息系统开展志愿者招募、项目发布、服务记录等工作"⟩
theorem rule_7f8e15064049_7 (e : Evidence) (c : Claim) :
    review check_7f8e15064049_7 e c = .matchesText ↔ applies check_7f8e15064049_7 e c :=
  matches_iff check_7f8e15064049_7 e c
example : tests check_7f8e15064049_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第八条（节选）　鼓励志愿者加入志愿服务组织、志愿服务团队开展志愿服务活动。
鼓励事项
-/
def check_7f8e15064049_8 : Rule := ⟨.encourage, "", none, "志愿者加入志愿服务组织、志愿服务团队开展志愿服务活动"⟩
theorem rule_7f8e15064049_8 (e : Evidence) (c : Claim) :
    review check_7f8e15064049_8 e c = .matchesText ↔ applies check_7f8e15064049_8 e c :=
  matches_iff check_7f8e15064049_8 e c
example : tests check_7f8e15064049_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十一条（节选）　鼓励和支持志愿者、志愿服务组织和志愿服务团队赴乡村开展志愿服务活动。
鼓励与支持事项
-/
def check_7f8e15064049_11 : Rule := ⟨.both, "", none, "志愿者、志愿服务组织和志愿服务团队赴乡村开展志愿服务活动"⟩
theorem rule_7f8e15064049_11 (e : Evidence) (c : Claim) :
    review check_7f8e15064049_11 e c = .matchesText ↔ applies check_7f8e15064049_11 e c :=
  matches_iff check_7f8e15064049_11 e c
example : tests check_7f8e15064049_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十四条（节选）　鼓励老年人参与力所能及的志愿服务活动。
鼓励事项
-/
def check_7f8e15064049_14 : Rule := ⟨.encourage, "", none, "老年人参与力所能及的志愿服务活动"⟩
theorem rule_7f8e15064049_14 (e : Evidence) (c : Claim) :
    review check_7f8e15064049_14 e c = .matchesText ↔ applies check_7f8e15064049_14 e c :=
  matches_iff check_7f8e15064049_14 e c
example : tests check_7f8e15064049_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第二十条（节选）　鼓励机关、企业事业单位、人民团体、群众团体以及社会组织将良好志愿服务记录作为志愿者在本行业、本系统、本单位评优、评先的参考因素。
鼓励事项
-/
def check_7f8e15064049_20 : Rule := ⟨.encourage, "", none, "机关、企业事业单位、人民团体、群众团体以及社会组织将良好志愿服务记录作为志愿者在本行业、本系统、本单位评优、评先的参考因素"⟩
theorem rule_7f8e15064049_20 (e : Evidence) (c : Claim) :
    review check_7f8e15064049_20 e c = .matchesText ↔ applies check_7f8e15064049_20 e c :=
  matches_iff check_7f8e15064049_20 e c
example : tests check_7f8e15064049_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二十五条（节选）　鼓励在古镇控制建设地带及环境协调区内使用新能源车辆运送游客。
鼓励事项
-/
def check_7983f969d207_25 : Rule := ⟨.encourage, "", none, "在古镇控制建设地带及环境协调区内使用新能源车辆运送游客"⟩
theorem rule_7983f969d207_25 (e : Evidence) (c : Claim) :
    review check_7983f969d207_25 e c = .matchesText ↔ applies check_7983f969d207_25 e c :=
  matches_iff check_7983f969d207_25 e c
example : tests check_7983f969d207_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第四条（节选）　鼓励支持社会力量开展消防公益活动、捐助消防公益事业。
鼓励与支持事项
-/
def check_4ce3e9d15f02_4 : Rule := ⟨.both, "", none, "社会力量开展消防公益活动、捐助消防公益事业"⟩
theorem rule_4ce3e9d15f02_4 (e : Evidence) (c : Claim) :
    review check_4ce3e9d15f02_4 e c = .matchesText ↔ applies check_4ce3e9d15f02_4 e c :=
  matches_iff check_4ce3e9d15f02_4 e c
example : tests check_4ce3e9d15f02_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第三条（节选）　鼓励国家公职人员、现役军人和高等院校在校学生率先献血。
鼓励事项
-/
def check_5e714a29ce6d_3 : Rule := ⟨.encourage, "", none, "国家公职人员、现役军人和高等院校在校学生率先献血"⟩
theorem rule_5e714a29ce6d_3 (e : Evidence) (c : Claim) :
    review check_5e714a29ce6d_3 e c = .matchesText ↔ applies check_5e714a29ce6d_3 e c :=
  matches_iff check_5e714a29ce6d_3 e c
example : tests check_5e714a29ce6d_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第四条（节选）　鼓励行业协会、商会、志愿者协会等社会组织选择具有行业特色、纪念意义的时间开展献血活动。
鼓励事项
-/
def check_5e714a29ce6d_4 : Rule := ⟨.encourage, "", none, "行业协会、商会、志愿者协会等社会组织选择具有行业特色、纪念意义的时间开展献血活动"⟩
theorem rule_5e714a29ce6d_4 (e : Evidence) (c : Claim) :
    review check_5e714a29ce6d_4 e c = .matchesText ↔ applies check_5e714a29ce6d_4 e c :=
  matches_iff check_5e714a29ce6d_4 e c
example : tests check_5e714a29ce6d_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十五条（节选）　鼓励寄件人使用可降解、可循环使用的环保包装。
鼓励事项
-/
def check_6a263c1c4962_35 : Rule := ⟨.encourage, "", none, "寄件人使用可降解、可循环使用的环保包装"⟩
theorem rule_6a263c1c4962_35 (e : Evidence) (c : Claim) :
    review check_6a263c1c4962_35 e c = .matchesText ↔ applies check_6a263c1c4962_35 e c :=
  matches_iff check_6a263c1c4962_35 e c
example : tests check_6a263c1c4962_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十八条（节选）　鼓励社会资本参与生活垃圾分类投放、收集、运输、处置以及再生资源回收利用等设施的建设和运营。
鼓励事项
-/
def check_6a263c1c4962_38 : Rule := ⟨.encourage, "", none, "社会资本参与生活垃圾分类投放、收集、运输、处置以及再生资源回收利用等设施的建设和运营"⟩
theorem rule_6a263c1c4962_38 (e : Evidence) (c : Claim) :
    review check_6a263c1c4962_38 e c = .matchesText ↔ applies check_6a263c1c4962_38 e c :=
  matches_iff check_6a263c1c4962_38 e c
example : tests check_6a263c1c4962_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第十二条（节选）　鼓励电动自行车及其蓄电池的生产者、销售者采取以旧换新、折价回购、补贴等方式回收废旧蓄电池和电动自行车。
鼓励事项
-/
def check_35a80e532b79_12 : Rule := ⟨.encourage, "", none, "电动自行车及其蓄电池的生产者、销售者采取以旧换新、折价回购、补贴等方式回收废旧蓄电池和电动自行车"⟩
theorem rule_35a80e532b79_12 (e : Evidence) (c : Claim) :
    review check_35a80e532b79_12 e c = .matchesText ↔ applies check_35a80e532b79_12 e c :=
  matches_iff check_35a80e532b79_12 e c
example : tests check_35a80e532b79_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第二十七条（节选）　鼓励为电动自行车加装定位装置。
鼓励事项
-/
def check_35a80e532b79_27 : Rule := ⟨.encourage, "", none, "为电动自行车加装定位装置"⟩
theorem rule_35a80e532b79_27 (e : Evidence) (c : Claim) :
    review check_35a80e532b79_27 e c = .matchesText ↔ applies check_35a80e532b79_27 e c :=
  matches_iff check_35a80e532b79_27 e c
example : tests check_35a80e532b79_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第二十七条（节选）　鼓励公民、法人或者其他组织按照《中华人民共和国公益事业捐赠法》规定向社会急救医疗事业进行捐赠。
鼓励事项
-/
def check_22dd605bb453_27 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织按照《中华人民共和国公益事业捐赠法》规定向社会急救医疗事业进行捐赠"⟩
theorem rule_22dd605bb453_27 (e : Evidence) (c : Claim) :
    review check_22dd605bb453_27 e c = .matchesText ↔ applies check_22dd605bb453_27 e c :=
  matches_iff check_22dd605bb453_27 e c
example : tests check_22dd605bb453_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第六条（节选）　支持举办创新创业大赛、学术论坛等科技创新促进活动。
支持事项
-/
def check_2148dbf131d9_6 : Rule := ⟨.support, "", none, "举办创新创业大赛、学术论坛等科技创新促进活动"⟩
theorem rule_2148dbf131d9_6 (e : Evidence) (c : Claim) :
    review check_2148dbf131d9_6 e c = .matchesText ↔ applies check_2148dbf131d9_6 e c :=
  matches_iff check_2148dbf131d9_6 e c
example : tests check_2148dbf131d9_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第九条（节选）　鼓励单位和个人依法参与清理违法小广告的志愿活动。
鼓励事项
-/
def check_cdbf14db2846_9 : Rule := ⟨.encourage, "", none, "单位和个人依法参与清理违法小广告的志愿活动"⟩
theorem rule_cdbf14db2846_9 (e : Evidence) (c : Claim) :
    review check_cdbf14db2846_9 e c = .matchesText ↔ applies check_cdbf14db2846_9 e c :=
  matches_iff check_cdbf14db2846_9 e c
example : tests check_cdbf14db2846_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第二十条（节选）　鼓励邕江滨水区域内以及毗邻的单位、住宅小区向社会开放停车位、厕所、母婴室等设施。
鼓励事项
-/
def check_720546f42490_20 : Rule := ⟨.encourage, "", none, "邕江滨水区域内以及毗邻的单位、住宅小区向社会开放停车位、厕所、母婴室等设施"⟩
theorem rule_720546f42490_20 (e : Evidence) (c : Claim) :
    review check_720546f42490_20 e c = .matchesText ↔ applies check_720546f42490_20 e c :=
  matches_iff check_720546f42490_20 e c
example : tests check_720546f42490_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第二十一条（节选）　鼓励在邕江滨水区域公共空间内开展爱国主义教育、红色资源保护传承、非物质文化遗产传承传播、科学教育和文化展示等活动。
鼓励事项
-/
def check_720546f42490_21 : Rule := ⟨.encourage, "", none, "在邕江滨水区域公共空间内开展爱国主义教育、红色资源保护传承、非物质文化遗产传承传播、科学教育和文化展示等活动"⟩
theorem rule_720546f42490_21 (e : Evidence) (c : Claim) :
    review check_720546f42490_21 e c = .matchesText ↔ applies check_720546f42490_21 e c :=
  matches_iff check_720546f42490_21 e c
example : tests check_720546f42490_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第十一条（节选）　鼓励茉莉花种植企业、农民专业合作社、农户等通过土地承包经营权流转和合作经营等方式开展茉莉花规模化种植。
鼓励事项
-/
def check_849bde8cc364_11 : Rule := ⟨.encourage, "", none, "茉莉花种植企业、农民专业合作社、农户等通过土地承包经营权流转和合作经营等方式开展茉莉花规模化种植"⟩
theorem rule_849bde8cc364_11 (e : Evidence) (c : Claim) :
    review check_849bde8cc364_11 e c = .matchesText ↔ applies check_849bde8cc364_11 e c :=
  matches_iff check_849bde8cc364_11 e c
example : tests check_849bde8cc364_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第二十条（节选）　鼓励、支持茉莉花科研机构、技术推广机构、产业科技创新平台建设。
鼓励与支持事项
-/
def check_849bde8cc364_20 : Rule := ⟨.both, "", none, "茉莉花科研机构、技术推广机构、产业科技创新平台建设"⟩
theorem rule_849bde8cc364_20 (e : Evidence) (c : Claim) :
    review check_849bde8cc364_20 e c = .matchesText ↔ applies check_849bde8cc364_20 e c :=
  matches_iff check_849bde8cc364_20 e c
example : tests check_849bde8cc364_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第二十七条（节选）　鼓励茉莉花行业协会、企业制定高于强制性国家标准的相关技术要求的团体标准、企业标准。
鼓励事项
-/
def check_849bde8cc364_27 : Rule := ⟨.encourage, "", none, "茉莉花行业协会、企业制定高于强制性国家标准的相关技术要求的团体标准、企业标准"⟩
theorem rule_849bde8cc364_27 (e : Evidence) (c : Claim) :
    review check_849bde8cc364_27 e c = .matchesText ↔ applies check_849bde8cc364_27 e c :=
  matches_iff check_849bde8cc364_27 e c
example : tests check_849bde8cc364_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第三十一条（节选）　鼓励茉莉花相关企业、行业协会、农民专业合作社或者个体工商户依法申请使用地理标志专用标志及其他区域品牌标志。
鼓励事项
-/
def check_849bde8cc364_31 : Rule := ⟨.encourage, "", none, "茉莉花相关企业、行业协会、农民专业合作社或者个体工商户依法申请使用地理标志专用标志及其他区域品牌标志"⟩
theorem rule_849bde8cc364_31 (e : Evidence) (c : Claim) :
    review check_849bde8cc364_31 e c = .matchesText ↔ applies check_849bde8cc364_31 e c :=
  matches_iff check_849bde8cc364_31 e c
example : tests check_849bde8cc364_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十七条（节选）　鼓励在经济技术开发区设立符合区域规划和产业导向的商业、教育、文化、体育、卫生等企业事业组织。
鼓励事项
-/
def check_be165f0c0486_17 : Rule := ⟨.encourage, "", none, "在经济技术开发区设立符合区域规划和产业导向的商业、教育、文化、体育、卫生等企业事业组织"⟩
theorem rule_be165f0c0486_17 (e : Evidence) (c : Claim) :
    review check_be165f0c0486_17 e c = .matchesText ↔ applies check_be165f0c0486_17 e c :=
  matches_iff check_be165f0c0486_17 e c
example : tests check_be165f0c0486_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十八条（节选）　鼓励在经济技术开发区设立金融、保险、法律、会计、评估、咨询等服务机构。
鼓励事项
-/
def check_be165f0c0486_18 : Rule := ⟨.encourage, "", none, "在经济技术开发区设立金融、保险、法律、会计、评估、咨询等服务机构"⟩
theorem rule_be165f0c0486_18 (e : Evidence) (c : Claim) :
    review check_be165f0c0486_18 e c = .matchesText ↔ applies check_be165f0c0486_18 e c :=
  matches_iff check_be165f0c0486_18 e c
example : tests check_be165f0c0486_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第二十条（节选）　鼓励海外留学人员在经济技术开发区创办高新技术企业。
鼓励事项
-/
def check_be165f0c0486_20 : Rule := ⟨.encourage, "", none, "海外留学人员在经济技术开发区创办高新技术企业"⟩
theorem rule_be165f0c0486_20 (e : Evidence) (c : Claim) :
    review check_be165f0c0486_20 e c = .matchesText ↔ applies check_be165f0c0486_20 e c :=
  matches_iff check_be165f0c0486_20 e c
example : tests check_be165f0c0486_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
