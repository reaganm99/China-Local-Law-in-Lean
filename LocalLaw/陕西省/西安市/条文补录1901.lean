import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六十七条（节选）　支持在历史文化街区、历史地段、历史文化名镇、名村、传统村落从事与当地特色产业相关的生产经营等传承利用活动，促进原有形态、生活方式的延续传承。
政策表述与事项
-/
def check_d27836e9ba4b_67 : Rule := ⟨"", [.support], .none, "在历史文化街区、历史地段、历史文化名镇、名村、传统村落从事与当地特色产业相关的生产经营等传承利用活动，促进原有形态、生活方式的延续传承"⟩
theorem rule_d27836e9ba4b_67 (e : Evidence) (cs : List Claim) :
    review check_d27836e9ba4b_67 e cs = .matchesText ↔ applies check_d27836e9ba4b_67 e cs :=
  matches_iff check_d27836e9ba4b_67 e cs
example : tests check_d27836e9ba4b_67 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六十九条（节选）　支持在有效保护的基础上，利用西安历史文化名城的历史文化资源，设计旅游线路、开发旅游产品、培育旅游品牌，深化区域旅游合作，推动历史文化与旅游融合发展。
政策表述与事项
-/
def check_d27836e9ba4b_69 : Rule := ⟨"", [.support], .none, "在有效保护的基础上，利用西安历史文化名城的历史文化资源，设计旅游线路、开发旅游产品、培育旅游品牌，深化区域旅游合作，推动历史文化与旅游融合发展"⟩
theorem rule_d27836e9ba4b_69 (e : Evidence) (cs : List Claim) :
    review check_d27836e9ba4b_69 e cs = .matchesText ↔ applies check_d27836e9ba4b_69 e cs :=
  matches_iff check_d27836e9ba4b_69 e cs
example : tests check_d27836e9ba4b_69 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第七十一条（节选）　鼓励结合历史建筑自身特点和周边区域功能定位，利用历史建筑开设博物馆、纪念馆、展览馆、图书馆、非物质文化遗产展示和传承场所，以及经营老字号、特色餐饮、民宿客栈等。
政策表述与事项
-/
def check_d27836e9ba4b_71 : Rule := ⟨"", [.encourage], .none, "结合历史建筑自身特点和周边区域功能定位，利用历史建筑开设博物馆、纪念馆、展览馆、图书馆、非物质文化遗产展示和传承场所，以及经营老字号、特色餐饮、民宿客栈等"⟩
theorem rule_d27836e9ba4b_71 (e : Evidence) (cs : List Claim) :
    review check_d27836e9ba4b_71 e cs = .matchesText ↔ applies check_d27836e9ba4b_71 e cs :=
  matches_iff check_d27836e9ba4b_71 e cs
example : tests check_d27836e9ba4b_71 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第七十二条（节选）　鼓励结合重大历史事件等，依托革命文化遗存组织开展纪念活动，注重发掘整理、宣传展陈革命史料和英烈史迹，弘扬爱国主义精神和革命文化。
政策表述与事项
-/
def check_d27836e9ba4b_72 : Rule := ⟨"", [.encourage], .none, "结合重大历史事件等，依托革命文化遗存组织开展纪念活动，注重发掘整理、宣传展陈革命史料和英烈史迹，弘扬爱国主义精神和革命文化"⟩
theorem rule_d27836e9ba4b_72 (e : Evidence) (cs : List Claim) :
    review check_d27836e9ba4b_72 e cs = .matchesText ↔ applies check_d27836e9ba4b_72 e cs :=
  matches_iff check_d27836e9ba4b_72 e cs
example : tests check_d27836e9ba4b_72 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第七十四条（节选）　鼓励和支持高等院校、职业学校、职业培训机构以及其他社会力量开设相关课程，培养传统技艺人才。
政策表述与事项
-/
def check_d27836e9ba4b_74 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业学校、职业培训机构以及其他社会力量开设相关课程，培养传统技艺人才"⟩
theorem rule_d27836e9ba4b_74 (e : Evidence) (cs : List Claim) :
    review check_d27836e9ba4b_74 e cs = .matchesText ↔ applies check_d27836e9ba4b_74 e cs :=
  matches_iff check_d27836e9ba4b_74 e cs
example : tests check_d27836e9ba4b_74 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第六条（节选）　鼓励社会各界、国内外组织和个人出资设立西安城墙保护基金，用于西安城墙的保护。
政策表述与事项
-/
def check_277ff1d04d15_6 : Rule := ⟨"", [.encourage], .none, "社会各界、国内外组织和个人出资设立西安城墙保护基金，用于西安城墙的保护"⟩
theorem rule_277ff1d04d15_6 (e : Evidence) (cs : List Claim) :
    review check_277ff1d04d15_6 e cs = .matchesText ↔ applies check_277ff1d04d15_6 e cs :=
  matches_iff check_277ff1d04d15_6 e cs
example : tests check_277ff1d04d15_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十九条（节选）　鼓励社会力量参与不可移动文物保护工程、技术保护、文物监控监测、检查巡查、安全保卫等工作，通过采取政府购买服务的方式引入第三方社会服务，提高不可移动文物保护水平。
政策表述与事项
-/
def check_01dfc3440344_49 : Rule := ⟨"", [.encourage], .none, "社会力量参与不可移动文物保护工程、技术保护、文物监控监测、检查巡查、安全保卫等工作，通过采取政府购买服务的方式引入第三方社会服务，提高不可移动文物保护水平"⟩
theorem rule_01dfc3440344_49 (e : Evidence) (cs : List Claim) :
    review check_01dfc3440344_49 e cs = .matchesText ↔ applies check_01dfc3440344_49 e cs :=
  matches_iff check_01dfc3440344_49 e cs
example : tests check_01dfc3440344_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第十一条（节选）　鼓励律师事务所、调解组织、仲裁机构和公证机构等法律服务机构，为会展活动提供专业服务。
政策表述与事项
-/
def check_e3e6db7db8c6_11 : Rule := ⟨"", [.encourage], .none, "律师事务所、调解组织、仲裁机构和公证机构等法律服务机构，为会展活动提供专业服务"⟩
theorem rule_e3e6db7db8c6_11 (e : Evidence) (cs : List Claim) :
    review check_e3e6db7db8c6_11 e cs = .matchesText ↔ applies check_e3e6db7db8c6_11 e cs :=
  matches_iff check_e3e6db7db8c6_11 e cs
