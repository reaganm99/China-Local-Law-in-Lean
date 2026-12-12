import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第八条（节选）　鼓励公民、法人和其他组织将符合专利申请条件的发明创造申请国内、国外专利。
鼓励事项
-/
def check_d78400280e99_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织将符合专利申请条件的发明创造申请国内、国外专利"⟩
theorem rule_d78400280e99_8 (e : Evidence) (c : Claim) :
    review check_d78400280e99_8 e c = .matchesText ↔ applies check_d78400280e99_8 e c :=
  matches_iff check_d78400280e99_8 e c
example : tests check_d78400280e99_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十九条（节选）　鼓励和支持建设标准化生产、加工、仓储、物流等基地。
鼓励与支持事项
-/
def check_d99aee4c0f45_19 : Rule := ⟨.both, "", none, "建设标准化生产、加工、仓储、物流等基地"⟩
theorem rule_d99aee4c0f45_19 (e : Evidence) (c : Claim) :
    review check_d99aee4c0f45_19 e c = .matchesText ↔ applies check_d99aee4c0f45_19 e c :=
  matches_iff check_d99aee4c0f45_19 e c
example : tests check_d99aee4c0f45_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十条（节选）　鼓励农村集体经济组织依法使用建设用地自办或者以土地使用权入股、联营等方式开办旅游企业。
鼓励事项
-/
def check_d99aee4c0f45_20 : Rule := ⟨.encourage, "", none, "农村集体经济组织依法使用建设用地自办或者以土地使用权入股、联营等方式开办旅游企业"⟩
theorem rule_d99aee4c0f45_20 (e : Evidence) (c : Claim) :
    review check_d99aee4c0f45_20 e c = .matchesText ↔ applies check_d99aee4c0f45_20 e c :=
  matches_iff check_d99aee4c0f45_20 e c
example : tests check_d99aee4c0f45_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十五条（节选）　支持开展绿色食品、有机农产品和农产品地理标志认证、保护和监管。
支持事项
-/
def check_d99aee4c0f45_25 : Rule := ⟨.support, "", none, "开展绿色食品、有机农产品和农产品地理标志认证、保护和监管"⟩
theorem rule_d99aee4c0f45_25 (e : Evidence) (c : Claim) :
    review check_d99aee4c0f45_25 e c = .matchesText ↔ applies check_d99aee4c0f45_25 e c :=
  matches_iff check_d99aee4c0f45_25 e c
example : tests check_d99aee4c0f45_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十条（节选）　鼓励和支持地方高等院校、职业学校定向培养乡村教师、医生、技术推广员、养老护理员等专业人才。
鼓励与支持事项
-/
def check_d99aee4c0f45_50 : Rule := ⟨.both, "", none, "地方高等院校、职业学校定向培养乡村教师、医生、技术推广员、养老护理员等专业人才"⟩
theorem rule_d99aee4c0f45_50 (e : Evidence) (c : Claim) :
    review check_d99aee4c0f45_50 e c = .matchesText ↔ applies check_d99aee4c0f45_50 e c :=
  matches_iff check_d99aee4c0f45_50 e c
example : tests check_d99aee4c0f45_50 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十五条（节选）　鼓励、支持域外人才以兼职、项目合作、技术咨询等形式来本市创新创业。
鼓励与支持事项
-/
def check_fd0676113048_15 : Rule := ⟨.both, "", none, "域外人才以兼职、项目合作、技术咨询等形式来本市创新创业"⟩
theorem rule_fd0676113048_15 (e : Evidence) (c : Claim) :
    review check_fd0676113048_15 e c = .matchesText ↔ applies check_fd0676113048_15 e c :=
  matches_iff check_fd0676113048_15 e c
example : tests check_fd0676113048_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十六条（节选）　鼓励、支持国家机关、事业单位、国有企业中的人才向非公有制经济组织和其他社会组织流动。
鼓励与支持事项
-/
def check_fd0676113048_16 : Rule := ⟨.both, "", none, "国家机关、事业单位、国有企业中的人才向非公有制经济组织和其他社会组织流动"⟩
theorem rule_fd0676113048_16 (e : Evidence) (c : Claim) :
    review check_fd0676113048_16 e c = .matchesText ↔ applies check_fd0676113048_16 e c :=
  matches_iff check_fd0676113048_16 e c
example : tests check_fd0676113048_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十八条（节选）　鼓励人才聚集的企事业单位和产业园区建设人才公寓。
鼓励事项
-/
def check_fd0676113048_58 : Rule := ⟨.encourage, "", none, "人才聚集的企事业单位和产业园区建设人才公寓"⟩
theorem rule_fd0676113048_58 (e : Evidence) (c : Claim) :
    review check_fd0676113048_58 e c = .matchesText ↔ applies check_fd0676113048_58 e c :=
  matches_iff check_fd0676113048_58 e c
