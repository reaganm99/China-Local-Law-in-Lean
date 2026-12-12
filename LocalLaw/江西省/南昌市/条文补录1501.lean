import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第十八条（节选）　鼓励开展包装废弃物、建筑废弃物、废旧轮胎、污水处理产生的污泥等生产、生活的废弃物无害化处理和资源化利用。
鼓励事项
-/
def check_ee196aaff2f9_18 : Rule := ⟨.encourage, "", none, "开展包装废弃物、建筑废弃物、废旧轮胎、污水处理产生的污泥等生产、生活的废弃物无害化处理和资源化利用"⟩
theorem rule_ee196aaff2f9_18 (e : Evidence) (c : Claim) :
    review check_ee196aaff2f9_18 e c = .matchesText ↔ applies check_ee196aaff2f9_18 e c :=
  matches_iff check_ee196aaff2f9_18 e c
example : tests check_ee196aaff2f9_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第二十三条（节选）　鼓励新建商品居住建筑一次性装修到位。
鼓励事项
-/
def check_ee196aaff2f9_23 : Rule := ⟨.encourage, "", none, "新建商品居住建筑一次性装修到位"⟩
theorem rule_ee196aaff2f9_23 (e : Evidence) (c : Claim) :
    review check_ee196aaff2f9_23 e c = .matchesText ↔ applies check_ee196aaff2f9_23 e c :=
  matches_iff check_ee196aaff2f9_23 e c
example : tests check_ee196aaff2f9_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三十条（节选）　鼓励城市重要道路、景观河道两侧的建筑利用内光外透减少景观照明能耗。
鼓励事项
-/
def check_ee196aaff2f9_30 : Rule := ⟨.encourage, "", none, "城市重要道路、景观河道两侧的建筑利用内光外透减少景观照明能耗"⟩
theorem rule_ee196aaff2f9_30 (e : Evidence) (c : Claim) :
    review check_ee196aaff2f9_30 e c = .matchesText ↔ applies check_ee196aaff2f9_30 e c :=
  matches_iff check_ee196aaff2f9_30 e c
example : tests check_ee196aaff2f9_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十七条（节选）　鼓励社会资本参与低碳发展的基础设施建设和运营。
鼓励事项
-/
def check_ee196aaff2f9_47 : Rule := ⟨.encourage, "", none, "社会资本参与低碳发展的基础设施建设和运营"⟩
theorem rule_ee196aaff2f9_47 (e : Evidence) (c : Claim) :
    review check_ee196aaff2f9_47 e c = .matchesText ↔ applies check_ee196aaff2f9_47 e c :=
  matches_iff check_ee196aaff2f9_47 e c
example : tests check_ee196aaff2f9_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第八条（节选）　鼓励科研机构、大专院校、企业和个人研究开发科技含量高、拥有自主知识产权的新型墙体材料以及相关技术、设备和工艺。
鼓励事项
-/
def check_7bbd16edca40_8 : Rule := ⟨.encourage, "", none, "科研机构、大专院校、企业和个人研究开发科技含量高、拥有自主知识产权的新型墙体材料以及相关技术、设备和工艺"⟩
theorem rule_7bbd16edca40_8 (e : Evidence) (c : Claim) :
    review check_7bbd16edca40_8 e c = .matchesText ↔ applies check_7bbd16edca40_8 e c :=
  matches_iff check_7bbd16edca40_8 e c
example : tests check_7bbd16edca40_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第二十五条（节选）　鼓励养犬人对饲养的犬只实施绝育措施。
鼓励事项
-/
def check_9646b249413f_25 : Rule := ⟨.encourage, "", none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_9646b249413f_25 (e : Evidence) (c : Claim) :
    review check_9646b249413f_25 e c = .matchesText ↔ applies check_9646b249413f_25 e c :=
  matches_iff check_9646b249413f_25 e c
