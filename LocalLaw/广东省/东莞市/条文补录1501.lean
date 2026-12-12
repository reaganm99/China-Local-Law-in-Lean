import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第十三条（节选）　鼓励招标人对无失信记录的中小微企业或者信用记录良好的投标人给予减免投标保证金的优惠待遇。
鼓励事项
-/
def check_1b25e04c884f_13 : Rule := ⟨.encourage, "", none, "招标人对无失信记录的中小微企业或者信用记录良好的投标人给予减免投标保证金的优惠待遇"⟩
theorem rule_1b25e04c884f_13 (e : Evidence) (c : Claim) :
    review check_1b25e04c884f_13 e c = .matchesText ↔ applies check_1b25e04c884f_13 e c :=
  matches_iff check_1b25e04c884f_13 e c
example : tests check_1b25e04c884f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第五十二条（节选）　鼓励第三方参与公平竞争审查工作。
鼓励事项
-/
def check_1b25e04c884f_52 : Rule := ⟨.encourage, "", none, "第三方参与公平竞争审查工作"⟩
theorem rule_1b25e04c884f_52 (e : Evidence) (c : Claim) :
    review check_1b25e04c884f_52 e c = .matchesText ↔ applies check_1b25e04c884f_52 e c :=
  matches_iff check_1b25e04c884f_52 e c
example : tests check_1b25e04c884f_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二十二条（节选）　鼓励犬只经营、诊疗机构、动物保护组织依法参与养犬登记、犬只免疫、医学观察和犬只收治等工作；
鼓励事项
-/
def check_f7977615917f_22 : Rule := ⟨.encourage, "", none, "犬只经营、诊疗机构、动物保护组织依法参与养犬登记、犬只免疫、医学观察和犬只收治等工作"⟩
theorem rule_f7977615917f_22 (e : Evidence) (c : Claim) :
    review check_f7977615917f_22 e c = .matchesText ↔ applies check_f7977615917f_22 e c :=
  matches_iff check_f7977615917f_22 e c
example : tests check_f7977615917f_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第二十五条（节选）　鼓励和支持出租屋安装简易喷淋、联网型火灾探测报警器等技防设施。
鼓励与支持事项
-/
def check_571dfc43995f_25 : Rule := ⟨.both, "", none, "出租屋安装简易喷淋、联网型火灾探测报警器等技防设施"⟩
theorem rule_571dfc43995f_25 (e : Evidence) (c : Claim) :
    review check_571dfc43995f_25 e c = .matchesText ↔ applies check_571dfc43995f_25 e c :=
  matches_iff check_571dfc43995f_25 e c
example : tests check_571dfc43995f_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第二十七条（节选）　鼓励将成片的出租屋共同委托物业服务企业或者有相关管理资质与能力的组织实施对该片区的出租屋服务和管理工作。
鼓励事项
-/
def check_571dfc43995f_27 : Rule := ⟨.encourage, "", none, "将成片的出租屋共同委托物业服务企业或者有相关管理资质与能力的组织实施对该片区的出租屋服务和管理工作"⟩
theorem rule_571dfc43995f_27 (e : Evidence) (c : Claim) :
    review check_571dfc43995f_27 e c = .matchesText ↔ applies check_571dfc43995f_27 e c :=
  matches_iff check_571dfc43995f_27 e c
example : tests check_571dfc43995f_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十八条（节选）　支持和鼓励设立旧家具交易、置换、捐赠场所和网络平台。
鼓励与支持事项
-/
def check_fa0e74f8f417_38 : Rule := ⟨.both, "", none, "设立旧家具交易、置换、捐赠场所和网络平台"⟩
theorem rule_fa0e74f8f417_38 (e : Evidence) (c : Claim) :
    review check_fa0e74f8f417_38 e c = .matchesText ↔ applies check_fa0e74f8f417_38 e c :=
  matches_iff check_fa0e74f8f417_38 e c
example : tests check_fa0e74f8f417_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第二十九条（节选）　鼓励国家机关、企业事业单位、人民团体和社会组织工作人员、专业技术人员、公众人物等带头参加志愿服务活动。
鼓励事项
-/
def check_c6ed0a405891_29 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、人民团体和社会组织工作人员、专业技术人员、公众人物等带头参加志愿服务活动"⟩
theorem rule_c6ed0a405891_29 (e : Evidence) (c : Claim) :
    review check_c6ed0a405891_29 e c = .matchesText ↔ applies check_c6ed0a405891_29 e c :=
  matches_iff check_c6ed0a405891_29 e c
example : tests check_c6ed0a405891_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第十七条（节选）　鼓励推进建筑废弃物资源化利用。
鼓励事项
-/
def check_01c1ef5b7e52_17 : Rule := ⟨.encourage, "", none, "推进建筑废弃物资源化利用"⟩
theorem rule_01c1ef5b7e52_17 (e : Evidence) (c : Claim) :
    review check_01c1ef5b7e52_17 e c = .matchesText ↔ applies check_01c1ef5b7e52_17 e c :=
  matches_iff check_01c1ef5b7e52_17 e c