example : tests check_fd0676113048_58 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第九条（节选）　鼓励社会多元化投资参与城市供水设施建设、改造。
鼓励事项
-/
def check_7b8391d0e3f8_9 : Rule := ⟨.encourage, "", none, "社会多元化投资参与城市供水设施建设、改造"⟩
theorem rule_7b8391d0e3f8_9 (e : Evidence) (c : Claim) :
    review check_7b8391d0e3f8_9 e c = .matchesText ↔ applies check_7b8391d0e3f8_9 e c :=
  matches_iff check_7b8391d0e3f8_9 e c
example : tests check_7b8391d0e3f8_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十条（节选）　支持自然人、法人和非法人组织投资建设小型微型企业创业基地、创业孵化基地。
支持事项
-/
def check_4fb0b796d6ac_20 : Rule := ⟨.support, "", none, "自然人、法人和非法人组织投资建设小型微型企业创业基地、创业孵化基地"⟩
theorem rule_4fb0b796d6ac_20 (e : Evidence) (c : Claim) :
    review check_4fb0b796d6ac_20 e c = .matchesText ↔ applies check_4fb0b796d6ac_20 e c :=
  matches_iff check_4fb0b796d6ac_20 e c
example : tests check_4fb0b796d6ac_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十九条（节选）　支持中小企业参加境内外展览展销活动。
支持事项
-/
def check_4fb0b796d6ac_29 : Rule := ⟨.support, "", none, "中小企业参加境内外展览展销活动"⟩
theorem rule_4fb0b796d6ac_29 (e : Evidence) (c : Claim) :
    review check_4fb0b796d6ac_29 e c = .matchesText ↔ applies check_4fb0b796d6ac_29 e c :=
  matches_iff check_4fb0b796d6ac_29 e c
example : tests check_4fb0b796d6ac_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三十八条（节选）　支持律师、调解、公证、仲裁、司法鉴定等行业组织为中小企业维护合法权益提供公益性法律服务。
支持事项
-/
def check_4fb0b796d6ac_38 : Rule := ⟨.support, "", none, "律师、调解、公证、仲裁、司法鉴定等行业组织为中小企业维护合法权益提供公益性法律服务"⟩
theorem rule_4fb0b796d6ac_38 (e : Evidence) (c : Claim) :
    review check_4fb0b796d6ac_38 e c = .matchesText ↔ applies check_4fb0b796d6ac_38 e c :=
  matches_iff check_4fb0b796d6ac_38 e c
example : tests check_4fb0b796d6ac_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第十九条（节选）　鼓励、支持单位的个人独资、集资兴办老年人福利事业。
鼓励与支持事项
-/
def check_80470668d3a0_19 : Rule := ⟨.both, "", none, "单位的个人独资、集资兴办老年人福利事业"⟩
theorem rule_80470668d3a0_19 (e : Evidence) (c : Claim) :
    review check_80470668d3a0_19 e c = .matchesText ↔ applies check_80470668d3a0_19 e c :=
  matches_iff check_80470668d3a0_19 e c
example : tests check_80470668d3a0_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文节选
第二十七条（节选）　鼓励乘客对妨害安全驾驶行为予以劝阻、制止。
鼓励事项
-/
def check_9f34d4ba9c4c_27 : Rule := ⟨.encourage, "", none, "乘客对妨害安全驾驶行为予以劝阻、制止"⟩
theorem rule_9f34d4ba9c4c_27 (e : Evidence) (c : Claim) :
    review check_9f34d4ba9c4c_27 e c = .matchesText ↔ applies check_9f34d4ba9c4c_27 e c :=
  matches_iff check_9f34d4ba9c4c_27 e c
example : tests check_9f34d4ba9c4c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第六条（节选）　鼓励自然人、法人和其他组织通过多种方式参与公园建设。
鼓励事项
-/
def check_5dd8178d2b35_6 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织通过多种方式参与公园建设"⟩
theorem rule_5dd8178d2b35_6 (e : Evidence) (c : Claim) :
    review check_5dd8178d2b35_6 e c = .matchesText ↔ applies check_5dd8178d2b35_6 e c :=
  matches_iff check_5dd8178d2b35_6 e c
