import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十条（节选）　鼓励土地使用者在符合规划的前提下，通过厂房加层、厂区改造、内部用地整理等途径提高土地利用率。
政策表述与事项
-/
def check_0935029951d5_20 : Rule := ⟨"", [.encourage], .none, "土地使用者在符合规划的前提下，通过厂房加层、厂区改造、内部用地整理等途径提高土地利用率"⟩
theorem rule_0935029951d5_20 (e : Evidence) (cs : List Claim) :
    review check_0935029951d5_20 e cs = .matchesText ↔ applies check_0935029951d5_20 e cs :=
  matches_iff check_0935029951d5_20 e cs
example : tests check_0935029951d5_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二十条（节选）　鼓励中小企业与高等院校、科研院所联合协作，联合兴办各类科技开发机构，进行产学研联合攻关。
政策表述与事项
-/
def check_0463d0d9bf6c_20 : Rule := ⟨"", [.encourage], .none, "中小企业与高等院校、科研院所联合协作，联合兴办各类科技开发机构，进行产学研联合攻关"⟩
theorem rule_0463d0d9bf6c_20 (e : Evidence) (cs : List Claim) :
    review check_0463d0d9bf6c_20 e cs = .matchesText ↔ applies check_0463d0d9bf6c_20 e cs :=
  matches_iff check_0463d0d9bf6c_20 e cs
example : tests check_0463d0d9bf6c_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二十一条（节选）　鼓励和引导中小企业发展战略性新兴产业。
政策表述与事项
-/
def check_0463d0d9bf6c_21 : Rule := ⟨"", [.encourage, .guide], .none, "中小企业发展战略性新兴产业"⟩
theorem rule_0463d0d9bf6c_21 (e : Evidence) (cs : List Claim) :
    review check_0463d0d9bf6c_21 e cs = .matchesText ↔ applies check_0463d0d9bf6c_21 e cs :=
  matches_iff check_0463d0d9bf6c_21 e cs
example : tests check_0463d0d9bf6c_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第八条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺、新设备和新产品。
政策表述与事项
-/
def check_8474f0cee302_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺、新设备和新产品"⟩
theorem rule_8474f0cee302_8 (e : Evidence) (cs : List Claim) :
    review check_8474f0cee302_8 e cs = .matchesText ↔ applies check_8474f0cee302_8 e cs :=
  matches_iff check_8474f0cee302_8 e cs
example : tests check_8474f0cee302_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十七条（节选）　鼓励闲置土地和未开工建设的建设项目用地实施临时绿化，满足覆盖裸露土地防治扬尘的要求。
政策表述与事项
-/
def check_b6151985deb4_17 : Rule := ⟨"", [.encourage], .none, "闲置土地和未开工建设的建设项目用地实施临时绿化，满足覆盖裸露土地防治扬尘的要求"⟩
theorem rule_b6151985deb4_17 (e : Evidence) (cs : List Claim) :
    review check_b6151985deb4_17 e cs = .matchesText ↔ applies check_b6151985deb4_17 e cs :=
  matches_iff check_b6151985deb4_17 e cs
example : tests check_b6151985deb4_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十九条（节选）　鼓励工业遗产在妥善保护的前提下，与文创产业、研学旅行、生态观光等相结合，建设创意园区、主题博物馆、主题文化广场、主题公园等，对工业遗产进行集中展示与合理利用。
政策表述与事项
-/
def check_217b2e9e0490_29 : Rule := ⟨"", [.encourage], .none, "工业遗产在妥善保护的前提下，与文创产业、研学旅行、生态观光等相结合，建设创意园区、主题博物馆、主题文化广场、主题公园等，对工业遗产进行集中展示与合理利用"⟩
theorem rule_217b2e9e0490_29 (e : Evidence) (cs : List Claim) :
    review check_217b2e9e0490_29 e cs = .matchesText ↔ applies check_217b2e9e0490_29 e cs :=
  matches_iff check_217b2e9e0490_29 e cs
