import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第十八条（节选）　鼓励高等学校、科研机构、企业、行业协会等参与制定、修改陶瓷领域国际标准、国家标准、行业标准、地方标准、团体标准。
鼓励事项
-/
def check_138f7bc1137a_18 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、企业、行业协会等参与制定、修改陶瓷领域国际标准、国家标准、行业标准、地方标准、团体标准"⟩
theorem rule_138f7bc1137a_18 (e : Evidence) (c : Claim) :
    review check_138f7bc1137a_18 e c = .matchesText ↔ applies check_138f7bc1137a_18 e c :=
  matches_iff check_138f7bc1137a_18 e c
example : tests check_138f7bc1137a_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第三十一条（节选）　支持陶瓷企业技术创新、智能制造、品牌建设、上市融资等。
支持事项
-/
def check_138f7bc1137a_31 : Rule := ⟨.support, "", none, "陶瓷企业技术创新、智能制造、品牌建设、上市融资等"⟩
theorem rule_138f7bc1137a_31 (e : Evidence) (c : Claim) :
    review check_138f7bc1137a_31 e c = .matchesText ↔ applies check_138f7bc1137a_31 e c :=
  matches_iff check_138f7bc1137a_31 e c
example : tests check_138f7bc1137a_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第十五条（节选）　鼓励高等学校毕业生等青年到基层就业、创业。
鼓励事项
-/
def check_e0e297951f33_15 : Rule := ⟨.encourage, "", none, "高等学校毕业生等青年到基层就业、创业"⟩
theorem rule_e0e297951f33_15 (e : Evidence) (c : Claim) :
    review check_e0e297951f33_15 e c = .matchesText ↔ applies check_e0e297951f33_15 e c :=
  matches_iff check_e0e297951f33_15 e c
example : tests check_e0e297951f33_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二十三条（节选）　支持和鼓励科技人员利用自有专利、专有技术等科技成果创办科技型企业；
鼓励与支持事项
-/
def check_e5b6c16f48c5_23 : Rule := ⟨.both, "", none, "科技人员利用自有专利、专有技术等科技成果创办科技型企业"⟩
theorem rule_e5b6c16f48c5_23 (e : Evidence) (c : Claim) :
    review check_e5b6c16f48c5_23 e c = .matchesText ↔ applies check_e5b6c16f48c5_23 e c :=
  matches_iff check_e5b6c16f48c5_23 e c
example : tests check_e5b6c16f48c5_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第二十五条（节选）　鼓励旅行社组织游客进入本市旅游。
鼓励事项
-/
def check_7d91180beef9_25 : Rule := ⟨.encourage, "", none, "旅行社组织游客进入本市旅游"⟩
theorem rule_7d91180beef9_25 (e : Evidence) (c : Claim) :
    review check_7d91180beef9_25 e c = .matchesText ↔ applies check_7d91180beef9_25 e c :=
  matches_iff check_7d91180beef9_25 e c
example : tests check_7d91180beef9_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第四十条（节选）　鼓励民营旅游景区、博物馆、纪念馆等场所对退役军人实行优先优惠。
鼓励事项
-/
def check_7d91180beef9_40 : Rule := ⟨.encourage, "", none, "民营旅游景区、博物馆、纪念馆等场所对退役军人实行优先优惠"⟩
theorem rule_7d91180beef9_40 (e : Evidence) (c : Claim) :
    review check_7d91180beef9_40 e c = .matchesText ↔ applies check_7d91180beef9_40 e c :=
  matches_iff check_7d91180beef9_40 e c
example : tests check_7d91180beef9_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第二十七条（节选）　鼓励民营企业通过独资、股权合作等方式参与出租汽车综合服务区和出租汽车司机驿站经营活动。
鼓励事项
-/
def check_339beb2e424b_27 : Rule := ⟨.encourage, "", none, "民营企业通过独资、股权合作等方式参与出租汽车综合服务区和出租汽车司机驿站经营活动"⟩
theorem rule_339beb2e424b_27 (e : Evidence) (c : Claim) :
    review check_339beb2e424b_27 e c = .matchesText ↔ applies check_339beb2e424b_27 e c :=
  matches_iff check_339beb2e424b_27 e c
