import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十二条（节选）　鼓励利用自然生态、气候、特色产业等资源优势开发避暑旅游、冰雪旅游、森林旅游、康养旅游、民俗旅游等旅游项目。
鼓励事项
-/
def check_3a90b009dca9_22 : Rule := ⟨.encourage, "", none, "利用自然生态、气候、特色产业等资源优势开发避暑旅游、冰雪旅游、森林旅游、康养旅游、民俗旅游等旅游项目"⟩
theorem rule_3a90b009dca9_22 (e : Evidence) (c : Claim) :
    review check_3a90b009dca9_22 e c = .matchesText ↔ applies check_3a90b009dca9_22 e c :=
  matches_iff check_3a90b009dca9_22 e c
example : tests check_3a90b009dca9_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十四条（节选）　支持具备条件的乡村（社区）通过乡村特色产业专业村镇模式发展乡村旅游。
支持事项
-/
def check_3a90b009dca9_24 : Rule := ⟨.support, "", some "具备条件的", "乡村（社区）通过乡村特色产业专业村镇模式发展乡村旅游"⟩
theorem rule_3a90b009dca9_24 (e : Evidence) (c : Claim) :
    review check_3a90b009dca9_24 e c = .matchesText ↔ applies check_3a90b009dca9_24 e c :=
  matches_iff check_3a90b009dca9_24 e c
example : tests check_3a90b009dca9_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十七条（节选）　鼓励利用地方历史文化、非物质文化遗产、手工技艺、特色工业等开发乡村旅游文化创意产品、工艺品、纪念品、日用品。
鼓励事项
-/
def check_3a90b009dca9_27 : Rule := ⟨.encourage, "", none, "利用地方历史文化、非物质文化遗产、手工技艺、特色工业等开发乡村旅游文化创意产品、工艺品、纪念品、日用品"⟩
theorem rule_3a90b009dca9_27 (e : Evidence) (c : Claim) :
    review check_3a90b009dca9_27 e c = .matchesText ↔ applies check_3a90b009dca9_27 e c :=
  matches_iff check_3a90b009dca9_27 e c
example : tests check_3a90b009dca9_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第五条（节选）　鼓励多元化投资建设城市供热基础设施,推广使用安全、高效、节能、环保的供热新技术、新工艺、新材料和新设备。
鼓励事项
-/
def check_8bd86154a2e1_5 : Rule := ⟨.encourage, "", none, "多元化投资建设城市供热基础设施,推广使用安全、高效、节能、环保的供热新技术、新工艺、新材料和新设备"⟩
theorem rule_8bd86154a2e1_5 (e : Evidence) (c : Claim) :
    review check_8bd86154a2e1_5 e c = .matchesText ↔ applies check_8bd86154a2e1_5 e c :=
  matches_iff check_8bd86154a2e1_5 e c
example : tests check_8bd86154a2e1_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第四条（节选）　鼓励和支持互联网、大数据、人工智能等信息技术手段在物业服务与管理中的应用,推进智慧社区建设。
鼓励与支持事项
-/
def check_cde8c0d8a177_4 : Rule := ⟨.both, "", none, "互联网、大数据、人工智能等信息技术手段在物业服务与管理中的应用,推进智慧社区建设"⟩
theorem rule_cde8c0d8a177_4 (e : Evidence) (c : Claim) :
    review check_cde8c0d8a177_4 e c = .matchesText ↔ applies check_cde8c0d8a177_4 e c :=
  matches_iff check_cde8c0d8a177_4 e c
example : tests check_cde8c0d8a177_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第十三条（节选）　鼓励符合条件的居民(村民)委员会成员、社区党员、人大代表、政协委员依法参选业主委员会委员。
鼓励事项
-/
def check_cde8c0d8a177_13 : Rule := ⟨.encourage, "", some "符合条件的", "居民(村民)委员会成员、社区党员、人大代表、政协委员依法参选业主委员会委员"⟩
theorem rule_cde8c0d8a177_13 (e : Evidence) (c : Claim) :
    review check_cde8c0d8a177_13 e c = .matchesText ↔ applies check_cde8c0d8a177_13 e c :=
  matches_iff check_cde8c0d8a177_13 e c