example : tests check_217b2e9e0490_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第三十一条（节选）　鼓励开展工业遗产的学术研究和交流活动，挖掘工业遗产价值，推动工业遗产保护利用。
政策表述与事项
-/
def check_217b2e9e0490_31 : Rule := ⟨"", [.encourage], .none, "开展工业遗产的学术研究和交流活动，挖掘工业遗产价值，推动工业遗产保护利用"⟩
theorem rule_217b2e9e0490_31 (e : Evidence) (cs : List Claim) :
    review check_217b2e9e0490_31 e cs = .matchesText ↔ applies check_217b2e9e0490_31 e cs :=
  matches_iff check_217b2e9e0490_31 e cs
example : tests check_217b2e9e0490_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十一条（节选）　鼓励利用财政性资金设立的科学技术基金项目或者科学技术计划项目的授权承担者依法取得的科学技术成果，进入技术市场交易。
政策表述与事项
-/
def check_2b88db53c693_21 : Rule := ⟨"", [.encourage], .none, "利用财政性资金设立的科学技术基金项目或者科学技术计划项目的授权承担者依法取得的科学技术成果，进入技术市场交易"⟩
theorem rule_2b88db53c693_21 (e : Evidence) (cs : List Claim) :
    review check_2b88db53c693_21 e cs = .matchesText ↔ applies check_2b88db53c693_21 e cs :=
  matches_iff check_2b88db53c693_21 e cs
example : tests check_2b88db53c693_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第十八条（节选）　鼓励公民积极参与全民阅读，养成良好阅读习惯。
政策表述与事项
-/
def check_b1296230f444_18 : Rule := ⟨"", [.encourage], .none, "公民积极参与全民阅读，养成良好阅读习惯"⟩
theorem rule_b1296230f444_18 (e : Evidence) (cs : List Claim) :
    review check_b1296230f444_18 e cs = .matchesText ↔ applies check_b1296230f444_18 e cs :=
  matches_iff check_b1296230f444_18 e cs
example : tests check_b1296230f444_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十条（节选）　鼓励和支持公民采取合法、适当、有效的方式实施见义勇为行为。
政策表述与事项
-/
def check_b1296230f444_20 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法、适当、有效的方式实施见义勇为行为"⟩
theorem rule_b1296230f444_20 (e : Evidence) (cs : List Claim) :
    review check_b1296230f444_20 e cs = .matchesText ↔ applies check_b1296230f444_20 e cs :=
  matches_iff check_b1296230f444_20 e cs
example : tests check_b1296230f444_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十一条（节选）　鼓励国家机关、企业事业单位、人民团体、社会组织等依法成立志愿服务队伍，开展志愿服务活动。
政策表述与事项
-/
def check_b1296230f444_21 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、人民团体、社会组织等依法成立志愿服务队伍，开展志愿服务活动"⟩
theorem rule_b1296230f444_21 (e : Evidence) (cs : List Claim) :
    review check_b1296230f444_21 e cs = .matchesText ↔ applies check_b1296230f444_21 e cs :=
  matches_iff check_b1296230f444_21 e cs
example : tests check_b1296230f444_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十四条（节选）　鼓励低碳生活、绿色出行，节约油、水、电、气等公共资源，优先选择步行、骑车或者乘坐公共交通工具出行。
政策表述与事项
-/
def check_b1296230f444_24 : Rule := ⟨"", [.encourage], .none, "低碳生活、绿色出行，节约油、水、电、气等公共资源，优先选择步行、骑车或者乘坐公共交通工具出行"⟩
theorem rule_b1296230f444_24 (e : Evidence) (cs : List Claim) :
    review check_b1296230f444_24 e cs = .matchesText ↔ applies check_b1296230f444_24 e cs :=
  matches_iff check_b1296230f444_24 e cs
example : tests check_b1296230f444_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十六条（节选）　鼓励文明祭祀，提倡环保祭祀、网络祭祀。
政策表述与事项
-/
def check_b1296230f444_26 : Rule := ⟨"", [.encourage], .none, "文明祭祀，提倡环保祭祀、网络祭祀"⟩
theorem rule_b1296230f444_26 (e : Evidence) (cs : List Claim) :
    review check_b1296230f444_26 e cs = .matchesText ↔ applies check_b1296230f444_26 e cs :=
  matches_iff check_b1296230f444_26 e cs
