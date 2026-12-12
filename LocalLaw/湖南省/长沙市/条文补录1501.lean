import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第九条（节选）　支持工程机械整机企业与零部件企业协同发展。
支持事项
-/
def check_7b42d3e9c05b_9 : Rule := ⟨.support, "", none, "工程机械整机企业与零部件企业协同发展"⟩
theorem rule_7b42d3e9c05b_9 (e : Evidence) (c : Claim) :
    review check_7b42d3e9c05b_9 e c = .matchesText ↔ applies check_7b42d3e9c05b_9 e c :=
  matches_iff check_7b42d3e9c05b_9 e c
example : tests check_7b42d3e9c05b_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第十四条（节选）　鼓励工程机械企业、工程机械行业协会等参与本市工业文化资源的建设、开发、利用。
鼓励事项
-/
def check_7b42d3e9c05b_14 : Rule := ⟨.encourage, "", none, "工程机械企业、工程机械行业协会等参与本市工业文化资源的建设、开发、利用"⟩
theorem rule_7b42d3e9c05b_14 (e : Evidence) (c : Claim) :
    review check_7b42d3e9c05b_14 e c = .matchesText ↔ applies check_7b42d3e9c05b_14 e c :=
  matches_iff check_7b42d3e9c05b_14 e c
example : tests check_7b42d3e9c05b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第十条（节选）　鼓励相关行业协会、动物保护组织和其他社会组织依法参与养犬管理、培训服务和宣传教育等工作。
鼓励事项
-/
def check_ec363f4c69fb_10 : Rule := ⟨.encourage, "", none, "相关行业协会、动物保护组织和其他社会组织依法参与养犬管理、培训服务和宣传教育等工作"⟩
theorem rule_ec363f4c69fb_10 (e : Evidence) (c : Claim) :
    review check_ec363f4c69fb_10 e c = .matchesText ↔ applies check_ec363f4c69fb_10 e c :=
  matches_iff check_ec363f4c69fb_10 e c
example : tests check_ec363f4c69fb_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第二十六条（节选）　鼓励养犬人对所养犬只实行绝育手术。
鼓励事项
-/
def check_ec363f4c69fb_26 : Rule := ⟨.encourage, "", none, "养犬人对所养犬只实行绝育手术"⟩
theorem rule_ec363f4c69fb_26 (e : Evidence) (c : Claim) :
    review check_ec363f4c69fb_26 e c = .matchesText ↔ applies check_ec363f4c69fb_26 e c :=
  matches_iff check_ec363f4c69fb_26 e c
example : tests check_ec363f4c69fb_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第三十四条（节选）　支持教育、研究机构培养专业人才以及名老艺人传徒授艺。
支持事项
-/
def check_8cd18d6a2722_34 : Rule := ⟨.support, "", none, "教育、研究机构培养专业人才以及名老艺人传徒授艺"⟩
theorem rule_8cd18d6a2722_34 (e : Evidence) (c : Claim) :
    review check_8cd18d6a2722_34 e c = .matchesText ↔ applies check_8cd18d6a2722_34 e c :=
  matches_iff check_8cd18d6a2722_34 e c
example : tests check_8cd18d6a2722_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第六条（节选）　鼓励保险公司开展电动车、电动自行车道路交通安全事故责任保险业务。
鼓励事项
-/
def check_35bf5e19674b_6 : Rule := ⟨.encourage, "", none, "保险公司开展电动车、电动自行车道路交通安全事故责任保险业务"⟩
theorem rule_35bf5e19674b_6 (e : Evidence) (c : Claim) :
    review check_35bf5e19674b_6 e c = .matchesText ↔ applies check_35bf5e19674b_6 e c :=
  matches_iff check_35bf5e19674b_6 e c
example : tests check_35bf5e19674b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第四十八条（节选）　鼓励社会力量通过多种方式参与大围山区域生态补偿活动。
鼓励事项
-/
def check_23dc8af0ed94_48 : Rule := ⟨.encourage, "", none, "社会力量通过多种方式参与大围山区域生态补偿活动"⟩
theorem rule_23dc8af0ed94_48 (e : Evidence) (c : Claim) :
    review check_23dc8af0ed94_48 e c = .matchesText ↔ applies check_23dc8af0ed94_48 e c :=
  matches_iff check_23dc8af0ed94_48 e c