example : tests check_e3e6db7db8c6_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第十三条（节选）　鼓励场馆单位制定企业标准，推广场馆标准化服务。
政策表述与事项
-/
def check_e3e6db7db8c6_13 : Rule := ⟨"", [.encourage], .none, "场馆单位制定企业标准，推广场馆标准化服务"⟩
theorem rule_e3e6db7db8c6_13 (e : Evidence) (cs : List Claim) :
    review check_e3e6db7db8c6_13 e cs = .matchesText ↔ applies check_e3e6db7db8c6_13 e cs :=
  matches_iff check_e3e6db7db8c6_13 e cs
example : tests check_e3e6db7db8c6_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第十四条（节选）　支持建立会展业数字化公共服务平台，为举办单位、参展单位选择会展场馆以及展区搭建、物流运输、会展广告等服务提供便利。
政策表述与事项
-/
def check_e3e6db7db8c6_14 : Rule := ⟨"", [.support], .none, "建立会展业数字化公共服务平台，为举办单位、参展单位选择会展场馆以及展区搭建、物流运输、会展广告等服务提供便利"⟩
theorem rule_e3e6db7db8c6_14 (e : Evidence) (cs : List Claim) :
    review check_e3e6db7db8c6_14 e cs = .matchesText ↔ applies check_e3e6db7db8c6_14 e cs :=
  matches_iff check_e3e6db7db8c6_14 e cs
example : tests check_e3e6db7db8c6_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第十八条（节选）　鼓励社会资本参与会展业市场开发、会展场馆和配套设施建设，设立会展业发展基金。
政策表述与事项
-/
def check_e3e6db7db8c6_18 : Rule := ⟨"", [.encourage], .none, "社会资本参与会展业市场开发、会展场馆和配套设施建设，设立会展业发展基金"⟩
theorem rule_e3e6db7db8c6_18 (e : Evidence) (cs : List Claim) :
    review check_e3e6db7db8c6_18 e cs = .matchesText ↔ applies check_e3e6db7db8c6_18 e cs :=
  matches_iff check_e3e6db7db8c6_18 e cs
example : tests check_e3e6db7db8c6_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第七条（节选）　鼓励支持和引导社会组织、企业和个人等社会力量通过各种形式提供、参与养老服务。
政策表述与事项
-/
def check_9d9c457ca49c_7 : Rule := ⟨"", [.encourage, .support, .guide], .none, "社会组织、企业和个人等社会力量通过各种形式提供、参与养老服务"⟩
theorem rule_9d9c457ca49c_7 (e : Evidence) (cs : List Claim) :
    review check_9d9c457ca49c_7 e cs = .matchesText ↔ applies check_9d9c457ca49c_7 e cs :=
  matches_iff check_9d9c457ca49c_7 e cs
example : tests check_9d9c457ca49c_7 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十七条（节选）　鼓励机关、团体、企业事业单位和其他社会组织开放相关场所，为邻近居住的老年人提供就餐、文化、健身、娱乐等服务。
政策表述与事项
-/
def check_9d9c457ca49c_27 : Rule := ⟨"", [.encourage], .none, "机关、团体、企业事业单位和其他社会组织开放相关场所，为邻近居住的老年人提供就餐、文化、健身、娱乐等服务"⟩
theorem rule_9d9c457ca49c_27 (e : Evidence) (cs : List Claim) :
    review check_9d9c457ca49c_27 e cs = .matchesText ↔ applies check_9d9c457ca49c_27 e cs :=
  matches_iff check_9d9c457ca49c_27 e cs
example : tests check_9d9c457ca49c_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十八条（节选）　倡导家庭成员与老年人共同生活或者就近居住，承担照料责任。
政策表述与事项
-/
def check_9d9c457ca49c_28 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住，承担照料责任"⟩
theorem rule_9d9c457ca49c_28 (e : Evidence) (cs : List Claim) :
    review check_9d9c457ca49c_28 e cs = .matchesText ↔ applies check_9d9c457ca49c_28 e cs :=
  matches_iff check_9d9c457ca49c_28 e cs
example : tests check_9d9c457ca49c_28 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十九条（节选）　鼓励邻里互助养老、结对帮扶，提倡健康老年人为患病、残疾、独居老年人提供帮助。
政策表述与事项
-/
def check_9d9c457ca49c_29 : Rule := ⟨"", [.encourage], .none, "邻里互助养老、结对帮扶，提倡健康老年人为患病、残疾、独居老年人提供帮助"⟩
theorem rule_9d9c457ca49c_29 (e : Evidence) (cs : List Claim) :
    review check_9d9c457ca49c_29 e cs = .matchesText ↔ applies check_9d9c457ca49c_29 e cs :=
  matches_iff check_9d9c457ca49c_29 e cs
example : tests check_9d9c457ca49c_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第八条（节选）　鼓励、支持出租汽车行业实行科学管理，推广使用环保节能车辆和先进技术设备，建立完善的指挥调度和监督管理系统。
政策表述与事项
-/
def check_64a2967834fa_8 : Rule := ⟨"", [.encourage, .support], .none, "出租汽车行业实行科学管理，推广使用环保节能车辆和先进技术设备，建立完善的指挥调度和监督管理系统"⟩
theorem rule_64a2967834fa_8 (e : Evidence) (cs : List Claim) :
    review check_64a2967834fa_8 e cs = .matchesText ↔ applies check_64a2967834fa_8 e cs :=
  matches_iff check_64a2967834fa_8 e cs
example : tests check_64a2967834fa_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第二十九条（节选）　鼓励出租汽车经营企业通过兼并、重组、吸收出租汽车个体工商户入股等方式，组建符合现代企业制度要求的出租汽车经营企业，实行规模化、集约化经营。
政策表述与事项
-/
def check_64a2967834fa_29 : Rule := ⟨"", [.encourage], .none, "出租汽车经营企业通过兼并、重组、吸收出租汽车个体工商户入股等方式，组建符合现代企业制度要求的出租汽车经营企业，实行规模化、集约化经营"⟩
theorem rule_64a2967834fa_29 (e : Evidence) (cs : List Claim) :
    review check_64a2967834fa_29 e cs = .matchesText ↔ applies check_64a2967834fa_29 e cs :=
  matches_iff check_64a2967834fa_29 e cs
