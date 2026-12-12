import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第五条（节选）　鼓励将历史文化遗产保护事项纳入居民公约、村规民约。
鼓励事项
-/
def check_d27836e9ba4b_5 : Rule := ⟨.encourage, "", none, "将历史文化遗产保护事项纳入居民公约、村规民约"⟩
theorem rule_d27836e9ba4b_5 (e : Evidence) (c : Claim) :
    review check_d27836e9ba4b_5 e c = .matchesText ↔ applies check_d27836e9ba4b_5 e c :=
  matches_iff check_d27836e9ba4b_5 e c
example : tests check_d27836e9ba4b_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十条（节选）　鼓励公民、法人和其他组织以设立社会基金、投资、捐赠、认养、提供技术服务等方式参与西安历史文化名城保护利用工作。
鼓励事项
-/
def check_d27836e9ba4b_10 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以设立社会基金、投资、捐赠、认养、提供技术服务等方式参与西安历史文化名城保护利用工作"⟩
theorem rule_d27836e9ba4b_10 (e : Evidence) (c : Claim) :
    review check_d27836e9ba4b_10 e c = .matchesText ↔ applies check_d27836e9ba4b_10 e c :=
  matches_iff check_d27836e9ba4b_10 e c
example : tests check_d27836e9ba4b_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十一条（节选）　鼓励社会组织、企业事业单位等社会力量通过市民公开课、专题报告、专家讲座、场景体验等方式开展西安历史文化名城保护宣传活动。
鼓励事项
-/
def check_d27836e9ba4b_11 : Rule := ⟨.encourage, "", none, "社会组织、企业事业单位等社会力量通过市民公开课、专题报告、专家讲座、场景体验等方式开展西安历史文化名城保护宣传活动"⟩
theorem rule_d27836e9ba4b_11 (e : Evidence) (c : Claim) :
    review check_d27836e9ba4b_11 e c = .matchesText ↔ applies check_d27836e9ba4b_11 e c :=
  matches_iff check_d27836e9ba4b_11 e c
example : tests check_d27836e9ba4b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六十二条（节选）　鼓励和支持历史城区、历史文化街区、历史地段、历史文化名镇、名村、传统村落、历史建筑、工业遗产等保护对象的合理利用和有序开放。
鼓励与支持事项
-/
def check_d27836e9ba4b_62 : Rule := ⟨.both, "", none, "历史城区、历史文化街区、历史地段、历史文化名镇、名村、传统村落、历史建筑、工业遗产等保护对象的合理利用和有序开放"⟩
theorem rule_d27836e9ba4b_62 (e : Evidence) (c : Claim) :
    review check_d27836e9ba4b_62 e c = .matchesText ↔ applies check_d27836e9ba4b_62 e c :=
  matches_iff check_d27836e9ba4b_62 e c
example : tests check_d27836e9ba4b_62 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六十八条（节选）　支持弘扬中华优秀传统文化、反映西安历史文化特色的影视文学作品创作、传统服饰设计制作、动漫游戏产业开发、研学体验产品推广。
支持事项
-/
def check_d27836e9ba4b_68 : Rule := ⟨.support, "", none, "弘扬中华优秀传统文化、反映西安历史文化特色的影视文学作品创作、传统服饰设计制作、动漫游戏产业开发、研学体验产品推广"⟩
theorem rule_d27836e9ba4b_68 (e : Evidence) (c : Claim) :
    review check_d27836e9ba4b_68 e c = .matchesText ↔ applies check_d27836e9ba4b_68 e c :=
  matches_iff check_d27836e9ba4b_68 e c
example : tests check_d27836e9ba4b_68 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第七十三条（节选）　鼓励单位和个人依法开展非物质文化遗产搜集、整理、研究和保护利用。
鼓励事项
-/
def check_d27836e9ba4b_73 : Rule := ⟨.encourage, "", none, "单位和个人依法开展非物质文化遗产搜集、整理、研究和保护利用"⟩
theorem rule_d27836e9ba4b_73 (e : Evidence) (c : Claim) :
    review check_d27836e9ba4b_73 e c = .matchesText ↔ applies check_d27836e9ba4b_73 e c :=
  matches_iff check_d27836e9ba4b_73 e c