example : tests check_5dd8178d2b35_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第九条（节选）　鼓励利用荒滩、荒地、废弃地、垃圾填埋场等建设公园。
鼓励事项
-/
def check_5dd8178d2b35_9 : Rule := ⟨.encourage, "", none, "利用荒滩、荒地、废弃地、垃圾填埋场等建设公园"⟩
theorem rule_5dd8178d2b35_9 (e : Evidence) (c : Claim) :
    review check_5dd8178d2b35_9 e c = .matchesText ↔ applies check_5dd8178d2b35_9 e c :=
  matches_iff check_5dd8178d2b35_9 e c
example : tests check_5dd8178d2b35_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第三十七条（节选）　鼓励开展爱护公园志愿服务活动。
鼓励事项
-/
def check_5dd8178d2b35_37 : Rule := ⟨.encourage, "", none, "开展爱护公园志愿服务活动"⟩
theorem rule_5dd8178d2b35_37 (e : Evidence) (c : Claim) :
    review check_5dd8178d2b35_37 e c = .matchesText ↔ applies check_5dd8178d2b35_37 e c :=
  matches_iff check_5dd8178d2b35_37 e c
example : tests check_5dd8178d2b35_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十八条（节选）　支持机关和国有企业事业单位将符合有关规定的非住宅房产用于养老服务。
支持事项
-/
def check_1f7058b70cb9_18 : Rule := ⟨.support, "", none, "机关和国有企业事业单位将符合有关规定的非住宅房产用于养老服务"⟩
theorem rule_1f7058b70cb9_18 (e : Evidence) (c : Claim) :
    review check_1f7058b70cb9_18 e c = .matchesText ↔ applies check_1f7058b70cb9_18 e c :=
  matches_iff check_1f7058b70cb9_18 e c
example : tests check_1f7058b70cb9_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第三十条（节选）　支持专业服务组织或者机构开展老年人康复辅助器具租赁等服务。
支持事项
-/
def check_1f7058b70cb9_30 : Rule := ⟨.support, "", none, "专业服务组织或者机构开展老年人康复辅助器具租赁等服务"⟩
theorem rule_1f7058b70cb9_30 (e : Evidence) (c : Claim) :
    review check_1f7058b70cb9_30 e c = .matchesText ↔ applies check_1f7058b70cb9_30 e c :=
  matches_iff check_1f7058b70cb9_30 e c
example : tests check_1f7058b70cb9_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第三十六条（节选）　鼓励和支持社会组织、企业和个人以独资、合资、合作等方式开办多层次、多类型养老机构。
鼓励与支持事项
-/
def check_1f7058b70cb9_36 : Rule := ⟨.both, "", none, "社会组织、企业和个人以独资、合资、合作等方式开办多层次、多类型养老机构"⟩
theorem rule_1f7058b70cb9_36 (e : Evidence) (c : Claim) :
    review check_1f7058b70cb9_36 e c = .matchesText ↔ applies check_1f7058b70cb9_36 e c :=
  matches_iff check_1f7058b70cb9_36 e c
example : tests check_1f7058b70cb9_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五十三条（节选）　鼓励发展老年医院或者康复、护理、安宁疗护等接续性医疗机构。
鼓励事项
-/
def check_1f7058b70cb9_53 : Rule := ⟨.encourage, "", none, "发展老年医院或者康复、护理、安宁疗护等接续性医疗机构"⟩
theorem rule_1f7058b70cb9_53 (e : Evidence) (c : Claim) :
    review check_1f7058b70cb9_53 e c = .matchesText ↔ applies check_1f7058b70cb9_53 e c :=
  matches_iff check_1f7058b70cb9_53 e c
example : tests check_1f7058b70cb9_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五十五条（节选）　鼓励和支持医师、护士、康复医师等专业技术人员到养老机构设立的医疗机构执业。
鼓励与支持事项
-/
def check_1f7058b70cb9_55 : Rule := ⟨.both, "", none, "医师、护士、康复医师等专业技术人员到养老机构设立的医疗机构执业"⟩
theorem rule_1f7058b70cb9_55 (e : Evidence) (c : Claim) :
    review check_1f7058b70cb9_55 e c = .matchesText ↔ applies check_1f7058b70cb9_55 e c :=
  matches_iff check_1f7058b70cb9_55 e c
example : tests check_1f7058b70cb9_55 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第六十四条（节选）　鼓励和支持医疗机构的专业技术人员向养老服务机构流动。
鼓励与支持事项
-/
def check_1f7058b70cb9_64 : Rule := ⟨.both, "", none, "医疗机构的专业技术人员向养老服务机构流动"⟩
theorem rule_1f7058b70cb9_64 (e : Evidence) (c : Claim) :
    review check_1f7058b70cb9_64 e c = .matchesText ↔ applies check_1f7058b70cb9_64 e c :=
  matches_iff check_1f7058b70cb9_64 e c
