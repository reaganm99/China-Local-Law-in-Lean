import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第二十二条（节选）　鼓励和支持金融机构面向农户、新型农业经营主体、中小企业等开展普惠金融服务。
鼓励与支持事项
-/
def check_6454d1955f5a_22 : Rule := ⟨.both, "", none, "金融机构面向农户、新型农业经营主体、中小企业等开展普惠金融服务"⟩
theorem rule_6454d1955f5a_22 (e : Evidence) (c : Claim) :
    review check_6454d1955f5a_22 e c = .matchesText ↔ applies check_6454d1955f5a_22 e c :=
  matches_iff check_6454d1955f5a_22 e c
example : tests check_6454d1955f5a_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第二十三条（节选）　鼓励发展人力资源互联网信息服务。
鼓励事项
-/
def check_06004adb6b71_23 : Rule := ⟨.encourage, "", none, "发展人力资源互联网信息服务"⟩
theorem rule_06004adb6b71_23 (e : Evidence) (c : Claim) :
    review check_06004adb6b71_23 e c = .matchesText ↔ applies check_06004adb6b71_23 e c :=
  matches_iff check_06004adb6b71_23 e c
example : tests check_06004adb6b71_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第十八条（节选）　支持企业依法通过兼职、顾问等方式柔性引进人才；
支持事项
-/
def check_383ee5cc2574_18 : Rule := ⟨.support, "", none, "企业依法通过兼职、顾问等方式柔性引进人才"⟩
theorem rule_383ee5cc2574_18 (e : Evidence) (c : Claim) :
    review check_383ee5cc2574_18 e c = .matchesText ↔ applies check_383ee5cc2574_18 e c :=
  matches_iff check_383ee5cc2574_18 e c
example : tests check_383ee5cc2574_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第二十一条（节选）　鼓励和支持公民、法人和其他组织以投资、捐赠、设立基金、租赁等方式参与传统村落保护利用。
鼓励与支持事项
-/
def check_a313fc5eb6e1_21 : Rule := ⟨.both, "", none, "公民、法人和其他组织以投资、捐赠、设立基金、租赁等方式参与传统村落保护利用"⟩
theorem rule_a313fc5eb6e1_21 (e : Evidence) (c : Claim) :
    review check_a313fc5eb6e1_21 e c = .matchesText ↔ applies check_a313fc5eb6e1_21 e c :=
  matches_iff check_a313fc5eb6e1_21 e c
example : tests check_a313fc5eb6e1_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第十条（节选）　鼓励体育社会团体、体育俱乐部等组织开展体育后备人才培养工作。
鼓励事项
-/
def check_0014102361e9_10 : Rule := ⟨.encourage, "", none, "体育社会团体、体育俱乐部等组织开展体育后备人才培养工作"⟩
theorem rule_0014102361e9_10 (e : Evidence) (c : Claim) :
    review check_0014102361e9_10 e c = .matchesText ↔ applies check_0014102361e9_10 e c :=
  matches_iff check_0014102361e9_10 e c
example : tests check_0014102361e9_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第十二条（节选）　鼓励中小学校、社会组织和个人向体育后备人才培养机构推荐具有较高体育运动能力潜质的青少年、儿童。
鼓励事项
-/
def check_0014102361e9_12 : Rule := ⟨.encourage, "", none, "中小学校、社会组织和个人向体育后备人才培养机构推荐具有较高体育运动能力潜质的青少年、儿童"⟩
theorem rule_0014102361e9_12 (e : Evidence) (c : Claim) :
    review check_0014102361e9_12 e c = .matchesText ↔ applies check_0014102361e9_12 e c :=
  matches_iff check_0014102361e9_12 e c
example : tests check_0014102361e9_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第四条（节选）　鼓励、支持体育经营者参与实施全民健身计划和培育优秀运动员的工作。
鼓励与支持事项
-/
def check_673dbdadd69f_4 : Rule := ⟨.both, "", none, "体育经营者参与实施全民健身计划和培育优秀运动员的工作"⟩
theorem rule_673dbdadd69f_4 (e : Evidence) (c : Claim) :
    review check_673dbdadd69f_4 e c = .matchesText ↔ applies check_673dbdadd69f_4 e c :=
  matches_iff check_673dbdadd69f_4 e c
example : tests check_673dbdadd69f_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第十八条（节选）　鼓励三级综合医院、二级以上精神专科医院设立学生心理门诊；
鼓励事项
-/
def check_f33475c3527e_18 : Rule := ⟨.encourage, "", none, "三级综合医院、二级以上精神专科医院设立学生心理门诊"⟩
theorem rule_f33475c3527e_18 (e : Evidence) (c : Claim) :
    review check_f33475c3527e_18 e c = .matchesText ↔ applies check_f33475c3527e_18 e c :=
  matches_iff check_f33475c3527e_18 e c
example : tests check_f33475c3527e_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第七条（节选）　鼓励科技型中小企业通过首发上市、发行债券、再融资等方式融资。
鼓励事项
-/
def check_1e4949aef3e2_7 : Rule := ⟨.encourage, "", none, "科技型中小企业通过首发上市、发行债券、再融资等方式融资"⟩
theorem rule_1e4949aef3e2_7 (e : Evidence) (c : Claim) :
    review check_1e4949aef3e2_7 e c = .matchesText ↔ applies check_1e4949aef3e2_7 e c :=
  matches_iff check_1e4949aef3e2_7 e c
example : tests check_1e4949aef3e2_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第十八条（节选）　支持先进制造业企业通过首发上市和发行公司债、企业债、非金融企业债务融资工具等方式融资。
支持事项
-/
def check_c4e9f33397ec_18 : Rule := ⟨.support, "", none, "先进制造业企业通过首发上市和发行公司债、企业债、非金融企业债务融资工具等方式融资"⟩
theorem rule_c4e9f33397ec_18 (e : Evidence) (c : Claim) :
    review check_c4e9f33397ec_18 e c = .matchesText ↔ applies check_c4e9f33397ec_18 e c :=
  matches_iff check_c4e9f33397ec_18 e c
example : tests check_c4e9f33397ec_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第八条（节选）　鼓励、支持学校和社会力量建立的体育协会、健身俱乐部、健身辅导站（点）组织开展全民健身活动。
鼓励与支持事项
-/
def check_b53a8b4113ec_8 : Rule := ⟨.both, "", none, "学校和社会力量建立的体育协会、健身俱乐部、健身辅导站（点）组织开展全民健身活动"⟩
theorem rule_b53a8b4113ec_8 (e : Evidence) (c : Claim) :
    review check_b53a8b4113ec_8 e c = .matchesText ↔ applies check_b53a8b4113ec_8 e c :=
  matches_iff check_b53a8b4113ec_8 e c
example : tests check_b53a8b4113ec_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第八条（节选）　鼓励采用沼气厌氧发酵技术处理生产生活污水。
鼓励事项
-/
def check_3c4cde2b26c8_8 : Rule := ⟨.encourage, "", none, "采用沼气厌氧发酵技术处理生产生活污水"⟩
theorem rule_3c4cde2b26c8_8 (e : Evidence) (c : Claim) :
    review check_3c4cde2b26c8_8 e c = .matchesText ↔ applies check_3c4cde2b26c8_8 e c :=
  matches_iff check_3c4cde2b26c8_8 e c