example : tests check_9646b249413f_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第二十五条（节选）　鼓励沿湖农村使用液化气、电能、太阳能等清洁能源。
鼓励事项
-/
def check_ec0337586ab5_25 : Rule := ⟨.encourage, "", none, "沿湖农村使用液化气、电能、太阳能等清洁能源"⟩
theorem rule_ec0337586ab5_25 (e : Evidence) (c : Claim) :
    review check_ec0337586ab5_25 e c = .matchesText ↔ applies check_ec0337586ab5_25 e c :=
  matches_iff check_ec0337586ab5_25 e c
example : tests check_ec0337586ab5_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第八条（节选）　鼓励个人和单位以捐赠、投资、成立公益性组织、提供技术和志愿服务等多种方式参与历史文化名城的保护工作。
鼓励事项
-/
def check_1b54e1fab548_8 : Rule := ⟨.encourage, "", none, "个人和单位以捐赠、投资、成立公益性组织、提供技术和志愿服务等多种方式参与历史文化名城的保护工作"⟩
theorem rule_1b54e1fab548_8 (e : Evidence) (c : Claim) :
    review check_1b54e1fab548_8 e c = .matchesText ↔ applies check_1b54e1fab548_8 e c :=
  matches_iff check_1b54e1fab548_8 e c
example : tests check_1b54e1fab548_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第四十二条（节选）　鼓励社会资本和入廊管线单位参与投资、建设和运营地下综合管廊。
鼓励事项
-/
def check_34d68d0bc6cb_42 : Rule := ⟨.encourage, "", none, "社会资本和入廊管线单位参与投资、建设和运营地下综合管廊"⟩
theorem rule_34d68d0bc6cb_42 (e : Evidence) (c : Claim) :
    review check_34d68d0bc6cb_42 e c = .matchesText ↔ applies check_34d68d0bc6cb_42 e c :=
  matches_iff check_34d68d0bc6cb_42 e c
example : tests check_34d68d0bc6cb_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第十二条（节选）　鼓励建设单位、施工单位优先使用可现场回收利用的建筑垃圾。
鼓励事项
-/
def check_d6e0ab594e11_12 : Rule := ⟨.encourage, "", none, "建设单位、施工单位优先使用可现场回收利用的建筑垃圾"⟩
theorem rule_d6e0ab594e11_12 (e : Evidence) (c : Claim) :
    review check_d6e0ab594e11_12 e c = .matchesText ↔ applies check_d6e0ab594e11_12 e c :=
  matches_iff check_d6e0ab594e11_12 e c
example : tests check_d6e0ab594e11_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三十条（节选）　鼓励医疗机构为居家老年人开展互联网远程医疗服务。
鼓励事项
-/
def check_4883b5fc2504_30 : Rule := ⟨.encourage, "", none, "医疗机构为居家老年人开展互联网远程医疗服务"⟩
theorem rule_4883b5fc2504_30 (e : Evidence) (c : Claim) :
    review check_4883b5fc2504_30 e c = .matchesText ↔ applies check_4883b5fc2504_30 e c :=
  matches_iff check_4883b5fc2504_30 e c
example : tests check_4883b5fc2504_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二十二条（节选）　鼓励符合安置条件的退伍军人自谋职业。
鼓励事项
-/
def check_608bec242744_22 : Rule := ⟨.encourage, "", none, "符合安置条件的退伍军人自谋职业"⟩
theorem rule_608bec242744_22 (e : Evidence) (c : Claim) :
    review check_608bec242744_22 e c = .matchesText ↔ applies check_608bec242744_22 e c :=
  matches_iff check_608bec242744_22 e c
example : tests check_608bec242744_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第四十条（节选）　鼓励居民、业主委员会、居民委员会以及服务提供商等多元主体参与数字社区建设和管理。
鼓励事项
-/
def check_807617607413_40 : Rule := ⟨.encourage, "", none, "居民、业主委员会、居民委员会以及服务提供商等多元主体参与数字社区建设和管理"⟩
theorem rule_807617607413_40 (e : Evidence) (c : Claim) :
    review check_807617607413_40 e c = .matchesText ↔ applies check_807617607413_40 e c :=
  matches_iff check_807617607413_40 e c