example : tests check_1f7058b70cb9_64 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第六十九条（节选）　鼓励保险机构开发面向养老服务机构的责任保险、财产保险等保险产品。
鼓励事项
-/
def check_1f7058b70cb9_69 : Rule := ⟨.encourage, "", none, "保险机构开发面向养老服务机构的责任保险、财产保险等保险产品"⟩
theorem rule_1f7058b70cb9_69 (e : Evidence) (c : Claim) :
    review check_1f7058b70cb9_69 e c = .matchesText ↔ applies check_1f7058b70cb9_69 e c :=
  matches_iff check_1f7058b70cb9_69 e c
example : tests check_1f7058b70cb9_69 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第六条（节选）　鼓励和支持农业劳动者和农业生产经营组织应用先进的农业技术。
鼓励与支持事项
-/
def check_f2cfa542b52f_6 : Rule := ⟨.both, "", none, "农业劳动者和农业生产经营组织应用先进的农业技术"⟩
theorem rule_f2cfa542b52f_6 (e : Evidence) (c : Claim) :
    review check_f2cfa542b52f_6 e c = .matchesText ↔ applies check_f2cfa542b52f_6 e c :=
  matches_iff check_f2cfa542b52f_6 e c
example : tests check_f2cfa542b52f_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第四十四条（节选）　鼓励使用环保农用薄膜等环保产品。
鼓励事项
-/
def check_b66879de6dcf_44 : Rule := ⟨.encourage, "", none, "使用环保农用薄膜等环保产品"⟩
theorem rule_b66879de6dcf_44 (e : Evidence) (c : Claim) :
    review check_b66879de6dcf_44 e c = .matchesText ↔ applies check_b66879de6dcf_44 e c :=
  matches_iff check_b66879de6dcf_44 e c
example : tests check_b66879de6dcf_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第七条（节选）　鼓励基层群众性自治组织、社会组织、环境保护志愿者开展危险废物污染环境防治法律法规和知识的宣传。
鼓励事项
-/
def check_2f418fe841d4_7 : Rule := ⟨.encourage, "", none, "基层群众性自治组织、社会组织、环境保护志愿者开展危险废物污染环境防治法律法规和知识的宣传"⟩
theorem rule_2f418fe841d4_7 (e : Evidence) (c : Claim) :
    review check_2f418fe841d4_7 e c = .matchesText ↔ applies check_2f418fe841d4_7 e c :=
  matches_iff check_2f418fe841d4_7 e c
example : tests check_2f418fe841d4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第九条（节选）　支持学校开展与历史文化名城保护相关的实践教育活动。
支持事项
-/
def check_f7ea3c4dc2b8_9 : Rule := ⟨.support, "", none, "学校开展与历史文化名城保护相关的实践教育活动"⟩
theorem rule_f7ea3c4dc2b8_9 (e : Evidence) (c : Claim) :
    review check_f7ea3c4dc2b8_9 e c = .matchesText ↔ applies check_f7ea3c4dc2b8_9 e c :=
  matches_iff check_f7ea3c4dc2b8_9 e c
example : tests check_f7ea3c4dc2b8_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第十二条（节选）　鼓励餐饮服务经营者通过积分、打折、优惠等方式引导消费者文明节约用餐。
鼓励事项
-/
def check_30883d445a01_12 : Rule := ⟨.encourage, "", none, "餐饮服务经营者通过积分、打折、优惠等方式引导消费者文明节约用餐"⟩
theorem rule_30883d445a01_12 (e : Evidence) (c : Claim) :
    review check_30883d445a01_12 e c = .matchesText ↔ applies check_30883d445a01_12 e c :=
  matches_iff check_30883d445a01_12 e c
example : tests check_30883d445a01_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第八条（节选）　鼓励公民、法人和其他组织依法参与社区治理工作。
鼓励事项
-/
def check_913c11d90d70_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法参与社区治理工作"⟩
theorem rule_913c11d90d70_8 (e : Evidence) (c : Claim) :
    review check_913c11d90d70_8 e c = .matchesText ↔ applies check_913c11d90d70_8 e c :=
  matches_iff check_913c11d90d70_8 e c
example : tests check_913c11d90d70_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十四条（节选）　鼓励驻社区单位为社区提供活动服务设施。
鼓励事项
-/
def check_913c11d90d70_14 : Rule := ⟨.encourage, "", none, "驻社区单位为社区提供活动服务设施"⟩
theorem rule_913c11d90d70_14 (e : Evidence) (c : Claim) :
    review check_913c11d90d70_14 e c = .matchesText ↔ applies check_913c11d90d70_14 e c :=
  matches_iff check_913c11d90d70_14 e c