example : tests check_01c1ef5b7e52_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第十三条（节选）　鼓励电动自行车销售者实行带牌销售。
鼓励事项
-/
def check_005da758baf8_13 : Rule := ⟨.encourage, "", none, "电动自行车销售者实行带牌销售"⟩
theorem rule_005da758baf8_13 (e : Evidence) (c : Claim) :
    review check_005da758baf8_13 e c = .matchesText ↔ applies check_005da758baf8_13 e c :=
  matches_iff check_005da758baf8_13 e c
example : tests check_005da758baf8_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第十五条（节选）　鼓励采取以旧换新、折价回购等方式回收废旧或者不符合现行国家标准的电动自行车。
鼓励事项
-/
def check_005da758baf8_15 : Rule := ⟨.encourage, "", none, "采取以旧换新、折价回购等方式回收废旧或者不符合现行国家标准的电动自行车"⟩
theorem rule_005da758baf8_15 (e : Evidence) (c : Claim) :
    review check_005da758baf8_15 e c = .matchesText ↔ applies check_005da758baf8_15 e c :=
  matches_iff check_005da758baf8_15 e c
example : tests check_005da758baf8_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第三十三条（节选）　鼓励电动自行车所有人投保第三者责任险、驾乘人员意外伤害保险和车辆盗抢险等险种。
鼓励事项
-/
def check_005da758baf8_33 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任险、驾乘人员意外伤害保险和车辆盗抢险等险种"⟩
theorem rule_005da758baf8_33 (e : Evidence) (c : Claim) :
    review check_005da758baf8_33 e c = .matchesText ↔ applies check_005da758baf8_33 e c :=
  matches_iff check_005da758baf8_33 e c
example : tests check_005da758baf8_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第三十四条（节选）　鼓励和支持在电动自行车集中停放点设置智能充电设施。
鼓励与支持事项
-/
def check_005da758baf8_34 : Rule := ⟨.both, "", none, "在电动自行车集中停放点设置智能充电设施"⟩
theorem rule_005da758baf8_34 (e : Evidence) (c : Claim) :
    review check_005da758baf8_34 e c = .matchesText ↔ applies check_005da758baf8_34 e c :=
  matches_iff check_005da758baf8_34 e c
example : tests check_005da758baf8_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第十八条（节选）　支持高等院校、科研机构等参与流域保护科学研究活动。
支持事项
-/
def check_5f2ea196e95c_18 : Rule := ⟨.support, "", none, "高等院校、科研机构等参与流域保护科学研究活动"⟩
theorem rule_5f2ea196e95c_18 (e : Evidence) (c : Claim) :
    review check_5f2ea196e95c_18 e c = .matchesText ↔ applies check_5f2ea196e95c_18 e c :=
  matches_iff check_5f2ea196e95c_18 e c
example : tests check_5f2ea196e95c_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第五条（节选）　鼓励将非物质文化遗产保护工作纳入村规民约和居民公约。
鼓励事项
-/
def check_3dc571c50201_5 : Rule := ⟨.encourage, "", none, "将非物质文化遗产保护工作纳入村规民约和居民公约"⟩
theorem rule_3dc571c50201_5 (e : Evidence) (c : Claim) :
    review check_3dc571c50201_5 e c = .matchesText ↔ applies check_3dc571c50201_5 e c :=
  matches_iff check_3dc571c50201_5 e c
example : tests check_3dc571c50201_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第六条（节选）　鼓励公民、法人和其他组织向市文化主管部门提供非物质文化遗产信息。
鼓励事项
-/
def check_3dc571c50201_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向市文化主管部门提供非物质文化遗产信息"⟩
theorem rule_3dc571c50201_6 (e : Evidence) (c : Claim) :
    review check_3dc571c50201_6 e c = .matchesText ↔ applies check_3dc571c50201_6 e c :=
  matches_iff check_3dc571c50201_6 e c
example : tests check_3dc571c50201_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第二十九条（节选）　鼓励非物质文化遗产代表性项目的保护单位和代表性传承人创作开发具有地方特色的文艺作品和文创产品。
鼓励事项
-/
def check_3dc571c50201_29 : Rule := ⟨.encourage, "", none, "非物质文化遗产代表性项目的保护单位和代表性传承人创作开发具有地方特色的文艺作品和文创产品"⟩
theorem rule_3dc571c50201_29 (e : Evidence) (c : Claim) :
    review check_3dc571c50201_29 e c = .matchesText ↔ applies check_3dc571c50201_29 e c :=
  matches_iff check_3dc571c50201_29 e c
example : tests check_3dc571c50201_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第三十一条（节选）　支持代表性传承人参与职业教育教学与理论研究；
支持事项
-/
def check_3dc571c50201_31 : Rule := ⟨.support, "", none, "代表性传承人参与职业教育教学与理论研究"⟩
theorem rule_3dc571c50201_31 (e : Evidence) (c : Claim) :
    review check_3dc571c50201_31 e c = .matchesText ↔ applies check_3dc571c50201_31 e c :=
  matches_iff check_3dc571c50201_31 e c
example : tests check_3dc571c50201_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