example : tests check_3c4cde2b26c8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第十条（节选）　鼓励有条件的村(居)民小区、机关、学校、敬老院、医院等采用太阳能供热采暖等技术。
鼓励事项
-/
def check_3c4cde2b26c8_10 : Rule := ⟨.encourage, "", some "有条件的", "村(居)民小区、机关、学校、敬老院、医院等采用太阳能供热采暖等技术"⟩
theorem rule_3c4cde2b26c8_10 (e : Evidence) (c : Claim) :
    review check_3c4cde2b26c8_10 e c = .matchesText ↔ applies check_3c4cde2b26c8_10 e c :=
  matches_iff check_3c4cde2b26c8_10 e c
example : tests check_3c4cde2b26c8_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第四条（节选）　鼓励和支持募捐人依法开展募捐活动。
鼓励与支持事项
-/
def check_34028403cd11_4 : Rule := ⟨.both, "", none, "募捐人依法开展募捐活动"⟩
theorem rule_34028403cd11_4 (e : Evidence) (c : Claim) :
    review check_34028403cd11_4 e c = .matchesText ↔ applies check_34028403cd11_4 e c :=
  matches_iff check_34028403cd11_4 e c
example : tests check_34028403cd11_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第九条（节选）　鼓励广播、电视、报刊、网站等媒体和其他组织协助红十字会、慈善会、公募基金会或者其他募捐人开展义演、义赛、义卖、义拍和其他募捐活动。
鼓励事项
-/
def check_34028403cd11_9 : Rule := ⟨.encourage, "", none, "广播、电视、报刊、网站等媒体和其他组织协助红十字会、慈善会、公募基金会或者其他募捐人开展义演、义赛、义卖、义拍和其他募捐活动"⟩
theorem rule_34028403cd11_9 (e : Evidence) (c : Claim) :
    review check_34028403cd11_9 e c = .matchesText ↔ applies check_34028403cd11_9 e c :=
  matches_iff check_34028403cd11_9 e c
example : tests check_34028403cd11_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第八条（节选）　鼓励建设单位执行绿色建筑标准。
鼓励事项
-/
def check_6363cb16537e_8 : Rule := ⟨.encourage, "", none, "建设单位执行绿色建筑标准"⟩
theorem rule_6363cb16537e_8 (e : Evidence) (c : Claim) :
    review check_6363cb16537e_8 e c = .matchesText ↔ applies check_6363cb16537e_8 e c :=
  matches_iff check_6363cb16537e_8 e c
example : tests check_6363cb16537e_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十八条（节选）　鼓励推行城市立体绿化。
鼓励事项
-/
def check_c80f74b9c063_18 : Rule := ⟨.encourage, "", none, "推行城市立体绿化"⟩
theorem rule_c80f74b9c063_18 (e : Evidence) (c : Claim) :
    review check_c80f74b9c063_18 e c = .matchesText ↔ applies check_c80f74b9c063_18 e c :=
  matches_iff check_c80f74b9c063_18 e c
example : tests check_c80f74b9c063_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十五条（节选）　鼓励机关、企业事业单位和居民小区的停车场所（设施）向社会开放。
鼓励事项
-/
def check_c80f74b9c063_25 : Rule := ⟨.encourage, "", none, "机关、企业事业单位和居民小区的停车场所（设施）向社会开放"⟩
theorem rule_c80f74b9c063_25 (e : Evidence) (c : Claim) :
    review check_c80f74b9c063_25 e c = .matchesText ↔ applies check_c80f74b9c063_25 e c :=
  matches_iff check_c80f74b9c063_25 e c
example : tests check_c80f74b9c063_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第七条（节选）　鼓励蔬菜基地经营者增加对蔬菜基地建设的投入。
鼓励事项
-/
def check_5265bac1856e_7 : Rule := ⟨.encourage, "", none, "蔬菜基地经营者增加对蔬菜基地建设的投入"⟩
theorem rule_5265bac1856e_7 (e : Evidence) (c : Claim) :
    review check_5265bac1856e_7 e c = .matchesText ↔ applies check_5265bac1856e_7 e c :=
  matches_iff check_5265bac1856e_7 e c
example : tests check_5265bac1856e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第十一条（节选）　鼓励城市建成区、工业园区等实行集中供热。
鼓励事项
-/
def check_f247cf0f2efd_11 : Rule := ⟨.encourage, "", none, "城市建成区、工业园区等实行集中供热"⟩
theorem rule_f247cf0f2efd_11 (e : Evidence) (c : Claim) :
    review check_f247cf0f2efd_11 e c = .matchesText ↔ applies check_f247cf0f2efd_11 e c :=
  matches_iff check_f247cf0f2efd_11 e c
example : tests check_f247cf0f2efd_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第十九条（节选）　鼓励开展名中医、中药专家学术经验继承等中医中药师承教育人才培养。
鼓励事项
-/
def check_74c4c22163d5_19 : Rule := ⟨.encourage, "", none, "开展名中医、中药专家学术经验继承等中医中药师承教育人才培养"⟩
theorem rule_74c4c22163d5_19 (e : Evidence) (c : Claim) :
    review check_74c4c22163d5_19 e c = .matchesText ↔ applies check_74c4c22163d5_19 e c :=
  matches_iff check_74c4c22163d5_19 e c
example : tests check_74c4c22163d5_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第八条（节选）　鼓励企业、其他组织和个人依法利用外资和国际先进技术、设备、管理经验实施科技成果转化。
鼓励事项
-/
def check_47414119b925_8 : Rule := ⟨.encourage, "", none, "企业、其他组织和个人依法利用外资和国际先进技术、设备、管理经验实施科技成果转化"⟩
theorem rule_47414119b925_8 (e : Evidence) (c : Claim) :
    review check_47414119b925_8 e c = .matchesText ↔ applies check_47414119b925_8 e c :=
  matches_iff check_47414119b925_8 e c
example : tests check_47414119b925_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第十六条（节选）　鼓励科技中介服务机构依法成立行业协会。
鼓励事项
-/
def check_47414119b925_16 : Rule := ⟨.encourage, "", none, "科技中介服务机构依法成立行业协会"⟩
theorem rule_47414119b925_16 (e : Evidence) (c : Claim) :
    review check_47414119b925_16 e c = .matchesText ↔ applies check_47414119b925_16 e c :=
  matches_iff check_47414119b925_16 e c
example : tests check_47414119b925_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第十八条（节选）　鼓励设立科技成果转化专门机构和建立技术经理人全程参与的科技成果转化服务模式。
鼓励事项
-/
def check_47414119b925_18 : Rule := ⟨.encourage, "", none, "设立科技成果转化专门机构和建立技术经理人全程参与的科技成果转化服务模式"⟩
theorem rule_47414119b925_18 (e : Evidence) (c : Claim) :
    review check_47414119b925_18 e c = .matchesText ↔ applies check_47414119b925_18 e c :=
  matches_iff check_47414119b925_18 e c