example : tests check_913c11d90d70_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第六条（节选）　鼓励城市公共汽电车客运经营企业（以下简称经营企业）实行规模化、集约化经营。
鼓励事项
-/
def check_73c706626289_6 : Rule := ⟨.encourage, "", none, "城市公共汽电车客运经营企业（以下简称经营企业）实行规模化、集约化经营"⟩
theorem rule_73c706626289_6 (e : Evidence) (c : Claim) :
    review check_73c706626289_6 e c = .matchesText ↔ applies check_73c706626289_6 e c :=
  matches_iff check_73c706626289_6 e c
example : tests check_73c706626289_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第二十七条（节选）　鼓励经营企业通过电子站牌、出行信息服务系统等信息化手段为公众提供信息查询服务。
鼓励事项
-/
def check_73c706626289_27 : Rule := ⟨.encourage, "", none, "经营企业通过电子站牌、出行信息服务系统等信息化手段为公众提供信息查询服务"⟩
theorem rule_73c706626289_27 (e : Evidence) (c : Claim) :
    review check_73c706626289_27 e c = .matchesText ↔ applies check_73c706626289_27 e c :=
  matches_iff check_73c706626289_27 e c
example : tests check_73c706626289_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十一条（节选）　支持符合入学条件的女性接受学前教育、中等职业教育、高中教育和高等教育。
支持事项
-/
def check_9f45e7c83c59_21 : Rule := ⟨.support, "", none, "符合入学条件的女性接受学前教育、中等职业教育、高中教育和高等教育"⟩
theorem rule_9f45e7c83c59_21 (e : Evidence) (c : Claim) :
    review check_9f45e7c83c59_21 e c = .matchesText ↔ applies check_9f45e7c83c59_21 e c :=
  matches_iff check_9f45e7c83c59_21 e c
example : tests check_9f45e7c83c59_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第二十五条（节选）　鼓励文物收藏者将其收藏的文物捐赠、出借给国有文物收藏单位。
鼓励事项
-/
def check_5308d29a92f2_25 : Rule := ⟨.encourage, "", none, "文物收藏者将其收藏的文物捐赠、出借给国有文物收藏单位"⟩
theorem rule_5308d29a92f2_25 (e : Evidence) (c : Claim) :
    review check_5308d29a92f2_25 e c = .matchesText ↔ applies check_5308d29a92f2_25 e c :=
  matches_iff check_5308d29a92f2_25 e c
example : tests check_5308d29a92f2_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十七条（节选）　支持中小学将冰雪运动、冰雪文化纳入体育课教学内容。
支持事项
-/
def check_a355a167776d_27 : Rule := ⟨.support, "", none, "中小学将冰雪运动、冰雪文化纳入体育课教学内容"⟩
theorem rule_a355a167776d_27 (e : Evidence) (c : Claim) :
    review check_a355a167776d_27 e c = .matchesText ↔ applies check_a355a167776d_27 e c :=
  matches_iff check_a355a167776d_27 e c
example : tests check_a355a167776d_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十二条（节选）　鼓励农村集体经济组织依法使用建设用地自办或者以土地使用权入股、联营等方式开办旅游企业。
鼓励事项
-/
def check_a355a167776d_32 : Rule := ⟨.encourage, "", none, "农村集体经济组织依法使用建设用地自办或者以土地使用权入股、联营等方式开办旅游企业"⟩
theorem rule_a355a167776d_32 (e : Evidence) (c : Claim) :
    review check_a355a167776d_32 e c = .matchesText ↔ applies check_a355a167776d_32 e c :=
  matches_iff check_a355a167776d_32 e c
example : tests check_a355a167776d_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十九条（节选）　鼓励旅游经营者开办特色民宿、主题酒店、汽车旅馆、露营基地、房车基地等住宿设施。
鼓励事项
-/
def check_a355a167776d_39 : Rule := ⟨.encourage, "", none, "旅游经营者开办特色民宿、主题酒店、汽车旅馆、露营基地、房车基地等住宿设施"⟩
theorem rule_a355a167776d_39 (e : Evidence) (c : Claim) :
    review check_a355a167776d_39 e c = .matchesText ↔ applies check_a355a167776d_39 e c :=
  matches_iff check_a355a167776d_39 e c
example : tests check_a355a167776d_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第九条（节选）　支持社会力量兴办各类残疾人教育机构。
支持事项
-/
def check_173809891173_9 : Rule := ⟨.support, "", none, "社会力量兴办各类残疾人教育机构"⟩
theorem rule_173809891173_9 (e : Evidence) (c : Claim) :
    review check_173809891173_9 e c = .matchesText ↔ applies check_173809891173_9 e c :=
  matches_iff check_173809891173_9 e c