example : tests check_d27836e9ba4b_73 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十三条（节选）　鼓励企业事业单位、社会团体、个人对中等职业教育提供资助和捐赠。
鼓励事项
-/
def check_ab9b3469abc2_23 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体、个人对中等职业教育提供资助和捐赠"⟩
theorem rule_ab9b3469abc2_23 (e : Evidence) (c : Claim) :
    review check_ab9b3469abc2_23 e c = .matchesText ↔ applies check_ab9b3469abc2_23 e c :=
  matches_iff check_ab9b3469abc2_23 e c
example : tests check_ab9b3469abc2_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二十二条（节选）　支持培育和引进医疗卫生、养老健康、教育培训等民生保障方面的会展活动。
支持事项
-/
def check_e3e6db7db8c6_22 : Rule := ⟨.support, "", none, "培育和引进医疗卫生、养老健康、教育培训等民生保障方面的会展活动"⟩
theorem rule_e3e6db7db8c6_22 (e : Evidence) (c : Claim) :
    review check_e3e6db7db8c6_22 e c = .matchesText ↔ applies check_e3e6db7db8c6_22 e c :=
  matches_iff check_e3e6db7db8c6_22 e c
example : tests check_e3e6db7db8c6_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二十三条（节选）　鼓励利用丝绸之路国际博览会、欧亚经济论坛、中国国际通用航空大会、中国西部文化产业博览会等会展平台开展投资推介和资源、项目对接。
鼓励事项
-/
def check_e3e6db7db8c6_23 : Rule := ⟨.encourage, "", none, "利用丝绸之路国际博览会、欧亚经济论坛、中国国际通用航空大会、中国西部文化产业博览会等会展平台开展投资推介和资源、项目对接"⟩
theorem rule_e3e6db7db8c6_23 (e : Evidence) (c : Claim) :
    review check_e3e6db7db8c6_23 e c = .matchesText ↔ applies check_e3e6db7db8c6_23 e c :=
  matches_iff check_e3e6db7db8c6_23 e c
example : tests check_e3e6db7db8c6_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二十五条（节选）　鼓励高等学校、职业院校按照市场需求设置会展业相关专业或者课程。
鼓励事项
-/
def check_e3e6db7db8c6_25 : Rule := ⟨.encourage, "", none, "高等学校、职业院校按照市场需求设置会展业相关专业或者课程"⟩
theorem rule_e3e6db7db8c6_25 (e : Evidence) (c : Claim) :
    review check_e3e6db7db8c6_25 e c = .matchesText ↔ applies check_e3e6db7db8c6_25 e c :=
  matches_iff check_e3e6db7db8c6_25 e c
example : tests check_e3e6db7db8c6_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第十条（节选）　鼓励自然人、法人和其他组织以投资、捐赠、资助等方式参与公园的建设和管理。
鼓励事项
-/
def check_429505fb179b_10 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织以投资、捐赠、资助等方式参与公园的建设和管理"⟩
theorem rule_429505fb179b_10 (e : Evidence) (c : Claim) :
    review check_429505fb179b_10 e c = .matchesText ↔ applies check_429505fb179b_10 e c :=
  matches_iff check_429505fb179b_10 e c
example : tests check_429505fb179b_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十五条（节选）　鼓励支持二级以下综合医院、专科医院、职工医院等转型开展医养结合服务。
鼓励与支持事项
-/
def check_9d9c457ca49c_45 : Rule := ⟨.both, "", none, "二级以下综合医院、专科医院、职工医院等转型开展医养结合服务"⟩
theorem rule_9d9c457ca49c_45 (e : Evidence) (c : Claim) :
    review check_9d9c457ca49c_45 e c = .matchesText ↔ applies check_9d9c457ca49c_45 e c :=
  matches_iff check_9d9c457ca49c_45 e c