example : tests check_47414119b925_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第七条（节选）　鼓励和支持企业事业单位、社会组织或者个人通过出资、捐赠、志愿服务等方式参与反家庭暴力活动。
鼓励与支持事项
-/
def check_953d6b5ac9f7_7 : Rule := ⟨.both, "", none, "企业事业单位、社会组织或者个人通过出资、捐赠、志愿服务等方式参与反家庭暴力活动"⟩
theorem rule_953d6b5ac9f7_7 (e : Evidence) (c : Claim) :
    review check_953d6b5ac9f7_7 e c = .matchesText ↔ applies check_953d6b5ac9f7_7 e c :=
  matches_iff check_953d6b5ac9f7_7 e c
example : tests check_953d6b5ac9f7_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第九条（节选）　鼓励台湾同胞在各类开发园区兴办符合园区产业规划的企业。
鼓励事项
-/
def check_48b801e6f720_9 : Rule := ⟨.encourage, "", none, "台湾同胞在各类开发园区兴办符合园区产业规划的企业"⟩
theorem rule_48b801e6f720_9 (e : Evidence) (c : Claim) :
    review check_48b801e6f720_9 e c = .matchesText ↔ applies check_48b801e6f720_9 e c :=
  matches_iff check_48b801e6f720_9 e c
example : tests check_48b801e6f720_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第十四条（节选）　鼓励境内外创业类投资企业或者机构对本省台湾同胞投资企业进行股权投资。
鼓励事项
-/
def check_48b801e6f720_14 : Rule := ⟨.encourage, "", none, "境内外创业类投资企业或者机构对本省台湾同胞投资企业进行股权投资"⟩
theorem rule_48b801e6f720_14 (e : Evidence) (c : Claim) :
    review check_48b801e6f720_14 e c = .matchesText ↔ applies check_48b801e6f720_14 e c :=
  matches_iff check_48b801e6f720_14 e c
example : tests check_48b801e6f720_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第十五条（节选）　支持各类信用担保机构为台湾同胞投资企业融资提供担保。
支持事项
-/
def check_48b801e6f720_15 : Rule := ⟨.support, "", none, "各类信用担保机构为台湾同胞投资企业融资提供担保"⟩
theorem rule_48b801e6f720_15 (e : Evidence) (c : Claim) :
    review check_48b801e6f720_15 e c = .matchesText ↔ applies check_48b801e6f720_15 e c :=
  matches_iff check_48b801e6f720_15 e c
example : tests check_48b801e6f720_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第六条（节选）　鼓励公民、法人和其他组织依法对固体废物污染环境的违法行为进行举报。
鼓励事项
-/
def check_fc4674586c53_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法对固体废物污染环境的违法行为进行举报"⟩
theorem rule_fc4674586c53_6 (e : Evidence) (c : Claim) :
    review check_fc4674586c53_6 e c = .matchesText ↔ applies check_fc4674586c53_6 e c :=
  matches_iff check_fc4674586c53_6 e c
example : tests check_fc4674586c53_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第三条（节选）　鼓励和支持新经济组织、新社会组织、新就业群体等按照规定建立妇女联合会、妇女小组等组织。
鼓励与支持事项
-/
def check_e1ec24e0b964_3 : Rule := ⟨.both, "", none, "新经济组织、新社会组织、新就业群体等按照规定建立妇女联合会、妇女小组等组织"⟩
theorem rule_e1ec24e0b964_3 (e : Evidence) (c : Claim) :
    review check_e1ec24e0b964_3 e c = .matchesText ↔ applies check_e1ec24e0b964_3 e c :=
  matches_iff check_e1ec24e0b964_3 e c
example : tests check_e1ec24e0b964_3 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第十四条（节选）　鼓励高校毕业生自主创业和到城乡基层就业。
鼓励事项
-/
def check_af64e3cfc67c_14 : Rule := ⟨.encourage, "", none, "高校毕业生自主创业和到城乡基层就业"⟩
theorem rule_af64e3cfc67c_14 (e : Evidence) (c : Claim) :
    review check_af64e3cfc67c_14 e c = .matchesText ↔ applies check_af64e3cfc67c_14 e c :=
  matches_iff check_af64e3cfc67c_14 e c
example : tests check_af64e3cfc67c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第二十九条（节选）　鼓励职业中介机构参与公益性就业服务。
鼓励事项
-/
def check_af64e3cfc67c_29 : Rule := ⟨.encourage, "", none, "职业中介机构参与公益性就业服务"⟩
theorem rule_af64e3cfc67c_29 (e : Evidence) (c : Claim) :
    review check_af64e3cfc67c_29 e c = .matchesText ↔ applies check_af64e3cfc67c_29 e c :=
  matches_iff check_af64e3cfc67c_29 e c
example : tests check_af64e3cfc67c_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国慈善法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6c636190ff9
原文节选
第八条（节选）　鼓励用人单位将良好慈善记录作为相关评优、评先工作的参考依据。
鼓励事项
-/
def check_6cf3778b243e_8 : Rule := ⟨.encourage, "", none, "用人单位将良好慈善记录作为相关评优、评先工作的参考依据"⟩
theorem rule_6cf3778b243e_8 (e : Evidence) (c : Claim) :
    review check_6cf3778b243e_8 e c = .matchesText ↔ applies check_6cf3778b243e_8 e c :=
  matches_iff check_6cf3778b243e_8 e c
example : tests check_6cf3778b243e_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第十四条（节选）　鼓励有条件的学校向非本校未成年学生免费或者优惠开放校内体育设施。
鼓励事项
-/
def check_b35fcc6b4aaa_14 : Rule := ⟨.encourage, "", some "有条件的", "学校向非本校未成年学生免费或者优惠开放校内体育设施"⟩
theorem rule_b35fcc6b4aaa_14 (e : Evidence) (c : Claim) :
    review check_b35fcc6b4aaa_14 e c = .matchesText ↔ applies check_b35fcc6b4aaa_14 e c :=
  matches_iff check_b35fcc6b4aaa_14 e c
example : tests check_b35fcc6b4aaa_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第十六条（节选）　鼓励和支持有条件的师范院校开设特殊教育专业或者特殊教育师资班；
鼓励与支持事项
-/
def check_8ff6bb81b949_16 : Rule := ⟨.both, "", some "有条件的", "师范院校开设特殊教育专业或者特殊教育师资班"⟩
theorem rule_8ff6bb81b949_16 (e : Evidence) (c : Claim) :
    review check_8ff6bb81b949_16 e c = .matchesText ↔ applies check_8ff6bb81b949_16 e c :=
  matches_iff check_8ff6bb81b949_16 e c
example : tests check_8ff6bb81b949_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二十二条（节选）　鼓励残疾人自主创业。
鼓励事项
-/
def check_8ff6bb81b949_22 : Rule := ⟨.encourage, "", none, "残疾人自主创业"⟩
theorem rule_8ff6bb81b949_22 (e : Evidence) (c : Claim) :
    review check_8ff6bb81b949_22 e c = .matchesText ↔ applies check_8ff6bb81b949_22 e c :=
  matches_iff check_8ff6bb81b949_22 e c
