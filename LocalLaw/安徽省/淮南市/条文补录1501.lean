import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十二条（节选）　支持企业、社会团体和教育、科研机构等参与制定国家标准、行业标准、地方标准。
支持事项
-/
def check_59c390957df4_12 : Rule := ⟨.support, "", none, "企业、社会团体和教育、科研机构等参与制定国家标准、行业标准、地方标准"⟩
theorem rule_59c390957df4_12 (e : Evidence) (c : Claim) :
    review check_59c390957df4_12 e c = .matchesText ↔ applies check_59c390957df4_12 e c :=
  matches_iff check_59c390957df4_12 e c
example : tests check_59c390957df4_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十四条（节选）　支持首台（套）重大技术装备、首批次新材料、首版次软件等研发和应用。
支持事项
-/
def check_59c390957df4_14 : Rule := ⟨.support, "", none, "首台（套）重大技术装备、首批次新材料、首版次软件等研发和应用"⟩
theorem rule_59c390957df4_14 (e : Evidence) (c : Claim) :
    review check_59c390957df4_14 e c = .matchesText ↔ applies check_59c390957df4_14 e c :=
  matches_iff check_59c390957df4_14 e c
example : tests check_59c390957df4_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第二十二条（节选）　鼓励社会组织和个人向见义勇为专项基金捐赠。
鼓励事项
-/
def check_9043f43d9c55_22 : Rule := ⟨.encourage, "", none, "社会组织和个人向见义勇为专项基金捐赠"⟩
theorem rule_9043f43d9c55_22 (e : Evidence) (c : Claim) :
    review check_9043f43d9c55_22 e c = .matchesText ↔ applies check_9043f43d9c55_22 e c :=
  matches_iff check_9043f43d9c55_22 e c
example : tests check_9043f43d9c55_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十六条（节选）　鼓励利用棚户区改造、企业搬迁和违法建设整治等腾出的建设用地建设公共停车场。
鼓励事项
-/
def check_6c355f97f29f_16 : Rule := ⟨.encourage, "", none, "利用棚户区改造、企业搬迁和违法建设整治等腾出的建设用地建设公共停车场"⟩
theorem rule_6c355f97f29f_16 (e : Evidence) (c : Claim) :
    review check_6c355f97f29f_16 e c = .matchesText ↔ applies check_6c355f97f29f_16 e c :=
  matches_iff check_6c355f97f29f_16 e c
example : tests check_6c355f97f29f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第六条（节选）　鼓励公民、法人和其他组织以投资、捐赠、资助等方式参与公园的建设、保护和管理。
鼓励事项
-/
def check_418d09fd4e43_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以投资、捐赠、资助等方式参与公园的建设、保护和管理"⟩
theorem rule_418d09fd4e43_6 (e : Evidence) (c : Claim) :
    review check_418d09fd4e43_6 e c = .matchesText ↔ applies check_418d09fd4e43_6 e c :=
  matches_iff check_418d09fd4e43_6 e c
example : tests check_418d09fd4e43_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第五条（节选）　鼓励推广应用城市供热新技术、新工艺、新设备、新材料。
鼓励事项
-/
def check_3915041743a0_5 : Rule := ⟨.encourage, "", none, "推广应用城市供热新技术、新工艺、新设备、新材料"⟩
theorem rule_3915041743a0_5 (e : Evidence) (c : Claim) :
    review check_3915041743a0_5 e c = .matchesText ↔ applies check_3915041743a0_5 e c :=
  matches_iff check_3915041743a0_5 e c
example : tests check_3915041743a0_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第五条（节选）　鼓励公民、法人和其他组织以投资、捐赠、资助等方式参与寿州古城的保护工作。
鼓励事项
-/
def check_946d9b13395d_5 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以投资、捐赠、资助等方式参与寿州古城的保护工作"⟩
theorem rule_946d9b13395d_5 (e : Evidence) (c : Claim) :
    review check_946d9b13395d_5 e c = .matchesText ↔ applies check_946d9b13395d_5 e c :=
  matches_iff check_946d9b13395d_5 e c
example : tests check_946d9b13395d_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第六条（节选）　鼓励使用以新能源为动力的机动车和非道路移动机械。
鼓励事项
-/
def check_f7d4b1485ddf_6 : Rule := ⟨.encourage, "", none, "使用以新能源为动力的机动车和非道路移动机械"⟩
theorem rule_f7d4b1485ddf_6 (e : Evidence) (c : Claim) :
    review check_f7d4b1485ddf_6 e c = .matchesText ↔ applies check_f7d4b1485ddf_6 e c :=
  matches_iff check_f7d4b1485ddf_6 e c