example : tests check_23dc8af0ed94_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十四条（节选）　支持老年人居住比例高的多层住宅加装电梯。
支持事项
-/
def check_74641ee329ee_14 : Rule := ⟨.support, "", none, "老年人居住比例高的多层住宅加装电梯"⟩
theorem rule_74641ee329ee_14 (e : Evidence) (c : Claim) :
    review check_74641ee329ee_14 e c = .matchesText ↔ applies check_74641ee329ee_14 e c :=
  matches_iff check_74641ee329ee_14 e c
example : tests check_74641ee329ee_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第四十四条（节选）　支持优秀养老护理员参加各级各类相关先进评选。
支持事项
-/
def check_74641ee329ee_44 : Rule := ⟨.support, "", none, "优秀养老护理员参加各级各类相关先进评选"⟩
theorem rule_74641ee329ee_44 (e : Evidence) (c : Claim) :
    review check_74641ee329ee_44 e c = .matchesText ↔ applies check_74641ee329ee_44 e c :=
  matches_iff check_74641ee329ee_44 e c
example : tests check_74641ee329ee_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十七条（节选）　鼓励高等院校和社会科学研究机构开展慈善文化研究与学术交流。
鼓励事项
-/
def check_34afc8529bbb_17 : Rule := ⟨.encourage, "", none, "高等院校和社会科学研究机构开展慈善文化研究与学术交流"⟩
theorem rule_34afc8529bbb_17 (e : Evidence) (c : Claim) :
    review check_34afc8529bbb_17 e c = .matchesText ↔ applies check_34afc8529bbb_17 e c :=
  matches_iff check_34afc8529bbb_17 e c
example : tests check_34afc8529bbb_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第七条（节选）　鼓励社会组织和个人参与机动车和非道路移动机械排放污染防治。
鼓励事项
-/
def check_007f4facfc71_7 : Rule := ⟨.encourage, "", none, "社会组织和个人参与机动车和非道路移动机械排放污染防治"⟩
theorem rule_007f4facfc71_7 (e : Evidence) (c : Claim) :
    review check_007f4facfc71_7 e c = .matchesText ↔ applies check_007f4facfc71_7 e c :=
  matches_iff check_007f4facfc71_7 e c
example : tests check_007f4facfc71_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第七条（节选）　鼓励企业事业单位和其他组织建立健全档案分类方案、文件材料归档范围、档案保管期限表制度。
鼓励事项
-/
def check_d59dc1d78fec_7 : Rule := ⟨.encourage, "", none, "企业事业单位和其他组织建立健全档案分类方案、文件材料归档范围、档案保管期限表制度"⟩
theorem rule_d59dc1d78fec_7 (e : Evidence) (c : Claim) :
    review check_d59dc1d78fec_7 e c = .matchesText ↔ applies check_d59dc1d78fec_7 e c :=
  matches_iff check_d59dc1d78fec_7 e c
example : tests check_d59dc1d78fec_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第二十八条（节选）　鼓励灰汤地热资源经营者在医疗保健、地热采暖、温室种植、水产养殖等方面梯级利用和综合利用地热资源。
鼓励事项
-/
def check_6e79316bbad8_28 : Rule := ⟨.encourage, "", none, "灰汤地热资源经营者在医疗保健、地热采暖、温室种植、水产养殖等方面梯级利用和综合利用地热资源"⟩
theorem rule_6e79316bbad8_28 (e : Evidence) (c : Claim) :
    review check_6e79316bbad8_28 e c = .matchesText ↔ applies check_6e79316bbad8_28 e c :=
  matches_iff check_6e79316bbad8_28 e c