example : tests check_cde8c0d8a177_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第十六条（节选）　鼓励物业服务企业将在管项目周边的老旧小区纳入物业统一管理。
鼓励事项
-/
def check_cde8c0d8a177_16 : Rule := ⟨.encourage, "", none, "物业服务企业将在管项目周边的老旧小区纳入物业统一管理"⟩
theorem rule_cde8c0d8a177_16 (e : Evidence) (c : Claim) :
    review check_cde8c0d8a177_16 e c = .matchesText ↔ applies check_cde8c0d8a177_16 e c :=
  matches_iff check_cde8c0d8a177_16 e c
example : tests check_cde8c0d8a177_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第二十条（节选）　鼓励当事人优先通过协商自行达成和解。
鼓励事项
-/
def check_c6a337a87b6d_20 : Rule := ⟨.encourage, "", none, "当事人优先通过协商自行达成和解"⟩
theorem rule_c6a337a87b6d_20 (e : Evidence) (c : Claim) :
    review check_c6a337a87b6d_20 e c = .matchesText ↔ applies check_c6a337a87b6d_20 e c :=
  matches_iff check_c6a337a87b6d_20 e c
example : tests check_c6a337a87b6d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第三十一条（节选）　鼓励支持法律工作者、社会志愿者、企业事业单位、新型农业经营主体参与基层矛盾纠纷排查化解工作。
鼓励与支持事项
-/
def check_c6a337a87b6d_31 : Rule := ⟨.both, "", none, "法律工作者、社会志愿者、企业事业单位、新型农业经营主体参与基层矛盾纠纷排查化解工作"⟩
theorem rule_c6a337a87b6d_31 (e : Evidence) (c : Claim) :
    review check_c6a337a87b6d_31 e c = .matchesText ↔ applies check_c6a337a87b6d_31 e c :=
  matches_iff check_c6a337a87b6d_31 e c
example : tests check_c6a337a87b6d_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第十三条（节选）　鼓励发展农村居民间的养老互助服务。
鼓励事项
-/
def check_20d0fb88607a_13 : Rule := ⟨.encourage, "", none, "发展农村居民间的养老互助服务"⟩
theorem rule_20d0fb88607a_13 (e : Evidence) (c : Claim) :
    review check_20d0fb88607a_13 e c = .matchesText ↔ applies check_20d0fb88607a_13 e c :=
  matches_iff check_20d0fb88607a_13 e c
example : tests check_20d0fb88607a_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十七条（节选）　鼓励开展非物质工业遗产的记录和非物质工业遗产代表性项目的整理、出版等活动。
鼓励事项
-/
def check_0e2179c0ff4c_27 : Rule := ⟨.encourage, "", none, "开展非物质工业遗产的记录和非物质工业遗产代表性项目的整理、出版等活动"⟩
theorem rule_0e2179c0ff4c_27 (e : Evidence) (c : Claim) :
    review check_0e2179c0ff4c_27 e c = .matchesText ↔ applies check_0e2179c0ff4c_27 e c :=
  matches_iff check_0e2179c0ff4c_27 e c
example : tests check_0e2179c0ff4c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第十七条（节选）　鼓励机场、车站、医疗机构、大型商场、景区景点等公共场所设置母婴室、残疾人专用卫生间或者第三卫生间。
鼓励事项
-/
def check_f63ef00251ed_17 : Rule := ⟨.encourage, "", none, "机场、车站、医疗机构、大型商场、景区景点等公共场所设置母婴室、残疾人专用卫生间或者第三卫生间"⟩
theorem rule_f63ef00251ed_17 (e : Evidence) (c : Claim) :
    review check_f63ef00251ed_17 e c = .matchesText ↔ applies check_f63ef00251ed_17 e c :=
  matches_iff check_f63ef00251ed_17 e c
