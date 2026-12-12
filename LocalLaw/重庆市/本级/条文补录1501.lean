import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第五条（节选）　鼓励、支持自然人、法人和非法人组织在自贸试验区开展创新活动。
鼓励与支持事项
-/
def check_13bb0ee18277_5 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织在自贸试验区开展创新活动"⟩
theorem rule_13bb0ee18277_5 (e : Evidence) (c : Claim) :
    review check_13bb0ee18277_5 e c = .matchesText ↔ applies check_13bb0ee18277_5 e c :=
  matches_iff check_13bb0ee18277_5 e c
example : tests check_13bb0ee18277_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十六条（节选）　支持自贸试验区利用中欧班列开展邮件快件进出口常态化运输。
支持事项
-/
def check_13bb0ee18277_36 : Rule := ⟨.support, "", none, "自贸试验区利用中欧班列开展邮件快件进出口常态化运输"⟩
theorem rule_13bb0ee18277_36 (e : Evidence) (c : Claim) :
    review check_13bb0ee18277_36 e c = .matchesText ↔ applies check_13bb0ee18277_36 e c :=
  matches_iff check_13bb0ee18277_36 e c
example : tests check_13bb0ee18277_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第六条（节选）　鼓励企业事业单位、社会团体、其他组织和个人参与专利知识和专利法律法规的宣传。
鼓励事项
-/
def check_c490ba76abd3_6 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体、其他组织和个人参与专利知识和专利法律法规的宣传"⟩
theorem rule_c490ba76abd3_6 (e : Evidence) (c : Claim) :
    review check_c490ba76abd3_6 e c = .matchesText ↔ applies check_c490ba76abd3_6 e c :=
  matches_iff check_c490ba76abd3_6 e c
example : tests check_c490ba76abd3_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第十八条（节选）　支持专利服务机构开展专利分析评议、专利导航、专利预警、专利交易以及高价值专利培育等业务。
支持事项
-/
def check_c490ba76abd3_18 : Rule := ⟨.support, "", none, "专利服务机构开展专利分析评议、专利导航、专利预警、专利交易以及高价值专利培育等业务"⟩
theorem rule_c490ba76abd3_18 (e : Evidence) (c : Claim) :
    review check_c490ba76abd3_18 e c = .matchesText ↔ applies check_c490ba76abd3_18 e c :=
  matches_iff check_c490ba76abd3_18 e c
example : tests check_c490ba76abd3_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第二十二条（节选）　鼓励政府举办的综合医院、专科医院和妇幼保健机构在非中医类别临床科室配备中医医师。
鼓励事项
-/
def check_d630eb2dfddc_22 : Rule := ⟨.encourage, "", none, "政府举办的综合医院、专科医院和妇幼保健机构在非中医类别临床科室配备中医医师"⟩
theorem rule_d630eb2dfddc_22 (e : Evidence) (c : Claim) :
    review check_d630eb2dfddc_22 e c = .matchesText ↔ applies check_d630eb2dfddc_22 e c :=
  matches_iff check_d630eb2dfddc_22 e c
example : tests check_d630eb2dfddc_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第四十九条（节选）　鼓励社会力量投资建立中医药博物馆、展览馆、科技园、药用植物园等集中医药科普宣传、观光旅游、健康教育于一体的公共设施。
鼓励事项
-/
def check_d630eb2dfddc_49 : Rule := ⟨.encourage, "", none, "社会力量投资建立中医药博物馆、展览馆、科技园、药用植物园等集中医药科普宣传、观光旅游、健康教育于一体的公共设施"⟩
theorem rule_d630eb2dfddc_49 (e : Evidence) (c : Claim) :
    review check_d630eb2dfddc_49 e c = .matchesText ↔ applies check_d630eb2dfddc_49 e c :=
  matches_iff check_d630eb2dfddc_49 e c
example : tests check_d630eb2dfddc_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第三十八条（节选）　鼓励中小企业利用各类电子商务平台开拓国内国际市场。
鼓励事项
-/
def check_01a011b1d5d0_38 : Rule := ⟨.encourage, "", none, "中小企业利用各类电子商务平台开拓国内国际市场"⟩
theorem rule_01a011b1d5d0_38 (e : Evidence) (c : Claim) :
    review check_01a011b1d5d0_38 e c = .matchesText ↔ applies check_01a011b1d5d0_38 e c :=
  matches_iff check_01a011b1d5d0_38 e c
example : tests check_01a011b1d5d0_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四十三条（节选）　鼓励通过弹性年期出让、先租后让、租让结合、长期租赁等方式向中小企业供应土地；
鼓励事项
-/
def check_01a011b1d5d0_43 : Rule := ⟨.encourage, "", none, "通过弹性年期出让、先租后让、租让结合、长期租赁等方式向中小企业供应土地"⟩
theorem rule_01a011b1d5d0_43 (e : Evidence) (c : Claim) :
    review check_01a011b1d5d0_43 e c = .matchesText ↔ applies check_01a011b1d5d0_43 e c :=
  matches_iff check_01a011b1d5d0_43 e c
example : tests check_01a011b1d5d0_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第五十五条（节选）　鼓励社会组织和个人自愿向义务教育捐赠。
鼓励事项
-/
def check_309203bf7c3a_55 : Rule := ⟨.encourage, "", none, "社会组织和个人自愿向义务教育捐赠"⟩
theorem rule_309203bf7c3a_55 (e : Evidence) (c : Claim) :
    review check_309203bf7c3a_55 e c = .matchesText ↔ applies check_309203bf7c3a_55 e c :=
  matches_iff check_309203bf7c3a_55 e c
example : tests check_309203bf7c3a_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十六条（节选）　鼓励和支持使用清洁能源、可再生能源。
鼓励与支持事项
-/
def check_50f12768379e_36 : Rule := ⟨.both, "", none, "使用清洁能源、可再生能源"⟩
theorem rule_50f12768379e_36 (e : Evidence) (c : Claim) :
    review check_50f12768379e_36 e c = .matchesText ↔ applies check_50f12768379e_36 e c :=
  matches_iff check_50f12768379e_36 e c
example : tests check_50f12768379e_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十三条（节选）　支持农民按照规定参加城乡居民基本养老保险、基本医疗保险；
支持事项
-/
def check_50f12768379e_53 : Rule := ⟨.support, "", none, "农民按照规定参加城乡居民基本养老保险、基本医疗保险"⟩
theorem rule_50f12768379e_53 (e : Evidence) (c : Claim) :
    review check_50f12768379e_53 e c = .matchesText ↔ applies check_50f12768379e_53 e c :=
  matches_iff check_50f12768379e_53 e c
example : tests check_50f12768379e_53 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第七条（节选）　鼓励企业产品质量达到并且超过行业标准、国家标准和国际标准。
鼓励事项
-/
def check_0dd2d8b7571c_7 : Rule := ⟨.encourage, "", none, "企业产品质量达到并且超过行业标准、国家标准和国际标准"⟩
theorem rule_0dd2d8b7571c_7 (e : Evidence) (c : Claim) :
    review check_0dd2d8b7571c_7 e c = .matchesText ↔ applies check_0dd2d8b7571c_7 e c :=
  matches_iff check_0dd2d8b7571c_7 e c
example : tests check_0dd2d8b7571c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十条（节选）　鼓励社会力量参与人力资源市场建设。
鼓励事项
-/
def check_36aa6ed1d30c_10 : Rule := ⟨.encourage, "", none, "社会力量参与人力资源市场建设"⟩
theorem rule_36aa6ed1d30c_10 (e : Evidence) (c : Claim) :
    review check_36aa6ed1d30c_10 e c = .matchesText ↔ applies check_36aa6ed1d30c_10 e c :=
  matches_iff check_36aa6ed1d30c_10 e c
example : tests check_36aa6ed1d30c_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十八条（节选）　鼓励企业、高等院校、科研院所等用人单位通过人力资源市场引进紧缺优秀人才。
鼓励事项
-/
def check_36aa6ed1d30c_18 : Rule := ⟨.encourage, "", none, "企业、高等院校、科研院所等用人单位通过人力资源市场引进紧缺优秀人才"⟩
theorem rule_36aa6ed1d30c_18 (e : Evidence) (c : Claim) :
    review check_36aa6ed1d30c_18 e c = .matchesText ↔ applies check_36aa6ed1d30c_18 e c :=
  matches_iff check_36aa6ed1d30c_18 e c
example : tests check_36aa6ed1d30c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第三十四条（节选）　鼓励人力资源服务机构通过互联网提供人力资源服务。
鼓励事项
-/
def check_36aa6ed1d30c_34 : Rule := ⟨.encourage, "", none, "人力资源服务机构通过互联网提供人力资源服务"⟩
theorem rule_36aa6ed1d30c_34 (e : Evidence) (c : Claim) :
    review check_36aa6ed1d30c_34 e c = .matchesText ↔ applies check_36aa6ed1d30c_34 e c :=
  matches_iff check_36aa6ed1d30c_34 e c
example : tests check_36aa6ed1d30c_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第七条（节选）　鼓励公民、法人和其他组织对人民调解工作经费等提供资助。
鼓励事项
-/
def check_d7c2c61d3d90_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织对人民调解工作经费等提供资助"⟩
theorem rule_d7c2c61d3d90_7 (e : Evidence) (c : Claim) :
    review check_d7c2c61d3d90_7 e c = .matchesText ↔ applies check_d7c2c61d3d90_7 e c :=
  matches_iff check_d7c2c61d3d90_7 e c
example : tests check_d7c2c61d3d90_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第十五条（节选）　鼓励懂法律、有专长、热心人民调解工作的社会志愿人员参加人民调解工作。
鼓励事项
-/
def check_d7c2c61d3d90_15 : Rule := ⟨.encourage, "", none, "懂法律、有专长、热心人民调解工作的社会志愿人员参加人民调解工作"⟩
theorem rule_d7c2c61d3d90_15 (e : Evidence) (c : Claim) :
    review check_d7c2c61d3d90_15 e c = .matchesText ↔ applies check_d7c2c61d3d90_15 e c :=
  matches_iff check_d7c2c61d3d90_15 e c