example : tests check_6e79316bbad8_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第六条（节选）　鼓励国内外社会力量捐助炭河里遗址保护事业。
鼓励事项
-/
def check_fe561022b93d_6 : Rule := ⟨.encourage, "", none, "国内外社会力量捐助炭河里遗址保护事业"⟩
theorem rule_fe561022b93d_6 (e : Evidence) (c : Claim) :
    review check_fe561022b93d_6 e c = .matchesText ↔ applies check_fe561022b93d_6 e c :=
  matches_iff check_fe561022b93d_6 e c
example : tests check_fe561022b93d_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第三十八条（节选）　鼓励燃气经营企业对其生产经营活动中可能发生的第三者人身伤亡和财产损失购买公众责任保险。
鼓励事项
-/
def check_a17f0c8551a5_38 : Rule := ⟨.encourage, "", none, "燃气经营企业对其生产经营活动中可能发生的第三者人身伤亡和财产损失购买公众责任保险"⟩
theorem rule_a17f0c8551a5_38 (e : Evidence) (c : Claim) :
    review check_a17f0c8551a5_38 e c = .matchesText ↔ applies check_a17f0c8551a5_38 e c :=
  matches_iff check_a17f0c8551a5_38 e c
example : tests check_a17f0c8551a5_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第三十六条（节选）　鼓励开展生活垃圾资源化利用工艺创新、企业标准和行业标准的研究制定和实施。
鼓励事项
-/
def check_9a13eacbc090_36 : Rule := ⟨.encourage, "", none, "开展生活垃圾资源化利用工艺创新、企业标准和行业标准的研究制定和实施"⟩
theorem rule_9a13eacbc090_36 (e : Evidence) (c : Claim) :
    review check_9a13eacbc090_36 e c = .matchesText ↔ applies check_9a13eacbc090_36 e c :=
  matches_iff check_9a13eacbc090_36 e c
example : tests check_9a13eacbc090_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第三十七条（节选）　鼓励对生活垃圾焚烧产生的热能通过发电、供热等方式进行利用。
鼓励事项
-/
def check_9a13eacbc090_37 : Rule := ⟨.encourage, "", none, "对生活垃圾焚烧产生的热能通过发电、供热等方式进行利用"⟩
theorem rule_9a13eacbc090_37 (e : Evidence) (c : Claim) :
    review check_9a13eacbc090_37 e c = .matchesText ↔ applies check_9a13eacbc090_37 e c :=
  matches_iff check_9a13eacbc090_37 e c
example : tests check_9a13eacbc090_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第四十条（节选）　鼓励志愿服务组织和志愿者开展生活垃圾管理的宣传、示范等活动。
鼓励事项
-/
def check_9a13eacbc090_40 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者开展生活垃圾管理的宣传、示范等活动"⟩
theorem rule_9a13eacbc090_40 (e : Evidence) (c : Claim) :
    review check_9a13eacbc090_40 e c = .matchesText ↔ applies check_9a13eacbc090_40 e c :=
  matches_iff check_9a13eacbc090_40 e c
example : tests check_9a13eacbc090_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第四条（节选）　鼓励自然人、法人和非法人组织按照国家有关规定设立知识产权保护奖项。
鼓励事项
-/
def check_ca2a12bef409_4 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织按照国家有关规定设立知识产权保护奖项"⟩
theorem rule_ca2a12bef409_4 (e : Evidence) (c : Claim) :
    review check_ca2a12bef409_4 e c = .matchesText ↔ applies check_ca2a12bef409_4 e c :=
  matches_iff check_ca2a12bef409_4 e c
example : tests check_ca2a12bef409_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第十条（节选）　鼓励在本行政区域内依法设立知识产权鉴定机构。
鼓励事项
-/
def check_ca2a12bef409_10 : Rule := ⟨.encourage, "", none, "在本行政区域内依法设立知识产权鉴定机构"⟩
theorem rule_ca2a12bef409_10 (e : Evidence) (c : Claim) :
    review check_ca2a12bef409_10 e c = .matchesText ↔ applies check_ca2a12bef409_10 e c :=
  matches_iff check_ca2a12bef409_10 e c