example : tests check_9d9c457ca49c_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第四条（节选）　鼓励、支持一切组织和个人对餐饮浪费行为进行社会监督。
鼓励与支持事项
-/
def check_c8d13dc5f9ba_4 : Rule := ⟨.both, "", none, "一切组织和个人对餐饮浪费行为进行社会监督"⟩
theorem rule_c8d13dc5f9ba_4 (e : Evidence) (c : Claim) :
    review check_c8d13dc5f9ba_4 e c = .matchesText ↔ applies check_c8d13dc5f9ba_4 e c :=
  matches_iff check_c8d13dc5f9ba_4 e c
example : tests check_c8d13dc5f9ba_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十二条（节选）　鼓励社会团体、餐饮企业依法制定、实施覆盖食材采购、烹饪制作、餐饮服务、人员管理的反餐饮浪费相关团体标准、企业标准。
鼓励事项
-/
def check_c8d13dc5f9ba_12 : Rule := ⟨.encourage, "", none, "社会团体、餐饮企业依法制定、实施覆盖食材采购、烹饪制作、餐饮服务、人员管理的反餐饮浪费相关团体标准、企业标准"⟩
theorem rule_c8d13dc5f9ba_12 (e : Evidence) (c : Claim) :
    review check_c8d13dc5f9ba_12 e c = .matchesText ↔ applies check_c8d13dc5f9ba_12 e c :=
  matches_iff check_c8d13dc5f9ba_12 e c
example : tests check_c8d13dc5f9ba_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第十条（节选）　鼓励单位和个人出资参与古树名木的保护。
鼓励事项
-/
def check_61d81efdf0f2_10 : Rule := ⟨.encourage, "", none, "单位和个人出资参与古树名木的保护"⟩
theorem rule_61d81efdf0f2_10 (e : Evidence) (c : Claim) :
    review check_61d81efdf0f2_10 e c = .matchesText ↔ applies check_61d81efdf0f2_10 e c :=
  matches_iff check_61d81efdf0f2_10 e c
example : tests check_61d81efdf0f2_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第八条（节选）　鼓励城市供水和节约用水科学技术研发、应用和推广。
鼓励事项
-/
def check_ae05c865e4a8_8 : Rule := ⟨.encourage, "", none, "城市供水和节约用水科学技术研发、应用和推广"⟩
theorem rule_ae05c865e4a8_8 (e : Evidence) (c : Claim) :
    review check_ae05c865e4a8_8 e c = .matchesText ↔ applies check_ae05c865e4a8_8 e c :=
  matches_iff check_ae05c865e4a8_8 e c
example : tests check_ae05c865e4a8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第八条（节选）　鼓励管线单位参与综合管廊投资建设和运营。
鼓励事项
-/
def check_917b78c19c03_8 : Rule := ⟨.encourage, "", none, "管线单位参与综合管廊投资建设和运营"⟩
theorem rule_917b78c19c03_8 (e : Evidence) (c : Claim) :
    review check_917b78c19c03_8 e c = .matchesText ↔ applies check_917b78c19c03_8 e c :=
  matches_iff check_917b78c19c03_8 e c
example : tests check_917b78c19c03_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二十二条（节选）　鼓励单位和个人兴办市容环境卫生专业作业企业。
鼓励事项
-/
def check_1ea097c8c981_22 : Rule := ⟨.encourage, "", none, "单位和个人兴办市容环境卫生专业作业企业"⟩
theorem rule_1ea097c8c981_22 (e : Evidence) (c : Claim) :
    review check_1ea097c8c981_22 e c = .matchesText ↔ applies check_1ea097c8c981_22 e c :=
  matches_iff check_1ea097c8c981_22 e c