example : tests check_b1296230f444_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十七条（节选）　鼓励节俭操办婚丧喜庆事宜，破除陈规陋习。
政策表述与事项
-/
def check_b1296230f444_27 : Rule := ⟨"", [.encourage], .none, "节俭操办婚丧喜庆事宜，破除陈规陋习"⟩
theorem rule_b1296230f444_27 (e : Evidence) (cs : List Claim) :
    review check_b1296230f444_27 e cs = .matchesText ↔ applies check_b1296230f444_27 e cs :=
  matches_iff check_b1296230f444_27 e cs
example : tests check_b1296230f444_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十八条（节选）　鼓励公民在政府的组织下有序参加自然灾害、事故灾难或者公共卫生事件的应急救援和处置工作，为需要救助的人员提供力所能及的帮助。
政策表述与事项
-/
def check_b1296230f444_28 : Rule := ⟨"", [.encourage], .none, "公民在政府的组织下有序参加自然灾害、事故灾难或者公共卫生事件的应急救援和处置工作，为需要救助的人员提供力所能及的帮助"⟩
theorem rule_b1296230f444_28 (e : Evidence) (cs : List Claim) :
    review check_b1296230f444_28 e cs = .matchesText ↔ applies check_b1296230f444_28 e cs :=
  matches_iff check_b1296230f444_28 e cs
example : tests check_b1296230f444_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十九条（节选）　鼓励和支持国家机关、企业事业单位和其他组织利用本单位场所、设施，设立爱心服务点，为环卫工人、户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、休憩如厕等便利服务。
政策表述与事项
-/
def check_b1296230f444_29 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位和其他组织利用本单位场所、设施，设立爱心服务点，为环卫工人、户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、休憩如厕等便利服务"⟩
theorem rule_b1296230f444_29 (e : Evidence) (cs : List Claim) :
    review check_b1296230f444_29 e cs = .matchesText ↔ applies check_b1296230f444_29 e cs :=
  matches_iff check_b1296230f444_29 e cs
example : tests check_b1296230f444_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第十七条（节选）　鼓励矿产资源节约与综合利用，发展矿业循环经济，推进绿色矿山建设。
政策表述与事项
-/
def check_4e0bb8463de4_17 : Rule := ⟨"", [.encourage], .none, "矿产资源节约与综合利用，发展矿业循环经济，推进绿色矿山建设"⟩
theorem rule_4e0bb8463de4_17 (e : Evidence) (cs : List Claim) :
    review check_4e0bb8463de4_17 e cs = .matchesText ↔ applies check_4e0bb8463de4_17 e cs :=
  matches_iff check_4e0bb8463de4_17 e cs
example : tests check_4e0bb8463de4_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第八条（节选）　鼓励矿山地质环境治理恢复科学技术研究，普及相关科学技术知识，推广应用先进技术和方法。
政策表述与事项
-/
def check_cab53316512f_8 : Rule := ⟨"", [.encourage], .none, "矿山地质环境治理恢复科学技术研究，普及相关科学技术知识，推广应用先进技术和方法"⟩
theorem rule_cab53316512f_8 (e : Evidence) (cs : List Claim) :
    review check_cab53316512f_8 e cs = .matchesText ↔ applies check_cab53316512f_8 e cs :=
  matches_iff check_cab53316512f_8 e cs
example : tests check_cab53316512f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第二十三条（节选）　鼓励企业增加研究开发和技术创新的投入，就本市重点产业开展国际科技合作，以多种方式引进有利于提升产业核心竞争力的专利和技术，对引进的技术进行消化、吸收和再创新。
政策表述与事项
-/
def check_fa3276c16b72_23 : Rule := ⟨"", [.encourage], .none, "企业增加研究开发和技术创新的投入，就本市重点产业开展国际科技合作，以多种方式引进有利于提升产业核心竞争力的专利和技术，对引进的技术进行消化、吸收和再创新"⟩
theorem rule_fa3276c16b72_23 (e : Evidence) (cs : List Claim) :
    review check_fa3276c16b72_23 e cs = .matchesText ↔ applies check_fa3276c16b72_23 e cs :=
  matches_iff check_fa3276c16b72_23 e cs