example : tests check_d7c2c61d3d90_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第十四条（节选）　支持供销合作社参与公益性农产品市场建设和运营。
支持事项
-/
def check_b6d4c568f101_14 : Rule := ⟨.support, "", none, "供销合作社参与公益性农产品市场建设和运营"⟩
theorem rule_b6d4c568f101_14 (e : Evidence) (c : Claim) :
    review check_b6d4c568f101_14 e c = .matchesText ↔ applies check_b6d4c568f101_14 e c :=
  matches_iff check_b6d4c568f101_14 e c
example : tests check_b6d4c568f101_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第十条（节选）　鼓励有条件的企业、事业单位设立科技成果转化专项资金。
鼓励事项
-/
def check_a891e7501187_10 : Rule := ⟨.encourage, "", some "有条件的", "企业、事业单位设立科技成果转化专项资金"⟩
theorem rule_a891e7501187_10 (e : Evidence) (c : Claim) :
    review check_a891e7501187_10 e c = .matchesText ↔ applies check_a891e7501187_10 e c :=
  matches_iff check_a891e7501187_10 e c
example : tests check_a891e7501187_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第七条（节选）　鼓励和支持村（居）民委员会、业主委员会和物业服务企业建立停车共建共治共享协商机制。
鼓励与支持事项
-/
def check_6771ebc2688f_7 : Rule := ⟨.both, "", none, "村（居）民委员会、业主委员会和物业服务企业建立停车共建共治共享协商机制"⟩
theorem rule_6771ebc2688f_7 (e : Evidence) (c : Claim) :
    review check_6771ebc2688f_7 e c = .matchesText ↔ applies check_6771ebc2688f_7 e c :=
  matches_iff check_6771ebc2688f_7 e c
example : tests check_6771ebc2688f_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第八条（节选）　鼓励社会主体多元化参与本市机动车停车场投资与建设。
鼓励事项
-/
def check_6771ebc2688f_8 : Rule := ⟨.encourage, "", none, "社会主体多元化参与本市机动车停车场投资与建设"⟩
theorem rule_6771ebc2688f_8 (e : Evidence) (c : Claim) :
    review check_6771ebc2688f_8 e c = .matchesText ↔ applies check_6771ebc2688f_8 e c :=
  matches_iff check_6771ebc2688f_8 e c
example : tests check_6771ebc2688f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第二十八条（节选）　鼓励养犬人投保犬只责任保险。
鼓励事项
-/
def check_94ba3c592b64_28 : Rule := ⟨.encourage, "", none, "养犬人投保犬只责任保险"⟩
theorem rule_94ba3c592b64_28 (e : Evidence) (c : Claim) :
    review check_94ba3c592b64_28 e c = .matchesText ↔ applies check_94ba3c592b64_28 e c :=
  matches_iff check_94ba3c592b64_28 e c
example : tests check_94ba3c592b64_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十八条（节选）　鼓励家庭成员与老年人共同生活或者就近居住。
鼓励事项
-/
def check_d1e863f783fb_28 : Rule := ⟨.encourage, "", none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_d1e863f783fb_28 (e : Evidence) (c : Claim) :
    review check_d1e863f783fb_28 e c = .matchesText ↔ applies check_d1e863f783fb_28 e c :=
  matches_iff check_d1e863f783fb_28 e c
example : tests check_d1e863f783fb_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三十一条（节选）　鼓励商业保险机构参与居家适老化改造。
鼓励事项
-/
def check_d1e863f783fb_31 : Rule := ⟨.encourage, "", none, "商业保险机构参与居家适老化改造"⟩
theorem rule_d1e863f783fb_31 (e : Evidence) (c : Claim) :
    review check_d1e863f783fb_31 e c = .matchesText ↔ applies check_d1e863f783fb_31 e c :=
  matches_iff check_d1e863f783fb_31 e c
example : tests check_d1e863f783fb_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三十三条（节选）　鼓励将老年人关爱服务纳入村规民约。
鼓励事项
-/
def check_d1e863f783fb_33 : Rule := ⟨.encourage, "", none, "将老年人关爱服务纳入村规民约"⟩
theorem rule_d1e863f783fb_33 (e : Evidence) (c : Claim) :
    review check_d1e863f783fb_33 e c = .matchesText ↔ applies check_d1e863f783fb_33 e c :=
  matches_iff check_d1e863f783fb_33 e c
example : tests check_d1e863f783fb_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三十五条（节选）　鼓励和支持村（社区）、教育机构等组织开展祖孙课堂、技能传承等代际交流活动。
鼓励与支持事项
-/
def check_d1e863f783fb_35 : Rule := ⟨.both, "", none, "村（社区）、教育机构等组织开展祖孙课堂、技能传承等代际交流活动"⟩
theorem rule_d1e863f783fb_35 (e : Evidence) (c : Claim) :
    review check_d1e863f783fb_35 e c = .matchesText ↔ applies check_d1e863f783fb_35 e c :=
  matches_iff check_d1e863f783fb_35 e c
example : tests check_d1e863f783fb_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三十九条（节选）　支持发展邻里互助、亲友相助、志愿服务等互助养老服务模式。
支持事项
-/
def check_d1e863f783fb_39 : Rule := ⟨.support, "", none, "发展邻里互助、亲友相助、志愿服务等互助养老服务模式"⟩
theorem rule_d1e863f783fb_39 (e : Evidence) (c : Claim) :
    review check_d1e863f783fb_39 e c = .matchesText ↔ applies check_d1e863f783fb_39 e c :=
  matches_iff check_d1e863f783fb_39 e c
example : tests check_d1e863f783fb_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第四十二条（节选）　支持老年父母与残疾子女共同入住。
支持事项
-/
def check_d1e863f783fb_42 : Rule := ⟨.support, "", none, "老年父母与残疾子女共同入住"⟩
theorem rule_d1e863f783fb_42 (e : Evidence) (c : Claim) :
    review check_d1e863f783fb_42 e c = .matchesText ↔ applies check_d1e863f783fb_42 e c :=
  matches_iff check_d1e863f783fb_42 e c
example : tests check_d1e863f783fb_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十二条（节选）　支持乡镇（街道）养老服务中心与医疗卫生机构合作提供陪诊服务。
支持事项
-/
def check_d1e863f783fb_52 : Rule := ⟨.support, "", none, "乡镇（街道）养老服务中心与医疗卫生机构合作提供陪诊服务"⟩
theorem rule_d1e863f783fb_52 (e : Evidence) (c : Claim) :
    review check_d1e863f783fb_52 e c = .matchesText ↔ applies check_d1e863f783fb_52 e c :=
  matches_iff check_d1e863f783fb_52 e c
example : tests check_d1e863f783fb_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第六条（节选）　鼓励用机械化手段提高农业资源循环利用和环境保护水平。
鼓励事项
-/
def check_546193f402a3_6 : Rule := ⟨.encourage, "", none, "用机械化手段提高农业资源循环利用和环境保护水平"⟩
theorem rule_546193f402a3_6 (e : Evidence) (c : Claim) :
    review check_546193f402a3_6 e c = .matchesText ↔ applies check_546193f402a3_6 e c :=
  matches_iff check_546193f402a3_6 e c
example : tests check_546193f402a3_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十八条（节选）　鼓励、支持社会化服务组织开展全程机械作业、农资统购、技术培训、信息咨询、农产品产销对接等综合服务。
鼓励与支持事项
-/
def check_546193f402a3_28 : Rule := ⟨.both, "", none, "社会化服务组织开展全程机械作业、农资统购、技术培训、信息咨询、农产品产销对接等综合服务"⟩
theorem rule_546193f402a3_28 (e : Evidence) (c : Claim) :
    review check_546193f402a3_28 e c = .matchesText ↔ applies check_546193f402a3_28 e c :=
  matches_iff check_546193f402a3_28 e c
example : tests check_546193f402a3_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十一条（节选）　鼓励农业机械化资金用于农业机械和农业机械化技术的科研开发与推广、农机产品购置补贴、农业机械生产作业补贴、农田宜机化改造、农业机械服务体系建设等。
鼓励事项
-/
def check_546193f402a3_31 : Rule := ⟨.encourage, "", none, "农业机械化资金用于农业机械和农业机械化技术的科研开发与推广、农机产品购置补贴、农业机械生产作业补贴、农田宜机化改造、农业机械服务体系建设等"⟩
theorem rule_546193f402a3_31 (e : Evidence) (c : Claim) :
    review check_546193f402a3_31 e c = .matchesText ↔ applies check_546193f402a3_31 e c :=
  matches_iff check_546193f402a3_31 e c
example : tests check_546193f402a3_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十四条（节选）　鼓励各类保险机构研究开发适合本市农业机械特点的保险产品。
鼓励事项
-/
def check_546193f402a3_34 : Rule := ⟨.encourage, "", none, "各类保险机构研究开发适合本市农业机械特点的保险产品"⟩
theorem rule_546193f402a3_34 (e : Evidence) (c : Claim) :
    review check_546193f402a3_34 e c = .matchesText ↔ applies check_546193f402a3_34 e c :=
  matches_iff check_546193f402a3_34 e c
example : tests check_546193f402a3_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第十六条（节选）　鼓励有条件的农村公路设置人行道。
鼓励事项
-/
def check_ad3359e67892_16 : Rule := ⟨.encourage, "", some "有条件的", "农村公路设置人行道"⟩
theorem rule_ad3359e67892_16 (e : Evidence) (c : Claim) :
    review check_ad3359e67892_16 e c = .matchesText ↔ applies check_ad3359e67892_16 e c :=
  matches_iff check_ad3359e67892_16 e c
example : tests check_ad3359e67892_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第十一条（节选）　支持农村集体经济组织积极探索碳汇项目开发、碳排放权交易等生态产品经营开发。
支持事项
-/
def check_10fd189dace9_11 : Rule := ⟨.support, "", none, "农村集体经济组织积极探索碳汇项目开发、碳排放权交易等生态产品经营开发"⟩
theorem rule_10fd189dace9_11 (e : Evidence) (c : Claim) :
    review check_10fd189dace9_11 e c = .matchesText ↔ applies check_10fd189dace9_11 e c :=
  matches_iff check_10fd189dace9_11 e c