example : tests check_8ff6bb81b949_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二十八条（节选）　鼓励广播电台和其他公共媒体开设残疾人专栏、专题。
鼓励事项
-/
def check_8ff6bb81b949_28 : Rule := ⟨.encourage, "", none, "广播电台和其他公共媒体开设残疾人专栏、专题"⟩
theorem rule_8ff6bb81b949_28 (e : Evidence) (c : Claim) :
    review check_8ff6bb81b949_28 e c = .matchesText ↔ applies check_8ff6bb81b949_28 e c :=
  matches_iff check_8ff6bb81b949_28 e c
example : tests check_8ff6bb81b949_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第二十一条（节选）　支持民族自治地方加快保险业的发展。
支持事项
-/
def check_643b93908dd5_21 : Rule := ⟨.support, "", none, "民族自治地方加快保险业的发展"⟩
theorem rule_643b93908dd5_21 (e : Evidence) (c : Claim) :
    review check_643b93908dd5_21 e c = .matchesText ↔ applies check_643b93908dd5_21 e c :=
  matches_iff check_643b93908dd5_21 e c
example : tests check_643b93908dd5_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第五条（节选）　鼓励公民、法人或者其他组织开展社区消防服务、消防知识传播、消防法律咨询、消防志愿者紧急援助、消防慈善等公益活动。
鼓励事项
-/
def check_043552042f00_5 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织开展社区消防服务、消防知识传播、消防法律咨询、消防志愿者紧急援助、消防慈善等公益活动"⟩
theorem rule_043552042f00_5 (e : Evidence) (c : Claim) :
    review check_043552042f00_5 e c = .matchesText ↔ applies check_043552042f00_5 e c :=
  matches_iff check_043552042f00_5 e c
example : tests check_043552042f00_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二十四条（节选）　鼓励企业自愿实施清洁生产审核。
鼓励事项
-/
def check_60933b87521f_24 : Rule := ⟨.encourage, "", none, "企业自愿实施清洁生产审核"⟩
theorem rule_60933b87521f_24 (e : Evidence) (c : Claim) :
    review check_60933b87521f_24 e c = .matchesText ↔ applies check_60933b87521f_24 e c :=
  matches_iff check_60933b87521f_24 e c
example : tests check_60933b87521f_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第二条（节选）　鼓励符合献血条件的稀有血型公民积极献血。
鼓励事项
-/
def check_47a5c4ea0190_2 : Rule := ⟨.encourage, "", none, "符合献血条件的稀有血型公民积极献血"⟩
theorem rule_47a5c4ea0190_2 (e : Evidence) (c : Claim) :
    review check_47a5c4ea0190_2 e c = .matchesText ↔ applies check_47a5c4ea0190_2 e c :=
  matches_iff check_47a5c4ea0190_2 e c
example : tests check_47a5c4ea0190_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第二十九条（节选）　鼓励和支持养老服务机构吸纳高等院校和职业技术学校毕业生从事养老服务工作。
鼓励与支持事项
-/
def check_7771e2965c12_29 : Rule := ⟨.both, "", none, "养老服务机构吸纳高等院校和职业技术学校毕业生从事养老服务工作"⟩
theorem rule_7771e2965c12_29 (e : Evidence) (c : Claim) :
    review check_7771e2965c12_29 e c = .matchesText ↔ applies check_7771e2965c12_29 e c :=
  matches_iff check_7771e2965c12_29 e c
example : tests check_7771e2965c12_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第三十三条（节选）　鼓励社会力量开办的公共文化设施和体育场馆向老年人免费或者优惠开放。
鼓励事项
-/
def check_7771e2965c12_33 : Rule := ⟨.encourage, "", none, "社会力量开办的公共文化设施和体育场馆向老年人免费或者优惠开放"⟩
theorem rule_7771e2965c12_33 (e : Evidence) (c : Claim) :
    review check_7771e2965c12_33 e c = .matchesText ↔ applies check_7771e2965c12_33 e c :=
  matches_iff check_7771e2965c12_33 e c
example : tests check_7771e2965c12_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a288383ef1
原文节选
第二十一条（节选）　鼓励推广热电联产和利用余热、余压、垃圾、煤矸石和低热值废弃物生产电力、热力。
鼓励事项
-/
def check_4c35e58240bc_21 : Rule := ⟨.encourage, "", none, "推广热电联产和利用余热、余压、垃圾、煤矸石和低热值废弃物生产电力、热力"⟩
theorem rule_4c35e58240bc_21 (e : Evidence) (c : Claim) :
    review check_4c35e58240bc_21 e c = .matchesText ↔ applies check_4c35e58240bc_21 e c :=
  matches_iff check_4c35e58240bc_21 e c
example : tests check_4c35e58240bc_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第八条（节选）　鼓励、支持各种形式的群测群防活动。
鼓励与支持事项
-/
def check_119536dbe657_8 : Rule := ⟨.both, "", none, "各种形式的群测群防活动"⟩
theorem rule_119536dbe657_8 (e : Evidence) (c : Claim) :
    review check_119536dbe657_8 e c = .matchesText ↔ applies check_119536dbe657_8 e c :=
  matches_iff check_119536dbe657_8 e c
example : tests check_119536dbe657_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第五条（节选）　鼓励公民、法人及其他组织对非物质文化遗产依法进行调查。
鼓励事项
-/
def check_026da5afed9f_5 : Rule := ⟨.encourage, "", none, "公民、法人及其他组织对非物质文化遗产依法进行调查"⟩
theorem rule_026da5afed9f_5 (e : Evidence) (c : Claim) :
    review check_026da5afed9f_5 e c = .matchesText ↔ applies check_026da5afed9f_5 e c :=
  matches_iff check_026da5afed9f_5 e c
example : tests check_026da5afed9f_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第五条（节选）　鼓励具备条件的企业事业组织、社会团体及其他社会组织和个人等社会力量依法举办高等学校。
鼓励事项
-/
def check_d743c0f69e36_5 : Rule := ⟨.encourage, "", some "具备条件的", "企业事业组织、社会团体及其他社会组织和个人等社会力量依法举办高等学校"⟩
theorem rule_d743c0f69e36_5 (e : Evidence) (c : Claim) :
    review check_d743c0f69e36_5 e c = .matchesText ↔ applies check_d743c0f69e36_5 e c :=
  matches_iff check_d743c0f69e36_5 e c
example : tests check_d743c0f69e36_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第十四条（节选）　支持境外经贸合作区与省内跨境电商综合试验区联动。
支持事项
-/
def check_30369ea3c088_14 : Rule := ⟨.support, "", none, "境外经贸合作区与省内跨境电商综合试验区联动"⟩
theorem rule_30369ea3c088_14 (e : Evidence) (c : Claim) :
    review check_30369ea3c088_14 e c = .matchesText ↔ applies check_30369ea3c088_14 e c :=
  matches_iff check_30369ea3c088_14 e c
example : tests check_30369ea3c088_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第二十二条（节选）　支持在产工贸一体化、海外仓、金融合作、国际物流等领域打造示范项目。
支持事项
-/
def check_30369ea3c088_22 : Rule := ⟨.support, "", none, "在产工贸一体化、海外仓、金融合作、国际物流等领域打造示范项目"⟩
theorem rule_30369ea3c088_22 (e : Evidence) (c : Claim) :
    review check_30369ea3c088_22 e c = .matchesText ↔ applies check_30369ea3c088_22 e c :=
  matches_iff check_30369ea3c088_22 e c