example : tests check_173809891173_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十一条（节选）　鼓励公民、法人和其他组织通过购买保险等方式减少气象灾害造成的损失。
鼓励事项
-/
def check_496f77c7568f_31 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过购买保险等方式减少气象灾害造成的损失"⟩
theorem rule_496f77c7568f_31 (e : Evidence) (c : Claim) :
    review check_496f77c7568f_31 e c = .matchesText ↔ applies check_496f77c7568f_31 e c :=
  matches_iff check_496f77c7568f_31 e c
example : tests check_496f77c7568f_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第三十六条（节选）　鼓励采用以旧换新、网购送货回收包装物、押金返还等方式回收再生资源。
鼓励事项
-/
def check_37a5d2476fb6_36 : Rule := ⟨.encourage, "", none, "采用以旧换新、网购送货回收包装物、押金返还等方式回收再生资源"⟩
theorem rule_37a5d2476fb6_36 (e : Evidence) (c : Claim) :
    review check_37a5d2476fb6_36 e c = .matchesText ↔ applies check_37a5d2476fb6_36 e c :=
  matches_iff check_37a5d2476fb6_36 e c
example : tests check_37a5d2476fb6_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第六条（节选）　鼓励电梯生产、维护保养、使用管理单位和检验、检测机构投保电梯安全责任保险。
鼓励事项
-/
def check_e17ad2032e30_6 : Rule := ⟨.encourage, "", none, "电梯生产、维护保养、使用管理单位和检验、检测机构投保电梯安全责任保险"⟩
theorem rule_e17ad2032e30_6 (e : Evidence) (c : Claim) :
    review check_e17ad2032e30_6 e c = .matchesText ↔ applies check_e17ad2032e30_6 e c :=
  matches_iff check_e17ad2032e30_6 e c
example : tests check_e17ad2032e30_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第六条（节选）　鼓励新闻媒体通过多种形式开展知识产权保护与促进的公益宣传和舆论监督。
鼓励事项
-/
def check_1aab154be14b_6 : Rule := ⟨.encourage, "", none, "新闻媒体通过多种形式开展知识产权保护与促进的公益宣传和舆论监督"⟩
theorem rule_1aab154be14b_6 (e : Evidence) (c : Claim) :
    review check_1aab154be14b_6 e c = .matchesText ↔ applies check_1aab154be14b_6 e c :=
  matches_iff check_1aab154be14b_6 e c
example : tests check_1aab154be14b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第八条（节选）　鼓励和支持企业、高等院校、科研机构等依法开展知识产权国际交流合作。
鼓励与支持事项
-/
def check_1aab154be14b_8 : Rule := ⟨.both, "", none, "企业、高等院校、科研机构等依法开展知识产权国际交流合作"⟩
theorem rule_1aab154be14b_8 (e : Evidence) (c : Claim) :
    review check_1aab154be14b_8 e c = .matchesText ↔ applies check_1aab154be14b_8 e c :=
  matches_iff check_1aab154be14b_8 e c
example : tests check_1aab154be14b_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第三十三条（节选）　鼓励和支持单位和个人在中医药、老字号、非物质文化遗产、民间文学艺术等领域运用知识产权制度实现传承和创新发展。
鼓励与支持事项
-/
def check_1aab154be14b_33 : Rule := ⟨.both, "", none, "单位和个人在中医药、老字号、非物质文化遗产、民间文学艺术等领域运用知识产权制度实现传承和创新发展"⟩
theorem rule_1aab154be14b_33 (e : Evidence) (c : Claim) :
    review check_1aab154be14b_33 e c = .matchesText ↔ applies check_1aab154be14b_33 e c :=
  matches_iff check_1aab154be14b_33 e c
example : tests check_1aab154be14b_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第三十六条（节选）　鼓励各类产业园区、孵化器为拥有知识产权的创业者提供政策、金融、管理、法律、市场推广和培训等服务。
鼓励事项
-/
def check_1aab154be14b_36 : Rule := ⟨.encourage, "", none, "各类产业园区、孵化器为拥有知识产权的创业者提供政策、金融、管理、法律、市场推广和培训等服务"⟩
theorem rule_1aab154be14b_36 (e : Evidence) (c : Claim) :
    review check_1aab154be14b_36 e c = .matchesText ↔ applies check_1aab154be14b_36 e c :=
  matches_iff check_1aab154be14b_36 e c