example : tests check_10fd189dace9_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第五十三条（节选）　鼓励通过政策引导、费用减免、资金补助等方式吸引社会资本投入保护利用。
鼓励事项
-/
def check_ddf2fb5a196c_53 : Rule := ⟨.encourage, "", none, "通过政策引导、费用减免、资金补助等方式吸引社会资本投入保护利用"⟩
theorem rule_ddf2fb5a196c_53 (e : Evidence) (c : Claim) :
    review check_ddf2fb5a196c_53 e c = .matchesText ↔ applies check_ddf2fb5a196c_53 e c :=
  matches_iff check_ddf2fb5a196c_53 e c
example : tests check_ddf2fb5a196c_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十六条（节选）　鼓励台湾青年来本市就业创业。
鼓励事项
-/
def check_da46986c004a_16 : Rule := ⟨.encourage, "", none, "台湾青年来本市就业创业"⟩
theorem rule_da46986c004a_16 (e : Evidence) (c : Claim) :
    review check_da46986c004a_16 e c = .matchesText ↔ applies check_da46986c004a_16 e c :=
  matches_iff check_da46986c004a_16 e c
example : tests check_da46986c004a_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第二十条（节选）　支持符合条件的台湾同胞投资企业在多层次资本市场上市。
支持事项
-/
def check_da46986c004a_20 : Rule := ⟨.support, "", some "符合条件的", "台湾同胞投资企业在多层次资本市场上市"⟩
theorem rule_da46986c004a_20 (e : Evidence) (c : Claim) :
    review check_da46986c004a_20 e c = .matchesText ↔ applies check_da46986c004a_20 e c :=
  matches_iff check_da46986c004a_20 e c
example : tests check_da46986c004a_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第四十条（节选）　鼓励司法鉴定机构和司法鉴定人开展、参与各类与司法鉴定活动相关的公益活动。
鼓励事项
-/
def check_7ec003e486ca_40 : Rule := ⟨.encourage, "", none, "司法鉴定机构和司法鉴定人开展、参与各类与司法鉴定活动相关的公益活动"⟩
theorem rule_7ec003e486ca_40 (e : Evidence) (c : Claim) :
    review check_7ec003e486ca_40 e c = .matchesText ↔ applies check_7ec003e486ca_40 e c :=
  matches_iff check_7ec003e486ca_40 e c
example : tests check_7ec003e486ca_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第三十三条（节选）　鼓励社会组织和个人依法开展国防教育活动。
鼓励事项
-/
def check_ea413b64fcc3_33 : Rule := ⟨.encourage, "", none, "社会组织和个人依法开展国防教育活动"⟩
theorem rule_ea413b64fcc3_33 (e : Evidence) (c : Claim) :
    review check_ea413b64fcc3_33 e c = .matchesText ↔ applies check_ea413b64fcc3_33 e c :=
  matches_iff check_ea413b64fcc3_33 e c
example : tests check_ea413b64fcc3_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第八条（节选）　鼓励公民、法人和其他组织为最低生活保障提供捐赠、资助；
鼓励事项
-/
def check_5d91112b9b8a_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织为最低生活保障提供捐赠、资助"⟩
theorem rule_5d91112b9b8a_8 (e : Evidence) (c : Claim) :
    review check_5d91112b9b8a_8 e c = .matchesText ↔ applies check_5d91112b9b8a_8 e c :=
  matches_iff check_5d91112b9b8a_8 e c
example : tests check_5d91112b9b8a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第十条（节选）　本市鼓励社会资本参与城市供水基础设施的建设和运营。
鼓励事项
-/
def check_53c41b5a7915_10 : Rule := ⟨.encourage, "本市", none, "社会资本参与城市供水基础设施的建设和运营"⟩
theorem rule_53c41b5a7915_10 (e : Evidence) (c : Claim) :
    review check_53c41b5a7915_10 e c = .matchesText ↔ applies check_53c41b5a7915_10 e c :=
  matches_iff check_53c41b5a7915_10 e c
example : tests check_53c41b5a7915_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第六条（节选）　鼓励城市管线采用新技术、新工艺、新材料、新设备。
鼓励事项
-/
def check_7b5d1b11c9b6_6 : Rule := ⟨.encourage, "", none, "城市管线采用新技术、新工艺、新材料、新设备"⟩
theorem rule_7b5d1b11c9b6_6 (e : Evidence) (c : Claim) :
    review check_7b5d1b11c9b6_6 e c = .matchesText ↔ applies check_7b5d1b11c9b6_6 e c :=
  matches_iff check_7b5d1b11c9b6_6 e c
example : tests check_7b5d1b11c9b6_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第三十七条（节选）　鼓励社会资本、入廊管线权属单位参与投资建设和运营管理综合管廊。
鼓励事项
-/
def check_7b5d1b11c9b6_37 : Rule := ⟨.encourage, "", none, "社会资本、入廊管线权属单位参与投资建设和运营管理综合管廊"⟩
theorem rule_7b5d1b11c9b6_37 (e : Evidence) (c : Claim) :
    review check_7b5d1b11c9b6_37 e c = .matchesText ↔ applies check_7b5d1b11c9b6_37 e c :=
  matches_iff check_7b5d1b11c9b6_37 e c
example : tests check_7b5d1b11c9b6_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十三条（节选）　鼓励在用柴油车通过安装颗粒物捕集等净化装置减少大气污染物排放。
鼓励事项
-/
def check_01c5111672d9_43 : Rule := ⟨.encourage, "", none, "在用柴油车通过安装颗粒物捕集等净化装置减少大气污染物排放"⟩
theorem rule_01c5111672d9_43 (e : Evidence) (c : Claim) :
    review check_01c5111672d9_43 e c = .matchesText ↔ applies check_01c5111672d9_43 e c :=
  matches_iff check_01c5111672d9_43 e c
example : tests check_01c5111672d9_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第五条（节选）　鼓励自然人、法人和非法人组织通过设立大足石刻保护社会基金、提供志愿服务、举办公益性宣传教育活动等方式参与大足石刻的保护。
鼓励事项
-/
def check_b84bd87824c1_5 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织通过设立大足石刻保护社会基金、提供志愿服务、举办公益性宣传教育活动等方式参与大足石刻的保护"⟩
theorem rule_b84bd87824c1_5 (e : Evidence) (c : Claim) :
    review check_b84bd87824c1_5 e c = .matchesText ↔ applies check_b84bd87824c1_5 e c :=
  matches_iff check_b84bd87824c1_5 e c
example : tests check_b84bd87824c1_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第四十一条（节选）　鼓励天然气用户安装使用天然气泄漏报警装置、安全自闭阀等安全设施。
鼓励事项
-/
def check_bb459f0b56b4_41 : Rule := ⟨.encourage, "", none, "天然气用户安装使用天然气泄漏报警装置、安全自闭阀等安全设施"⟩
theorem rule_bb459f0b56b4_41 (e : Evidence) (c : Claim) :
    review check_bb459f0b56b4_41 e c = .matchesText ↔ applies check_bb459f0b56b4_41 e c :=
  matches_iff check_bb459f0b56b4_41 e c
example : tests check_bb459f0b56b4_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第五十五条（节选）　鼓励天然气用户购买燃气意外伤害保险。
鼓励事项
-/
def check_bb459f0b56b4_55 : Rule := ⟨.encourage, "", none, "天然气用户购买燃气意外伤害保险"⟩
theorem rule_bb459f0b56b4_55 (e : Evidence) (c : Claim) :
    review check_bb459f0b56b4_55 e c = .matchesText ↔ applies check_bb459f0b56b4_55 e c :=
  matches_iff check_bb459f0b56b4_55 e c
example : tests check_bb459f0b56b4_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第五十三条（节选）　鼓励有条件的地区根据实际需要建立应急救援基地。
鼓励事项
-/
def check_a76a38920ba6_53 : Rule := ⟨.encourage, "", some "有条件的", "地区根据实际需要建立应急救援基地"⟩
theorem rule_a76a38920ba6_53 (e : Evidence) (c : Claim) :
    review check_a76a38920ba6_53 e c = .matchesText ↔ applies check_a76a38920ba6_53 e c :=
  matches_iff check_a76a38920ba6_53 e c
example : tests check_a76a38920ba6_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第二十一条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施。
鼓励与支持事项
-/
def check_e5e70d0fa486_21 : Rule := ⟨.both, "", none, "公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施"⟩
theorem rule_e5e70d0fa486_21 (e : Evidence) (c : Claim) :
    review check_e5e70d0fa486_21 e c = .matchesText ↔ applies check_e5e70d0fa486_21 e c :=
  matches_iff check_e5e70d0fa486_21 e c
example : tests check_e5e70d0fa486_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第二十五条（节选）　鼓励和支持公民、法人和其他组织依法向公共数字文化服务平台提供数字资源。
鼓励与支持事项
-/
def check_e5e70d0fa486_25 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法向公共数字文化服务平台提供数字资源"⟩
theorem rule_e5e70d0fa486_25 (e : Evidence) (c : Claim) :
    review check_e5e70d0fa486_25 e c = .matchesText ↔ applies check_e5e70d0fa486_25 e c :=
  matches_iff check_e5e70d0fa486_25 e c
example : tests check_e5e70d0fa486_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第五条（节选）　鼓励和支持科研教学单位、社会团体和科技人员开发、推广应用先进适用的农业技术。
鼓励与支持事项
-/
def check_103868b70616_5 : Rule := ⟨.both, "", none, "科研教学单位、社会团体和科技人员开发、推广应用先进适用的农业技术"⟩
theorem rule_103868b70616_5 (e : Evidence) (c : Claim) :
    review check_103868b70616_5 e c = .matchesText ↔ applies check_103868b70616_5 e c :=
  matches_iff check_103868b70616_5 e c
example : tests check_103868b70616_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二十八条（节选）　鼓励保险机构为土地经营权流转提供流转履约保证保险等多种形式保险服务。
鼓励事项
-/
def check_209bd84f4ce5_28 : Rule := ⟨.encourage, "", none, "保险机构为土地经营权流转提供流转履约保证保险等多种形式保险服务"⟩
theorem rule_209bd84f4ce5_28 (e : Evidence) (c : Claim) :
    review check_209bd84f4ce5_28 e c = .matchesText ↔ applies check_209bd84f4ce5_28 e c :=
  matches_iff check_209bd84f4ce5_28 e c