example : tests check_64a2967834fa_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十三条（节选）　鼓励为旅游者提供量小样多的用餐服务，满足旅游者体验本地特色食品需求。
政策表述与事项
-/
def check_c8d13dc5f9ba_23 : Rule := ⟨"", [.encourage], .none, "为旅游者提供量小样多的用餐服务，满足旅游者体验本地特色食品需求"⟩
theorem rule_c8d13dc5f9ba_23 (e : Evidence) (cs : List Claim) :
    review check_c8d13dc5f9ba_23 e cs = .matchesText ↔ applies check_c8d13dc5f9ba_23 e cs :=
  matches_iff check_c8d13dc5f9ba_23 e cs
example : tests check_c8d13dc5f9ba_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第九条（节选）　鼓励科学研究和技术创新，推广新技术、新材料和新工艺，提高综合管廊建设、运营和管理水平。
政策表述与事项
-/
def check_917b78c19c03_9 : Rule := ⟨"", [.encourage], .none, "科学研究和技术创新，推广新技术、新材料和新工艺，提高综合管廊建设、运营和管理水平"⟩
theorem rule_917b78c19c03_9 (e : Evidence) (cs : List Claim) :
    review check_917b78c19c03_9 e cs = .matchesText ↔ applies check_917b78c19c03_9 e cs :=
  matches_iff check_917b78c19c03_9 e cs
example : tests check_917b78c19c03_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第七条（节选）　鼓励、支持城市污水处理、污泥处置和再生水利用的科学研究，引进和推广先进技术，提高城市污水处理和再生水利用的水平。
政策表述与事项
-/
def check_c71cad8116bb_7 : Rule := ⟨"", [.encourage, .support], .none, "城市污水处理、污泥处置和再生水利用的科学研究，引进和推广先进技术，提高城市污水处理和再生水利用的水平"⟩
theorem rule_c71cad8116bb_7 (e : Evidence) (cs : List Claim) :
    review check_c71cad8116bb_7 e cs = .matchesText ↔ applies check_c71cad8116bb_7 e cs :=
  matches_iff check_c71cad8116bb_7 e cs
example : tests check_c71cad8116bb_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第八条（节选）　鼓励企业和其他经济组织投资建设和经营城市轨道交通，投资者和经营者的合法权益受法律保护。
政策表述与事项
-/
def check_8b2372de0ece_8 : Rule := ⟨"", [.encourage], .none, "企业和其他经济组织投资建设和经营城市轨道交通，投资者和经营者的合法权益受法律保护"⟩
theorem rule_8b2372de0ece_8 (e : Evidence) (cs : List Claim) :
    review check_8b2372de0ece_8 e cs = .matchesText ↔ applies check_8b2372de0ece_8 e cs :=
  matches_iff check_8b2372de0ece_8 e cs
example : tests check_8b2372de0ece_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第七条（节选）　鼓励工业节能创新，推广新技术、新工艺、新产品，促进绿色清洁低碳能源应用。
政策表述与事项
-/
def check_a705fd01a9b7_7 : Rule := ⟨"", [.encourage], .none, "工业节能创新，推广新技术、新工艺、新产品，促进绿色清洁低碳能源应用"⟩
theorem rule_a705fd01a9b7_7 (e : Evidence) (cs : List Claim) :
    review check_a705fd01a9b7_7 e cs = .matchesText ↔ applies check_a705fd01a9b7_7 e cs :=
  matches_iff check_a705fd01a9b7_7 e cs
example : tests check_a705fd01a9b7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第十七条（节选）　鼓励运用合同能源管理、综合能源服务等节能新机制，进行节能技术改造和升级。
政策表述与事项
-/
def check_a705fd01a9b7_17 : Rule := ⟨"", [.encourage], .none, "运用合同能源管理、综合能源服务等节能新机制，进行节能技术改造和升级"⟩
theorem rule_a705fd01a9b7_17 (e : Evidence) (cs : List Claim) :
    review check_a705fd01a9b7_17 e cs = .matchesText ↔ applies check_a705fd01a9b7_17 e cs :=
  matches_iff check_a705fd01a9b7_17 e cs
example : tests check_a705fd01a9b7_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第二十三条（节选）　鼓励重点用能工业企业开展能源审计，根据审计结果制定节能技术改造方案，对节能改造项目的实施情况进行跟踪、落实。
政策表述与事项
-/
def check_a705fd01a9b7_23 : Rule := ⟨"", [.encourage], .none, "重点用能工业企业开展能源审计，根据审计结果制定节能技术改造方案，对节能改造项目的实施情况进行跟踪、落实"⟩
theorem rule_a705fd01a9b7_23 (e : Evidence) (cs : List Claim) :
    review check_a705fd01a9b7_23 e cs = .matchesText ↔ applies check_a705fd01a9b7_23 e cs :=
  matches_iff check_a705fd01a9b7_23 e cs
example : tests check_a705fd01a9b7_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第二十四条（节选）　鼓励支持重点用能工业企业建设能源管控系统，利用智能化、信息化技术，对能源的生产、输配和消耗实施动态监控和管理，改进优化能源平衡，提高能源利用效率及管理水平。
政策表述与事项
-/
def check_a705fd01a9b7_24 : Rule := ⟨"", [.encourage, .support], .none, "重点用能工业企业建设能源管控系统，利用智能化、信息化技术，对能源的生产、输配和消耗实施动态监控和管理，改进优化能源平衡，提高能源利用效率及管理水平"⟩
theorem rule_a705fd01a9b7_24 (e : Evidence) (cs : List Claim) :
    review check_a705fd01a9b7_24 e cs = .matchesText ↔ applies check_a705fd01a9b7_24 e cs :=
  matches_iff check_a705fd01a9b7_24 e cs
example : tests check_a705fd01a9b7_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三十四条（节选）　鼓励道路工程的建设单位在满足使用功能的前提下，优先选用建筑垃圾作为路基垫层。
政策表述与事项
-/
def check_d115a318d2bd_34 : Rule := ⟨"", [.encourage], .none, "道路工程的建设单位在满足使用功能的前提下，优先选用建筑垃圾作为路基垫层"⟩
theorem rule_d115a318d2bd_34 (e : Evidence) (cs : List Claim) :
    review check_d115a318d2bd_34 e cs = .matchesText ↔ applies check_d115a318d2bd_34 e cs :=
  matches_iff check_d115a318d2bd_34 e cs