example : tests check_1aab154be14b_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十四条（节选）　支持企业及其他社会力量通过设立基金、捐赠等方式投入基础研究、前沿技术研究和社会公益性技术研究。
支持事项
-/
def check_61cff7ee9619_14 : Rule := ⟨.support, "", none, "企业及其他社会力量通过设立基金、捐赠等方式投入基础研究、前沿技术研究和社会公益性技术研究"⟩
theorem rule_61cff7ee9619_14 (e : Evidence) (c : Claim) :
    review check_61cff7ee9619_14 e c = .matchesText ↔ applies check_61cff7ee9619_14 e c :=
  matches_iff check_61cff7ee9619_14 e c
example : tests check_61cff7ee9619_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十一条（节选）　鼓励企业建立研究开发准备金制度。
鼓励事项
-/
def check_61cff7ee9619_41 : Rule := ⟨.encourage, "", none, "企业建立研究开发准备金制度"⟩
theorem rule_61cff7ee9619_41 (e : Evidence) (c : Claim) :
    review check_61cff7ee9619_41 e c = .matchesText ↔ applies check_61cff7ee9619_41 e c :=
  matches_iff check_61cff7ee9619_41 e c
example : tests check_61cff7ee9619_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十二条（节选）　鼓励企业对引进技术进行消化、吸收和再创新。
鼓励事项
-/
def check_61cff7ee9619_42 : Rule := ⟨.encourage, "", none, "企业对引进技术进行消化、吸收和再创新"⟩
theorem rule_61cff7ee9619_42 (e : Evidence) (c : Claim) :
    review check_61cff7ee9619_42 e c = .matchesText ↔ applies check_61cff7ee9619_42 e c :=
  matches_iff check_61cff7ee9619_42 e c
example : tests check_61cff7ee9619_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十条（节选）　鼓励科技人才按照有关规定兼职创新、离岗创办企业。
鼓励事项
-/
def check_61cff7ee9619_50 : Rule := ⟨.encourage, "", none, "科技人才按照有关规定兼职创新、离岗创办企业"⟩
theorem rule_61cff7ee9619_50 (e : Evidence) (c : Claim) :
    review check_61cff7ee9619_50 e c = .matchesText ↔ applies check_61cff7ee9619_50 e c :=
  matches_iff check_61cff7ee9619_50 e c
example : tests check_61cff7ee9619_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十一条（节选）　鼓励融资租赁机构为科技创新企业开展无形资产融资租赁业务。
鼓励事项
-/
def check_61cff7ee9619_61 : Rule := ⟨.encourage, "", none, "融资租赁机构为科技创新企业开展无形资产融资租赁业务"⟩
theorem rule_61cff7ee9619_61 (e : Evidence) (c : Claim) :
    review check_61cff7ee9619_61 e c = .matchesText ↔ applies check_61cff7ee9619_61 e c :=
  matches_iff check_61cff7ee9619_61 e c
example : tests check_61cff7ee9619_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十八条（节选）　支持建设中欧、东北亚等国际科技创新合作平台。
支持事项
-/
def check_61cff7ee9619_68 : Rule := ⟨.support, "", none, "建设中欧、东北亚等国际科技创新合作平台"⟩
theorem rule_61cff7ee9619_68 (e : Evidence) (c : Claim) :
    review check_61cff7ee9619_68 e c = .matchesText ↔ applies check_61cff7ee9619_68 e c :=
  matches_iff check_61cff7ee9619_68 e c
example : tests check_61cff7ee9619_68 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十九条（节选）　鼓励商业保险公司开展针对老年人的长期护理保险等业务。
鼓励事项
-/
def check_9463d9cc8fa7_19 : Rule := ⟨.encourage, "", none, "商业保险公司开展针对老年人的长期护理保险等业务"⟩
theorem rule_9463d9cc8fa7_19 (e : Evidence) (c : Claim) :
    review check_9463d9cc8fa7_19 e c = .matchesText ↔ applies check_9463d9cc8fa7_19 e c :=
  matches_iff check_9463d9cc8fa7_19 e c
example : tests check_9463d9cc8fa7_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第三十四条（节选）　鼓励职业学校和培训机构开展养老服务相关职业技能培训。
鼓励事项
-/
def check_9463d9cc8fa7_34 : Rule := ⟨.encourage, "", none, "职业学校和培训机构开展养老服务相关职业技能培训"⟩
theorem rule_9463d9cc8fa7_34 (e : Evidence) (c : Claim) :
    review check_9463d9cc8fa7_34 e c = .matchesText ↔ applies check_9463d9cc8fa7_34 e c :=
  matches_iff check_9463d9cc8fa7_34 e c