example : tests check_209bd84f4ce5_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第九条（节选）　鼓励和支持供销合作社、企业、农村集体经济组织、家庭农场等组织和个人领办、创办或者加入农民专业合作社。
鼓励与支持事项
-/
def check_e7d876fb22de_9 : Rule := ⟨.both, "", none, "供销合作社、企业、农村集体经济组织、家庭农场等组织和个人领办、创办或者加入农民专业合作社"⟩
theorem rule_e7d876fb22de_9 (e : Evidence) (c : Claim) :
    review check_e7d876fb22de_9 e c = .matchesText ↔ applies check_e7d876fb22de_9 e c :=
  matches_iff check_e7d876fb22de_9 e c
example : tests check_e7d876fb22de_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第二十五条（节选）　鼓励高等学校、职业学校、科研机构、企业、科技人才与农民专业合作社开展技术合作。
鼓励事项
-/
def check_e7d876fb22de_25 : Rule := ⟨.encourage, "", none, "高等学校、职业学校、科研机构、企业、科技人才与农民专业合作社开展技术合作"⟩
theorem rule_e7d876fb22de_25 (e : Evidence) (c : Claim) :
    review check_e7d876fb22de_25 e c = .matchesText ↔ applies check_e7d876fb22de_25 e c :=
  matches_iff check_e7d876fb22de_25 e c
example : tests check_e7d876fb22de_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第十条（节选）　鼓励有条件的组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作。
鼓励事项
-/
def check_dc0456dfb0b0_10 : Rule := ⟨.encourage, "", some "有条件的", "组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_dc0456dfb0b0_10 (e : Evidence) (c : Claim) :
    review check_dc0456dfb0b0_10 e c = .matchesText ↔ applies check_dc0456dfb0b0_10 e c :=
  matches_iff check_dc0456dfb0b0_10 e c
example : tests check_dc0456dfb0b0_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第二条（节选）　支持市、区县（自治县）红十字会在乡镇（街道）、村（社区）和机关、团体、企业、事业单位建立红十字会基层组织。
支持事项
-/
def check_19c49ad7ff09_2 : Rule := ⟨.support, "", none, "市、区县（自治县）红十字会在乡镇（街道）、村（社区）和机关、团体、企业、事业单位建立红十字会基层组织"⟩
theorem rule_19c49ad7ff09_2 (e : Evidence) (c : Claim) :
    review check_19c49ad7ff09_2 e c = .matchesText ↔ applies check_19c49ad7ff09_2 e c :=
  matches_iff check_19c49ad7ff09_2 e c
example : tests check_19c49ad7ff09_2 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第九条（节选）　鼓励招收具有工作经历的职业学校毕业生或者其他一线劳动者。
鼓励事项
-/
def check_7886f47ea6fe_9 : Rule := ⟨.encourage, "", none, "招收具有工作经历的职业学校毕业生或者其他一线劳动者"⟩
theorem rule_7886f47ea6fe_9 (e : Evidence) (c : Claim) :
    review check_7886f47ea6fe_9 e c = .matchesText ↔ applies check_7886f47ea6fe_9 e c :=
  matches_iff check_7886f47ea6fe_9 e c
example : tests check_7886f47ea6fe_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第十八条（节选）　鼓励实习单位为学生购买意外伤害保险。
鼓励事项
-/
def check_7886f47ea6fe_18 : Rule := ⟨.encourage, "", none, "实习单位为学生购买意外伤害保险"⟩
theorem rule_7886f47ea6fe_18 (e : Evidence) (c : Claim) :
    review check_7886f47ea6fe_18 e c = .matchesText ↔ applies check_7886f47ea6fe_18 e c :=
  matches_iff check_7886f47ea6fe_18 e c
example : tests check_7886f47ea6fe_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第三十条（节选）　鼓励企业参与职业教育数字化教学资源开发与利用。
鼓励事项
-/
def check_7886f47ea6fe_30 : Rule := ⟨.encourage, "", none, "企业参与职业教育数字化教学资源开发与利用"⟩
theorem rule_7886f47ea6fe_30 (e : Evidence) (c : Claim) :
    review check_7886f47ea6fe_30 e c = .matchesText ↔ applies check_7886f47ea6fe_30 e c :=
  matches_iff check_7886f47ea6fe_30 e c
example : tests check_7886f47ea6fe_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二十八条（节选）　鼓励国家机关、社会团体、企业事业单位为职工提供公益性家庭教育指导服务。
鼓励事项
-/
def check_c88e19429304_28 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企业事业单位为职工提供公益性家庭教育指导服务"⟩
theorem rule_c88e19429304_28 (e : Evidence) (c : Claim) :
    review check_c88e19429304_28 e c = .matchesText ↔ applies check_c88e19429304_28 e c :=
  matches_iff check_c88e19429304_28 e c
example : tests check_c88e19429304_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十一条（节选）　鼓励社会工作服务机构和志愿服务组织开展家庭教育志愿服务。
鼓励事项
-/
def check_c88e19429304_31 : Rule := ⟨.encourage, "", none, "社会工作服务机构和志愿服务组织开展家庭教育志愿服务"⟩
theorem rule_c88e19429304_31 (e : Evidence) (c : Claim) :
    review check_c88e19429304_31 e c = .matchesText ↔ applies check_c88e19429304_31 e c :=
  matches_iff check_c88e19429304_31 e c
example : tests check_c88e19429304_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十二条（节选）　鼓励单位、个人向家庭教育基金会、家庭教育基金和家庭教育社会组织捐赠。
鼓励事项
-/
def check_c88e19429304_32 : Rule := ⟨.encourage, "", none, "单位、个人向家庭教育基金会、家庭教育基金和家庭教育社会组织捐赠"⟩
theorem rule_c88e19429304_32 (e : Evidence) (c : Claim) :
    review check_c88e19429304_32 e c = .matchesText ↔ applies check_c88e19429304_32 e c :=
  matches_iff check_c88e19429304_32 e c
example : tests check_c88e19429304_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三十四条（节选）　鼓励社会组织依法设立职业技能培训机构；
鼓励事项
-/
def check_e3ea40d64a96_34 : Rule := ⟨.encourage, "", none, "社会组织依法设立职业技能培训机构"⟩
theorem rule_e3ea40d64a96_34 (e : Evidence) (c : Claim) :
    review check_e3ea40d64a96_34 e c = .matchesText ↔ applies check_e3ea40d64a96_34 e c :=
  matches_iff check_e3ea40d64a96_34 e c
example : tests check_e3ea40d64a96_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第八条（节选）　鼓励利用现有公共文化设施开展川剧保护传承活动。
鼓励事项
-/
def check_4efb20da22f9_8 : Rule := ⟨.encourage, "", none, "利用现有公共文化设施开展川剧保护传承活动"⟩
theorem rule_4efb20da22f9_8 (e : Evidence) (c : Claim) :
    review check_4efb20da22f9_8 e c = .matchesText ↔ applies check_4efb20da22f9_8 e c :=
  matches_iff check_4efb20da22f9_8 e c
example : tests check_4efb20da22f9_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第二十七条（节选）　鼓励金融机构提供对川剧的金融服务。
鼓励事项
-/
def check_4efb20da22f9_27 : Rule := ⟨.encourage, "", none, "金融机构提供对川剧的金融服务"⟩
theorem rule_4efb20da22f9_27 (e : Evidence) (c : Claim) :
    review check_4efb20da22f9_27 e c = .matchesText ↔ applies check_4efb20da22f9_27 e c :=
  matches_iff check_4efb20da22f9_27 e c
example : tests check_4efb20da22f9_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十一条（节选）　支持中小学开展设计思维和创新意识启蒙教育。
支持事项
-/
def check_0603ba94536e_11 : Rule := ⟨.support, "", none, "中小学开展设计思维和创新意识启蒙教育"⟩
theorem rule_0603ba94536e_11 (e : Evidence) (c : Claim) :
    review check_0603ba94536e_11 e c = .matchesText ↔ applies check_0603ba94536e_11 e c :=
  matches_iff check_0603ba94536e_11 e c
example : tests check_0603ba94536e_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第二十条（节选）　鼓励社会资本对工业设计机构、设计成果转化进行股权投资、项目投资等。
鼓励事项
-/
def check_0603ba94536e_20 : Rule := ⟨.encourage, "", none, "社会资本对工业设计机构、设计成果转化进行股权投资、项目投资等"⟩
theorem rule_0603ba94536e_20 (e : Evidence) (c : Claim) :
    review check_0603ba94536e_20 e c = .matchesText ↔ applies check_0603ba94536e_20 e c :=
  matches_iff check_0603ba94536e_20 e c
example : tests check_0603ba94536e_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第三十三条（节选）　鼓励业主参与灯饰工程的建设。
鼓励事项
-/
def check_2d3be3925d68_33 : Rule := ⟨.encourage, "", none, "业主参与灯饰工程的建设"⟩
theorem rule_2d3be3925d68_33 (e : Evidence) (c : Claim) :
    review check_2d3be3925d68_33 e c = .matchesText ↔ applies check_2d3be3925d68_33 e c :=
  matches_iff check_2d3be3925d68_33 e c
example : tests check_2d3be3925d68_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第四十一条（节选）　鼓励临时性房屋建筑和农民自建自用住宅建筑采用建筑节能措施。
鼓励事项
-/
def check_16d9b2888cc0_41 : Rule := ⟨.encourage, "", none, "临时性房屋建筑和农民自建自用住宅建筑采用建筑节能措施"⟩
theorem rule_16d9b2888cc0_41 (e : Evidence) (c : Claim) :
    review check_16d9b2888cc0_41 e c = .matchesText ↔ applies check_16d9b2888cc0_41 e c :=
  matches_iff check_16d9b2888cc0_41 e c
example : tests check_16d9b2888cc0_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十八条（节选）　鼓励在建设工程勘察、设计活动中采用先进技术、先进工艺、先进设备、新型材料和现代管理方法。
鼓励事项
-/
def check_5bd4a108cdc1_28 : Rule := ⟨.encourage, "", none, "在建设工程勘察、设计活动中采用先进技术、先进工艺、先进设备、新型材料和现代管理方法"⟩
theorem rule_5bd4a108cdc1_28 (e : Evidence) (c : Claim) :
    review check_5bd4a108cdc1_28 e c = .matchesText ↔ applies check_5bd4a108cdc1_28 e c :=
  matches_iff check_5bd4a108cdc1_28 e c