example : tests check_807617607413_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十一条（节选）　支持以挂职兼职、技术咨询、项目合作等方式柔性引进高层次人才。
支持事项
-/
def check_807617607413_61 : Rule := ⟨.support, "", none, "以挂职兼职、技术咨询、项目合作等方式柔性引进高层次人才"⟩
theorem rule_807617607413_61 (e : Evidence) (c : Claim) :
    review check_807617607413_61 e c = .matchesText ↔ applies check_807617607413_61 e c :=
  matches_iff check_807617607413_61 e c
example : tests check_807617607413_61 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十条（节选）　鼓励企业、社会组织对其职工、成员的文明行为进行表彰奖励。
鼓励事项
-/
def check_ba6bf778f9ca_20 : Rule := ⟨.encourage, "", none, "企业、社会组织对其职工、成员的文明行为进行表彰奖励"⟩
theorem rule_ba6bf778f9ca_20 (e : Evidence) (c : Claim) :
    review check_ba6bf778f9ca_20 e c = .matchesText ↔ applies check_ba6bf778f9ca_20 e c :=
  matches_iff check_ba6bf778f9ca_20 e c
example : tests check_ba6bf778f9ca_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十二条（节选）　鼓励、支持公民、法人和其他组织开展扶贫、助残、救孤、济困、赈灾捐赠以及助老、助学、助医等慈善活动,依法保护慈善组织和从事慈善活动人员的合法权益。
鼓励与支持事项
-/
def check_ba6bf778f9ca_22 : Rule := ⟨.both, "", none, "公民、法人和其他组织开展扶贫、助残、救孤、济困、赈灾捐赠以及助老、助学、助医等慈善活动,依法保护慈善组织和从事慈善活动人员的合法权益"⟩
theorem rule_ba6bf778f9ca_22 (e : Evidence) (c : Claim) :
    review check_ba6bf778f9ca_22 e c = .matchesText ↔ applies check_ba6bf778f9ca_22 e c :=
  matches_iff check_ba6bf778f9ca_22 e c
example : tests check_ba6bf778f9ca_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十五条（节选）　鼓励在人口密集的公共场所设置自动体外除颤器等急救设备。
鼓励事项
-/
def check_ba6bf778f9ca_25 : Rule := ⟨.encourage, "", none, "在人口密集的公共场所设置自动体外除颤器等急救设备"⟩
theorem rule_ba6bf778f9ca_25 (e : Evidence) (c : Claim) :
    review check_ba6bf778f9ca_25 e c = .matchesText ↔ applies check_ba6bf778f9ca_25 e c :=
  matches_iff check_ba6bf778f9ca_25 e c
example : tests check_ba6bf778f9ca_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十一条（节选）　鼓励机关、社会团体、企业事业单位向社会免费开放本单位卫生间。
鼓励事项
-/
def check_ba6bf778f9ca_31 : Rule := ⟨.encourage, "", none, "机关、社会团体、企业事业单位向社会免费开放本单位卫生间"⟩
theorem rule_ba6bf778f9ca_31 (e : Evidence) (c : Claim) :
    review check_ba6bf778f9ca_31 e c = .matchesText ↔ applies check_ba6bf778f9ca_31 e c :=
  matches_iff check_ba6bf778f9ca_31 e c
example : tests check_ba6bf778f9ca_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第八条（节选）　鼓励、支持社会力量开展消防公益宣传、火灾预防、消防安全救助等消防志愿服务活动。
鼓励与支持事项
-/
def check_41fd782ea5b0_8 : Rule := ⟨.both, "", none, "社会力量开展消防公益宣传、火灾预防、消防安全救助等消防志愿服务活动"⟩
theorem rule_41fd782ea5b0_8 (e : Evidence) (c : Claim) :
    review check_41fd782ea5b0_8 e c = .matchesText ↔ applies check_41fd782ea5b0_8 e c :=
  matches_iff check_41fd782ea5b0_8 e c