example : tests check_d115a318d2bd_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第五条（节选）　鼓励国（境）内外的企业和其他经济组织或者个人，在开发区投资兴办高新技术企业、先进技术企业和产品出口企业。
政策表述与事项
-/
def check_55d766e71e23_5 : Rule := ⟨"", [.encourage], .none, "国（境）内外的企业和其他经济组织或者个人，在开发区投资兴办高新技术企业、先进技术企业和产品出口企业"⟩
theorem rule_55d766e71e23_5 (e : Evidence) (cs : List Claim) :
    review check_55d766e71e23_5 e cs = .matchesText ↔ applies check_55d766e71e23_5 e cs :=
  matches_iff check_55d766e71e23_5 e cs
example : tests check_55d766e71e23_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十一条（节选）　鼓励国（境）内外企业和其他经济组织或者个人在开发区依法设立信用担保机构，为中小企业提供融资担保。
政策表述与事项
-/
def check_55d766e71e23_21 : Rule := ⟨"", [.encourage], .none, "国（境）内外企业和其他经济组织或者个人在开发区依法设立信用担保机构，为中小企业提供融资担保"⟩
theorem rule_55d766e71e23_21 (e : Evidence) (cs : List Claim) :
    review check_55d766e71e23_21 e cs = .matchesText ↔ applies check_55d766e71e23_21 e cs :=
  matches_iff check_55d766e71e23_21 e cs
example : tests check_55d766e71e23_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十二条（节选）　鼓励国（境）内外企业和其他经济组织或者个人在开发区设立风险投资机构，开展风险投资业务。
政策表述与事项
-/
def check_55d766e71e23_22 : Rule := ⟨"", [.encourage], .none, "国（境）内外企业和其他经济组织或者个人在开发区设立风险投资机构，开展风险投资业务"⟩
theorem rule_55d766e71e23_22 (e : Evidence) (cs : List Claim) :
    review check_55d766e71e23_22 e cs = .matchesText ↔ applies check_55d766e71e23_22 e cs :=
  matches_iff check_55d766e71e23_22 e cs
example : tests check_55d766e71e23_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十三条（节选）　鼓励国（境）内外企业和其他经济组织或者个人在开发区兴办创业中心以及其他形式的科技企业孵化器，为初创科技企业提供创业服务。
政策表述与事项
-/
def check_55d766e71e23_23 : Rule := ⟨"", [.encourage], .none, "国（境）内外企业和其他经济组织或者个人在开发区兴办创业中心以及其他形式的科技企业孵化器，为初创科技企业提供创业服务"⟩
theorem rule_55d766e71e23_23 (e : Evidence) (cs : List Claim) :
    review check_55d766e71e23_23 e cs = .matchesText ↔ applies check_55d766e71e23_23 e cs :=
  matches_iff check_55d766e71e23_23 e cs
example : tests check_55d766e71e23_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第八条（节选）　鼓励、支持有关企业和行业协会制定、实施扬尘污染防治规范，加强自律管理。
政策表述与事项
-/
def check_725e4391ea74_8 : Rule := ⟨"", [.encourage, .support], .none, "有关企业和行业协会制定、实施扬尘污染防治规范，加强自律管理"⟩
theorem rule_725e4391ea74_8 (e : Evidence) (cs : List Claim) :
    review check_725e4391ea74_8 e cs = .matchesText ↔ applies check_725e4391ea74_8 e cs :=
  matches_iff check_725e4391ea74_8 e cs
example : tests check_725e4391ea74_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第七条（节选）　鼓励发展散装水泥的科学研究和技术创新，大力推广应用散装水泥新技术、新产品、新工艺、新设备。
政策表述与事项
-/
def check_dda4074896c1_7 : Rule := ⟨"", [.encourage], .none, "发展散装水泥的科学研究和技术创新，大力推广应用散装水泥新技术、新产品、新工艺、新设备"⟩
theorem rule_dda4074896c1_7 (e : Evidence) (cs : List Claim) :
    review check_dda4074896c1_7 e cs = .matchesText ↔ applies check_dda4074896c1_7 e cs :=
  matches_iff check_dda4074896c1_7 e cs
example : tests check_dda4074896c1_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第十一条（节选）　鼓励村民委员会、居民委员会、老年教育机构、养老机构、社会组织等通过培训、志愿服务等方式，帮助老年人提高运用智能化技术、产品的能力。
政策表述与事项
-/
def check_6506d34250ff_11 : Rule := ⟨"", [.encourage], .none, "村民委员会、居民委员会、老年教育机构、养老机构、社会组织等通过培训、志愿服务等方式，帮助老年人提高运用智能化技术、产品的能力"⟩
theorem rule_6506d34250ff_11 (e : Evidence) (cs : List Claim) :
    review check_6506d34250ff_11 e cs = .matchesText ↔ applies check_6506d34250ff_11 e cs :=
  matches_iff check_6506d34250ff_11 e cs
example : tests check_6506d34250ff_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第十二条（节选）　鼓励金融、通信、公证、不动产登记等机构对确需本人到场办理的业务，在符合安全与审核要求前提下，为高龄、失能等行动不便的老年人提供上门服务。
政策表述与事项
-/
def check_6506d34250ff_12 : Rule := ⟨"", [.encourage], .none, "金融、通信、公证、不动产登记等机构对确需本人到场办理的业务，在符合安全与审核要求前提下，为高龄、失能等行动不便的老年人提供上门服务"⟩
theorem rule_6506d34250ff_12 (e : Evidence) (cs : List Claim) :
    review check_6506d34250ff_12 e cs = .matchesText ↔ applies check_6506d34250ff_12 e cs :=
  matches_iff check_6506d34250ff_12 e cs
example : tests check_6506d34250ff_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十三条（节选）　支持红十字会、急救中心依法开展公众急救知识、急救技能普及培训，提升公民紧急现场救护能力。
政策表述与事项
-/
def check_b941546247ee_23 : Rule := ⟨"", [.support], .none, "红十字会、急救中心依法开展公众急救知识、急救技能普及培训，提升公民紧急现场救护能力"⟩
theorem rule_b941546247ee_23 (e : Evidence) (cs : List Claim) :
    review check_b941546247ee_23 e cs = .matchesText ↔ applies check_b941546247ee_23 e cs :=
  matches_iff check_b941546247ee_23 e cs