example : tests check_30369ea3c088_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第三十条（节选）　鼓励有条件的地方实施外籍人员和香港、澳门、台湾人员境内合法收入购汇便利化措施。
鼓励事项
-/
def check_30369ea3c088_30 : Rule := ⟨.encourage, "", some "有条件的", "地方实施外籍人员和香港、澳门、台湾人员境内合法收入购汇便利化措施"⟩
theorem rule_30369ea3c088_30 (e : Evidence) (c : Claim) :
    review check_30369ea3c088_30 e c = .matchesText ↔ applies check_30369ea3c088_30 e c :=
  matches_iff check_30369ea3c088_30 e c
example : tests check_30369ea3c088_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第三十八条（节选）　鼓励贸易投资促进机构、行业协会、商会在法律法规和政策咨询、信息发布和交流、行业自律、权益维护、矛盾纠纷化解等方面发挥作用。
鼓励事项
-/
def check_30369ea3c088_38 : Rule := ⟨.encourage, "", none, "贸易投资促进机构、行业协会、商会在法律法规和政策咨询、信息发布和交流、行业自律、权益维护、矛盾纠纷化解等方面发挥作用"⟩
theorem rule_30369ea3c088_38 (e : Evidence) (c : Claim) :
    review check_30369ea3c088_38 e c = .matchesText ↔ applies check_30369ea3c088_38 e c :=
  matches_iff check_30369ea3c088_38 e c
example : tests check_30369ea3c088_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三十二条（节选）　鼓励机关、团体、企业事业单位及其他组织和个人开展拥军优属活动。
鼓励事项
-/
def check_aee67845f267_32 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位及其他组织和个人开展拥军优属活动"⟩
theorem rule_aee67845f267_32 (e : Evidence) (c : Claim) :
    review check_aee67845f267_32 e c = .matchesText ↔ applies check_aee67845f267_32 e c :=
  matches_iff check_aee67845f267_32 e c
example : tests check_aee67845f267_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十四条（节选）　鼓励符合条件的个人向志愿服务组织申请成为注册志愿者。
鼓励事项
-/
def check_5f2c037b88ce_14 : Rule := ⟨.encourage, "", some "符合条件的", "个人向志愿服务组织申请成为注册志愿者"⟩
theorem rule_5f2c037b88ce_14 (e : Evidence) (c : Claim) :
    review check_5f2c037b88ce_14 e c = .matchesText ↔ applies check_5f2c037b88ce_14 e c :=
  matches_iff check_5f2c037b88ce_14 e c
example : tests check_5f2c037b88ce_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第八条（节选）　鼓励科研机构、高等院校、生产企业等进行散装水泥推广应用技术及配套设施设备的研究与开发。
鼓励事项
-/
def check_b23c350477b5_8 : Rule := ⟨.encourage, "", none, "科研机构、高等院校、生产企业等进行散装水泥推广应用技术及配套设施设备的研究与开发"⟩
theorem rule_b23c350477b5_8 (e : Evidence) (c : Claim) :
    review check_b23c350477b5_8 e c = .matchesText ↔ applies check_b23c350477b5_8 e c :=
  matches_iff check_b23c350477b5_8 e c
example : tests check_b23c350477b5_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第五条（节选）　鼓励和支持各类市场主体参与数字基础设施建设、数字产业化发展、产业数字化转型、数字化治理以及数据资源开发利用等活动。
鼓励与支持事项
-/
def check_c2d46740049a_5 : Rule := ⟨.both, "", none, "各类市场主体参与数字基础设施建设、数字产业化发展、产业数字化转型、数字化治理以及数据资源开发利用等活动"⟩
theorem rule_c2d46740049a_5 (e : Evidence) (c : Claim) :
    review check_c2d46740049a_5 e c = .matchesText ↔ applies check_c2d46740049a_5 e c :=
  matches_iff check_c2d46740049a_5 e c
example : tests check_c2d46740049a_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第十三条（节选）　鼓励和支持企业开展数据资源目录编制和动态更新。
鼓励与支持事项
-/
def check_466adab482f1_13 : Rule := ⟨.both, "", none, "企业开展数据资源目录编制和动态更新"⟩
theorem rule_466adab482f1_13 (e : Evidence) (c : Claim) :
    review check_466adab482f1_13 e c = .matchesText ↔ applies check_466adab482f1_13 e c :=
  matches_iff check_466adab482f1_13 e c
example : tests check_466adab482f1_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第十九条（节选）　支持依托公共数据流通利用基础设施面向经营主体提供普惠性、公益性服务。
支持事项
-/
def check_466adab482f1_19 : Rule := ⟨.support, "", none, "依托公共数据流通利用基础设施面向经营主体提供普惠性、公益性服务"⟩
theorem rule_466adab482f1_19 (e : Evidence) (c : Claim) :
    review check_466adab482f1_19 e c = .matchesText ↔ applies check_466adab482f1_19 e c :=
  matches_iff check_466adab482f1_19 e c
example : tests check_466adab482f1_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第四十九条（节选）　支持数据相关行业组织发展。
支持事项
-/
def check_466adab482f1_49 : Rule := ⟨.support, "", none, "数据相关行业组织发展"⟩
theorem rule_466adab482f1_49 (e : Evidence) (c : Claim) :
    review check_466adab482f1_49 e c = .matchesText ↔ applies check_466adab482f1_49 e c :=
  matches_iff check_466adab482f1_49 e c
example : tests check_466adab482f1_49 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第十一条（节选）　鼓励利用符合国家排放标准的煤矸石、粉煤灰、建筑垃圾等固体废弃物生产新型墙体材料。
鼓励事项
-/
def check_3c67da2c6372_11 : Rule := ⟨.encourage, "", none, "利用符合国家排放标准的煤矸石、粉煤灰、建筑垃圾等固体废弃物生产新型墙体材料"⟩
theorem rule_3c67da2c6372_11 (e : Evidence) (c : Claim) :
    review check_3c67da2c6372_11 e c = .matchesText ↔ applies check_3c67da2c6372_11 e c :=
  matches_iff check_3c67da2c6372_11 e c
example : tests check_3c67da2c6372_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第十四条（节选）　鼓励发展果木林、药材林等多种经济林。
鼓励事项
-/
def check_fd04f3864540_14 : Rule := ⟨.encourage, "", none, "发展果木林、药材林等多种经济林"⟩
theorem rule_fd04f3864540_14 (e : Evidence) (c : Claim) :
    review check_fd04f3864540_14 e c = .matchesText ↔ applies check_fd04f3864540_14 e c :=
  matches_iff check_fd04f3864540_14 e c
example : tests check_fd04f3864540_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第二十二条（节选）　鼓励有条件的单位建设数字档案室。
鼓励事项
-/
def check_8a4430e6e9e7_22 : Rule := ⟨.encourage, "", some "有条件的", "单位建设数字档案室"⟩
theorem rule_8a4430e6e9e7_22 (e : Evidence) (c : Claim) :
    review check_8a4430e6e9e7_22 e c = .matchesText ↔ applies check_8a4430e6e9e7_22 e c :=
  matches_iff check_8a4430e6e9e7_22 e c