example : tests check_41fd782ea5b0_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十一条（节选）　鼓励燃气经营企业投保燃气安全生产责任险。
鼓励事项
-/
def check_dfc427545f59_41 : Rule := ⟨.encourage, "", none, "燃气经营企业投保燃气安全生产责任险"⟩
theorem rule_dfc427545f59_41 (e : Evidence) (c : Claim) :
    review check_dfc427545f59_41 e c = .matchesText ↔ applies check_dfc427545f59_41 e c :=
  matches_iff check_dfc427545f59_41 e c
example : tests check_dfc427545f59_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十九条（节选）　鼓励机关、团体、企业事业单位和其他组织开展无烟机关、无烟医院、无烟学校等无烟环境建设。
鼓励事项
-/
def check_467c592e8ec3_29 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和其他组织开展无烟机关、无烟医院、无烟学校等无烟环境建设"⟩
theorem rule_467c592e8ec3_29 (e : Evidence) (c : Claim) :
    review check_467c592e8ec3_29 e c = .matchesText ↔ applies check_467c592e8ec3_29 e c :=
  matches_iff check_467c592e8ec3_29 e c
example : tests check_467c592e8ec3_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第十二条（节选）　鼓励电动自行车生产者、销售者和维修者采取以旧换新、折价回购等方式回收废旧或者不符合强制性国家标准的电动自行车。
鼓励事项
-/
def check_fc47150c1b83_12 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者和维修者采取以旧换新、折价回购等方式回收废旧或者不符合强制性国家标准的电动自行车"⟩
theorem rule_fc47150c1b83_12 (e : Evidence) (c : Claim) :
    review check_fc47150c1b83_12 e c = .matchesText ↔ applies check_fc47150c1b83_12 e c :=
  matches_iff check_fc47150c1b83_12 e c
example : tests check_fc47150c1b83_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三十七条（节选）　鼓励电动自行车所有人投保电动自行车第三者责任保险、人身意外伤害险和财产损失险。
鼓励事项
-/
def check_fc47150c1b83_37 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保电动自行车第三者责任保险、人身意外伤害险和财产损失险"⟩
theorem rule_fc47150c1b83_37 (e : Evidence) (c : Claim) :
    review check_fc47150c1b83_37 e c = .matchesText ↔ applies check_fc47150c1b83_37 e c :=
  matches_iff check_fc47150c1b83_37 e c
example : tests check_fc47150c1b83_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第八条（节选）　鼓励对住宅区老旧电梯或者其部件实施更新或者技术升级。
鼓励事项
-/
def check_0b990ed5de5e_8 : Rule := ⟨.encourage, "", none, "对住宅区老旧电梯或者其部件实施更新或者技术升级"⟩
theorem rule_0b990ed5de5e_8 (e : Evidence) (c : Claim) :
    review check_0b990ed5de5e_8 e c = .matchesText ↔ applies check_0b990ed5de5e_8 e c :=
  matches_iff check_0b990ed5de5e_8 e c
example : tests check_0b990ed5de5e_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第二十三条（节选）　鼓励住宅专项维修资金按照法定程序用于购买电梯安全责任保险。
鼓励事项
-/
def check_0b990ed5de5e_23 : Rule := ⟨.encourage, "", none, "住宅专项维修资金按照法定程序用于购买电梯安全责任保险"⟩
theorem rule_0b990ed5de5e_23 (e : Evidence) (c : Claim) :
    review check_0b990ed5de5e_23 e c = .matchesText ↔ applies check_0b990ed5de5e_23 e c :=
  matches_iff check_0b990ed5de5e_23 e c