example : tests check_339beb2e424b_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第二十条（节选）　鼓励单位和个人积极参与地名文化的保护、研究和宣传等活动。
鼓励事项
-/
def check_314aa3062457_20 : Rule := ⟨.encourage, "", none, "单位和个人积极参与地名文化的保护、研究和宣传等活动"⟩
theorem rule_314aa3062457_20 (e : Evidence) (c : Claim) :
    review check_314aa3062457_20 e c = .matchesText ↔ applies check_314aa3062457_20 e c :=
  matches_iff check_314aa3062457_20 e c
example : tests check_314aa3062457_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二十三条（节选）　鼓励各类学校结合课程设置组织学生到博物馆开展综合实践活动。
鼓励事项
-/
def check_ea45c1d5c9d0_23 : Rule := ⟨.encourage, "", none, "各类学校结合课程设置组织学生到博物馆开展综合实践活动"⟩
theorem rule_ea45c1d5c9d0_23 (e : Evidence) (c : Claim) :
    review check_ea45c1d5c9d0_23 e c = .matchesText ↔ applies check_ea45c1d5c9d0_23 e c :=
  matches_iff check_ea45c1d5c9d0_23 e c
example : tests check_ea45c1d5c9d0_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二十七条（节选）　鼓励市中心区工业用地依法变更为商业用地。
鼓励事项
-/
def check_ea45c1d5c9d0_27 : Rule := ⟨.encourage, "", none, "市中心区工业用地依法变更为商业用地"⟩
theorem rule_ea45c1d5c9d0_27 (e : Evidence) (c : Claim) :
    review check_ea45c1d5c9d0_27 e c = .matchesText ↔ applies check_ea45c1d5c9d0_27 e c :=
  matches_iff check_ea45c1d5c9d0_27 e c
example : tests check_ea45c1d5c9d0_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二十八条（节选）　鼓励开展非物质工业遗产的记录和非物质工业遗产代表性项目的整理、出版等活动。
鼓励事项
-/
def check_ea45c1d5c9d0_28 : Rule := ⟨.encourage, "", none, "开展非物质工业遗产的记录和非物质工业遗产代表性项目的整理、出版等活动"⟩
theorem rule_ea45c1d5c9d0_28 (e : Evidence) (c : Claim) :
    review check_ea45c1d5c9d0_28 e c = .matchesText ↔ applies check_ea45c1d5c9d0_28 e c :=
  matches_iff check_ea45c1d5c9d0_28 e c
example : tests check_ea45c1d5c9d0_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二十七条（节选）　鼓励各类组织、单位和个人对志愿服务组织和志愿服务活动进行资助、捐赠。
鼓励事项
-/
def check_871dc37d252a_27 : Rule := ⟨.encourage, "", none, "各类组织、单位和个人对志愿服务组织和志愿服务活动进行资助、捐赠"⟩
theorem rule_871dc37d252a_27 (e : Evidence) (c : Claim) :
    review check_871dc37d252a_27 e c = .matchesText ↔ applies check_871dc37d252a_27 e c :=
  matches_iff check_871dc37d252a_27 e c
example : tests check_871dc37d252a_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二十四条（节选）　鼓励开展文明村镇、文明社区、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
鼓励事项
-/
def check_0630051f09c8_24 : Rule := ⟨.encourage, "", none, "开展文明村镇、文明社区、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_0630051f09c8_24 (e : Evidence) (c : Claim) :
    review check_0630051f09c8_24 e c = .matchesText ↔ applies check_0630051f09c8_24 e c :=
  matches_iff check_0630051f09c8_24 e c
example : tests check_0630051f09c8_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二十六条（节选）　鼓励、支持国家机关、企业事业单位、社会组织和公民主动开展扶贫、助残、救孤、济困、赈灾以及助老、助学、助医等慈善公益活动。
鼓励与支持事项
-/
def check_0630051f09c8_26 : Rule := ⟨.both, "", none, "国家机关、企业事业单位、社会组织和公民主动开展扶贫、助残、救孤、济困、赈灾以及助老、助学、助医等慈善公益活动"⟩
theorem rule_0630051f09c8_26 (e : Evidence) (c : Claim) :
    review check_0630051f09c8_26 e c = .matchesText ↔ applies check_0630051f09c8_26 e c :=
  matches_iff check_0630051f09c8_26 e c