example : tests check_5bd4a108cdc1_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第十七条（节选）　支持将市、区县（自治县）国有资产管理部门对运营公司的出资人监管职责委托给开发区管理机构。
支持事项
-/
def check_319d75fe0530_17 : Rule := ⟨.support, "", none, "将市、区县（自治县）国有资产管理部门对运营公司的出资人监管职责委托给开发区管理机构"⟩
theorem rule_319d75fe0530_17 (e : Evidence) (c : Claim) :
    review check_319d75fe0530_17 e c = .matchesText ↔ applies check_319d75fe0530_17 e c :=
  matches_iff check_319d75fe0530_17 e c
example : tests check_319d75fe0530_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十二条（节选）　支持跨区域合作平台一体开展经济和社会发展、国土空间、生态环境、基础设施、公共服务等规划编制、审定和实施。
支持事项
-/
def check_319d75fe0530_42 : Rule := ⟨.support, "", none, "跨区域合作平台一体开展经济和社会发展、国土空间、生态环境、基础设施、公共服务等规划编制、审定和实施"⟩
theorem rule_319d75fe0530_42 (e : Evidence) (c : Claim) :
    review check_319d75fe0530_42 e c = .matchesText ↔ applies check_319d75fe0530_42 e c :=
  matches_iff check_319d75fe0530_42 e c
example : tests check_319d75fe0530_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十六条（节选）　支持符合条件的开发区运营公司通过上市融资、发行债券、股权投资等方式开展资本运作。
支持事项
-/
def check_319d75fe0530_46 : Rule := ⟨.support, "", some "符合条件的", "开发区运营公司通过上市融资、发行债券、股权投资等方式开展资本运作"⟩
theorem rule_319d75fe0530_46 (e : Evidence) (c : Claim) :
    review check_319d75fe0530_46 e c = .matchesText ↔ applies check_319d75fe0530_46 e c :=
  matches_iff check_319d75fe0530_46 e c
example : tests check_319d75fe0530_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第七条（节选）　鼓励开展国际志愿服务。
鼓励事项
-/
def check_b0e86174e2ee_7 : Rule := ⟨.encourage, "", none, "开展国际志愿服务"⟩
theorem rule_b0e86174e2ee_7 (e : Evidence) (c : Claim) :
    review check_b0e86174e2ee_7 e c = .matchesText ↔ applies check_b0e86174e2ee_7 e c :=
  matches_iff check_b0e86174e2ee_7 e c
example : tests check_b0e86174e2ee_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十六条（节选）　鼓励志愿服务组织在开展活动时统一标识。
鼓励事项
-/
def check_b0e86174e2ee_26 : Rule := ⟨.encourage, "", none, "志愿服务组织在开展活动时统一标识"⟩
theorem rule_b0e86174e2ee_26 (e : Evidence) (c : Claim) :
    review check_b0e86174e2ee_26 e c = .matchesText ↔ applies check_b0e86174e2ee_26 e c :=
  matches_iff check_b0e86174e2ee_26 e c
example : tests check_b0e86174e2ee_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十九条（节选）　鼓励单位、个人向基金会、志愿服务基金和志愿服务组织捐赠。
鼓励事项
-/
def check_b0e86174e2ee_29 : Rule := ⟨.encourage, "", none, "单位、个人向基金会、志愿服务基金和志愿服务组织捐赠"⟩
theorem rule_b0e86174e2ee_29 (e : Evidence) (c : Claim) :
    review check_b0e86174e2ee_29 e c = .matchesText ↔ applies check_b0e86174e2ee_29 e c :=
  matches_iff check_b0e86174e2ee_29 e c
example : tests check_b0e86174e2ee_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第十二条（节选）　鼓励和支持自然人、法人和非法人组织有序参与应对突发事件的慈善活动。
鼓励与支持事项
-/
def check_ebebb7db639a_12 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织有序参与应对突发事件的慈善活动"⟩
theorem rule_ebebb7db639a_12 (e : Evidence) (c : Claim) :
    review check_ebebb7db639a_12 e c = .matchesText ↔ applies check_ebebb7db639a_12 e c :=
  matches_iff check_ebebb7db639a_12 e c
example : tests check_ebebb7db639a_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第十七条（节选）　鼓励、支持慈善组织吸纳社会工作专业人才开展扶老托幼、生态环境保护、基层治理等领域的慈善服务。
鼓励与支持事项
-/
def check_ebebb7db639a_17 : Rule := ⟨.both, "", none, "慈善组织吸纳社会工作专业人才开展扶老托幼、生态环境保护、基层治理等领域的慈善服务"⟩
theorem rule_ebebb7db639a_17 (e : Evidence) (c : Claim) :
    review check_ebebb7db639a_17 e c = .matchesText ↔ applies check_ebebb7db639a_17 e c :=
  matches_iff check_ebebb7db639a_17 e c
example : tests check_ebebb7db639a_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十一条（节选）　鼓励高等院校、中等职业学校与慈善组织合作建立慈善从业人员培养、培训基地。
鼓励事项
-/
def check_ebebb7db639a_21 : Rule := ⟨.encourage, "", none, "高等院校、中等职业学校与慈善组织合作建立慈善从业人员培养、培训基地"⟩
theorem rule_ebebb7db639a_21 (e : Evidence) (c : Claim) :
    review check_ebebb7db639a_21 e c = .matchesText ↔ applies check_ebebb7db639a_21 e c :=
  matches_iff check_ebebb7db639a_21 e c
example : tests check_ebebb7db639a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十四条（节选）　鼓励金融机构为慈善财产提供保值增值、保险保障等服务。
鼓励事项
-/
def check_ebebb7db639a_24 : Rule := ⟨.encourage, "", none, "金融机构为慈善财产提供保值增值、保险保障等服务"⟩
theorem rule_ebebb7db639a_24 (e : Evidence) (c : Claim) :
    review check_ebebb7db639a_24 e c = .matchesText ↔ applies check_ebebb7db639a_24 e c :=
  matches_iff check_ebebb7db639a_24 e c
example : tests check_ebebb7db639a_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十七条（节选）　鼓励慈善组织与社会工作者、村（社区）志愿者、村（社区）社会组织合作实施慈善项目。
鼓励事项
-/
def check_ebebb7db639a_27 : Rule := ⟨.encourage, "", none, "慈善组织与社会工作者、村（社区）志愿者、村（社区）社会组织合作实施慈善项目"⟩
theorem rule_ebebb7db639a_27 (e : Evidence) (c : Claim) :
    review check_ebebb7db639a_27 e c = .matchesText ↔ applies check_ebebb7db639a_27 e c :=
  matches_iff check_ebebb7db639a_27 e c
example : tests check_ebebb7db639a_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十八条（节选）　鼓励用人单位在同等条件下优先招聘和录用参与慈善活动并有良好服务记录的志愿者。
鼓励事项
-/
def check_ebebb7db639a_28 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先招聘和录用参与慈善活动并有良好服务记录的志愿者"⟩
theorem rule_ebebb7db639a_28 (e : Evidence) (c : Claim) :
    review check_ebebb7db639a_28 e c = .matchesText ↔ applies check_ebebb7db639a_28 e c :=
  matches_iff check_ebebb7db639a_28 e c
example : tests check_ebebb7db639a_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第十四条（节选）　鼓励采用国家统一制定的技术合同文本。
鼓励事项
-/
def check_a3e27370ee86_14 : Rule := ⟨.encourage, "", none, "采用国家统一制定的技术合同文本"⟩
theorem rule_a3e27370ee86_14 (e : Evidence) (c : Claim) :
    review check_a3e27370ee86_14 e c = .matchesText ↔ applies check_a3e27370ee86_14 e c :=
  matches_iff check_a3e27370ee86_14 e c
example : tests check_a3e27370ee86_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第二十六条（节选）　鼓励建立技术市场发展金。
鼓励事项
-/
def check_a3e27370ee86_26 : Rule := ⟨.encourage, "", none, "建立技术市场发展金"⟩
theorem rule_a3e27370ee86_26 (e : Evidence) (c : Claim) :
    review check_a3e27370ee86_26 e c = .matchesText ↔ applies check_a3e27370ee86_26 e c :=
  matches_iff check_a3e27370ee86_26 e c
example : tests check_a3e27370ee86_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第十八条（节选）　支持科技企业根据创新需求自主认定高层次创新人才。
支持事项
-/
def check_502b691b0830_18 : Rule := ⟨.support, "", none, "科技企业根据创新需求自主认定高层次创新人才"⟩
theorem rule_502b691b0830_18 (e : Evidence) (c : Claim) :
    review check_502b691b0830_18 e c = .matchesText ↔ applies check_502b691b0830_18 e c :=
  matches_iff check_502b691b0830_18 e c
example : tests check_502b691b0830_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第十九条（节选）　支持符合条件的科技企业在境内外资本市场开展上市、挂牌、发行债券、并购重组、再融资等活动。
支持事项
-/
def check_502b691b0830_19 : Rule := ⟨.support, "", some "符合条件的", "科技企业在境内外资本市场开展上市、挂牌、发行债券、并购重组、再融资等活动"⟩
theorem rule_502b691b0830_19 (e : Evidence) (c : Claim) :
    review check_502b691b0830_19 e c = .matchesText ↔ applies check_502b691b0830_19 e c :=
  matches_iff check_502b691b0830_19 e c
example : tests check_502b691b0830_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第三十三条（节选）　鼓励自然人、法人和非法人组织依法对其合法获取、持有的数据进行开发利用、流通交易。
鼓励事项
-/
def check_99ba332f51f2_33 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织依法对其合法获取、持有的数据进行开发利用、流通交易"⟩
theorem rule_99ba332f51f2_33 (e : Evidence) (c : Claim) :
    review check_99ba332f51f2_33 e c = .matchesText ↔ applies check_99ba332f51f2_33 e c :=
  matches_iff check_99ba332f51f2_33 e c