example : tests check_b941546247ee_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十五条（节选）　鼓励和支持国家机关、企业事业单位和其他组织利用本单位场所、设施设立爱心服务点，为环卫工人、户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、休憩如厕等便利服务。
政策表述与事项
-/
def check_b941546247ee_25 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位和其他组织利用本单位场所、设施设立爱心服务点，为环卫工人、户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、休憩如厕等便利服务"⟩
theorem rule_b941546247ee_25 (e : Evidence) (cs : List Claim) :
    review check_b941546247ee_25 e cs = .matchesText ↔ applies check_b941546247ee_25 e cs :=
  matches_iff check_b941546247ee_25 e cs
example : tests check_b941546247ee_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十七条（节选）　鼓励和支持居民委员会、村民委员会制定完善居民公约、村规民约，建立居（村）民议事会、道德评议会、红白理事会、禁赌禁毒会，开展移风易俗和文明社区、文明村镇创建活动。
政策表述与事项
-/
def check_b941546247ee_27 : Rule := ⟨"", [.encourage, .support], .none, "居民委员会、村民委员会制定完善居民公约、村规民约，建立居（村）民议事会、道德评议会、红白理事会、禁赌禁毒会，开展移风易俗和文明社区、文明村镇创建活动"⟩
theorem rule_b941546247ee_27 (e : Evidence) (cs : List Claim) :
    review check_b941546247ee_27 e cs = .matchesText ↔ applies check_b941546247ee_27 e cs :=
  matches_iff check_b941546247ee_27 e cs
example : tests check_b941546247ee_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十八条（节选）　倡导尊老爱幼、家庭和睦、邻里互助、勤俭持家等传统美德，培育传承优良家风家训。
政策表述与事项
-/
def check_b941546247ee_28 : Rule := ⟨"", [.advocate], .none, "尊老爱幼、家庭和睦、邻里互助、勤俭持家等传统美德，培育传承优良家风家训"⟩
theorem rule_b941546247ee_28 (e : Evidence) (cs : List Claim) :
    review check_b941546247ee_28 e cs = .matchesText ↔ applies check_b941546247ee_28 e cs :=
  matches_iff check_b941546247ee_28 e cs
example : tests check_b941546247ee_28 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第二十二条（节选）　鼓励发展文化创意、影视制作、演艺娱乐和文化会展等各类文化旅游产业，举办文化旅游演出和节庆活动。
政策表述与事项
-/
def check_14146639e4df_22 : Rule := ⟨"", [.encourage], .none, "发展文化创意、影视制作、演艺娱乐和文化会展等各类文化旅游产业，举办文化旅游演出和节庆活动"⟩
theorem rule_14146639e4df_22 (e : Evidence) (cs : List Claim) :
    review check_14146639e4df_22 e cs = .matchesText ↔ applies check_14146639e4df_22 e cs :=
  matches_iff check_14146639e4df_22 e cs
example : tests check_14146639e4df_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第二十七条（节选）　鼓励游客服务中心、旅游集散中心、景区、自驾车营地提供免费无线局域网接入服务，推动移动支付、电子门票、智能导游、电子讲解和信息推送等智慧旅游服务功能建设。
政策表述与事项
-/
def check_14146639e4df_27 : Rule := ⟨"", [.encourage], .none, "游客服务中心、旅游集散中心、景区、自驾车营地提供免费无线局域网接入服务，推动移动支付、电子门票、智能导游、电子讲解和信息推送等智慧旅游服务功能建设"⟩
theorem rule_14146639e4df_27 (e : Evidence) (cs : List Claim) :
    review check_14146639e4df_27 e cs = .matchesText ↔ applies check_14146639e4df_27 e cs :=
  matches_iff check_14146639e4df_27 e cs
example : tests check_14146639e4df_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十九条（节选）　鼓励旅游者抵制以不合理的低价组织的旅游活动，对无资质经营旅行社业务，欺诈和强迫旅游者消费等扰乱旅游市场秩序的行为进行投诉和举报。
政策表述与事项
-/
def check_14146639e4df_39 : Rule := ⟨"", [.encourage], .none, "旅游者抵制以不合理的低价组织的旅游活动，对无资质经营旅行社业务，欺诈和强迫旅游者消费等扰乱旅游市场秩序的行为进行投诉和举报"⟩
theorem rule_14146639e4df_39 (e : Evidence) (cs : List Claim) :
    review check_14146639e4df_39 e cs = .matchesText ↔ applies check_14146639e4df_39 e cs :=
  matches_iff check_14146639e4df_39 e cs
example : tests check_14146639e4df_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四十五条（节选）　鼓励景区聘请专家学者和社会知名人士担任讲解员，开办专题讲座，提升景区文化品质。
政策表述与事项
-/
def check_14146639e4df_45 : Rule := ⟨"", [.encourage], .none, "景区聘请专家学者和社会知名人士担任讲解员，开办专题讲座，提升景区文化品质"⟩
theorem rule_14146639e4df_45 (e : Evidence) (cs : List Claim) :
    review check_14146639e4df_45 e cs = .matchesText ↔ applies check_14146639e4df_45 e cs :=
  matches_iff check_14146639e4df_45 e cs
example : tests check_14146639e4df_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第六十九条（节选）　支持旅游行业组织发挥行业监督作用，点评旅游经营者的经营行为、旅游从业人员的服务行为，曝光违法违规行为。
政策表述与事项
-/
def check_14146639e4df_69 : Rule := ⟨"", [.support], .none, "旅游行业组织发挥行业监督作用，点评旅游经营者的经营行为、旅游从业人员的服务行为，曝光违法违规行为"⟩
theorem rule_14146639e4df_69 (e : Evidence) (cs : List Claim) :
    review check_14146639e4df_69 e cs = .matchesText ↔ applies check_14146639e4df_69 e cs :=
  matches_iff check_14146639e4df_69 e cs
example : tests check_14146639e4df_69 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第八条（节选）　倡导合理用车、绿色出行。
政策表述与事项
-/
def check_e298ba20766e_8 : Rule := ⟨"", [.advocate], .none, "合理用车、绿色出行"⟩
theorem rule_e298ba20766e_8 (e : Evidence) (cs : List Claim) :
    review check_e298ba20766e_8 e cs = .matchesText ↔ applies check_e298ba20766e_8 e cs :=
  matches_iff check_e298ba20766e_8 e cs