example : tests check_0630051f09c8_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十二条（节选）　鼓励机场、车站、码头、医疗机构、大型商场等公共场所配备独立的母婴室。
鼓励事项
-/
def check_0630051f09c8_32 : Rule := ⟨.encourage, "", none, "机场、车站、码头、医疗机构、大型商场等公共场所配备独立的母婴室"⟩
theorem rule_0630051f09c8_32 (e : Evidence) (c : Claim) :
    review check_0630051f09c8_32 e c = .matchesText ↔ applies check_0630051f09c8_32 e c :=
  matches_iff check_0630051f09c8_32 e c
example : tests check_0630051f09c8_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第十七条（节选）　鼓励和支持节能环保产业发展。
鼓励与支持事项
-/
def check_f9474c35c808_17 : Rule := ⟨.both, "", none, "节能环保产业发展"⟩
theorem rule_f9474c35c808_17 (e : Evidence) (c : Claim) :
    review check_f9474c35c808_17 e c = .matchesText ↔ applies check_f9474c35c808_17 e c :=
  matches_iff check_f9474c35c808_17 e c
example : tests check_f9474c35c808_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十九条（节选）　鼓励行业协会、商会依据章程对信用状况良好的会员采取重点推荐、表扬奖励、提升会员级别等激励措施。
鼓励事项
-/
def check_a34b40b41280_29 : Rule := ⟨.encourage, "", none, "行业协会、商会依据章程对信用状况良好的会员采取重点推荐、表扬奖励、提升会员级别等激励措施"⟩
theorem rule_a34b40b41280_29 (e : Evidence) (c : Claim) :
    review check_a34b40b41280_29 e c = .matchesText ↔ applies check_a34b40b41280_29 e c :=
  matches_iff check_a34b40b41280_29 e c
example : tests check_a34b40b41280_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第二十六条（节选）　鼓励社会力量以捐助的方式为城乡居民购买自然灾害保险。
鼓励事项
-/
def check_bd806be771ec_26 : Rule := ⟨.encourage, "", none, "社会力量以捐助的方式为城乡居民购买自然灾害保险"⟩
theorem rule_bd806be771ec_26 (e : Evidence) (c : Claim) :
    review check_bd806be771ec_26 e c = .matchesText ↔ applies check_bd806be771ec_26 e c :=
  matches_iff check_bd806be771ec_26 e c
example : tests check_bd806be771ec_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十条（节选）　鼓励心理咨询机构和专业心理咨询人员志愿对有严重不良行为的未成年人提供心理咨询。
鼓励事项
-/
def check_81ba530044de_30 : Rule := ⟨.encourage, "", none, "心理咨询机构和专业心理咨询人员志愿对有严重不良行为的未成年人提供心理咨询"⟩
theorem rule_81ba530044de_30 (e : Evidence) (c : Claim) :
    review check_81ba530044de_30 e c = .matchesText ↔ applies check_81ba530044de_30 e c :=
  matches_iff check_81ba530044de_30 e c
example : tests check_81ba530044de_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十八条（节选）　鼓励和支持符合观护条件的企业事业单位、社会组织等建立社会观护基地。
鼓励与支持事项
-/
def check_81ba530044de_38 : Rule := ⟨.both, "", none, "符合观护条件的企业事业单位、社会组织等建立社会观护基地"⟩
theorem rule_81ba530044de_38 (e : Evidence) (c : Claim) :
    review check_81ba530044de_38 e c = .matchesText ↔ applies check_81ba530044de_38 e c :=
  matches_iff check_81ba530044de_38 e c
example : tests check_81ba530044de_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十三条（节选）　鼓励和支持心理咨询机构、专业心理咨询人员为涉罪的未成年人提供心理干预服务。
鼓励与支持事项
-/
def check_81ba530044de_43 : Rule := ⟨.both, "", none, "心理咨询机构、专业心理咨询人员为涉罪的未成年人提供心理干预服务"⟩
theorem rule_81ba530044de_43 (e : Evidence) (c : Claim) :
    review check_81ba530044de_43 e c = .matchesText ↔ applies check_81ba530044de_43 e c :=
  matches_iff check_81ba530044de_43 e c
example : tests check_81ba530044de_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