example : tests check_1ea097c8c981_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十二条（节选）　鼓励有条件的单位自建分散式污水处理设施。
鼓励事项
-/
def check_c71cad8116bb_22 : Rule := ⟨.encourage, "", some "有条件的", "单位自建分散式污水处理设施"⟩
theorem rule_c71cad8116bb_22 (e : Evidence) (c : Claim) :
    review check_c71cad8116bb_22 e c = .matchesText ↔ applies check_c71cad8116bb_22 e c :=
  matches_iff check_c71cad8116bb_22 e c
example : tests check_c71cad8116bb_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第八条（节选）　鼓励单位和个人以投资、捐资、认养、植树纪念等方式参与城市绿化建设和管理工作。
鼓励事项
-/
def check_b6800c02fabb_8 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐资、认养、植树纪念等方式参与城市绿化建设和管理工作"⟩
theorem rule_b6800c02fabb_8 (e : Evidence) (c : Claim) :
    review check_b6800c02fabb_8 e c = .matchesText ↔ applies check_b6800c02fabb_8 e c :=
  matches_iff check_b6800c02fabb_8 e c
example : tests check_b6800c02fabb_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第八条（节选）　鼓励行业协会在工业节能规划及节能标准的制定和实施、节能技术推广、能源消费统计、节能宣传培训和信息咨询、能效水平对标达标等方面发挥作用。
鼓励事项
-/
def check_a705fd01a9b7_8 : Rule := ⟨.encourage, "", none, "行业协会在工业节能规划及节能标准的制定和实施、节能技术推广、能源消费统计、节能宣传培训和信息咨询、能效水平对标达标等方面发挥作用"⟩
theorem rule_a705fd01a9b7_8 (e : Evidence) (c : Claim) :
    review check_a705fd01a9b7_8 e c = .matchesText ↔ applies check_a705fd01a9b7_8 e c :=
  matches_iff check_a705fd01a9b7_8 e c
example : tests check_a705fd01a9b7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十七条（节选）　鼓励建筑装饰装修采用节能、节材、防火、环保的绿色材料。
鼓励事项
-/
def check_f4013dba9c85_47 : Rule := ⟨.encourage, "", none, "建筑装饰装修采用节能、节材、防火、环保的绿色材料"⟩
theorem rule_f4013dba9c85_47 (e : Evidence) (c : Claim) :
    review check_f4013dba9c85_47 e c = .matchesText ↔ applies check_f4013dba9c85_47 e c :=
  matches_iff check_f4013dba9c85_47 e c
example : tests check_f4013dba9c85_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第四条（节选）　鼓励支持有利于科学发展、快速发展的体制机制改革和工作创新。
鼓励与支持事项
-/
def check_9d14d03d1de7_4 : Rule := ⟨.both, "", none, "有利于科学发展、快速发展的体制机制改革和工作创新"⟩
theorem rule_9d14d03d1de7_4 (e : Evidence) (c : Claim) :
    review check_9d14d03d1de7_4 e c = .matchesText ↔ applies check_9d14d03d1de7_4 e c :=
  matches_iff check_9d14d03d1de7_4 e c
example : tests check_9d14d03d1de7_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第九条（节选）　鼓励增加面向老年人的特色文化体育服务项目。
鼓励事项
-/
def check_6506d34250ff_9 : Rule := ⟨.encourage, "", none, "增加面向老年人的特色文化体育服务项目"⟩
theorem rule_6506d34250ff_9 (e : Evidence) (c : Claim) :
    review check_6506d34250ff_9 e c = .matchesText ↔ applies check_6506d34250ff_9 e c :=
  matches_iff check_6506d34250ff_9 e c
example : tests check_6506d34250ff_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第十三条（节选）　鼓励法律服务机构对老年人减免服务费用。
鼓励事项
-/
def check_6506d34250ff_13 : Rule := ⟨.encourage, "", none, "法律服务机构对老年人减免服务费用"⟩
theorem rule_6506d34250ff_13 (e : Evidence) (c : Claim) :
    review check_6506d34250ff_13 e c = .matchesText ↔ applies check_6506d34250ff_13 e c :=
  matches_iff check_6506d34250ff_13 e c