example : tests check_8a4430e6e9e7_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第十三条（节选）　鼓励科学技术工作者到民族自治地方工作。
鼓励事项
-/
def check_704c6151e89b_13 : Rule := ⟨.encourage, "", none, "科学技术工作者到民族自治地方工作"⟩
theorem rule_704c6151e89b_13 (e : Evidence) (c : Claim) :
    review check_704c6151e89b_13 e c = .matchesText ↔ applies check_704c6151e89b_13 e c :=
  matches_iff check_704c6151e89b_13 e c
example : tests check_704c6151e89b_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第四条（节选）　鼓励公益性社会组织和志愿者队伍等社会力量有序参与知识宣传、应急演练、灾情收集、灾害救援等气象灾害防御活动。
鼓励事项
-/
def check_079f02ecaa64_4 : Rule := ⟨.encourage, "", none, "公益性社会组织和志愿者队伍等社会力量有序参与知识宣传、应急演练、灾情收集、灾害救援等气象灾害防御活动"⟩
theorem rule_079f02ecaa64_4 (e : Evidence) (c : Claim) :
    review check_079f02ecaa64_4 e c = .matchesText ↔ applies check_079f02ecaa64_4 e c :=
  matches_iff check_079f02ecaa64_4 e c
example : tests check_079f02ecaa64_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第六条（节选）　鼓励水文机构和高校、科研机构等合作培养专业人才。
鼓励事项
-/
def check_989158f71ca5_6 : Rule := ⟨.encourage, "", none, "水文机构和高校、科研机构等合作培养专业人才"⟩
theorem rule_989158f71ca5_6 (e : Evidence) (c : Claim) :
    review check_989158f71ca5_6 e c = .matchesText ↔ applies check_989158f71ca5_6 e c :=
  matches_iff check_989158f71ca5_6 e c
example : tests check_989158f71ca5_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十五条（节选）　鼓励货运车辆生产企业和所有人安装使用符合国家标准的超载阻断技术设备。
鼓励事项
-/
def check_58d2dc9e7847_15 : Rule := ⟨.encourage, "", none, "货运车辆生产企业和所有人安装使用符合国家标准的超载阻断技术设备"⟩
theorem rule_58d2dc9e7847_15 (e : Evidence) (c : Claim) :
    review check_58d2dc9e7847_15 e c = .matchesText ↔ applies check_58d2dc9e7847_15 e c :=
  matches_iff check_58d2dc9e7847_15 e c
example : tests check_58d2dc9e7847_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第十三条（节选）　鼓励社会组织和个人开展形式多样的洞庭湖保护宣传普及工作。
鼓励事项
-/
def check_d5d34d1941fb_13 : Rule := ⟨.encourage, "", none, "社会组织和个人开展形式多样的洞庭湖保护宣传普及工作"⟩
theorem rule_d5d34d1941fb_13 (e : Evidence) (c : Claim) :
    review check_d5d34d1941fb_13 e c = .matchesText ↔ applies check_d5d34d1941fb_13 e c :=
  matches_iff check_d5d34d1941fb_13 e c
example : tests check_d5d34d1941fb_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第二十八条（节选）　鼓励将污水处理设施尾水接入人工湿地处理系统。
鼓励事项
-/
def check_d5d34d1941fb_28 : Rule := ⟨.encourage, "", none, "将污水处理设施尾水接入人工湿地处理系统"⟩
theorem rule_d5d34d1941fb_28 (e : Evidence) (c : Claim) :
    review check_d5d34d1941fb_28 e c = .matchesText ↔ applies check_d5d34d1941fb_28 e c :=
  matches_iff check_d5d34d1941fb_28 e c
example : tests check_d5d34d1941fb_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第五条（节选）　鼓励、支持公众依法通过捐赠、资助、志愿服务等方式参与湿地保护活动。
鼓励与支持事项
-/
def check_9e7caa90ef8e_5 : Rule := ⟨.both, "", none, "公众依法通过捐赠、资助、志愿服务等方式参与湿地保护活动"⟩
theorem rule_9e7caa90ef8e_5 (e : Evidence) (c : Claim) :
    review check_9e7caa90ef8e_5 e c = .matchesText ↔ applies check_9e7caa90ef8e_5 e c :=
  matches_iff check_9e7caa90ef8e_5 e c
example : tests check_9e7caa90ef8e_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第十七条（节选）　支持指导涉重金属企业的技术改造和集中治理；
支持事项
-/
def check_42e9a6b7bb1e_17 : Rule := ⟨.support, "", none, "指导涉重金属企业的技术改造和集中治理"⟩
theorem rule_42e9a6b7bb1e_17 (e : Evidence) (c : Claim) :
    review check_42e9a6b7bb1e_17 e c = .matchesText ↔ applies check_42e9a6b7bb1e_17 e c :=
  matches_iff check_42e9a6b7bb1e_17 e c
example : tests check_42e9a6b7bb1e_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第六条（节选）　鼓励、支持公民、法人和其他组织捐助资金、设备为现场救护提供服务。
鼓励与支持事项
-/
def check_8d908d3a1c8b_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织捐助资金、设备为现场救护提供服务"⟩
theorem rule_8d908d3a1c8b_6 (e : Evidence) (c : Claim) :
    review check_8d908d3a1c8b_6 e c = .matchesText ↔ applies check_8d908d3a1c8b_6 e c :=
  matches_iff check_8d908d3a1c8b_6 e c
example : tests check_8d908d3a1c8b_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第二十一条（节选）　鼓励推行家禽集中屠宰。
鼓励事项
-/
def check_05bbd60d7081_21 : Rule := ⟨.encourage, "", none, "推行家禽集中屠宰"⟩
theorem rule_05bbd60d7081_21 (e : Evidence) (c : Claim) :
    review check_05bbd60d7081_21 e c = .matchesText ↔ applies check_05bbd60d7081_21 e c :=
  matches_iff check_05bbd60d7081_21 e c
example : tests check_05bbd60d7081_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第七条（节选）　鼓励党代表、人大代表、政协委员、村（居）民代表、网格员和公道正派、热心调解、群众认可的社会人士、有法律工作经历的退休人员、志愿者参与矛盾纠纷预防化解工作。
鼓励事项
-/
def check_5972eb4140d5_7 : Rule := ⟨.encourage, "", none, "党代表、人大代表、政协委员、村（居）民代表、网格员和公道正派、热心调解、群众认可的社会人士、有法律工作经历的退休人员、志愿者参与矛盾纠纷预防化解工作"⟩
theorem rule_5972eb4140d5_7 (e : Evidence) (c : Claim) :
    review check_5972eb4140d5_7 e c = .matchesText ↔ applies check_5972eb4140d5_7 e c :=
  matches_iff check_5972eb4140d5_7 e c