example : tests check_99ba332f51f2_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第三十八条（节选）　鼓励数据交易平台、数据商、第三方服务机构、科研机构、行业协会等探索多样化、符合数据要素特性的定价模式、价格形成机制和收益分配机制。
鼓励事项
-/
def check_99ba332f51f2_38 : Rule := ⟨.encourage, "", none, "数据交易平台、数据商、第三方服务机构、科研机构、行业协会等探索多样化、符合数据要素特性的定价模式、价格形成机制和收益分配机制"⟩
theorem rule_99ba332f51f2_38 (e : Evidence) (c : Claim) :
    review check_99ba332f51f2_38 e c = .matchesText ↔ applies check_99ba332f51f2_38 e c :=
  matches_iff check_99ba332f51f2_38 e c
example : tests check_99ba332f51f2_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十三条（节选）　鼓励签订由市城乡建设主管部门制定的格式合同。
鼓励事项
-/
def check_1130839cb8ba_23 : Rule := ⟨.encourage, "", none, "签订由市城乡建设主管部门制定的格式合同"⟩
theorem rule_1130839cb8ba_23 (e : Evidence) (c : Claim) :
    review check_1130839cb8ba_23 e c = .matchesText ↔ applies check_1130839cb8ba_23 e c :=
  matches_iff check_1130839cb8ba_23 e c
example : tests check_1130839cb8ba_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第六条（节选）　支持国际国内标准化技术机构落户重庆。
支持事项
-/
def check_3439c55e06f6_6 : Rule := ⟨.support, "", none, "国际国内标准化技术机构落户重庆"⟩
theorem rule_3439c55e06f6_6 (e : Evidence) (c : Claim) :
    review check_3439c55e06f6_6 e c = .matchesText ↔ applies check_3439c55e06f6_6 e c :=
  matches_iff check_3439c55e06f6_6 e c
example : tests check_3439c55e06f6_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第九条（节选）　鼓励将标准制定成果作为个人申报专业技术资格的业绩纳入职称评聘指标或者条件。
鼓励事项
-/
def check_3439c55e06f6_9 : Rule := ⟨.encourage, "", none, "将标准制定成果作为个人申报专业技术资格的业绩纳入职称评聘指标或者条件"⟩
theorem rule_3439c55e06f6_9 (e : Evidence) (c : Claim) :
    review check_3439c55e06f6_9 e c = .matchesText ↔ applies check_3439c55e06f6_9 e c :=
  matches_iff check_3439c55e06f6_9 e c
example : tests check_3439c55e06f6_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第十九条（节选）　鼓励企业、社会团体和教育机构、科研机构等将本行业、本领域重大科技成果转化为有关生态文明的企业标准和团体标准。
鼓励事项
-/
def check_3439c55e06f6_19 : Rule := ⟨.encourage, "", none, "企业、社会团体和教育机构、科研机构等将本行业、本领域重大科技成果转化为有关生态文明的企业标准和团体标准"⟩
theorem rule_3439c55e06f6_19 (e : Evidence) (c : Claim) :
    review check_3439c55e06f6_19 e c = .matchesText ↔ applies check_3439c55e06f6_19 e c :=
  matches_iff check_3439c55e06f6_19 e c
example : tests check_3439c55e06f6_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二十条（节选）　鼓励社会团体、企业制定高于推荐性标准相关技术要求和具有国际国内先进水平的团体标准、企业标准。
鼓励事项
-/
def check_3439c55e06f6_20 : Rule := ⟨.encourage, "", none, "社会团体、企业制定高于推荐性标准相关技术要求和具有国际国内先进水平的团体标准、企业标准"⟩
theorem rule_3439c55e06f6_20 (e : Evidence) (c : Claim) :
    review check_3439c55e06f6_20 e c = .matchesText ↔ applies check_3439c55e06f6_20 e c :=
  matches_iff check_3439c55e06f6_20 e c
example : tests check_3439c55e06f6_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十三条（节选）　鼓励新闻媒体、社会组织、生产者、经营者、消费者、教育科研机构、检验检测以及认证机构等对标准的制定与实施进行监督。
鼓励事项
-/
def check_3439c55e06f6_33 : Rule := ⟨.encourage, "", none, "新闻媒体、社会组织、生产者、经营者、消费者、教育科研机构、检验检测以及认证机构等对标准的制定与实施进行监督"⟩
theorem rule_3439c55e06f6_33 (e : Evidence) (c : Claim) :
    review check_3439c55e06f6_33 e c = .matchesText ↔ applies check_3439c55e06f6_33 e c :=
  matches_iff check_3439c55e06f6_33 e c
example : tests check_3439c55e06f6_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十条（节选）　鼓励单位和个人将收藏的红色档案捐赠或者出借给收藏、研究单位进行展览和研究。
鼓励事项
-/
def check_c2fc4ef72123_30 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的红色档案捐赠或者出借给收藏、研究单位进行展览和研究"⟩
theorem rule_c2fc4ef72123_30 (e : Evidence) (c : Claim) :
    review check_c2fc4ef72123_30 e c = .matchesText ↔ applies check_c2fc4ef72123_30 e c :=
  matches_iff check_c2fc4ef72123_30 e c
example : tests check_c2fc4ef72123_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十二条（节选）　鼓励机关、团体、企业事业单位和其他组织以及个人依法利用红色档案开展理论研究和文艺创作。
鼓励事项
-/
def check_c2fc4ef72123_32 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和其他组织以及个人依法利用红色档案开展理论研究和文艺创作"⟩
theorem rule_c2fc4ef72123_32 (e : Evidence) (c : Claim) :
    review check_c2fc4ef72123_32 e c = .matchesText ↔ applies check_c2fc4ef72123_32 e c :=
  matches_iff check_c2fc4ef72123_32 e c
example : tests check_c2fc4ef72123_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第六条（节选）　鼓励森林防火责任单位办理森林火灾保险。
鼓励事项
-/
def check_d4537728a74d_6 : Rule := ⟨.encourage, "", none, "森林防火责任单位办理森林火灾保险"⟩
theorem rule_d4537728a74d_6 (e : Evidence) (c : Claim) :
    review check_d4537728a74d_6 e c = .matchesText ↔ applies check_d4537728a74d_6 e c :=
  matches_iff check_d4537728a74d_6 e c
example : tests check_d4537728a74d_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第十六条（节选）　鼓励社会组织和个人为森林防火提供捐助和志愿服务。
鼓励事项
-/
def check_d4537728a74d_16 : Rule := ⟨.encourage, "", none, "社会组织和个人为森林防火提供捐助和志愿服务"⟩
theorem rule_d4537728a74d_16 (e : Evidence) (c : Claim) :
    review check_d4537728a74d_16 e c = .matchesText ↔ applies check_d4537728a74d_16 e c :=
  matches_iff check_d4537728a74d_16 e c
example : tests check_d4537728a74d_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十条（节选）　鼓励残疾人参加社会保险。
鼓励事项
-/
def check_f2bf49c1e2d0_30 : Rule := ⟨.encourage, "", none, "残疾人参加社会保险"⟩
theorem rule_f2bf49c1e2d0_30 (e : Evidence) (c : Claim) :
    review check_f2bf49c1e2d0_30 e c = .matchesText ↔ applies check_f2bf49c1e2d0_30 e c :=
  matches_iff check_f2bf49c1e2d0_30 e c
example : tests check_f2bf49c1e2d0_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三十条（节选）　鼓励有条件的通用航空企业拓展公务飞行、航空游览、飞行培训、私人飞行、通航短途运输等消费类通用航空服务。
鼓励事项
-/
def check_aeaff8dfa986_30 : Rule := ⟨.encourage, "", some "有条件的", "通用航空企业拓展公务飞行、航空游览、飞行培训、私人飞行、通航短途运输等消费类通用航空服务"⟩
theorem rule_aeaff8dfa986_30 (e : Evidence) (c : Claim) :
    review check_aeaff8dfa986_30 e c = .matchesText ↔ applies check_aeaff8dfa986_30 e c :=
  matches_iff check_aeaff8dfa986_30 e c
example : tests check_aeaff8dfa986_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十六条（节选）　支持民营经济组织参与国家重大战略和重大工程。
支持事项
-/
def check_b9136bcbbbc2_16 : Rule := ⟨.support, "", none, "民营经济组织参与国家重大战略和重大工程"⟩
theorem rule_b9136bcbbbc2_16 (e : Evidence) (c : Claim) :
    review check_b9136bcbbbc2_16 e c = .matchesText ↔ applies check_b9136bcbbbc2_16 e c :=
  matches_iff check_b9136bcbbbc2_16 e c
example : tests check_b9136bcbbbc2_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三十八条（节选）　支持民营经济组织在发展经济、扩大就业、改善民生、科技创新、绿色低碳转型等方面发挥作用。
支持事项
-/
def check_b9136bcbbbc2_38 : Rule := ⟨.support, "", none, "民营经济组织在发展经济、扩大就业、改善民生、科技创新、绿色低碳转型等方面发挥作用"⟩
theorem rule_b9136bcbbbc2_38 (e : Evidence) (c : Claim) :
    review check_b9136bcbbbc2_38 e c = .matchesText ↔ applies check_b9136bcbbbc2_38 e c :=
  matches_iff check_b9136bcbbbc2_38 e c
example : tests check_b9136bcbbbc2_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第三十六条（节选）　鼓励志愿者、志愿者组织参与气象灾害防御科普宣传、应急演练和灾害救援等活动。
鼓励事项
-/
def check_655ed2704514_36 : Rule := ⟨.encourage, "", none, "志愿者、志愿者组织参与气象灾害防御科普宣传、应急演练和灾害救援等活动"⟩
theorem rule_655ed2704514_36 (e : Evidence) (c : Claim) :
    review check_655ed2704514_36 e c = .matchesText ↔ applies check_655ed2704514_36 e c :=
  matches_iff check_655ed2704514_36 e c
example : tests check_655ed2704514_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第三十九条（节选）　鼓励建立与气象灾害有关的保险制度。
鼓励事项
-/
def check_655ed2704514_39 : Rule := ⟨.encourage, "", none, "建立与气象灾害有关的保险制度"⟩
theorem rule_655ed2704514_39 (e : Evidence) (c : Claim) :
    review check_655ed2704514_39 e c = .matchesText ↔ applies check_655ed2704514_39 e c :=
  matches_iff check_655ed2704514_39 e c