example : tests check_0b990ed5de5e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第十七条（节选）　鼓励境内外组织和个人投资、捐资、资助本市科学技术事业发展。
鼓励事项
-/
def check_6314b74d9d4b_17 : Rule := ⟨.encourage, "", none, "境内外组织和个人投资、捐资、资助本市科学技术事业发展"⟩
theorem rule_6314b74d9d4b_17 (e : Evidence) (c : Claim) :
    review check_6314b74d9d4b_17 e c = .matchesText ↔ applies check_6314b74d9d4b_17 e c :=
  matches_iff check_6314b74d9d4b_17 e c
example : tests check_6314b74d9d4b_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第九条（节选）　鼓励企业、事业单位、社会团体、其他社会组织及个人举办职业学校和职业培训机构。
鼓励事项
-/
def check_d4e08f31507b_9 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会团体、其他社会组织及个人举办职业学校和职业培训机构"⟩
theorem rule_d4e08f31507b_9 (e : Evidence) (c : Claim) :
    review check_d4e08f31507b_9 e c = .matchesText ↔ applies check_d4e08f31507b_9 e c :=
  matches_iff check_d4e08f31507b_9 e c
example : tests check_d4e08f31507b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十五条（节选）　鼓励职业学校、职业培训机构与用人单位建立就业供求联系。
鼓励事项
-/
def check_d4e08f31507b_15 : Rule := ⟨.encourage, "", none, "职业学校、职业培训机构与用人单位建立就业供求联系"⟩
theorem rule_d4e08f31507b_15 (e : Evidence) (c : Claim) :
    review check_d4e08f31507b_15 e c = .matchesText ↔ applies check_d4e08f31507b_15 e c :=
  matches_iff check_d4e08f31507b_15 e c
example : tests check_d4e08f31507b_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第三十五条（节选）　鼓励职业学校和职业培训机构举办校办产业、开展有偿服务。
鼓励事项
-/
def check_d4e08f31507b_35 : Rule := ⟨.encourage, "", none, "职业学校和职业培训机构举办校办产业、开展有偿服务"⟩
theorem rule_d4e08f31507b_35 (e : Evidence) (c : Claim) :
    review check_d4e08f31507b_35 e c = .matchesText ↔ applies check_d4e08f31507b_35 e c :=
  matches_iff check_d4e08f31507b_35 e c
example : tests check_d4e08f31507b_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第四十条（节选）　鼓励企业、事业单位或者个人设立职业教育奖学金、助学金。
鼓励事项
-/
def check_d4e08f31507b_40 : Rule := ⟨.encourage, "", none, "企业、事业单位或者个人设立职业教育奖学金、助学金"⟩
theorem rule_d4e08f31507b_40 (e : Evidence) (c : Claim) :
    review check_d4e08f31507b_40 e c = .matchesText ↔ applies check_d4e08f31507b_40 e c :=
  matches_iff check_d4e08f31507b_40 e c
example : tests check_d4e08f31507b_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第七条（节选）　鼓励公民、法人或者其他组织投资轨道交通的建设和运营。
鼓励事项
-/
def check_28c96519ed73_7 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织投资轨道交通的建设和运营"⟩
theorem rule_28c96519ed73_7 (e : Evidence) (c : Claim) :
    review check_28c96519ed73_7 e c = .matchesText ↔ applies check_28c96519ed73_7 e c :=
  matches_iff check_28c96519ed73_7 e c
example : tests check_28c96519ed73_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十四条（节选）　鼓励有条件的乡（镇）人民政府建设备用或者应急饮用水水源。
鼓励事项
-/
def check_acf80030145a_14 : Rule := ⟨.encourage, "", some "有条件的", "乡（镇）人民政府建设备用或者应急饮用水水源"⟩
theorem rule_acf80030145a_14 (e : Evidence) (c : Claim) :
    review check_acf80030145a_14 e c = .matchesText ↔ applies check_acf80030145a_14 e c :=
  matches_iff check_acf80030145a_14 e c
example : tests check_acf80030145a_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