example : tests check_5972eb4140d5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第十三条（节选）　鼓励个人或者团队调解工作室创建品牌调解室。
鼓励事项
-/
def check_5972eb4140d5_13 : Rule := ⟨.encourage, "", none, "个人或者团队调解工作室创建品牌调解室"⟩
theorem rule_5972eb4140d5_13 (e : Evidence) (c : Claim) :
    review check_5972eb4140d5_13 e c = .matchesText ↔ applies check_5972eb4140d5_13 e c :=
  matches_iff check_5972eb4140d5_13 e c
example : tests check_5972eb4140d5_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第三十六条（节选）　鼓励调解组织为调解员购买人身意外伤害保险。
鼓励事项
-/
def check_5972eb4140d5_36 : Rule := ⟨.encourage, "", none, "调解组织为调解员购买人身意外伤害保险"⟩
theorem rule_5972eb4140d5_36 (e : Evidence) (c : Claim) :
    review check_5972eb4140d5_36 e c = .matchesText ↔ applies check_5972eb4140d5_36 e c :=
  matches_iff check_5972eb4140d5_36 e c
example : tests check_5972eb4140d5_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第十六条（节选）　鼓励地方金融组织依法为知识产权权利人提供融资服务。
鼓励事项
-/
def check_e35dfb48d30c_16 : Rule := ⟨.encourage, "", none, "地方金融组织依法为知识产权权利人提供融资服务"⟩
theorem rule_e35dfb48d30c_16 (e : Evidence) (c : Claim) :
    review check_e35dfb48d30c_16 e c = .matchesText ↔ applies check_e35dfb48d30c_16 e c :=
  matches_iff check_e35dfb48d30c_16 e c
example : tests check_e35dfb48d30c_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第十四条（节选）　鼓励信用服务机构、行业协会商会、其他企事业单位和组织等非公共信用信息提供单位按照约定向社会信用信息共享平台提供采集的非公共信用信息。
鼓励事项
-/
def check_891491d45673_14 : Rule := ⟨.encourage, "", none, "信用服务机构、行业协会商会、其他企事业单位和组织等非公共信用信息提供单位按照约定向社会信用信息共享平台提供采集的非公共信用信息"⟩
theorem rule_891491d45673_14 (e : Evidence) (c : Claim) :
    review check_891491d45673_14 e c = .matchesText ↔ applies check_891491d45673_14 e c :=
  matches_iff check_891491d45673_14 e c
example : tests check_891491d45673_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第四十条（节选）　鼓励市场主体在市场交易、企业管理、融资信贷等活动中查询社会信用信息、使用信用服务和产品。
鼓励事项
-/
def check_891491d45673_40 : Rule := ⟨.encourage, "", none, "市场主体在市场交易、企业管理、融资信贷等活动中查询社会信用信息、使用信用服务和产品"⟩
theorem rule_891491d45673_40 (e : Evidence) (c : Claim) :
    review check_891491d45673_40 e c = .matchesText ↔ applies check_891491d45673_40 e c :=
  matches_iff check_891491d45673_40 e c
example : tests check_891491d45673_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省社区居家养老助餐服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018519366cda145a
原文节选
第二条（节选）　鼓励机关、事业单位食堂提供社区居家养老助餐服务。
鼓励事项
-/
def check_444a93d7f56a_2 : Rule := ⟨.encourage, "", none, "机关、事业单位食堂提供社区居家养老助餐服务"⟩
theorem rule_444a93d7f56a_2 (e : Evidence) (c : Claim) :
    review check_444a93d7f56a_2 e c = .matchesText ↔ applies check_444a93d7f56a_2 e c :=
  matches_iff check_444a93d7f56a_2 e c
example : tests check_444a93d7f56a_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第十七条（节选）　鼓励离休、退休的专家、学者和专业技术人员参与各种科普活动。
鼓励事项
-/
def check_b78ca03ad620_17 : Rule := ⟨.encourage, "", none, "离休、退休的专家、学者和专业技术人员参与各种科普活动"⟩
theorem rule_b78ca03ad620_17 (e : Evidence) (c : Claim) :
    review check_b78ca03ad620_17 e c = .matchesText ↔ applies check_b78ca03ad620_17 e c :=
  matches_iff check_b78ca03ad620_17 e c
example : tests check_b78ca03ad620_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第二十一条（节选）　鼓励社会团体、企业事业单位和个人捐资开展科普活动或者兴建科普设施。
鼓励事项
-/
def check_b78ca03ad620_21 : Rule := ⟨.encourage, "", none, "社会团体、企业事业单位和个人捐资开展科普活动或者兴建科普设施"⟩
theorem rule_b78ca03ad620_21 (e : Evidence) (c : Claim) :
    review check_b78ca03ad620_21 e c = .matchesText ↔ applies check_b78ca03ad620_21 e c :=
  matches_iff check_b78ca03ad620_21 e c
example : tests check_b78ca03ad620_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第十三条（节选）　支持企业自主实施或者通过转让、许可、作价投资等方式转化实施科技成果；
支持事项
-/
def check_93489db5f353_13 : Rule := ⟨.support, "", none, "企业自主实施或者通过转让、许可、作价投资等方式转化实施科技成果"⟩
theorem rule_93489db5f353_13 (e : Evidence) (c : Claim) :
    review check_93489db5f353_13 e c = .matchesText ↔ applies check_93489db5f353_13 e c :=
  matches_iff check_93489db5f353_13 e c
example : tests check_93489db5f353_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第二十三条（节选）　鼓励企业增加研究开发和技术创新投入。
鼓励事项
-/
def check_93489db5f353_23 : Rule := ⟨.encourage, "", none, "企业增加研究开发和技术创新投入"⟩
theorem rule_93489db5f353_23 (e : Evidence) (c : Claim) :
    review check_93489db5f353_23 e c = .matchesText ↔ applies check_93489db5f353_23 e c :=
  matches_iff check_93489db5f353_23 e c
example : tests check_93489db5f353_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第二十六条（节选）　鼓励省外高等学校、科学技术研究开发机构、企业、社会组织等在本省设立具有独立法人资格的研发总部或者其他机构；
鼓励事项
-/
def check_93489db5f353_26 : Rule := ⟨.encourage, "", none, "省外高等学校、科学技术研究开发机构、企业、社会组织等在本省设立具有独立法人资格的研发总部或者其他机构"⟩
theorem rule_93489db5f353_26 (e : Evidence) (c : Claim) :
    review check_93489db5f353_26 e c = .matchesText ↔ applies check_93489db5f353_26 e c :=
  matches_iff check_93489db5f353_26 e c
example : tests check_93489db5f353_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第四十五条（节选）　支持省级科技园区建设成为国家级科技园区。
支持事项
-/
def check_93489db5f353_45 : Rule := ⟨.support, "", none, "省级科技园区建设成为国家级科技园区"⟩
theorem rule_93489db5f353_45 (e : Evidence) (c : Claim) :
    review check_93489db5f353_45 e c = .matchesText ↔ applies check_93489db5f353_45 e c :=
  matches_iff check_93489db5f353_45 e c
example : tests check_93489db5f353_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第八条（节选）　鼓励自然人、法人和其他组织设立红色资源保护和利用公益基金。
鼓励事项
-/
def check_01b09441d620_8 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织设立红色资源保护和利用公益基金"⟩
theorem rule_01b09441d620_8 (e : Evidence) (c : Claim) :
    review check_01b09441d620_8 e c = .matchesText ↔ applies check_01b09441d620_8 e c :=
  matches_iff check_01b09441d620_8 e c