example : tests check_655ed2704514_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十条（节选）　鼓励城乡生活污水集中处理设施采取双回路供电。
鼓励事项
-/
def check_a2ce1adef102_30 : Rule := ⟨.encourage, "", none, "城乡生活污水集中处理设施采取双回路供电"⟩
theorem rule_a2ce1adef102_30 (e : Evidence) (c : Claim) :
    review check_a2ce1adef102_30 e c = .matchesText ↔ applies check_a2ce1adef102_30 e c :=
  matches_iff check_a2ce1adef102_30 e c
example : tests check_a2ce1adef102_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十七条（节选）　鼓励载客十二人以下客运船舶运输经营者投保承运人责任保险。
鼓励事项
-/
def check_fe14586dbbc0_37 : Rule := ⟨.encourage, "", none, "载客十二人以下客运船舶运输经营者投保承运人责任保险"⟩
theorem rule_fe14586dbbc0_37 (e : Evidence) (c : Claim) :
    review check_fe14586dbbc0_37 e c = .matchesText ↔ applies check_fe14586dbbc0_37 e c :=
  matches_iff check_fe14586dbbc0_37 e c
example : tests check_fe14586dbbc0_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第五条（节选）　鼓励社会资本参与河流管理保护。
鼓励事项
-/
def check_f39c581669da_5 : Rule := ⟨.encourage, "", none, "社会资本参与河流管理保护"⟩
theorem rule_f39c581669da_5 (e : Evidence) (c : Claim) :
    review check_f39c581669da_5 e c = .matchesText ↔ applies check_f39c581669da_5 e c :=
  matches_iff check_f39c581669da_5 e c
example : tests check_f39c581669da_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第七条（节选）　支持符合条件的志愿者参与法律援助工作。
支持事项
-/
def check_f6e3715d753a_7 : Rule := ⟨.support, "", some "符合条件的", "志愿者参与法律援助工作"⟩
theorem rule_f6e3715d753a_7 (e : Evidence) (c : Claim) :
    review check_f6e3715d753a_7 e c = .matchesText ↔ applies check_f6e3715d753a_7 e c :=
  matches_iff check_f6e3715d753a_7 e c
example : tests check_f6e3715d753a_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第八条（节选）　支持和鼓励单位和个人利用现代信息技术进行消防安全监控、预警和火灾扑救。
鼓励与支持事项
-/
def check_e044c29a15fc_8 : Rule := ⟨.both, "", none, "单位和个人利用现代信息技术进行消防安全监控、预警和火灾扑救"⟩
theorem rule_e044c29a15fc_8 (e : Evidence) (c : Claim) :
    review check_e044c29a15fc_8 e c = .matchesText ↔ applies check_e044c29a15fc_8 e c :=
  matches_iff check_e044c29a15fc_8 e c
example : tests check_e044c29a15fc_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十四条（节选）　鼓励为专职消防队、志愿消防队的队员购买人身意外伤害保险。
鼓励事项
-/
def check_e044c29a15fc_54 : Rule := ⟨.encourage, "", none, "为专职消防队、志愿消防队的队员购买人身意外伤害保险"⟩
theorem rule_e044c29a15fc_54 (e : Evidence) (c : Claim) :
    review check_e044c29a15fc_54 e c = .matchesText ↔ applies check_e044c29a15fc_54 e c :=
  matches_iff check_e044c29a15fc_54 e c
example : tests check_e044c29a15fc_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第三十九条（节选）　鼓励业主大会建立业主委员会任中审计和离任审计制度。
鼓励事项
-/
def check_53b44a05d5c7_39 : Rule := ⟨.encourage, "", none, "业主大会建立业主委员会任中审计和离任审计制度"⟩
theorem rule_53b44a05d5c7_39 (e : Evidence) (c : Claim) :
    review check_53b44a05d5c7_39 e c = .matchesText ↔ applies check_53b44a05d5c7_39 e c :=
  matches_iff check_53b44a05d5c7_39 e c
example : tests check_53b44a05d5c7_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第五十六条（节选）　鼓励业主大会通过公开招标方式选聘物业服务企业。
鼓励事项
-/
def check_53b44a05d5c7_56 : Rule := ⟨.encourage, "", none, "业主大会通过公开招标方式选聘物业服务企业"⟩
theorem rule_53b44a05d5c7_56 (e : Evidence) (c : Claim) :
    review check_53b44a05d5c7_56 e c = .matchesText ↔ applies check_53b44a05d5c7_56 e c :=
  matches_iff check_53b44a05d5c7_56 e c
example : tests check_53b44a05d5c7_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第三条（节选）　鼓励国家工作人员、现役军人、医务人员、教职工以及高等学校在校学生率先献血。
鼓励事项
-/
def check_fb96d22bf72a_3 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人、医务人员、教职工以及高等学校在校学生率先献血"⟩
theorem rule_fb96d22bf72a_3 (e : Evidence) (c : Claim) :
    review check_fb96d22bf72a_3 e c = .matchesText ↔ applies check_fb96d22bf72a_3 e c :=
  matches_iff check_fb96d22bf72a_3 e c
example : tests check_fb96d22bf72a_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第七条（节选）　鼓励公民、法人和其他组织对献血公益事业进行捐赠。
鼓励事项
-/
def check_fb96d22bf72a_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织对献血公益事业进行捐赠"⟩
theorem rule_fb96d22bf72a_7 (e : Evidence) (c : Claim) :
    review check_fb96d22bf72a_7 e c = .matchesText ↔ applies check_fb96d22bf72a_7 e c :=
  matches_iff check_fb96d22bf72a_7 e c
example : tests check_fb96d22bf72a_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第二十三条（节选）　鼓励单位和个人节约使用和重复利用办公用品。
鼓励事项
-/
def check_087a2ec4ec71_23 : Rule := ⟨.encourage, "", none, "单位和个人节约使用和重复利用办公用品"⟩
theorem rule_087a2ec4ec71_23 (e : Evidence) (c : Claim) :
    review check_087a2ec4ec71_23 e c = .matchesText ↔ applies check_087a2ec4ec71_23 e c :=
  matches_iff check_087a2ec4ec71_23 e c
example : tests check_087a2ec4ec71_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第五条（节选）　鼓励有关行业协会、企业依法制定电动自行车充换电设施团体标准、企业标准。
鼓励事项
-/
def check_f728c9b64678_5 : Rule := ⟨.encourage, "", none, "有关行业协会、企业依法制定电动自行车充换电设施团体标准、企业标准"⟩
theorem rule_f728c9b64678_5 (e : Evidence) (c : Claim) :
    review check_f728c9b64678_5 e c = .matchesText ↔ applies check_f728c9b64678_5 e c :=
  matches_iff check_f728c9b64678_5 e c
example : tests check_f728c9b64678_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第十五条（节选）　鼓励保险机构开发适合电动自行车充换电设施的商业保险险种。
鼓励事项
-/
def check_f728c9b64678_15 : Rule := ⟨.encourage, "", none, "保险机构开发适合电动自行车充换电设施的商业保险险种"⟩
theorem rule_f728c9b64678_15 (e : Evidence) (c : Claim) :
    review check_f728c9b64678_15 e c = .matchesText ↔ applies check_f728c9b64678_15 e c :=
  matches_iff check_f728c9b64678_15 e c
example : tests check_f728c9b64678_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十条（节选）　鼓励当事人就矛盾纠纷自行协商达成和解。
鼓励事项
-/
def check_1200e13e8daf_20 : Rule := ⟨.encourage, "", none, "当事人就矛盾纠纷自行协商达成和解"⟩
theorem rule_1200e13e8daf_20 (e : Evidence) (c : Claim) :
    review check_1200e13e8daf_20 e c = .matchesText ↔ applies check_1200e13e8daf_20 e c :=
  matches_iff check_1200e13e8daf_20 e c
example : tests check_1200e13e8daf_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十六条（节选）　支持公职律师依法参与行政调解工作。
支持事项
-/
def check_1200e13e8daf_26 : Rule := ⟨.support, "", none, "公职律师依法参与行政调解工作"⟩
theorem rule_1200e13e8daf_26 (e : Evidence) (c : Claim) :
    review check_1200e13e8daf_26 e c = .matchesText ↔ applies check_1200e13e8daf_26 e c :=
  matches_iff check_1200e13e8daf_26 e c
example : tests check_1200e13e8daf_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第三十一条（节选）　鼓励当事人自愿选择仲裁方式化解纠纷。
鼓励事项
-/
def check_1200e13e8daf_31 : Rule := ⟨.encourage, "", none, "当事人自愿选择仲裁方式化解纠纷"⟩
theorem rule_1200e13e8daf_31 (e : Evidence) (c : Claim) :
    review check_1200e13e8daf_31 e c = .matchesText ↔ applies check_1200e13e8daf_31 e c :=
  matches_iff check_1200e13e8daf_31 e c
example : tests check_1200e13e8daf_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第八条（节选）　鼓励和支持企业、高等学校、科研机构、行业协会、商会、知识产权服务机构等依法开展知识产权国际交流合作。
鼓励与支持事项
-/
def check_cadb0a146849_8 : Rule := ⟨.both, "", none, "企业、高等学校、科研机构、行业协会、商会、知识产权服务机构等依法开展知识产权国际交流合作"⟩
theorem rule_cadb0a146849_8 (e : Evidence) (c : Claim) :
    review check_cadb0a146849_8 e c = .matchesText ↔ applies check_cadb0a146849_8 e c :=
  matches_iff check_cadb0a146849_8 e c
example : tests check_cadb0a146849_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第十九条（节选）　鼓励专业服务机构开展数据相关知识产权存证、公证、评价、评估、鉴定等服务。
鼓励事项
-/
def check_cadb0a146849_19 : Rule := ⟨.encourage, "", none, "专业服务机构开展数据相关知识产权存证、公证、评价、评估、鉴定等服务"⟩
theorem rule_cadb0a146849_19 (e : Evidence) (c : Claim) :
    review check_cadb0a146849_19 e c = .matchesText ↔ applies check_cadb0a146849_19 e c :=
  matches_iff check_cadb0a146849_19 e c