example : tests check_6506d34250ff_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十四条（节选）　鼓励和支持公民参加志愿服务活动和依法设立各类志愿服务组织。
鼓励与支持事项
-/
def check_b941546247ee_24 : Rule := ⟨.both, "", none, "公民参加志愿服务活动和依法设立各类志愿服务组织"⟩
theorem rule_b941546247ee_24 (e : Evidence) (c : Claim) :
    review check_b941546247ee_24 e c = .matchesText ↔ applies check_b941546247ee_24 e c :=
  matches_iff check_b941546247ee_24 e c
example : tests check_b941546247ee_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十六条（节选）　鼓励国家机关、企业事业单位和其他组织积极开展文明单位、文明校园等创建活动。
鼓励事项
-/
def check_b941546247ee_26 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织积极开展文明单位、文明校园等创建活动"⟩
theorem rule_b941546247ee_26 (e : Evidence) (c : Claim) :
    review check_b941546247ee_26 e c = .matchesText ↔ applies check_b941546247ee_26 e c :=
  matches_iff check_b941546247ee_26 e c
example : tests check_b941546247ee_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第十八条（节选）　鼓励利用荒地、荒坡、荒滩、荒山、垃圾场、废弃厂矿、废弃学校等开发旅游项目。
鼓励事项
-/
def check_14146639e4df_18 : Rule := ⟨.encourage, "", none, "利用荒地、荒坡、荒滩、荒山、垃圾场、废弃厂矿、废弃学校等开发旅游项目"⟩
theorem rule_14146639e4df_18 (e : Evidence) (c : Claim) :
    review check_14146639e4df_18 e c = .matchesText ↔ applies check_14146639e4df_18 e c :=
  matches_iff check_14146639e4df_18 e c
example : tests check_14146639e4df_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第二十五条（节选）　鼓励各类媒体推广宣传本市自然景观、人文景观、民俗风情等。
鼓励事项
-/
def check_14146639e4df_25 : Rule := ⟨.encourage, "", none, "各类媒体推广宣传本市自然景观、人文景观、民俗风情等"⟩
theorem rule_14146639e4df_25 (e : Evidence) (c : Claim) :
    review check_14146639e4df_25 e c = .matchesText ↔ applies check_14146639e4df_25 e c :=
  matches_iff check_14146639e4df_25 e c
example : tests check_14146639e4df_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十二条（节选）　鼓励单位对外开放内部厕所。
鼓励事项
-/
def check_14146639e4df_32 : Rule := ⟨.encourage, "", none, "单位对外开放内部厕所"⟩
theorem rule_14146639e4df_32 (e : Evidence) (c : Claim) :
    review check_14146639e4df_32 e c = .matchesText ↔ applies check_14146639e4df_32 e c :=
  matches_iff check_14146639e4df_32 e c
example : tests check_14146639e4df_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第九条（节选）　鼓励对违法停车、违法从事停车经营、擅自占用公共停车位等行为进行举报；
鼓励事项
-/
def check_e298ba20766e_9 : Rule := ⟨.encourage, "", none, "对违法停车、违法从事停车经营、擅自占用公共停车位等行为进行举报"⟩
theorem rule_e298ba20766e_9 (e : Evidence) (c : Claim) :
    review check_e298ba20766e_9 e c = .matchesText ↔ applies check_e298ba20766e_9 e c :=
  matches_iff check_e298ba20766e_9 e c