example : tests check_9463d9cc8fa7_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十条（节选）　鼓励民间资本参与老年宜居环境建设。
鼓励事项
-/
def check_9463d9cc8fa7_40 : Rule := ⟨.encourage, "", none, "民间资本参与老年宜居环境建设"⟩
theorem rule_9463d9cc8fa7_40 (e : Evidence) (c : Claim) :
    review check_9463d9cc8fa7_40 e c = .matchesText ↔ applies check_9463d9cc8fa7_40 e c :=
  matches_iff check_9463d9cc8fa7_40 e c
example : tests check_9463d9cc8fa7_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十三条（节选）　鼓励老年人在自愿和量力的情况下积极参与基层民主监督、优良传统教育、关心下一代、自主创业、技能培训、公益慈善、咨询服务、科技开发、民事调解、志愿服务等活动。
鼓励事项
-/
def check_9463d9cc8fa7_43 : Rule := ⟨.encourage, "", none, "老年人在自愿和量力的情况下积极参与基层民主监督、优良传统教育、关心下一代、自主创业、技能培训、公益慈善、咨询服务、科技开发、民事调解、志愿服务等活动"⟩
theorem rule_9463d9cc8fa7_43 (e : Evidence) (c : Claim) :
    review check_9463d9cc8fa7_43 e c = .matchesText ↔ applies check_9463d9cc8fa7_43 e c :=
  matches_iff check_9463d9cc8fa7_43 e c
example : tests check_9463d9cc8fa7_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十七条（节选）　鼓励广泛开展适合老年人的体育赛事或健身表演活动。
鼓励事项
-/
def check_9463d9cc8fa7_47 : Rule := ⟨.encourage, "", none, "广泛开展适合老年人的体育赛事或健身表演活动"⟩
theorem rule_9463d9cc8fa7_47 (e : Evidence) (c : Claim) :
    review check_9463d9cc8fa7_47 e c = .matchesText ↔ applies check_9463d9cc8fa7_47 e c :=
  matches_iff check_9463d9cc8fa7_47 e c
example : tests check_9463d9cc8fa7_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十三条（节选）　鼓励节水服务机构与计划用水户签订节约用水合同开展有偿服务。
鼓励事项
-/
def check_3cc866b87cd9_33 : Rule := ⟨.encourage, "", none, "节水服务机构与计划用水户签订节约用水合同开展有偿服务"⟩
theorem rule_3cc866b87cd9_33 (e : Evidence) (c : Claim) :
    review check_3cc866b87cd9_33 e c = .matchesText ↔ applies check_3cc866b87cd9_33 e c :=
  matches_iff check_3cc866b87cd9_33 e c
example : tests check_3cc866b87cd9_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十条（节选）　鼓励境内外组织和个人投资汽开区的基础设施、公共设施建设以及其它公益事业。
鼓励事项
-/
def check_9a4f77c01dfc_20 : Rule := ⟨.encourage, "", none, "境内外组织和个人投资汽开区的基础设施、公共设施建设以及其它公益事业"⟩
theorem rule_9a4f77c01dfc_20 (e : Evidence) (c : Claim) :
    review check_9a4f77c01dfc_20 e c = .matchesText ↔ applies check_9a4f77c01dfc_20 e c :=
  matches_iff check_9a4f77c01dfc_20 e c
example : tests check_9a4f77c01dfc_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第二十六条（节选）　鼓励企业、高等院校、科研机构以及其他单位和个人以资金、实物、技术、知识产权等形式在度假区投资创业。
鼓励事项
-/
def check_1be11c7ab170_26 : Rule := ⟨.encourage, "", none, "企业、高等院校、科研机构以及其他单位和个人以资金、实物、技术、知识产权等形式在度假区投资创业"⟩
theorem rule_1be11c7ab170_26 (e : Evidence) (c : Claim) :
    review check_1be11c7ab170_26 e c = .matchesText ↔ applies check_1be11c7ab170_26 e c :=
  matches_iff check_1be11c7ab170_26 e c
example : tests check_1be11c7ab170_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十六条（节选）　鼓励高等学校、科研机构的教师和科研人员离岗或者兼职在高新区领办、创办高新技术企业。
鼓励事项
-/
def check_4604e8b75234_26 : Rule := ⟨.encourage, "", none, "高等学校、科研机构的教师和科研人员离岗或者兼职在高新区领办、创办高新技术企业"⟩
theorem rule_4604e8b75234_26 (e : Evidence) (c : Claim) :
    review check_4604e8b75234_26 e c = .matchesText ↔ applies check_4604e8b75234_26 e c :=
  matches_iff check_4604e8b75234_26 e c
example : tests check_4604e8b75234_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