example : tests check_e298ba20766e_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第六条（节选）　鼓励对村镇建设进行科学研究，推广新技术、新工艺、新材料、新结构，提高建设质量，降低建设成本。
政策表述与事项
-/
def check_d93acc19c5bc_6 : Rule := ⟨"", [.encourage], .none, "对村镇建设进行科学研究，推广新技术、新工艺、新材料、新结构，提高建设质量，降低建设成本"⟩
theorem rule_d93acc19c5bc_6 (e : Evidence) (cs : List Claim) :
    review check_d93acc19c5bc_6 e cs = .matchesText ↔ applies check_d93acc19c5bc_6 e cs :=
  matches_iff check_d93acc19c5bc_6 e cs
example : tests check_d93acc19c5bc_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十七条（节选）　鼓励在开发区规划范围内集中建设符合国家规定占地面积和建筑面积的村民住宅小区，严格控制单家独户建房。
政策表述与事项
-/
def check_d93acc19c5bc_17 : Rule := ⟨"", [.encourage], .none, "在开发区规划范围内集中建设符合国家规定占地面积和建筑面积的村民住宅小区，严格控制单家独户建房"⟩
theorem rule_d93acc19c5bc_17 (e : Evidence) (cs : List Claim) :
    review check_d93acc19c5bc_17 e cs = .matchesText ↔ applies check_d93acc19c5bc_17 e cs :=
  matches_iff check_d93acc19c5bc_17 e cs
example : tests check_d93acc19c5bc_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第七条（节选）　鼓励民用建筑节能科学研究和技术开发，推广新技术、新工艺、新材料、新设备，促进可再生能源应用。
政策表述与事项
-/
def check_954c46650cc6_7 : Rule := ⟨"", [.encourage], .none, "民用建筑节能科学研究和技术开发，推广新技术、新工艺、新材料、新设备，促进可再生能源应用"⟩
theorem rule_954c46650cc6_7 (e : Evidence) (cs : List Claim) :
    review check_954c46650cc6_7 e cs = .matchesText ↔ applies check_954c46650cc6_7 e cs :=
  matches_iff check_954c46650cc6_7 e cs
example : tests check_954c46650cc6_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第十四条（节选）　鼓励和引导农村村民建房采用建筑节能措施。
政策表述与事项
-/
def check_954c46650cc6_14 : Rule := ⟨"", [.encourage, .guide], .none, "农村村民建房采用建筑节能措施"⟩
theorem rule_954c46650cc6_14 (e : Evidence) (cs : List Claim) :
    review check_954c46650cc6_14 e cs = .matchesText ↔ applies check_954c46650cc6_14 e cs :=
  matches_iff check_954c46650cc6_14 e cs
example : tests check_954c46650cc6_14 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十六条（节选）　鼓励应用可再生能源的建设、施工、物业管理单位采取合同能源管理等市场化模式，提高民用建筑能源使用效率。
政策表述与事项
-/
def check_954c46650cc6_46 : Rule := ⟨"", [.encourage], .none, "应用可再生能源的建设、施工、物业管理单位采取合同能源管理等市场化模式，提高民用建筑能源使用效率"⟩
theorem rule_954c46650cc6_46 (e : Evidence) (cs : List Claim) :
    review check_954c46650cc6_46 e cs = .matchesText ↔ applies check_954c46650cc6_46 e cs :=
  matches_iff check_954c46650cc6_46 e cs
example : tests check_954c46650cc6_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第八条（节选）　鼓励和支持气象灾害防御科学技术研究，推广先进的气象灾害防御技术，宣传气象灾害防御知识。
政策表述与事项
-/
def check_d54a50f9525d_8 : Rule := ⟨"", [.encourage, .support], .none, "气象灾害防御科学技术研究，推广先进的气象灾害防御技术，宣传气象灾害防御知识"⟩
theorem rule_d54a50f9525d_8 (e : Evidence) (cs : List Claim) :
    review check_d54a50f9525d_8 e cs = .matchesText ↔ applies check_d54a50f9525d_8 e cs :=
  matches_iff check_d54a50f9525d_8 e cs
example : tests check_d54a50f9525d_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十六条（节选）　鼓励灞河重点区域内地下空间综合利用和公共建筑地下空间整体开发，节约集约土地资源，优化地上空间布局，提升区域环境品质。
政策表述与事项
-/
def check_fb8aa0af7602_16 : Rule := ⟨"", [.encourage], .none, "灞河重点区域内地下空间综合利用和公共建筑地下空间整体开发，节约集约土地资源，优化地上空间布局，提升区域环境品质"⟩
theorem rule_fb8aa0af7602_16 (e : Evidence) (cs : List Claim) :
    review check_fb8aa0af7602_16 e cs = .matchesText ↔ applies check_fb8aa0af7602_16 e cs :=
  matches_iff check_fb8aa0af7602_16 e cs
example : tests check_fb8aa0af7602_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八条（节选）　鼓励业主大会或者其委托的业主委员会、建设单位、物业服务企业委托物业服务第三方评估机构，开展物业项目交接和查验、物业服务标准和费用测算、物业服务质量评估等活动。
政策表述与事项
-/
def check_299bd6a0a564_8 : Rule := ⟨"", [.encourage], .none, "业主大会或者其委托的业主委员会、建设单位、物业服务企业委托物业服务第三方评估机构，开展物业项目交接和查验、物业服务标准和费用测算、物业服务质量评估等活动"⟩
theorem rule_299bd6a0a564_8 (e : Evidence) (cs : List Claim) :
    review check_299bd6a0a564_8 e cs = .matchesText ↔ applies check_299bd6a0a564_8 e cs :=
  matches_iff check_299bd6a0a564_8 e cs
example : tests check_299bd6a0a564_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第七条（节选）　鼓励和支持单位、社会团体以及其他组织开展多种形式的环境噪声污染防治科学知识宣传活动，提高公众环境噪声污染防治的意识。
政策表述与事项
-/
def check_0ca721803c3d_7 : Rule := ⟨"", [.encourage, .support], .none, "单位、社会团体以及其他组织开展多种形式的环境噪声污染防治科学知识宣传活动，提高公众环境噪声污染防治的意识"⟩
theorem rule_0ca721803c3d_7 (e : Evidence) (cs : List Claim) :
    review check_0ca721803c3d_7 e cs = .matchesText ↔ applies check_0ca721803c3d_7 e cs :=
  matches_iff check_0ca721803c3d_7 e cs