example : tests check_e298ba20766e_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第九条（节选）　鼓励机动车和非道路移动机械排气污染防治先进技术的科学研究和开发应用。
鼓励事项
-/
def check_ae33cec9d551_9 : Rule := ⟨.encourage, "", none, "机动车和非道路移动机械排气污染防治先进技术的科学研究和开发应用"⟩
theorem rule_ae33cec9d551_9 (e : Evidence) (c : Claim) :
    review check_ae33cec9d551_9 e c = .matchesText ↔ applies check_ae33cec9d551_9 e c :=
  matches_iff check_ae33cec9d551_9 e c
example : tests check_ae33cec9d551_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十九条（节选）　鼓励单位和个人投资、捐资兴建村庄供水、排水、环境卫生等基础设施、公共设施。
鼓励事项
-/
def check_d93acc19c5bc_19 : Rule := ⟨.encourage, "", none, "单位和个人投资、捐资兴建村庄供水、排水、环境卫生等基础设施、公共设施"⟩
theorem rule_d93acc19c5bc_19 (e : Evidence) (c : Claim) :
    review check_d93acc19c5bc_19 e c = .matchesText ↔ applies check_d93acc19c5bc_19 e c :=
  matches_iff check_d93acc19c5bc_19 e c
example : tests check_d93acc19c5bc_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第四十二条（节选）　鼓励有条件的镇和村庄逐步建立污水处理设施。
鼓励事项
-/
def check_d93acc19c5bc_42 : Rule := ⟨.encourage, "", some "有条件的", "镇和村庄逐步建立污水处理设施"⟩
theorem rule_d93acc19c5bc_42 (e : Evidence) (c : Claim) :
    review check_d93acc19c5bc_42 e c = .matchesText ↔ applies check_d93acc19c5bc_42 e c :=
  matches_iff check_d93acc19c5bc_42 e c
example : tests check_d93acc19c5bc_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第二十五条（节选）　鼓励有条件的建设项目采用节能预制装配式施工方式。
鼓励事项
-/
def check_954c46650cc6_25 : Rule := ⟨.encourage, "", some "有条件的", "建设项目采用节能预制装配式施工方式"⟩
theorem rule_954c46650cc6_25 (e : Evidence) (c : Claim) :
    review check_954c46650cc6_25 e c = .matchesText ↔ applies check_954c46650cc6_25 e c :=
  matches_iff check_954c46650cc6_25 e c
example : tests check_954c46650cc6_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十三条（节选）　鼓励新建民用建筑和既有民用建筑节能改造项目选择应用适合的可再生能源。
鼓励事项
-/
def check_954c46650cc6_43 : Rule := ⟨.encourage, "", none, "新建民用建筑和既有民用建筑节能改造项目选择应用适合的可再生能源"⟩
theorem rule_954c46650cc6_43 (e : Evidence) (c : Claim) :
    review check_954c46650cc6_43 e c = .matchesText ↔ applies check_954c46650cc6_43 e c :=
  matches_iff check_954c46650cc6_43 e c
example : tests check_954c46650cc6_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十五条（节选）　鼓励发展再生水源热泵、污水源热泵、土壤源热泵等热泵系统替代常规能源。
鼓励事项
-/
def check_954c46650cc6_45 : Rule := ⟨.encourage, "", none, "发展再生水源热泵、污水源热泵、土壤源热泵等热泵系统替代常规能源"⟩
theorem rule_954c46650cc6_45 (e : Evidence) (c : Claim) :
    review check_954c46650cc6_45 e c = .matchesText ↔ applies check_954c46650cc6_45 e c :=
  matches_iff check_954c46650cc6_45 e c
example : tests check_954c46650cc6_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十三条（节选）　鼓励公共建筑在符合强制性标准的前提下进行立体绿化。
鼓励事项
-/
def check_fb8aa0af7602_13 : Rule := ⟨.encourage, "", none, "公共建筑在符合强制性标准的前提下进行立体绿化"⟩
theorem rule_fb8aa0af7602_13 (e : Evidence) (c : Claim) :
    review check_fb8aa0af7602_13 e c = .matchesText ↔ applies check_fb8aa0af7602_13 e c :=
  matches_iff check_fb8aa0af7602_13 e c