example : tests check_f63ef00251ed_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第二十条（节选）　鼓励用人单位择优录用聘用道德模范、承德好人、优秀志愿者等道德建设先进典型。
鼓励事项
-/
def check_f63ef00251ed_20 : Rule := ⟨.encourage, "", none, "用人单位择优录用聘用道德模范、承德好人、优秀志愿者等道德建设先进典型"⟩
theorem rule_f63ef00251ed_20 (e : Evidence) (c : Claim) :
    review check_f63ef00251ed_20 e c = .matchesText ↔ applies check_f63ef00251ed_20 e c :=
  matches_iff check_f63ef00251ed_20 e c
example : tests check_f63ef00251ed_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第二十条（节选）　鼓励单位和个人利用自有土地投资建设停车楼、地下停车场、机械式立体停车库等集约化的停车设施。
鼓励事项
-/
def check_7715a93d7ca0_20 : Rule := ⟨.encourage, "", none, "单位和个人利用自有土地投资建设停车楼、地下停车场、机械式立体停车库等集约化的停车设施"⟩
theorem rule_7715a93d7ca0_20 (e : Evidence) (c : Claim) :
    review check_7715a93d7ca0_20 e c = .matchesText ↔ applies check_7715a93d7ca0_20 e c :=
  matches_iff check_7715a93d7ca0_20 e c
example : tests check_7715a93d7ca0_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第二十六条（节选）　鼓励商业设施、写字楼、旅游景区、体育场馆等停车设施在空闲时段向社会开放。
鼓励事项
-/
def check_7715a93d7ca0_26 : Rule := ⟨.encourage, "", none, "商业设施、写字楼、旅游景区、体育场馆等停车设施在空闲时段向社会开放"⟩
theorem rule_7715a93d7ca0_26 (e : Evidence) (c : Claim) :
    review check_7715a93d7ca0_26 e c = .matchesText ↔ applies check_7715a93d7ca0_26 e c :=
  matches_iff check_7715a93d7ca0_26 e c
example : tests check_7715a93d7ca0_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第二十三条（节选）　鼓励应用新技术、新材料、新工艺、新设备进行污水处理设施建设,推进村庄生活污水治理。
鼓励事项
-/
def check_463ffca66613_23 : Rule := ⟨.encourage, "", none, "应用新技术、新材料、新工艺、新设备进行污水处理设施建设,推进村庄生活污水治理"⟩
theorem rule_463ffca66613_23 (e : Evidence) (c : Claim) :
    review check_463ffca66613_23 e c = .matchesText ↔ applies check_463ffca66613_23 e c :=
  matches_iff check_463ffca66613_23 e c
example : tests check_463ffca66613_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第八条（节选）　鼓励公民、法人或者其他组织自愿参与林草资源和河湖保护工作。
鼓励事项
-/
def check_b1d9a93b99b6_8 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织自愿参与林草资源和河湖保护工作"⟩
theorem rule_b1d9a93b99b6_8 (e : Evidence) (c : Claim) :
    review check_b1d9a93b99b6_8 e c = .matchesText ↔ applies check_b1d9a93b99b6_8 e c :=
  matches_iff check_b1d9a93b99b6_8 e c
example : tests check_b1d9a93b99b6_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第二十六条（节选）　鼓励金融机构对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利；
鼓励事项
-/
def check_c9bfc578c8ab_26 : Rule := ⟨.encourage, "", none, "金融机构对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利"⟩
theorem rule_c9bfc578c8ab_26 (e : Evidence) (c : Claim) :
    review check_c9bfc578c8ab_26 e c = .matchesText ↔ applies check_c9bfc578c8ab_26 e c :=
  matches_iff check_c9bfc578c8ab_26 e c
example : tests check_c9bfc578c8ab_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第五条（节选）　支持公民、法人和其他组织以捐赠、资助、设立基金等形式参与非物质文化遗产保护。
支持事项
-/
def check_e1996166b936_5 : Rule := ⟨.support, "", none, "公民、法人和其他组织以捐赠、资助、设立基金等形式参与非物质文化遗产保护"⟩
theorem rule_e1996166b936_5 (e : Evidence) (c : Claim) :
    review check_e1996166b936_5 e c = .matchesText ↔ applies check_e1996166b936_5 e c :=
  matches_iff check_e1996166b936_5 e c
example : tests check_e1996166b936_5 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