example : tests check_0ca721803c3d_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五十五条（节选）　鼓励环保组织、志愿者组织等社会公益组织开展生活垃圾分类宣传动员活动，共同推动生活垃圾分类工作。
政策表述与事项
-/
def check_bd90f033091b_55 : Rule := ⟨"", [.encourage], .none, "环保组织、志愿者组织等社会公益组织开展生活垃圾分类宣传动员活动，共同推动生活垃圾分类工作"⟩
theorem rule_bd90f033091b_55 (e : Evidence) (cs : List Claim) :
    review check_bd90f033091b_55 e cs = .matchesText ↔ applies check_bd90f033091b_55 e cs :=
  matches_iff check_bd90f033091b_55 e cs
example : tests check_bd90f033091b_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第七条（节选）　鼓励中国（陕西）自由贸易试验区西安区域、西安国家自主创新示范区等功能区在知识产权保护体制机制、政策措施、公共服务、对外交流等方面先行先试，发挥引领作用。
政策表述与事项
-/
def check_37092a90541d_7 : Rule := ⟨"", [.encourage], .none, "中国（陕西）自由贸易试验区西安区域、西安国家自主创新示范区等功能区在知识产权保护体制机制、政策措施、公共服务、对外交流等方面先行先试，发挥引领作用"⟩
theorem rule_37092a90541d_7 (e : Evidence) (cs : List Claim) :
    review check_37092a90541d_7 e cs = .matchesText ↔ applies check_37092a90541d_7 e cs :=
  matches_iff check_37092a90541d_7 e cs
example : tests check_37092a90541d_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第二十条（节选）　鼓励和支持行业协会、商会等行业组织建立健全本行业知识产权保护和维权规范，为会员提供知识产权业务培训、信息咨询、风险提示、维权援助等服务，开展知识产权纠纷调解工作，对违反知识产权行业自律规范的会员进行规劝、惩戒。
政策表述与事项
-/
def check_37092a90541d_20 : Rule := ⟨"", [.encourage, .support], .none, "行业协会、商会等行业组织建立健全本行业知识产权保护和维权规范，为会员提供知识产权业务培训、信息咨询、风险提示、维权援助等服务，开展知识产权纠纷调解工作，对违反知识产权行业自律规范的会员进行规劝、惩戒"⟩
theorem rule_37092a90541d_20 (e : Evidence) (cs : List Claim) :
    review check_37092a90541d_20 e cs = .matchesText ↔ applies check_37092a90541d_20 e cs :=
  matches_iff check_37092a90541d_20 e cs
example : tests check_37092a90541d_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第二十二条（节选）　支持依法设立行业性、专业性知识产权纠纷调解组织，开展知识产权纠纷调解。
政策表述与事项
-/
def check_37092a90541d_22 : Rule := ⟨"", [.support], .none, "依法设立行业性、专业性知识产权纠纷调解组织，开展知识产权纠纷调解"⟩
theorem rule_37092a90541d_22 (e : Evidence) (cs : List Claim) :
    review check_37092a90541d_22 e cs = .matchesText ↔ applies check_37092a90541d_22 e cs :=
  matches_iff check_37092a90541d_22 e cs
example : tests check_37092a90541d_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第六条（节选）　支持西咸新区发挥国家级新区、秦创原总窗口示范带动作用，建设具有重要影响力的科技成果转化示范区、人才发展改革示范区、科技金融资源集聚区和未来产业先导区。
政策表述与事项
-/
def check_545fe7bb1520_6 : Rule := ⟨"", [.support], .none, "西咸新区发挥国家级新区、秦创原总窗口示范带动作用，建设具有重要影响力的科技成果转化示范区、人才发展改革示范区、科技金融资源集聚区和未来产业先导区"⟩
theorem rule_545fe7bb1520_6 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_6 e cs = .matchesText ↔ applies check_545fe7bb1520_6 e cs :=
  matches_iff check_545fe7bb1520_6 e cs
example : tests check_545fe7bb1520_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第二十七条（节选）　支持符合条件的企业、高等学校和科研机构参与军民两用技术开发、承担军品配套科研项目，推动军用、民用技术相互转移转化。
政策表述与资格
-/
def check_545fe7bb1520_27 : Rule := ⟨"", [.support], .qualification "符合条件的", "企业、高等学校和科研机构参与军民两用技术开发、承担军品配套科研项目，推动军用、民用技术相互转移转化"⟩
theorem rule_545fe7bb1520_27 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_27 e cs = .matchesText ↔ applies check_545fe7bb1520_27 e cs :=
  matches_iff check_545fe7bb1520_27 e cs
example : tests check_545fe7bb1520_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十一条（节选）　鼓励科技领军企业通过并购、重组、战略合作等方式，整合产业链配套企业，成长为具有产业链控制力的生态主导型企业。
政策表述与事项
-/
def check_545fe7bb1520_31 : Rule := ⟨"", [.encourage], .none, "科技领军企业通过并购、重组、战略合作等方式，整合产业链配套企业，成长为具有产业链控制力的生态主导型企业"⟩
theorem rule_545fe7bb1520_31 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_31 e cs = .matchesText ↔ applies check_545fe7bb1520_31 e cs :=
  matches_iff check_545fe7bb1520_31 e cs
example : tests check_545fe7bb1520_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十二条（节选）　鼓励科技领军企业开放创新资源和应用场景，通过研发众包、企业内部创业和构建企业生态圈等模式，强化企业在产业集群中的创新带动作用。
政策表述与事项
-/
def check_545fe7bb1520_32 : Rule := ⟨"", [.encourage], .none, "科技领军企业开放创新资源和应用场景，通过研发众包、企业内部创业和构建企业生态圈等模式，强化企业在产业集群中的创新带动作用"⟩
theorem rule_545fe7bb1520_32 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_32 e cs = .matchesText ↔ applies check_545fe7bb1520_32 e cs :=
  matches_iff check_545fe7bb1520_32 e cs
example : tests check_545fe7bb1520_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十六条（节选）　鼓励企业与高等学校、科研机构、职业院校等完善产学研融合、多学科交叉的人才培养模式，联合培养产业发展急需的科技创新人才。
政策表述与事项
-/
def check_545fe7bb1520_36 : Rule := ⟨"", [.encourage], .none, "企业与高等学校、科研机构、职业院校等完善产学研融合、多学科交叉的人才培养模式，联合培养产业发展急需的科技创新人才"⟩
theorem rule_545fe7bb1520_36 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_36 e cs = .matchesText ↔ applies check_545fe7bb1520_36 e cs :=
  matches_iff check_545fe7bb1520_36 e cs