example : tests check_fb8aa0af7602_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第三条（节选）　鼓励国家工作人员、现役军人、医务人员、教职工和高等学校在校学生率先献血；
鼓励事项
-/
def check_9bda1af5ee4e_3 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人、医务人员、教职工和高等学校在校学生率先献血"⟩
theorem rule_9bda1af5ee4e_3 (e : Evidence) (c : Claim) :
    review check_9bda1af5ee4e_3 e c = .matchesText ↔ applies check_9bda1af5ee4e_3 e c :=
  matches_iff check_9bda1af5ee4e_3 e c
example : tests check_9bda1af5ee4e_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第十七条（节选）　鼓励血站为献血者购买相关保险。
鼓励事项
-/
def check_9bda1af5ee4e_17 : Rule := ⟨.encourage, "", none, "血站为献血者购买相关保险"⟩
theorem rule_9bda1af5ee4e_17 (e : Evidence) (c : Claim) :
    review check_9bda1af5ee4e_17 e c = .matchesText ↔ applies check_9bda1af5ee4e_17 e c :=
  matches_iff check_9bda1af5ee4e_17 e c
example : tests check_9bda1af5ee4e_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第十三条（节选）　鼓励生活垃圾源头减量、分类投放、分类处理、资源化利用等方面的新技术、新工艺、新材料、新装备的研发和应用。
鼓励事项
-/
def check_bd90f033091b_13 : Rule := ⟨.encourage, "", none, "生活垃圾源头减量、分类投放、分类处理、资源化利用等方面的新技术、新工艺、新材料、新装备的研发和应用"⟩
theorem rule_bd90f033091b_13 (e : Evidence) (c : Claim) :
    review check_bd90f033091b_13 e c = .matchesText ↔ applies check_bd90f033091b_13 e c :=
  matches_iff check_bd90f033091b_13 e c
example : tests check_bd90f033091b_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十四条（节选）　鼓励生活垃圾处理单位投保环境污染责任保险。
鼓励事项
-/
def check_bd90f033091b_44 : Rule := ⟨.encourage, "", none, "生活垃圾处理单位投保环境污染责任保险"⟩
theorem rule_bd90f033091b_44 (e : Evidence) (c : Claim) :
    review check_bd90f033091b_44 e c = .matchesText ↔ applies check_bd90f033091b_44 e c :=
  matches_iff check_bd90f033091b_44 e c
example : tests check_bd90f033091b_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五十一条（节选）　鼓励在商场、超市、便利店等经营场所设立便民回收设施。
鼓励事项
-/
def check_bd90f033091b_51 : Rule := ⟨.encourage, "", none, "在商场、超市、便利店等经营场所设立便民回收设施"⟩
theorem rule_bd90f033091b_51 (e : Evidence) (c : Claim) :
    review check_bd90f033091b_51 e c = .matchesText ↔ applies check_bd90f033091b_51 e c :=
  matches_iff check_bd90f033091b_51 e c
example : tests check_bd90f033091b_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第六条（节选）　鼓励新闻媒体、网络平台等通过多种形式开展知识产权保护的公益宣传和舆论监督。
鼓励事项
-/
def check_37092a90541d_6 : Rule := ⟨.encourage, "", none, "新闻媒体、网络平台等通过多种形式开展知识产权保护的公益宣传和舆论监督"⟩
theorem rule_37092a90541d_6 (e : Evidence) (c : Claim) :
    review check_37092a90541d_6 e c = .matchesText ↔ applies check_37092a90541d_6 e c :=
  matches_iff check_37092a90541d_6 e c