example : tests check_ca2a12bef409_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第十二条（节选）　鼓励行业协会、知识产权服务机构等依法成立行业性、专业性调解组织以及商事调解组织。
鼓励事项
-/
def check_ca2a12bef409_12 : Rule := ⟨.encourage, "", none, "行业协会、知识产权服务机构等依法成立行业性、专业性调解组织以及商事调解组织"⟩
theorem rule_ca2a12bef409_12 (e : Evidence) (c : Claim) :
    review check_ca2a12bef409_12 e c = .matchesText ↔ applies check_ca2a12bef409_12 e c :=
  matches_iff check_ca2a12bef409_12 e c
example : tests check_ca2a12bef409_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十二条（节选）　鼓励自动驾驶汽车行业协会、商会、产业与技术联盟等行业组织的建设和发展。
鼓励事项
-/
def check_4f34282a3343_12 : Rule := ⟨.encourage, "", none, "自动驾驶汽车行业协会、商会、产业与技术联盟等行业组织的建设和发展"⟩
theorem rule_4f34282a3343_12 (e : Evidence) (c : Claim) :
    review check_4f34282a3343_12 e c = .matchesText ↔ applies check_4f34282a3343_12 e c :=
  matches_iff check_4f34282a3343_12 e c
example : tests check_4f34282a3343_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十六条（节选）　鼓励市场主体依法参与自动驾驶智能化路侧基础设施的投资、建设、运营和维护等工作。
鼓励事项
-/
def check_4f34282a3343_16 : Rule := ⟨.encourage, "", none, "市场主体依法参与自动驾驶智能化路侧基础设施的投资、建设、运营和维护等工作"⟩
theorem rule_4f34282a3343_16 (e : Evidence) (c : Claim) :
    review check_4f34282a3343_16 e c = .matchesText ↔ applies check_4f34282a3343_16 e c :=
  matches_iff check_4f34282a3343_16 e c
example : tests check_4f34282a3343_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第三十三条（节选）　鼓励保险机构自主开发或者与自动驾驶汽车相关企业合作开发适应自动驾驶汽车特点的保险产品。
鼓励事项
-/
def check_4f34282a3343_33 : Rule := ⟨.encourage, "", none, "保险机构自主开发或者与自动驾驶汽车相关企业合作开发适应自动驾驶汽车特点的保险产品"⟩
theorem rule_4f34282a3343_33 (e : Evidence) (c : Claim) :
    review check_4f34282a3343_33 e c = .matchesText ↔ applies check_4f34282a3343_33 e c :=
  matches_iff check_4f34282a3343_33 e c
example : tests check_4f34282a3343_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十六条（节选）　鼓励国内外企业和其他组织投资轨道交通建设和运营。
鼓励事项
-/
def check_22e2bec29548_16 : Rule := ⟨.encourage, "", none, "国内外企业和其他组织投资轨道交通建设和运营"⟩
theorem rule_22e2bec29548_16 (e : Evidence) (c : Claim) :
    review check_22e2bec29548_16 e c = .matchesText ↔ applies check_22e2bec29548_16 e c :=
  matches_iff check_22e2bec29548_16 e c
example : tests check_22e2bec29548_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第二十七条（节选）　鼓励公民、法人和其他组织对院前医疗急救事业进行捐赠。
鼓励事项
-/
def check_83b81b3316f7_27 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织对院前医疗急救事业进行捐赠"⟩
theorem rule_83b81b3316f7_27 (e : Evidence) (c : Claim) :
    review check_83b81b3316f7_27 e c = .matchesText ↔ applies check_83b81b3316f7_27 e c :=
  matches_iff check_83b81b3316f7_27 e c
example : tests check_83b81b3316f7_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第六条（节选）　鼓励国内外社会力量捐助长沙铜官窑遗址保护事业。
鼓励事项
-/
def check_ccf8c61819f7_6 : Rule := ⟨.encourage, "", none, "国内外社会力量捐助长沙铜官窑遗址保护事业"⟩
theorem rule_ccf8c61819f7_6 (e : Evidence) (c : Claim) :
    review check_ccf8c61819f7_6 e c = .matchesText ↔ applies check_ccf8c61819f7_6 e c :=
  matches_iff check_ccf8c61819f7_6 e c
example : tests check_ccf8c61819f7_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