example : tests check_01b09441d620_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第三十条（节选）　鼓励文艺表演团体、文艺工作者、演出场所经营单位等开展红色主题文艺作品创作、展演展映等活动。
鼓励事项
-/
def check_01b09441d620_30 : Rule := ⟨.encourage, "", none, "文艺表演团体、文艺工作者、演出场所经营单位等开展红色主题文艺作品创作、展演展映等活动"⟩
theorem rule_01b09441d620_30 (e : Evidence) (c : Claim) :
    review check_01b09441d620_30 e c = .matchesText ↔ applies check_01b09441d620_30 e c :=
  matches_iff check_01b09441d620_30 e c
example : tests check_01b09441d620_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第三十条（节选）　鼓励采用合同能源管理模式对既有建筑进行绿色改造。
鼓励事项
-/
def check_373c4c22b665_30 : Rule := ⟨.encourage, "", none, "采用合同能源管理模式对既有建筑进行绿色改造"⟩
theorem rule_373c4c22b665_30 (e : Evidence) (c : Claim) :
    review check_373c4c22b665_30 e c = .matchesText ↔ applies check_373c4c22b665_30 e c :=
  matches_iff check_373c4c22b665_30 e c
example : tests check_373c4c22b665_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十三条（节选）　鼓励见义勇为人员所在单位和基层组织对本单位、本辖区内的见义勇为人员给予奖励。
鼓励事项
-/
def check_8e02ce192b2c_13 : Rule := ⟨.encourage, "", none, "见义勇为人员所在单位和基层组织对本单位、本辖区内的见义勇为人员给予奖励"⟩
theorem rule_8e02ce192b2c_13 (e : Evidence) (c : Claim) :
    review check_8e02ce192b2c_13 e c = .matchesText ↔ applies check_8e02ce192b2c_13 e c :=
  matches_iff check_8e02ce192b2c_13 e c
example : tests check_8e02ce192b2c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十三条（节选）　鼓励社会组织和个人向管理见义勇为奖励和保护专项资金或者基金的组织进行捐赠。
鼓励事项
-/
def check_8e02ce192b2c_23 : Rule := ⟨.encourage, "", none, "社会组织和个人向管理见义勇为奖励和保护专项资金或者基金的组织进行捐赠"⟩
theorem rule_8e02ce192b2c_23 (e : Evidence) (c : Claim) :
    review check_8e02ce192b2c_23 e c = .matchesText ↔ applies check_8e02ce192b2c_23 e c :=
  matches_iff check_8e02ce192b2c_23 e c
example : tests check_8e02ce192b2c_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第二十条（节选）　鼓励和支持农村客运车辆、公共汽车客运车辆、出租汽车客运车辆、普通货物运输车辆安装符合标准的智能监控终端设备。
鼓励与支持事项
-/
def check_64b038802951_20 : Rule := ⟨.both, "", none, "农村客运车辆、公共汽车客运车辆、出租汽车客运车辆、普通货物运输车辆安装符合标准的智能监控终端设备"⟩
theorem rule_64b038802951_20 (e : Evidence) (c : Claim) :
    review check_64b038802951_20 e c = .matchesText ↔ applies check_64b038802951_20 e c :=
  matches_iff check_64b038802951_20 e c
example : tests check_64b038802951_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十一条（节选）　鼓励企业、高等院校、研究开发机构以及其他组织和个人在自创区内设立创新创业孵化载体。
鼓励事项
-/
def check_92f6502760a3_11 : Rule := ⟨.encourage, "", none, "企业、高等院校、研究开发机构以及其他组织和个人在自创区内设立创新创业孵化载体"⟩
theorem rule_92f6502760a3_11 (e : Evidence) (c : Claim) :
    review check_92f6502760a3_11 e c = .matchesText ↔ applies check_92f6502760a3_11 e c :=
  matches_iff check_92f6502760a3_11 e c
example : tests check_92f6502760a3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十四条（节选）　支持自创区内政府设立的研究开发机构在岗位设置、人员聘用、职称评聘、绩效工资内部分配等方面扩大自主权。
支持事项
-/
def check_92f6502760a3_14 : Rule := ⟨.support, "", none, "自创区内政府设立的研究开发机构在岗位设置、人员聘用、职称评聘、绩效工资内部分配等方面扩大自主权"⟩
theorem rule_92f6502760a3_14 (e : Evidence) (c : Claim) :
    review check_92f6502760a3_14 e c = .matchesText ↔ applies check_92f6502760a3_14 e c :=
  matches_iff check_92f6502760a3_14 e c
example : tests check_92f6502760a3_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十二条（节选）　鼓励在自创区内设立信用担保机构、再担保机构；
鼓励事项
-/
def check_92f6502760a3_22 : Rule := ⟨.encourage, "", none, "在自创区内设立信用担保机构、再担保机构"⟩
theorem rule_92f6502760a3_22 (e : Evidence) (c : Claim) :
    review check_92f6502760a3_22 e c = .matchesText ↔ applies check_92f6502760a3_22 e c :=
  matches_iff check_92f6502760a3_22 e c
example : tests check_92f6502760a3_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十三条（节选）　支持小额贷款公司、融资担保公司、融资租赁公司、商业保理公司、地方资产管理公司、创业投资和风险投资机构在自创区内依法依规开展金融服务创新。
支持事项
-/
def check_92f6502760a3_23 : Rule := ⟨.support, "", none, "小额贷款公司、融资担保公司、融资租赁公司、商业保理公司、地方资产管理公司、创业投资和风险投资机构在自创区内依法依规开展金融服务创新"⟩
theorem rule_92f6502760a3_23 (e : Evidence) (c : Claim) :
    review check_92f6502760a3_23 e c = .matchesText ↔ applies check_92f6502760a3_23 e c :=
  matches_iff check_92f6502760a3_23 e c
example : tests check_92f6502760a3_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文节选
第八条（节选）　鼓励创作、出版、制作和传播预防中小学生溺水的图书、广播电视节目和视频作品等。
鼓励事项
-/
def check_e4035c4df3bb_8 : Rule := ⟨.encourage, "", none, "创作、出版、制作和传播预防中小学生溺水的图书、广播电视节目和视频作品等"⟩
theorem rule_e4035c4df3bb_8 (e : Evidence) (c : Claim) :
    review check_e4035c4df3bb_8 e c = .matchesText ↔ applies check_e4035c4df3bb_8 e c :=
  matches_iff check_e4035c4df3bb_8 e c
example : tests check_e4035c4df3bb_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第二十九条（节选）　鼓励有条件的省级高新区申报国家级高新区。
鼓励事项
-/
def check_416b856e0530_29 : Rule := ⟨.encourage, "", some "有条件的", "省级高新区申报国家级高新区"⟩
theorem rule_416b856e0530_29 (e : Evidence) (c : Claim) :
    review check_416b856e0530_29 e c = .matchesText ↔ applies check_416b856e0530_29 e c :=
  matches_iff check_416b856e0530_29 e c
example : tests check_416b856e0530_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