example : tests check_fa3276c16b72_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第二十六条（节选）　鼓励企业重视人才培训工作，制定人才培训规划和继续教育规划，建立职工岗位技术培训制度，提高职工的科学文化素质和生产技术水平。
政策表述与事项
-/
def check_fa3276c16b72_26 : Rule := ⟨"", [.encourage], .none, "企业重视人才培训工作，制定人才培训规划和继续教育规划，建立职工岗位技术培训制度，提高职工的科学文化素质和生产技术水平"⟩
theorem rule_fa3276c16b72_26 (e : Evidence) (cs : List Claim) :
    review check_fa3276c16b72_26 e cs = .matchesText ↔ applies check_fa3276c16b72_26 e cs :=
  matches_iff check_fa3276c16b72_26 e cs
example : tests check_fa3276c16b72_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十三条（节选）　鼓励和支持农业科学技术研究开发机构，围绕本地区农业的重大课题进行研究，允许农业科学技术研究开发机构销售自己培育并经审定的优良品种。
政策表述与事项
-/
def check_fa3276c16b72_33 : Rule := ⟨"", [.encourage, .support], .none, "农业科学技术研究开发机构，围绕本地区农业的重大课题进行研究，允许农业科学技术研究开发机构销售自己培育并经审定的优良品种"⟩
theorem rule_fa3276c16b72_33 (e : Evidence) (cs : List Claim) :
    review check_fa3276c16b72_33 e cs = .matchesText ↔ applies check_fa3276c16b72_33 e cs :=
  matches_iff check_fa3276c16b72_33 e cs
example : tests check_fa3276c16b72_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十九条（节选）　鼓励农村集体经济组织和农民个人兴建水塘等蓄水工程，适时拦蓄雨水、洪水，增加有效水源。
政策表述与事项
-/
def check_28f13bc2917b_29 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织和农民个人兴建水塘等蓄水工程，适时拦蓄雨水、洪水，增加有效水源"⟩
theorem rule_28f13bc2917b_29 (e : Evidence) (cs : List Claim) :
    review check_28f13bc2917b_29 e cs = .matchesText ↔ applies check_28f13bc2917b_29 e cs :=
  matches_iff check_28f13bc2917b_29 e cs
example : tests check_28f13bc2917b_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第四条（节选）　鼓励国内外企业、教学、科研单位以及其他经济组织和个人在高新区投资兴办高新技术企业或科研机构，从事高新技术产品的研究、开发、生产、经营和咨询等活动。
政策表述与事项
-/
def check_6d29969ce931_4 : Rule := ⟨"", [.encourage], .none, "国内外企业、教学、科研单位以及其他经济组织和个人在高新区投资兴办高新技术企业或科研机构，从事高新技术产品的研究、开发、生产、经营和咨询等活动"⟩
theorem rule_6d29969ce931_4 (e : Evidence) (cs : List Claim) :
    review check_6d29969ce931_4 e cs = .matchesText ↔ applies check_6d29969ce931_4 e cs :=
  matches_iff check_6d29969ce931_4 e cs
example : tests check_6d29969ce931_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二十三条（节选）　鼓励归国留学人员和外地专家到高新区实施成果转化，兴办高新技术企业。
政策表述与事项
-/
def check_6d29969ce931_23 : Rule := ⟨"", [.encourage], .none, "归国留学人员和外地专家到高新区实施成果转化，兴办高新技术企业"⟩
theorem rule_6d29969ce931_23 (e : Evidence) (cs : List Claim) :
    review check_6d29969ce931_23 e cs = .matchesText ↔ applies check_6d29969ce931_23 e cs :=
  matches_iff check_6d29969ce931_23 e cs
example : tests check_6d29969ce931_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