example : tests check_545fe7bb1520_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十八条（节选）　引导和支持大国工匠、高技能人才参与技术革新、科技攻关项目。
政策表述与事项
-/
def check_545fe7bb1520_38 : Rule := ⟨"", [.guide, .support], .none, "大国工匠、高技能人才参与技术革新、科技攻关项目"⟩
theorem rule_545fe7bb1520_38 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_38 e cs = .matchesText ↔ applies check_545fe7bb1520_38 e cs :=
  matches_iff check_545fe7bb1520_38 e cs
example : tests check_545fe7bb1520_38 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十九条（节选）　支持企业、高等学校和科研机构等建立市场化的人才发现和引进机制，加强战略性科技创新人才储备。
政策表述与事项
-/
def check_545fe7bb1520_39 : Rule := ⟨"", [.support], .none, "企业、高等学校和科研机构等建立市场化的人才发现和引进机制，加强战略性科技创新人才储备"⟩
theorem rule_545fe7bb1520_39 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_39 e cs = .matchesText ↔ applies check_545fe7bb1520_39 e cs :=
  matches_iff check_545fe7bb1520_39 e cs
example : tests check_545fe7bb1520_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十四条（节选）　鼓励社会资本设立创业投资基金、股权投资基金、并购基金、产业投资基金等，依法开展投资活动。
政策表述与事项
-/
def check_545fe7bb1520_44 : Rule := ⟨"", [.encourage], .none, "社会资本设立创业投资基金、股权投资基金、并购基金、产业投资基金等，依法开展投资活动"⟩
theorem rule_545fe7bb1520_44 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_44 e cs = .matchesText ↔ applies check_545fe7bb1520_44 e cs :=
  matches_iff check_545fe7bb1520_44 e cs
example : tests check_545fe7bb1520_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十五条（节选）　鼓励金融机构依法设立科技金融专营机构，为科技企业提供信用贷款、知识产权质押贷款、股权质押贷款、投贷联动等适应科技创新需求的金融服务。
政策表述与事项
-/
def check_545fe7bb1520_45 : Rule := ⟨"", [.encourage], .none, "金融机构依法设立科技金融专营机构，为科技企业提供信用贷款、知识产权质押贷款、股权质押贷款、投贷联动等适应科技创新需求的金融服务"⟩
theorem rule_545fe7bb1520_45 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_45 e cs = .matchesText ↔ applies check_545fe7bb1520_45 e cs :=
  matches_iff check_545fe7bb1520_45 e cs
example : tests check_545fe7bb1520_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十六条（节选）　支持保险机构依法开展科技保险业务，创新保险产品和服务，为科技企业在产品研发、生产、销售各环节以及数据安全、知识产权保护等方面提供保险服务。
政策表述与事项
-/
def check_545fe7bb1520_46 : Rule := ⟨"", [.support], .none, "保险机构依法开展科技保险业务，创新保险产品和服务，为科技企业在产品研发、生产、销售各环节以及数据安全、知识产权保护等方面提供保险服务"⟩
theorem rule_545fe7bb1520_46 (e : Evidence) (cs : List Claim) :
    review check_545fe7bb1520_46 e cs = .matchesText ↔ applies check_545fe7bb1520_46 e cs :=
  matches_iff check_545fe7bb1520_46 e cs
example : tests check_545fe7bb1520_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第八条（节选）　鼓励和支持秦岭生态环境保护科学研究，推广先进技术，促进科技成果转化应用，提高秦岭生态环境保护科学技术和管理水平。
政策表述与事项
-/
def check_d3c2dd0ec7f5_8 : Rule := ⟨"", [.encourage, .support], .none, "秦岭生态环境保护科学研究，推广先进技术，促进科技成果转化应用，提高秦岭生态环境保护科学技术和管理水平"⟩
theorem rule_d3c2dd0ec7f5_8 (e : Evidence) (cs : List Claim) :
    review check_d3c2dd0ec7f5_8 e cs = .matchesText ↔ applies check_d3c2dd0ec7f5_8 e cs :=
  matches_iff check_d3c2dd0ec7f5_8 e cs
example : tests check_d3c2dd0ec7f5_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十八条（节选）　鼓励单位和个人按照相关技术要求，开展秦岭生态环境公益性修复治理。
政策表述与事项
-/
def check_d3c2dd0ec7f5_78 : Rule := ⟨"", [.encourage], .none, "单位和个人按照相关技术要求，开展秦岭生态环境公益性修复治理"⟩
theorem rule_d3c2dd0ec7f5_78 (e : Evidence) (cs : List Claim) :
    review check_d3c2dd0ec7f5_78 e cs = .matchesText ↔ applies check_d3c2dd0ec7f5_78 e cs :=
  matches_iff check_d3c2dd0ec7f5_78 e cs
example : tests check_d3c2dd0ec7f5_78 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第八十六条（节选）　鼓励律师、法律服务志愿者，对环境公益诉讼提供法律服务。
政策表述与事项
-/
def check_d3c2dd0ec7f5_86 : Rule := ⟨"", [.encourage], .none, "律师、法律服务志愿者，对环境公益诉讼提供法律服务"⟩
theorem rule_d3c2dd0ec7f5_86 (e : Evidence) (cs : List Claim) :
    review check_d3c2dd0ec7f5_86 e cs = .matchesText ↔ applies check_d3c2dd0ec7f5_86 e cs :=
  matches_iff check_d3c2dd0ec7f5_86 e cs
example : tests check_d3c2dd0ec7f5_86 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第七条（节选）　鼓励各类投资主体依照国家有关法律、法规的规定，投资集中供热项目的建设和运营。
政策表述与事项
-/
def check_e4c0864c3966_7 : Rule := ⟨"", [.encourage], .none, "各类投资主体依照国家有关法律、法规的规定，投资集中供热项目的建设和运营"⟩
theorem rule_e4c0864c3966_7 (e : Evidence) (cs : List Claim) :
    review check_e4c0864c3966_7 e cs = .matchesText ↔ applies check_e4c0864c3966_7 e cs :=
  matches_iff check_e4c0864c3966_7 e cs
example : tests check_e4c0864c3966_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