example : tests check_37092a90541d_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十一条（节选）　鼓励高等学校、科研机构、企业把科技成果转化创造的经济效益和社会效益等作为科技创新人才聘用、职称评定和薪酬激励等的重要依据。
鼓励事项
-/
def check_545fe7bb1520_41 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、企业把科技成果转化创造的经济效益和社会效益等作为科技创新人才聘用、职称评定和薪酬激励等的重要依据"⟩
theorem rule_545fe7bb1520_41 (e : Evidence) (c : Claim) :
    review check_545fe7bb1520_41 e c = .matchesText ↔ applies check_545fe7bb1520_41 e c :=
  matches_iff check_545fe7bb1520_41 e c
example : tests check_545fe7bb1520_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十二条（节选）　鼓励企业与高等学校、科研机构建立科技创新人才流动机制。
鼓励事项
-/
def check_545fe7bb1520_42 : Rule := ⟨.encourage, "", none, "企业与高等学校、科研机构建立科技创新人才流动机制"⟩
theorem rule_545fe7bb1520_42 (e : Evidence) (c : Claim) :
    review check_545fe7bb1520_42 e c = .matchesText ↔ applies check_545fe7bb1520_42 e c :=
  matches_iff check_545fe7bb1520_42 e c
example : tests check_545fe7bb1520_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七条（节选）　支持秦岭生态环境保护公益事业。
支持事项
-/
def check_d3c2dd0ec7f5_7 : Rule := ⟨.support, "", none, "秦岭生态环境保护公益事业"⟩
theorem rule_d3c2dd0ec7f5_7 (e : Evidence) (c : Claim) :
    review check_d3c2dd0ec7f5_7 e c = .matchesText ↔ applies check_d3c2dd0ec7f5_7 e c :=
  matches_iff check_d3c2dd0ec7f5_7 e c
example : tests check_d3c2dd0ec7f5_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二十八条（节选）　鼓励单位和个人投资建设停车场、库。
鼓励事项
-/
def check_7a974c3dd5b4_28 : Rule := ⟨.encourage, "", none, "单位和个人投资建设停车场、库"⟩
theorem rule_7a974c3dd5b4_28 (e : Evidence) (c : Claim) :
    review check_7a974c3dd5b4_28 e c = .matchesText ↔ applies check_7a974c3dd5b4_28 e c :=
  matches_iff check_7a974c3dd5b4_28 e c
example : tests check_7a974c3dd5b4_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第七条（节选）　鼓励相关行业协会、社会团体、志愿者组织参与限制养犬管理活动。
鼓励事项
-/
def check_763c0c26e42b_7 : Rule := ⟨.encourage, "", none, "相关行业协会、社会团体、志愿者组织参与限制养犬管理活动"⟩
theorem rule_763c0c26e42b_7 (e : Evidence) (c : Claim) :
    review check_763c0c26e42b_7 e c = .matchesText ↔ applies check_763c0c26e42b_7 e c :=
  matches_iff check_763c0c26e42b_7 e c
example : tests check_763c0c26e42b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第三十二条（节选）　鼓励养犬人、养犬单位对饲养的犬只实施绝育措施。
鼓励事项
-/
def check_763c0c26e42b_32 : Rule := ⟨.encourage, "", none, "养犬人、养犬单位对饲养的犬只实施绝育措施"⟩
theorem rule_763c0c26e42b_32 (e : Evidence) (c : Claim) :
    review check_763c0c26e42b_32 e c = .matchesText ↔ applies check_763c0c26e42b_32 e c :=
  matches_iff check_763c0c26e42b_32 e c
example : tests check_763c0c26e42b_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第十九条（节选）　鼓励公民、法人和其他组织为家庭暴力受害人提供多种形式的救助。
鼓励事项
-/
def check_0e210d04a60f_19 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织为家庭暴力受害人提供多种形式的救助"⟩
theorem rule_0e210d04a60f_19 (e : Evidence) (c : Claim) :
    review check_0e210d04a60f_19 e c = .matchesText ↔ applies check_0e210d04a60f_19 e c :=
  matches_iff check_0e210d04a60f_19 e c
example : tests check_0e210d04a60f_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