example : tests check_f7d4b1485ddf_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第十七条（节选）　鼓励特色门店明厨亮灶。
鼓励事项
-/
def check_ee3e9f77467a_17 : Rule := ⟨.encourage, "", none, "特色门店明厨亮灶"⟩
theorem rule_ee3e9f77467a_17 (e : Evidence) (c : Claim) :
    review check_ee3e9f77467a_17 e c = .matchesText ↔ applies check_ee3e9f77467a_17 e c :=
  matches_iff check_ee3e9f77467a_17 e c
example : tests check_ee3e9f77467a_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第二十一条（节选）　鼓励淮南牛肉汤生产经营主体依法申请质量管理体系认证、食品安全管理体系认证以及绿色食品认证。
鼓励事项
-/
def check_ee3e9f77467a_21 : Rule := ⟨.encourage, "", none, "淮南牛肉汤生产经营主体依法申请质量管理体系认证、食品安全管理体系认证以及绿色食品认证"⟩
theorem rule_ee3e9f77467a_21 (e : Evidence) (c : Claim) :
    review check_ee3e9f77467a_21 e c = .matchesText ↔ applies check_ee3e9f77467a_21 e c :=
  matches_iff check_ee3e9f77467a_21 e c
example : tests check_ee3e9f77467a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三十六条（节选）　鼓励符合条件的淮南牛肉汤生产经营主体申报高新技术企业、创新型企业、专精特新中小企业。
鼓励事项
-/
def check_ee3e9f77467a_36 : Rule := ⟨.encourage, "", some "符合条件的", "淮南牛肉汤生产经营主体申报高新技术企业、创新型企业、专精特新中小企业"⟩
theorem rule_ee3e9f77467a_36 (e : Evidence) (c : Claim) :
    review check_ee3e9f77467a_36 e c = .matchesText ↔ applies check_ee3e9f77467a_36 e c :=
  matches_iff check_ee3e9f77467a_36 e c
example : tests check_ee3e9f77467a_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第九条（节选）　鼓励、支持志愿服务组织和志愿者参与爱国卫生工作。
鼓励与支持事项
-/
def check_0af7a851c4f7_9 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与爱国卫生工作"⟩
theorem rule_0af7a851c4f7_9 (e : Evidence) (c : Claim) :
    review check_0af7a851c4f7_9 e c = .matchesText ↔ applies check_0af7a851c4f7_9 e c :=
  matches_iff check_0af7a851c4f7_9 e c
example : tests check_0af7a851c4f7_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第十二条（节选）　鼓励企业和高等院校、科研机构以技术入股、转让、许可等形式在本市转移转化科技成果。
鼓励事项
-/
def check_f6f7d46389e4_12 : Rule := ⟨.encourage, "", none, "企业和高等院校、科研机构以技术入股、转让、许可等形式在本市转移转化科技成果"⟩
theorem rule_f6f7d46389e4_12 (e : Evidence) (c : Claim) :
    review check_f6f7d46389e4_12 e c = .matchesText ↔ applies check_f6f7d46389e4_12 e c :=
  matches_iff check_f6f7d46389e4_12 e c
example : tests check_f6f7d46389e4_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第二十二条（节选）　鼓励公民、法人和其他组织依法设立研发、技术转化、技术服务外包、检测认证、科技咨询、技术评估、技术经纪、专利代理等科技创新中介服务机构。
鼓励事项
-/
def check_f6f7d46389e4_22 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法设立研发、技术转化、技术服务外包、检测认证、科技咨询、技术评估、技术经纪、专利代理等科技创新中介服务机构"⟩
theorem rule_f6f7d46389e4_22 (e : Evidence) (c : Claim) :
    review check_f6f7d46389e4_22 e c = .matchesText ↔ applies check_f6f7d46389e4_22 e c :=
  matches_iff check_f6f7d46389e4_22 e c
example : tests check_f6f7d46389e4_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第二十五条（节选）　鼓励、支持股权投资基金以参股或者入股的方式投资本市科技型企业。
鼓励与支持事项
-/
def check_f6f7d46389e4_25 : Rule := ⟨.both, "", none, "股权投资基金以参股或者入股的方式投资本市科技型企业"⟩
theorem rule_f6f7d46389e4_25 (e : Evidence) (c : Claim) :
    review check_f6f7d46389e4_25 e c = .matchesText ↔ applies check_f6f7d46389e4_25 e c :=
  matches_iff check_f6f7d46389e4_25 e c
example : tests check_f6f7d46389e4_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第十二条（节选）　鼓励社会各界投资、捐资兴建景观设施、市政基础设施和公用服务设施。
鼓励事项
-/
def check_3b54be59c4c1_12 : Rule := ⟨.encourage, "", none, "社会各界投资、捐资兴建景观设施、市政基础设施和公用服务设施"⟩
theorem rule_3b54be59c4c1_12 (e : Evidence) (c : Claim) :
    review check_3b54be59c4c1_12 e c = .matchesText ↔ applies check_3b54be59c4c1_12 e c :=
  matches_iff check_3b54be59c4c1_12 e c
example : tests check_3b54be59c4c1_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