example : tests check_cadb0a146849_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第四十八条（节选）　鼓励企业、高等学校、科研机构等实施知识产权推荐性国家标准、行业标准、地方标准。
鼓励事项
-/
def check_cadb0a146849_48 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研机构等实施知识产权推荐性国家标准、行业标准、地方标准"⟩
theorem rule_cadb0a146849_48 (e : Evidence) (c : Claim) :
    review check_cadb0a146849_48 e c = .matchesText ↔ applies check_cadb0a146849_48 e c :=
  matches_iff check_cadb0a146849_48 e c
example : tests check_cadb0a146849_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十三条（节选）　鼓励区县（自治县）创新和拓展社会保障卡一卡通应用领域、应用事项。
鼓励事项
-/
def check_c0ee4c4494de_13 : Rule := ⟨.encourage, "", none, "区县（自治县）创新和拓展社会保障卡一卡通应用领域、应用事项"⟩
theorem rule_c0ee4c4494de_13 (e : Evidence) (c : Claim) :
    review check_c0ee4c4494de_13 e c = .matchesText ↔ applies check_c0ee4c4494de_13 e c :=
  matches_iff check_c0ee4c4494de_13 e c
example : tests check_c0ee4c4494de_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第二十三条（节选）　鼓励企业事业单位、社会组织等记录自身活动中产生的市场信用信息。
鼓励事项
-/
def check_380fb232551f_23 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织等记录自身活动中产生的市场信用信息"⟩
theorem rule_380fb232551f_23 (e : Evidence) (c : Claim) :
    review check_380fb232551f_23 e c = .matchesText ↔ applies check_380fb232551f_23 e c :=
  matches_iff check_380fb232551f_23 e c
example : tests check_380fb232551f_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第五十一条（节选）　鼓励成立社会信用行业组织。
鼓励事项
-/
def check_380fb232551f_51 : Rule := ⟨.encourage, "", none, "成立社会信用行业组织"⟩
theorem rule_380fb232551f_51 (e : Evidence) (c : Claim) :
    review check_380fb232551f_51 e c = .matchesText ↔ applies check_380fb232551f_51 e c :=
  matches_iff check_380fb232551f_51 e c
example : tests check_380fb232551f_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十一条（节选）　鼓励高等学校、科研机构、种业企业等对种业科技成果转化推广的激励机制和利益分享机制开展先行探索。
鼓励事项
-/
def check_a6e075c21a58_11 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、种业企业等对种业科技成果转化推广的激励机制和利益分享机制开展先行探索"⟩
theorem rule_a6e075c21a58_11 (e : Evidence) (c : Claim) :
    review check_a6e075c21a58_11 e c = .matchesText ↔ applies check_a6e075c21a58_11 e c :=
  matches_iff check_a6e075c21a58_11 e c
example : tests check_a6e075c21a58_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十四条（节选）　鼓励引种者引进具有重大创新和推广价值的突破性新品种。
鼓励事项
-/
def check_a6e075c21a58_14 : Rule := ⟨.encourage, "", none, "引种者引进具有重大创新和推广价值的突破性新品种"⟩
theorem rule_a6e075c21a58_14 (e : Evidence) (c : Claim) :
    review check_a6e075c21a58_14 e c = .matchesText ↔ applies check_a6e075c21a58_14 e c :=
  matches_iff check_a6e075c21a58_14 e c
example : tests check_a6e075c21a58_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第五条（节选）　鼓励、支持社会力量兴办科普事业。
鼓励与支持事项
-/
def check_2d5068a3b091_5 : Rule := ⟨.both, "", none, "社会力量兴办科普事业"⟩
theorem rule_2d5068a3b091_5 (e : Evidence) (c : Claim) :
    review check_2d5068a3b091_5 e c = .matchesText ↔ applies check_2d5068a3b091_5 e c :=
  matches_iff check_2d5068a3b091_5 e c
example : tests check_2d5068a3b091_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六条（节选）　鼓励社会力量在本市依法设立科学技术奖项。
鼓励事项
-/
def check_5d8cb914bc4c_6 : Rule := ⟨.encourage, "", none, "社会力量在本市依法设立科学技术奖项"⟩
theorem rule_5d8cb914bc4c_6 (e : Evidence) (c : Claim) :
    review check_5d8cb914bc4c_6 e c = .matchesText ↔ applies check_5d8cb914bc4c_6 e c :=
  matches_iff check_5d8cb914bc4c_6 e c
example : tests check_5d8cb914bc4c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十二条（节选）　支持电子、汽车摩托车、装备制造等传统产业向高端化、智能化、绿色化转型升级；
支持事项
-/
def check_5d8cb914bc4c_12 : Rule := ⟨.support, "", none, "电子、汽车摩托车、装备制造等传统产业向高端化、智能化、绿色化转型升级"⟩
theorem rule_5d8cb914bc4c_12 (e : Evidence) (c : Claim) :
    review check_5d8cb914bc4c_12 e c = .matchesText ↔ applies check_5d8cb914bc4c_12 e c :=
  matches_iff check_5d8cb914bc4c_12 e c
example : tests check_5d8cb914bc4c_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十九条（节选）　鼓励金融机构、科技中介服务机构、农牧业技术推广机构、自然科学和社会科学类社会组织参与产学研合作。
鼓励事项
-/
def check_5d8cb914bc4c_19 : Rule := ⟨.encourage, "", none, "金融机构、科技中介服务机构、农牧业技术推广机构、自然科学和社会科学类社会组织参与产学研合作"⟩
theorem rule_5d8cb914bc4c_19 (e : Evidence) (c : Claim) :
    review check_5d8cb914bc4c_19 e c = .matchesText ↔ applies check_5d8cb914bc4c_19 e c :=
  matches_iff check_5d8cb914bc4c_19 e c
example : tests check_5d8cb914bc4c_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十五条（节选）　鼓励用人单位组织具有创新活力的青年科技人才出国培训学习。
鼓励事项
-/
def check_5d8cb914bc4c_35 : Rule := ⟨.encourage, "", none, "用人单位组织具有创新活力的青年科技人才出国培训学习"⟩
theorem rule_5d8cb914bc4c_35 (e : Evidence) (c : Claim) :
    review check_5d8cb914bc4c_35 e c = .matchesText ↔ applies check_5d8cb914bc4c_35 e c :=
  matches_iff check_5d8cb914bc4c_35 e c
example : tests check_5d8cb914bc4c_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十九条（节选）　鼓励高等学校、科学技术研究开发机构、国有企业对科技人才实行年薪制、协议工资制和项目工资制等灵活薪酬制度。
鼓励事项
-/
def check_5d8cb914bc4c_39 : Rule := ⟨.encourage, "", none, "高等学校、科学技术研究开发机构、国有企业对科技人才实行年薪制、协议工资制和项目工资制等灵活薪酬制度"⟩
theorem rule_5d8cb914bc4c_39 (e : Evidence) (c : Claim) :
    review check_5d8cb914bc4c_39 e c = .matchesText ↔ applies check_5d8cb914bc4c_39 e c :=
  matches_iff check_5d8cb914bc4c_39 e c
example : tests check_5d8cb914bc4c_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十八条（节选）　鼓励单位和个人参加保险。
鼓励事项
-/
def check_423c1931157d_38 : Rule := ⟨.encourage, "", none, "单位和个人参加保险"⟩
theorem rule_423c1931157d_38 (e : Evidence) (c : Claim) :
    review check_423c1931157d_38 e c = .matchesText ↔ applies check_423c1931157d_38 e c :=
  matches_iff check_423c1931157d_38 e c
example : tests check_423c1931157d_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第二十六条（节选）　鼓励行业协会、慈善机构等关心关爱未成年人心理健康。
鼓励事项
-/
def check_a2c7177e9fd0_26 : Rule := ⟨.encourage, "", none, "行业协会、慈善机构等关心关爱未成年人心理健康"⟩
theorem rule_a2c7177e9fd0_26 (e : Evidence) (c : Claim) :
    review check_a2c7177e9fd0_26 e c = .matchesText ↔ applies check_a2c7177e9fd0_26 e c :=
  matches_iff check_a2c7177e9fd0_26 e c
example : tests check_a2c7177e9fd0_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第三十七条（节选）　鼓励企业事业单位和其他组织将适合精神障碍患者生产、经营的产品和项目安排给精神障碍社区康复机构生产或者经营。
鼓励事项
-/
def check_a2c7177e9fd0_37 : Rule := ⟨.encourage, "", none, "企业事业单位和其他组织将适合精神障碍患者生产、经营的产品和项目安排给精神障碍社区康复机构生产或者经营"⟩
theorem rule_a2c7177e9fd0_37 (e : Evidence) (c : Claim) :
    review check_a2c7177e9fd0_37 e c = .matchesText ↔ applies check_a2c7177e9fd0_37 e c :=
  matches_iff check_a2c7177e9fd0_37 e c
example : tests check_a2c7177e9fd0_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第四十八条（节选）　鼓励和支持具备条件的二级以上综合医疗机构、基层医疗卫生机构和儿童专科医院、妇幼保健院、康复医院等设立精神（心理）门诊。
鼓励与支持事项
-/
def check_a2c7177e9fd0_48 : Rule := ⟨.both, "", some "具备条件的", "二级以上综合医疗机构、基层医疗卫生机构和儿童专科医院、妇幼保健院、康复医院等设立精神（心理）门诊"⟩
theorem rule_a2c7177e9fd0_48 (e : Evidence) (c : Claim) :
    review check_a2c7177e9fd0_48 e c = .matchesText ↔ applies check_a2c7177e9fd0_48 e c :=
  matches_iff check_a2c7177e9fd0_48 e c
example : tests check_a2c7177e9fd0_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第六条（节选）　鼓励社会资本参与绿化建设和养护。
鼓励事项
-/
def check_6a51f6bb66ea_6 : Rule := ⟨.encourage, "", none, "社会资本参与绿化建设和养护"⟩
theorem rule_6a51f6bb66ea_6 (e : Evidence) (c : Claim) :
    review check_6a51f6bb66ea_6 e c = .matchesText ↔ applies check_6a51f6bb66ea_6 e c :=
  matches_iff check_6a51f6bb66ea_6 e c
example : tests check_6a51f6bb66ea_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
