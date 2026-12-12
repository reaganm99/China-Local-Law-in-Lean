import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第八条（节选）　鼓励单位和个人将符合专利申请条件的发明创造及时申请国内外专利。
鼓励事项
-/
def check_2bfa62861a85_8 : Rule := ⟨.encourage, "", none, "单位和个人将符合专利申请条件的发明创造及时申请国内外专利"⟩
theorem rule_2bfa62861a85_8 (e : Evidence) (c : Claim) :
    review check_2bfa62861a85_8 e c = .matchesText ↔ applies check_2bfa62861a85_8 e c :=
  matches_iff check_2bfa62861a85_8 e c
example : tests check_2bfa62861a85_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十五条（节选）　鼓励社会力量举办具有中医药特色的康复医院、护理院等医疗机构。
鼓励事项
-/
def check_081afdb5775d_25 : Rule := ⟨.encourage, "", none, "社会力量举办具有中医药特色的康复医院、护理院等医疗机构"⟩
theorem rule_081afdb5775d_25 (e : Evidence) (c : Claim) :
    review check_081afdb5775d_25 e c = .matchesText ↔ applies check_081afdb5775d_25 e c :=
  matches_iff check_081afdb5775d_25 e c
example : tests check_081afdb5775d_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第二十一条（节选）　鼓励校外实践教育场所对学校开展校外实践教育实行费用减免；
鼓励事项
-/
def check_528fa7c693c3_21 : Rule := ⟨.encourage, "", none, "校外实践教育场所对学校开展校外实践教育实行费用减免"⟩
theorem rule_528fa7c693c3_21 (e : Evidence) (c : Claim) :
    review check_528fa7c693c3_21 e c = .matchesText ↔ applies check_528fa7c693c3_21 e c :=
  matches_iff check_528fa7c693c3_21 e c
example : tests check_528fa7c693c3_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二十三条（节选）　鼓励以集体商标、证明商标形式注册区域品牌和地理标志。
鼓励事项
-/
def check_94f4eb59eabd_23 : Rule := ⟨.encourage, "", none, "以集体商标、证明商标形式注册区域品牌和地理标志"⟩
theorem rule_94f4eb59eabd_23 (e : Evidence) (c : Claim) :
    review check_94f4eb59eabd_23 e c = .matchesText ↔ applies check_94f4eb59eabd_23 e c :=
  matches_iff check_94f4eb59eabd_23 e c
example : tests check_94f4eb59eabd_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十八条（节选）　支持农民和农业经营主体开展互助合作保险。
支持事项
-/
def check_94f4eb59eabd_58 : Rule := ⟨.support, "", none, "农民和农业经营主体开展互助合作保险"⟩
theorem rule_94f4eb59eabd_58 (e : Evidence) (c : Claim) :
    review check_94f4eb59eabd_58 e c = .matchesText ↔ applies check_94f4eb59eabd_58 e c :=
  matches_iff check_94f4eb59eabd_58 e c
example : tests check_94f4eb59eabd_58 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十五条（节选）　支持崇明区开展碳达峰碳中和示范试点。
支持事项
-/
def check_94f4eb59eabd_65 : Rule := ⟨.support, "", none, "崇明区开展碳达峰碳中和示范试点"⟩
theorem rule_94f4eb59eabd_65 (e : Evidence) (c : Claim) :
    review check_94f4eb59eabd_65 e c = .matchesText ↔ applies check_94f4eb59eabd_65 e c :=
  matches_iff check_94f4eb59eabd_65 e c
example : tests check_94f4eb59eabd_65 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十六条（节选）　本市支持支柱型、功能型、聚集型的乡村振兴重大生态产业项目优先布局崇明。
支持事项
-/
def check_94f4eb59eabd_66 : Rule := ⟨.support, "本市", none, "支柱型、功能型、聚集型的乡村振兴重大生态产业项目优先布局崇明"⟩
theorem rule_94f4eb59eabd_66 (e : Evidence) (c : Claim) :
    review check_94f4eb59eabd_66 e c = .matchesText ↔ applies check_94f4eb59eabd_66 e c :=
  matches_iff check_94f4eb59eabd_66 e c
example : tests check_94f4eb59eabd_66 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十七条（节选）　本市支持崇明岛乡村振兴发展相关空间规划和土地管理工作。
支持事项
-/
def check_94f4eb59eabd_67 : Rule := ⟨.support, "本市", none, "崇明岛乡村振兴发展相关空间规划和土地管理工作"⟩
theorem rule_94f4eb59eabd_67 (e : Evidence) (c : Claim) :
    review check_94f4eb59eabd_67 e c = .matchesText ↔ applies check_94f4eb59eabd_67 e c :=
  matches_iff check_94f4eb59eabd_67 e c
example : tests check_94f4eb59eabd_67 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十三条（节选）　支持行业协会、国际贸易促进组织等提供与国际经贸规则相关的便捷专业服务。
支持事项
-/
def check_9f983cac7d49_53 : Rule := ⟨.support, "", none, "行业协会、国际贸易促进组织等提供与国际经贸规则相关的便捷专业服务"⟩
theorem rule_9f983cac7d49_53 (e : Evidence) (c : Claim) :
    review check_9f983cac7d49_53 e c = .matchesText ↔ applies check_9f983cac7d49_53 e c :=
  matches_iff check_9f983cac7d49_53 e c
example : tests check_9f983cac7d49_53 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十五条（节选）　鼓励金融机构持续推动绿色金融产品和服务创新。
鼓励事项
-/
def check_9f983cac7d49_55 : Rule := ⟨.encourage, "", none, "金融机构持续推动绿色金融产品和服务创新"⟩
theorem rule_9f983cac7d49_55 (e : Evidence) (c : Claim) :
    review check_9f983cac7d49_55 e c = .matchesText ↔ applies check_9f983cac7d49_55 e c :=
  matches_iff check_9f983cac7d49_55 e c
example : tests check_9f983cac7d49_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十五条（节选）　支持各级人民检察院对人民法院审判活动实施法律监督。
支持事项
-/
def check_9f983cac7d49_85 : Rule := ⟨.support, "", none, "各级人民检察院对人民法院审判活动实施法律监督"⟩
theorem rule_9f983cac7d49_85 (e : Evidence) (c : Claim) :
    review check_9f983cac7d49_85 e c = .matchesText ↔ applies check_9f983cac7d49_85 e c :=
  matches_iff check_9f983cac7d49_85 e c
example : tests check_9f983cac7d49_85 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第三十二条（节选）　本市鼓励举办单位通过申请注册商标等方式保护会展活动名称等无形资产。
鼓励事项
-/
def check_56181f5cf451_32 : Rule := ⟨.encourage, "本市", none, "举办单位通过申请注册商标等方式保护会展活动名称等无形资产"⟩
theorem rule_56181f5cf451_32 (e : Evidence) (c : Claim) :
    review check_56181f5cf451_32 e c = .matchesText ↔ applies check_56181f5cf451_32 e c :=
  matches_iff check_56181f5cf451_32 e c
example : tests check_56181f5cf451_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四十条（节选）　本市鼓励律师事务所、仲裁机构、调解组织、公证机构等法律服务机构为会展活动纠纷处理提供高效、专业的服务。
鼓励事项
-/
def check_56181f5cf451_40 : Rule := ⟨.encourage, "本市", none, "律师事务所、仲裁机构、调解组织、公证机构等法律服务机构为会展活动纠纷处理提供高效、专业的服务"⟩
theorem rule_56181f5cf451_40 (e : Evidence) (c : Claim) :
    review check_56181f5cf451_40 e c = .matchesText ↔ applies check_56181f5cf451_40 e c :=
  matches_iff check_56181f5cf451_40 e c
example : tests check_56181f5cf451_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四十五条（节选）　支持常年保税展示交易常态化。
支持事项
-/
def check_56181f5cf451_45 : Rule := ⟨.support, "", none, "常年保税展示交易常态化"⟩
theorem rule_56181f5cf451_45 (e : Evidence) (c : Claim) :
    review check_56181f5cf451_45 e c = .matchesText ↔ applies check_56181f5cf451_45 e c :=
  matches_iff check_56181f5cf451_45 e c
example : tests check_56181f5cf451_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七条（节选）　本市鼓励物业服务企业加入市物业管理行业协会。
鼓励事项
-/
def check_8951bc663b8b_7 : Rule := ⟨.encourage, "本市", none, "物业服务企业加入市物业管理行业协会"⟩
theorem rule_8951bc663b8b_7 (e : Evidence) (c : Claim) :
    review check_8951bc663b8b_7 e c = .matchesText ↔ applies check_8951bc663b8b_7 e c :=
  matches_iff check_8951bc663b8b_7 e c
example : tests check_8951bc663b8b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第二十一条（节选）　鼓励出租人、承租人投保租赁住房财产保险、人身意外保险。
鼓励事项
-/
def check_c9246deba8e8_21 : Rule := ⟨.encourage, "", none, "出租人、承租人投保租赁住房财产保险、人身意外保险"⟩
theorem rule_c9246deba8e8_21 (e : Evidence) (c : Claim) :
    review check_c9246deba8e8_21 e c = .matchesText ↔ applies check_c9246deba8e8_21 e c :=
  matches_iff check_c9246deba8e8_21 e c
example : tests check_c9246deba8e8_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四十四条（节选）　鼓励商业银行为租赁住房建设和运营提供期限匹配、利率适当、风险可控、商业可持续的信贷产品和服务。
鼓励事项
-/
def check_c9246deba8e8_44 : Rule := ⟨.encourage, "", none, "商业银行为租赁住房建设和运营提供期限匹配、利率适当、风险可控、商业可持续的信贷产品和服务"⟩
theorem rule_c9246deba8e8_44 (e : Evidence) (c : Claim) :
    review check_c9246deba8e8_44 e c = .matchesText ↔ applies check_c9246deba8e8_44 e c :=
  matches_iff check_c9246deba8e8_44 e c
example : tests check_c9246deba8e8_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第五十条（节选）　支持住房租赁相关行业组织开展住房租赁企业、房地产经纪机构及其从业人员信用等级分类和信用评价。
支持事项
-/
def check_c9246deba8e8_50 : Rule := ⟨.support, "", none, "住房租赁相关行业组织开展住房租赁企业、房地产经纪机构及其从业人员信用等级分类和信用评价"⟩
theorem rule_c9246deba8e8_50 (e : Evidence) (c : Claim) :
    review check_c9246deba8e8_50 e c = .matchesText ↔ applies check_c9246deba8e8_50 e c :=
  matches_iff check_c9246deba8e8_50 e c
example : tests check_c9246deba8e8_50 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第四十九条（节选）　鼓励有条件的运营主体开展体育设施数字化改造。
鼓励事项
-/
def check_5ebc768aea75_49 : Rule := ⟨.encourage, "", some "有条件的", "运营主体开展体育设施数字化改造"⟩
theorem rule_5ebc768aea75_49 (e : Evidence) (c : Claim) :
    review check_5ebc768aea75_49 e c = .matchesText ↔ applies check_5ebc768aea75_49 e c :=
  matches_iff check_5ebc768aea75_49 e c
example : tests check_5ebc768aea75_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第六条（节选）　本市鼓励自然人、法人或者其他组织投资创办中小企业。
鼓励事项
-/
def check_475433db1909_6 : Rule := ⟨.encourage, "本市", none, "自然人、法人或者其他组织投资创办中小企业"⟩
theorem rule_475433db1909_6 (e : Evidence) (c : Claim) :
    review check_475433db1909_6 e c = .matchesText ↔ applies check_475433db1909_6 e c :=
  matches_iff check_475433db1909_6 e c
example : tests check_475433db1909_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第十六条（节选）　本市支持中小企业发行集合债券和集合票据。
支持事项
-/
def check_475433db1909_16 : Rule := ⟨.support, "本市", none, "中小企业发行集合债券和集合票据"⟩
theorem rule_475433db1909_16 (e : Evidence) (c : Claim) :
    review check_475433db1909_16 e c = .matchesText ↔ applies check_475433db1909_16 e c :=
  matches_iff check_475433db1909_16 e c
example : tests check_475433db1909_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第十八条（节选）　本市鼓励融资租赁、典当、信托等机构为中小企业提供融资服务。
鼓励事项
-/
def check_475433db1909_18 : Rule := ⟨.encourage, "本市", none, "融资租赁、典当、信托等机构为中小企业提供融资服务"⟩
theorem rule_475433db1909_18 (e : Evidence) (c : Claim) :
    review check_475433db1909_18 e c = .matchesText ↔ applies check_475433db1909_18 e c :=
  matches_iff check_475433db1909_18 e c
example : tests check_475433db1909_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第二十二条（节选）　本市鼓励金融机构面向中小企业开展产品、业务、服务等金融创新。
鼓励事项
-/
def check_475433db1909_22 : Rule := ⟨.encourage, "本市", none, "金融机构面向中小企业开展产品、业务、服务等金融创新"⟩
theorem rule_475433db1909_22 (e : Evidence) (c : Claim) :
    review check_475433db1909_22 e c = .matchesText ↔ applies check_475433db1909_22 e c :=
  matches_iff check_475433db1909_22 e c
example : tests check_475433db1909_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第二十四条（节选）　本市鼓励中小企业开展创新活动。
鼓励事项
-/
def check_475433db1909_24 : Rule := ⟨.encourage, "本市", none, "中小企业开展创新活动"⟩
theorem rule_475433db1909_24 (e : Evidence) (c : Claim) :
    review check_475433db1909_24 e c = .matchesText ↔ applies check_475433db1909_24 e c :=
  matches_iff check_475433db1909_24 e c
example : tests check_475433db1909_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第六条（节选）　鼓励符合条件的涉农科技型企业申报高新技术企业、专精特新中小企业。
鼓励事项
-/
def check_1c694a87be53_6 : Rule := ⟨.encourage, "", some "符合条件的", "涉农科技型企业申报高新技术企业、专精特新中小企业"⟩
theorem rule_1c694a87be53_6 (e : Evidence) (c : Claim) :
    review check_1c694a87be53_6 e c = .matchesText ↔ applies check_1c694a87be53_6 e c :=
  matches_iff check_1c694a87be53_6 e c
example : tests check_1c694a87be53_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第二十条（节选）　鼓励和支持公道正派、热心调解、群众认可的社会人士、专业人员和有法学法律工作经历的退休人员等担任调解员。
鼓励与支持事项
-/
def check_6fc2556db1f8_20 : Rule := ⟨.both, "", none, "公道正派、热心调解、群众认可的社会人士、专业人员和有法学法律工作经历的退休人员等担任调解员"⟩
theorem rule_6fc2556db1f8_20 (e : Evidence) (c : Claim) :
    review check_6fc2556db1f8_20 e c = .matchesText ↔ applies check_6fc2556db1f8_20 e c :=
  matches_iff check_6fc2556db1f8_20 e c
example : tests check_6fc2556db1f8_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十四条（节选）　鼓励律师引导当事人通过调解的方式化解矛盾纠纷。
鼓励事项
-/
def check_6fc2556db1f8_34 : Rule := ⟨.encourage, "", none, "律师引导当事人通过调解的方式化解矛盾纠纷"⟩
theorem rule_6fc2556db1f8_34 (e : Evidence) (c : Claim) :
    review check_6fc2556db1f8_34 e c = .matchesText ↔ applies check_6fc2556db1f8_34 e c :=
  matches_iff check_6fc2556db1f8_34 e c
example : tests check_6fc2556db1f8_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四十三条（节选）　鼓励当事人自愿选择采用仲裁方式解决合同纠纷和其他财产权益纠纷。
鼓励事项
-/
def check_6fc2556db1f8_43 : Rule := ⟨.encourage, "", none, "当事人自愿选择采用仲裁方式解决合同纠纷和其他财产权益纠纷"⟩
theorem rule_6fc2556db1f8_43 (e : Evidence) (c : Claim) :
    review check_6fc2556db1f8_43 e c = .matchesText ↔ applies check_6fc2556db1f8_43 e c :=
  matches_iff check_6fc2556db1f8_43 e c
example : tests check_6fc2556db1f8_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第二十二条（节选）　鼓励家庭农场发起或者加入农民专业合作社。
鼓励事项
-/
def check_b4a32d80851a_22 : Rule := ⟨.encourage, "", none, "家庭农场发起或者加入农民专业合作社"⟩
theorem rule_b4a32d80851a_22 (e : Evidence) (c : Claim) :
    review check_b4a32d80851a_22 e c = .matchesText ↔ applies check_b4a32d80851a_22 e c :=
  matches_iff check_b4a32d80851a_22 e c
example : tests check_b4a32d80851a_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十一条（节选）　本市支持企业加大对科技成果转化的经费投入力度。
支持事项
-/
def check_b064a02fb8d5_11 : Rule := ⟨.support, "本市", none, "企业加大对科技成果转化的经费投入力度"⟩
theorem rule_b064a02fb8d5_11 (e : Evidence) (c : Claim) :
    review check_b064a02fb8d5_11 e c = .matchesText ↔ applies check_b064a02fb8d5_11 e c :=
  matches_iff check_b064a02fb8d5_11 e c
example : tests check_b064a02fb8d5_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十七条（节选）　本市鼓励企业与研发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才合作交流机制。
鼓励事项
-/
def check_b064a02fb8d5_17 : Rule := ⟨.encourage, "本市", none, "企业与研发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才合作交流机制"⟩
theorem rule_b064a02fb8d5_17 (e : Evidence) (c : Claim) :
    review check_b064a02fb8d5_17 e c = .matchesText ↔ applies check_b064a02fb8d5_17 e c :=
  matches_iff check_b064a02fb8d5_17 e c
example : tests check_b064a02fb8d5_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十二条（节选）　鼓励跨国公司在商务区设立全球或者区域资金管理中心。
鼓励事项
-/
def check_303415c401bf_22 : Rule := ⟨.encourage, "", none, "跨国公司在商务区设立全球或者区域资金管理中心"⟩
theorem rule_303415c401bf_22 (e : Evidence) (c : Claim) :
    review check_303415c401bf_22 e c = .matchesText ↔ applies check_303415c401bf_22 e c :=
  matches_iff check_303415c401bf_22 e c
example : tests check_303415c401bf_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十四条（节选）　本市支持中央企业在商务区设立总部或者功能性总部、研发类平台和创新联合体。
支持事项
-/
def check_303415c401bf_24 : Rule := ⟨.support, "本市", none, "中央企业在商务区设立总部或者功能性总部、研发类平台和创新联合体"⟩
theorem rule_303415c401bf_24 (e : Evidence) (c : Claim) :
    review check_303415c401bf_24 e c = .matchesText ↔ applies check_303415c401bf_24 e c :=
  matches_iff check_303415c401bf_24 e c
example : tests check_303415c401bf_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十九条（节选）　支持优质投资性机构进驻商务区。
支持事项
-/
def check_303415c401bf_29 : Rule := ⟨.support, "", none, "优质投资性机构进驻商务区"⟩
theorem rule_303415c401bf_29 (e : Evidence) (c : Claim) :
    review check_303415c401bf_29 e c = .matchesText ↔ applies check_303415c401bf_29 e c :=
  matches_iff check_303415c401bf_29 e c
example : tests check_303415c401bf_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十条（节选）　本市支持跨国公司、国内企业、科研院所、高校等在商务区设立符合产业发展导向的研发中心。
支持事项
-/
def check_303415c401bf_30 : Rule := ⟨.support, "本市", none, "跨国公司、国内企业、科研院所、高校等在商务区设立符合产业发展导向的研发中心"⟩
theorem rule_303415c401bf_30 (e : Evidence) (c : Claim) :
    review check_303415c401bf_30 e c = .matchesText ↔ applies check_303415c401bf_30 e c :=
  matches_iff check_303415c401bf_30 e c
example : tests check_303415c401bf_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第四十八条（节选）　本市支持商务区通过新建、配建、改建等方式增加保障性租赁住房供应。
支持事项
-/
def check_303415c401bf_48 : Rule := ⟨.support, "本市", none, "商务区通过新建、配建、改建等方式增加保障性租赁住房供应"⟩
theorem rule_303415c401bf_48 (e : Evidence) (c : Claim) :
    review check_303415c401bf_48 e c = .matchesText ↔ applies check_303415c401bf_48 e c :=
  matches_iff check_303415c401bf_48 e c
example : tests check_303415c401bf_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十条（节选）　本市鼓励商务区内工业、仓储、研发等产业用地的多用途混合利用。
鼓励事项
-/
def check_303415c401bf_60 : Rule := ⟨.encourage, "本市", none, "商务区内工业、仓储、研发等产业用地的多用途混合利用"⟩
theorem rule_303415c401bf_60 (e : Evidence) (c : Claim) :
    review check_303415c401bf_60 e c = .matchesText ↔ applies check_303415c401bf_60 e c :=
  matches_iff check_303415c401bf_60 e c
example : tests check_303415c401bf_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十二条（节选）　支持市级新设立的政府出资产业投资基金落户商务区。
支持事项
-/
def check_303415c401bf_62 : Rule := ⟨.support, "", none, "市级新设立的政府出资产业投资基金落户商务区"⟩
theorem rule_303415c401bf_62 (e : Evidence) (c : Claim) :
    review check_303415c401bf_62 e c = .matchesText ↔ applies check_303415c401bf_62 e c :=
  matches_iff check_303415c401bf_62 e c
example : tests check_303415c401bf_62 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十三条（节选）　本市支持商务区在创新会展活动知识产权保护机制方面先行先试。
支持事项
-/
def check_303415c401bf_63 : Rule := ⟨.support, "本市", none, "商务区在创新会展活动知识产权保护机制方面先行先试"⟩
theorem rule_303415c401bf_63 (e : Evidence) (c : Claim) :
    review check_303415c401bf_63 e c = .matchesText ↔ applies check_303415c401bf_63 e c :=
  matches_iff check_303415c401bf_63 e c
example : tests check_303415c401bf_63 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十六条（节选）　鼓励符合条件的外籍人员子女学校面向全国招生。
鼓励事项
-/
def check_303415c401bf_66 : Rule := ⟨.encourage, "", some "符合条件的", "外籍人员子女学校面向全国招生"⟩
theorem rule_303415c401bf_66 (e : Evidence) (c : Claim) :
    review check_303415c401bf_66 e c = .matchesText ↔ applies check_303415c401bf_66 e c :=
  matches_iff check_303415c401bf_66 e c
example : tests check_303415c401bf_66 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十条（节选）　支持在示范区建立金融信息共享合作机制。
支持事项
-/
def check_5179785fa92b_40 : Rule := ⟨.support, "", none, "在示范区建立金融信息共享合作机制"⟩
theorem rule_5179785fa92b_40 (e : Evidence) (c : Claim) :
    review check_5179785fa92b_40 e c = .matchesText ↔ applies check_5179785fa92b_40 e c :=
  matches_iff check_5179785fa92b_40 e c
example : tests check_5179785fa92b_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十一条（节选）　支持示范区推进知识产权跨区域联合保护和公共服务一体化。
支持事项
-/
def check_5179785fa92b_41 : Rule := ⟨.support, "", none, "示范区推进知识产权跨区域联合保护和公共服务一体化"⟩
theorem rule_5179785fa92b_41 (e : Evidence) (c : Claim) :
    review check_5179785fa92b_41 e c = .matchesText ↔ applies check_5179785fa92b_41 e c :=
  matches_iff check_5179785fa92b_41 e c
example : tests check_5179785fa92b_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第八条（节选）　鼓励开展公共图书馆学术、文献、人员等方面的国际交流与合作。
鼓励事项
-/
def check_c502f98652d6_8 : Rule := ⟨.encourage, "", none, "开展公共图书馆学术、文献、人员等方面的国际交流与合作"⟩
theorem rule_c502f98652d6_8 (e : Evidence) (c : Claim) :
    review check_c502f98652d6_8 e c = .matchesText ↔ applies check_c502f98652d6_8 e c :=
  matches_iff check_c502f98652d6_8 e c
example : tests check_c502f98652d6_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十一条（节选）　鼓励城市书房、农家书屋、职工书屋以及具备条件的学校、科研机构、企业等的图书馆（室）加入总分馆体系。
鼓励事项
-/
def check_c502f98652d6_11 : Rule := ⟨.encourage, "", none, "城市书房、农家书屋、职工书屋以及具备条件的学校、科研机构、企业等的图书馆（室）加入总分馆体系"⟩
theorem rule_c502f98652d6_11 (e : Evidence) (c : Claim) :
    review check_c502f98652d6_11 e c = .matchesText ↔ applies check_c502f98652d6_11 e c :=
  matches_iff check_c502f98652d6_11 e c
example : tests check_c502f98652d6_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十八条（节选）　鼓励公民、法人和其他组织向公共图书馆捐赠正式出版物、有价值的文献资料、手稿以及其他文献信息。
鼓励事项
-/
def check_c502f98652d6_18 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向公共图书馆捐赠正式出版物、有价值的文献资料、手稿以及其他文献信息"⟩
theorem rule_c502f98652d6_18 (e : Evidence) (c : Claim) :
    review check_c502f98652d6_18 e c = .matchesText ↔ applies check_c502f98652d6_18 e c :=
  matches_iff check_c502f98652d6_18 e c
example : tests check_c502f98652d6_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第三十四条（节选）　鼓励公共图书馆结合馆藏特色、资源优势形成各具特色的阅读品牌。
鼓励事项
-/
def check_c502f98652d6_34 : Rule := ⟨.encourage, "", none, "公共图书馆结合馆藏特色、资源优势形成各具特色的阅读品牌"⟩
theorem rule_c502f98652d6_34 (e : Evidence) (c : Claim) :
    review check_c502f98652d6_34 e c = .matchesText ↔ applies check_c502f98652d6_34 e c :=
  matches_iff check_c502f98652d6_34 e c
example : tests check_c502f98652d6_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第三十五条（节选）　鼓励公民、法人和其他组织参与公共图书馆志愿服务。
鼓励事项
-/
def check_c502f98652d6_35 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与公共图书馆志愿服务"⟩
theorem rule_c502f98652d6_35 (e : Evidence) (c : Claim) :
    review check_c502f98652d6_35 e c = .matchesText ↔ applies check_c502f98652d6_35 e c :=
  matches_iff check_c502f98652d6_35 e c
example : tests check_c502f98652d6_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第二十四条（节选）　本市鼓励在新闻、科普、教育、纪实类等电视节目中加配手语或者字幕；
鼓励事项
-/
def check_59b5edb871ff_24 : Rule := ⟨.encourage, "本市", none, "在新闻、科普、教育、纪实类等电视节目中加配手语或者字幕"⟩
theorem rule_59b5edb871ff_24 (e : Evidence) (c : Claim) :
    review check_59b5edb871ff_24 e c = .matchesText ↔ applies check_59b5edb871ff_24 e c :=
  matches_iff check_59b5edb871ff_24 e c
example : tests check_59b5edb871ff_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第三十二条（节选）　鼓励社区体育组织、基层群众性健身团队等组织开展市民体育健身和体育竞赛活动。
鼓励事项
-/
def check_59b5edb871ff_32 : Rule := ⟨.encourage, "", none, "社区体育组织、基层群众性健身团队等组织开展市民体育健身和体育竞赛活动"⟩
theorem rule_59b5edb871ff_32 (e : Evidence) (c : Claim) :
    review check_59b5edb871ff_32 e c = .matchesText ↔ applies check_59b5edb871ff_32 e c :=
  matches_iff check_59b5edb871ff_32 e c
example : tests check_59b5edb871ff_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第三十四条（节选）　鼓励和支持各类文艺表演团体、演出场所经营单位等开展文艺演出、艺术教育、文艺指导等全民艺术普及活动。
鼓励与支持事项
-/
def check_59b5edb871ff_34 : Rule := ⟨.both, "", none, "各类文艺表演团体、演出场所经营单位等开展文艺演出、艺术教育、文艺指导等全民艺术普及活动"⟩
theorem rule_59b5edb871ff_34 (e : Evidence) (c : Claim) :
    review check_59b5edb871ff_34 e c = .matchesText ↔ applies check_59b5edb871ff_34 e c :=
  matches_iff check_59b5edb871ff_34 e c
example : tests check_59b5edb871ff_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第三十五条（节选）　鼓励合理利用非物质文化遗产代表性项目开发具有地方、民族特色的公共文化产品和服务。
鼓励事项
-/
def check_59b5edb871ff_35 : Rule := ⟨.encourage, "", none, "合理利用非物质文化遗产代表性项目开发具有地方、民族特色的公共文化产品和服务"⟩
theorem rule_59b5edb871ff_35 (e : Evidence) (c : Claim) :
    review check_59b5edb871ff_35 e c = .matchesText ↔ applies check_59b5edb871ff_35 e c :=
  matches_iff check_59b5edb871ff_35 e c
example : tests check_59b5edb871ff_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十一条（节选）　本市鼓励和支持公民、法人和其他组织参与公共文化设施建设与管理、公共文化服务提供以及其他相关活动。
鼓励与支持事项
-/
def check_59b5edb871ff_51 : Rule := ⟨.both, "本市", none, "公民、法人和其他组织参与公共文化设施建设与管理、公共文化服务提供以及其他相关活动"⟩
theorem rule_59b5edb871ff_51 (e : Evidence) (c : Claim) :
    review check_59b5edb871ff_51 e c = .matchesText ↔ applies check_59b5edb871ff_51 e c :=
  matches_iff check_59b5edb871ff_51 e c
example : tests check_59b5edb871ff_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第九条（节选）　鼓励相关行业协会、动物保护组织等社会团体参与养犬管理活动。
鼓励事项
-/
def check_bd4abe27c286_9 : Rule := ⟨.encourage, "", none, "相关行业协会、动物保护组织等社会团体参与养犬管理活动"⟩
theorem rule_bd4abe27c286_9 (e : Evidence) (c : Claim) :
    review check_bd4abe27c286_9 e c = .matchesText ↔ applies check_bd4abe27c286_9 e c :=
  matches_iff check_bd4abe27c286_9 e c
example : tests check_bd4abe27c286_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十六条（节选）　鼓励养犬人对饲养的犬只实施绝育措施。
鼓励事项
-/
def check_bd4abe27c286_26 : Rule := ⟨.encourage, "", none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_bd4abe27c286_26 (e : Evidence) (c : Claim) :
    review check_bd4abe27c286_26 e c = .matchesText ↔ applies check_bd4abe27c286_26 e c :=
  matches_iff check_bd4abe27c286_26 e c
example : tests check_bd4abe27c286_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第九条（节选）　本市支持家庭承担养老功能。
支持事项
-/
def check_47edc0560861_9 : Rule := ⟨.support, "本市", none, "家庭承担养老功能"⟩
theorem rule_47edc0560861_9 (e : Evidence) (c : Claim) :
    review check_47edc0560861_9 e c = .matchesText ↔ applies check_47edc0560861_9 e c :=
  matches_iff check_47edc0560861_9 e c
example : tests check_47edc0560861_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十三条（节选）　本市支持开展养老服务基础理论、实务应用、制度保障、产业促进、行业管理等方向和领域的科学研究活动。
支持事项
-/
def check_47edc0560861_13 : Rule := ⟨.support, "本市", none, "开展养老服务基础理论、实务应用、制度保障、产业促进、行业管理等方向和领域的科学研究活动"⟩
theorem rule_47edc0560861_13 (e : Evidence) (c : Claim) :
    review check_47edc0560861_13 e c = .matchesText ↔ applies check_47edc0560861_13 e c :=
  matches_iff check_47edc0560861_13 e c
example : tests check_47edc0560861_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第二十五条（节选）　本市支持为老年人提供家庭适老化改造、适老性产品安装、康复辅助器具配备和使用指导、智慧养老相关硬件和软件安装使用等服务。
支持事项
-/
def check_47edc0560861_25 : Rule := ⟨.support, "本市", none, "为老年人提供家庭适老化改造、适老性产品安装、康复辅助器具配备和使用指导、智慧养老相关硬件和软件安装使用等服务"⟩
theorem rule_47edc0560861_25 (e : Evidence) (c : Claim) :
    review check_47edc0560861_25 e c = .matchesText ↔ applies check_47edc0560861_25 e c :=
  matches_iff check_47edc0560861_25 e c
example : tests check_47edc0560861_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第三十条（节选）　支持企业开展康复辅助器具社区租赁服务。
支持事项
-/
def check_47edc0560861_30 : Rule := ⟨.support, "", none, "企业开展康复辅助器具社区租赁服务"⟩
theorem rule_47edc0560861_30 (e : Evidence) (c : Claim) :
    review check_47edc0560861_30 e c = .matchesText ↔ applies check_47edc0560861_30 e c :=
  matches_iff check_47edc0560861_30 e c
example : tests check_47edc0560861_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十九条（节选）　支持医师、护士到养老机构内设置的医疗机构开展多机构执业。
支持事项
-/
def check_47edc0560861_49 : Rule := ⟨.support, "", none, "医师、护士到养老机构内设置的医疗机构开展多机构执业"⟩
theorem rule_47edc0560861_49 (e : Evidence) (c : Claim) :
    review check_47edc0560861_49 e c = .matchesText ↔ applies check_47edc0560861_49 e c :=
  matches_iff check_47edc0560861_49 e c
example : tests check_47edc0560861_49 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十一条（节选）　鼓励中医、专科医疗机构开设老年病专科。
鼓励事项
-/
def check_47edc0560861_51 : Rule := ⟨.encourage, "", none, "中医、专科医疗机构开设老年病专科"⟩
theorem rule_47edc0560861_51 (e : Evidence) (c : Claim) :
    review check_47edc0560861_51 e c = .matchesText ↔ applies check_47edc0560861_51 e c :=
  matches_iff check_47edc0560861_51 e c
example : tests check_47edc0560861_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第八十条（节选）　支持外商投资设立养老服务机构。
支持事项
-/
def check_47edc0560861_80 : Rule := ⟨.support, "", none, "外商投资设立养老服务机构"⟩
theorem rule_47edc0560861_80 (e : Evidence) (c : Claim) :
    review check_47edc0560861_80 e c = .matchesText ↔ applies check_47edc0560861_80 e c :=
  matches_iff check_47edc0560861_80 e c
example : tests check_47edc0560861_80 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第八十四条（节选）　鼓励保险机构开发适合居家、社区、机构等多样化护理需求的商业长期护理保险产品。
鼓励事项
-/
def check_47edc0560861_84 : Rule := ⟨.encourage, "", none, "保险机构开发适合居家、社区、机构等多样化护理需求的商业长期护理保险产品"⟩
theorem rule_47edc0560861_84 (e : Evidence) (c : Claim) :
    review check_47edc0560861_84 e c = .matchesText ↔ applies check_47edc0560861_84 e c :=
  matches_iff check_47edc0560861_84 e c
example : tests check_47edc0560861_84 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第九十条（节选）　鼓励保险机构开发面向养老服务机构的责任保险、财产保险等保险产品。
鼓励事项
-/
def check_47edc0560861_90 : Rule := ⟨.encourage, "", none, "保险机构开发面向养老服务机构的责任保险、财产保险等保险产品"⟩
theorem rule_47edc0560861_90 (e : Evidence) (c : Claim) :
    review check_47edc0560861_90 e c = .matchesText ↔ applies check_47edc0560861_90 e c :=
  matches_iff check_47edc0560861_90 e c
example : tests check_47edc0560861_90 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十三条（节选）　本市支持工会、红十字会等群团组织开展职工医疗互助和中小学生、婴幼儿住院医疗互助。
支持事项
-/
def check_ce5b2d44e722_23 : Rule := ⟨.support, "本市", none, "工会、红十字会等群团组织开展职工医疗互助和中小学生、婴幼儿住院医疗互助"⟩
theorem rule_ce5b2d44e722_23 (e : Evidence) (c : Claim) :
    review check_ce5b2d44e722_23 e c = .matchesText ↔ applies check_ce5b2d44e722_23 e c :=
  matches_iff check_ce5b2d44e722_23 e c
example : tests check_ce5b2d44e722_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十一条（节选）　鼓励华侨参与国家和本市的人才创新创业类计划或者项目。
鼓励事项
-/
def check_16b1c498444e_11 : Rule := ⟨.encourage, "", none, "华侨参与国家和本市的人才创新创业类计划或者项目"⟩
theorem rule_16b1c498444e_11 (e : Evidence) (c : Claim) :
    review check_16b1c498444e_11 e c = .matchesText ↔ applies check_16b1c498444e_11 e c :=
  matches_iff check_16b1c498444e_11 e c
example : tests check_16b1c498444e_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十九条（节选）　鼓励华侨在本市兴办慈善公益事业或者向慈善公益事业捐赠。
鼓励事项
-/
def check_16b1c498444e_19 : Rule := ⟨.encourage, "", none, "华侨在本市兴办慈善公益事业或者向慈善公益事业捐赠"⟩
theorem rule_16b1c498444e_19 (e : Evidence) (c : Claim) :
    review check_16b1c498444e_19 e c = .matchesText ↔ applies check_16b1c498444e_19 e c :=
  matches_iff check_16b1c498444e_19 e c
example : tests check_16b1c498444e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第三十一条（节选）　鼓励当地居民以房屋、资金入股等多种形式参与历史文化名镇传承利用活动。
鼓励事项
-/
def check_7bb476508a3b_31 : Rule := ⟨.encourage, "", none, "当地居民以房屋、资金入股等多种形式参与历史文化名镇传承利用活动"⟩
theorem rule_7bb476508a3b_31 (e : Evidence) (c : Claim) :
    review check_7bb476508a3b_31 e c = .matchesText ↔ applies check_7bb476508a3b_31 e c :=
  matches_iff check_7bb476508a3b_31 e c
example : tests check_7bb476508a3b_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第十六条（节选）　本市支持企业等经营主体开展环境、社会和治理等可持续发展实践。
支持事项
-/
def check_0805a830aefd_16 : Rule := ⟨.support, "本市", none, "企业等经营主体开展环境、社会和治理等可持续发展实践"⟩
theorem rule_0805a830aefd_16 (e : Evidence) (c : Claim) :
    review check_0805a830aefd_16 e c = .matchesText ↔ applies check_0805a830aefd_16 e c :=
  matches_iff check_0805a830aefd_16 e c
example : tests check_0805a830aefd_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第十八条（节选）　支持行业、企业建立健全碳排放核算和计量等管理制度。
支持事项
-/
def check_0805a830aefd_18 : Rule := ⟨.support, "", none, "行业、企业建立健全碳排放核算和计量等管理制度"⟩
theorem rule_0805a830aefd_18 (e : Evidence) (c : Claim) :
    review check_0805a830aefd_18 e c = .matchesText ↔ applies check_0805a830aefd_18 e c :=
  matches_iff check_0805a830aefd_18 e c
example : tests check_0805a830aefd_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十四条（节选）　本市支持工业企业、产业园区和其他具备条件的区域建设多能互补的智慧能源系统和微电网。
支持事项
-/
def check_0805a830aefd_24 : Rule := ⟨.support, "本市", none, "工业企业、产业园区和其他具备条件的区域建设多能互补的智慧能源系统和微电网"⟩
theorem rule_0805a830aefd_24 (e : Evidence) (c : Claim) :
    review check_0805a830aefd_24 e c = .matchesText ↔ applies check_0805a830aefd_24 e c :=
  matches_iff check_0805a830aefd_24 e c
example : tests check_0805a830aefd_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三十九条（节选）　鼓励餐饮服务经营者创建绿色餐厅。
鼓励事项
-/
def check_0805a830aefd_39 : Rule := ⟨.encourage, "", none, "餐饮服务经营者创建绿色餐厅"⟩
theorem rule_0805a830aefd_39 (e : Evidence) (c : Claim) :
    review check_0805a830aefd_39 e c = .matchesText ↔ applies check_0805a830aefd_39 e c :=
  matches_iff check_0805a830aefd_39 e c
example : tests check_0805a830aefd_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十七条（节选）　本市鼓励保险业金融机构在绿色建筑性能、绿色技术首台套应用、重点新材料首批次应用、绿色产品质量、水环境治理和饮用水安全保障等领域创新绿色保险业务。
鼓励事项
-/
def check_0805a830aefd_47 : Rule := ⟨.encourage, "本市", none, "保险业金融机构在绿色建筑性能、绿色技术首台套应用、重点新材料首批次应用、绿色产品质量、水环境治理和饮用水安全保障等领域创新绿色保险业务"⟩
theorem rule_0805a830aefd_47 (e : Evidence) (c : Claim) :
    review check_0805a830aefd_47 e c = .matchesText ↔ applies check_0805a830aefd_47 e c :=
  matches_iff check_0805a830aefd_47 e c
example : tests check_0805a830aefd_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第五十四条（节选）　本市鼓励高校、科研院所建设新能源、储能、氢能、碳减排、碳市场等学科。
鼓励事项
-/
def check_0805a830aefd_54 : Rule := ⟨.encourage, "本市", none, "高校、科研院所建设新能源、储能、氢能、碳减排、碳市场等学科"⟩
theorem rule_0805a830aefd_54 (e : Evidence) (c : Claim) :
    review check_0805a830aefd_54 e c = .matchesText ↔ applies check_0805a830aefd_54 e c :=
  matches_iff check_0805a830aefd_54 e c
example : tests check_0805a830aefd_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十一条（节选）　支持台湾同胞投资设立金融机构、金融专业服务机构、融资性担保机构、小额贷款公司。
支持事项
-/
def check_be7c0a20b66a_11 : Rule := ⟨.support, "", none, "台湾同胞投资设立金融机构、金融专业服务机构、融资性担保机构、小额贷款公司"⟩
theorem rule_be7c0a20b66a_11 (e : Evidence) (c : Claim) :
    review check_be7c0a20b66a_11 e c = .matchesText ↔ applies check_be7c0a20b66a_11 e c :=
  matches_iff check_be7c0a20b66a_11 e c
example : tests check_be7c0a20b66a_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十三条（节选）　支持台湾同胞投资企业参与本市科技创新中心建设。
支持事项
-/
def check_be7c0a20b66a_13 : Rule := ⟨.support, "", none, "台湾同胞投资企业参与本市科技创新中心建设"⟩
theorem rule_be7c0a20b66a_13 (e : Evidence) (c : Claim) :
    review check_be7c0a20b66a_13 e c = .matchesText ↔ applies check_be7c0a20b66a_13 e c :=
  matches_iff check_be7c0a20b66a_13 e c
example : tests check_be7c0a20b66a_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十六条（节选）　支持金融机构为本市台湾同胞投资企业提供专项授信。
支持事项
-/
def check_be7c0a20b66a_16 : Rule := ⟨.support, "", none, "金融机构为本市台湾同胞投资企业提供专项授信"⟩
theorem rule_be7c0a20b66a_16 (e : Evidence) (c : Claim) :
    review check_be7c0a20b66a_16 e c = .matchesText ↔ applies check_be7c0a20b66a_16 e c :=
  matches_iff check_be7c0a20b66a_16 e c
example : tests check_be7c0a20b66a_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十七条（节选）　支持台湾同胞投资企业进行专利申请、商标注册和著作权登记。
支持事项
-/
def check_be7c0a20b66a_17 : Rule := ⟨.support, "", none, "台湾同胞投资企业进行专利申请、商标注册和著作权登记"⟩
theorem rule_be7c0a20b66a_17 (e : Evidence) (c : Claim) :
    review check_be7c0a20b66a_17 e c = .matchesText ↔ applies check_be7c0a20b66a_17 e c :=
  matches_iff check_be7c0a20b66a_17 e c
example : tests check_be7c0a20b66a_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第九条（节选）　本市鼓励鉴定机构、鉴定人开展各类公益性活动。
鼓励事项
-/
def check_48d2c42b3aa9_9 : Rule := ⟨.encourage, "本市", none, "鉴定机构、鉴定人开展各类公益性活动"⟩
theorem rule_48d2c42b3aa9_9 (e : Evidence) (c : Claim) :
    review check_48d2c42b3aa9_9 e c = .matchesText ↔ applies check_48d2c42b3aa9_9 e c :=
  matches_iff check_48d2c42b3aa9_9 e c
example : tests check_48d2c42b3aa9_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第二十四条（节选）　鼓励开展形式多样的国防教育志愿服务活动。
鼓励事项
-/
def check_0da91c4e8402_24 : Rule := ⟨.encourage, "", none, "开展形式多样的国防教育志愿服务活动"⟩
theorem rule_0da91c4e8402_24 (e : Evidence) (c : Claim) :
    review check_0da91c4e8402_24 e c = .matchesText ↔ applies check_0da91c4e8402_24 e c :=
  matches_iff check_0da91c4e8402_24 e c
example : tests check_0da91c4e8402_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第九条（节选）　本市支持土壤污染防治国际交流与合作。
支持事项
-/
def check_8b94bdea824c_9 : Rule := ⟨.support, "本市", none, "土壤污染防治国际交流与合作"⟩
theorem rule_8b94bdea824c_9 (e : Evidence) (c : Claim) :
    review check_8b94bdea824c_9 e c = .matchesText ↔ applies check_8b94bdea824c_9 e c :=
  matches_iff check_8b94bdea824c_9 e c
example : tests check_8b94bdea824c_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第十一条（节选）　鼓励行业协会、学会等社会组织参与土壤污染防治宣传教育和科学普及活动。
鼓励事项
-/
def check_8b94bdea824c_11 : Rule := ⟨.encourage, "", none, "行业协会、学会等社会组织参与土壤污染防治宣传教育和科学普及活动"⟩
theorem rule_8b94bdea824c_11 (e : Evidence) (c : Claim) :
    review check_8b94bdea824c_11 e c = .matchesText ↔ applies check_8b94bdea824c_11 e c :=
  matches_iff check_8b94bdea824c_11 e c
example : tests check_8b94bdea824c_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第二十四条（节选）　支持采取土壤改良、土壤肥力提升等有利于土壤养护和培育的措施。
支持事项
-/
def check_8b94bdea824c_24 : Rule := ⟨.support, "", none, "采取土壤改良、土壤肥力提升等有利于土壤养护和培育的措施"⟩
theorem rule_8b94bdea824c_24 (e : Evidence) (c : Claim) :
    review check_8b94bdea824c_24 e c = .matchesText ↔ applies check_8b94bdea824c_24 e c :=
  matches_iff check_8b94bdea824c_24 e c
example : tests check_8b94bdea824c_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十三条（节选）　本市鼓励在沪金融机构为外商投资企业提供多渠道融资。
鼓励事项
-/
def check_c9d2e14e3855_23 : Rule := ⟨.encourage, "本市", none, "在沪金融机构为外商投资企业提供多渠道融资"⟩
theorem rule_c9d2e14e3855_23 (e : Evidence) (c : Claim) :
    review check_c9d2e14e3855_23 e c = .matchesText ↔ applies check_c9d2e14e3855_23 e c :=
  matches_iff check_c9d2e14e3855_23 e c
example : tests check_c9d2e14e3855_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十四条（节选）　鼓励外商投资企业依法在境内进行再投资。
鼓励事项
-/
def check_c9d2e14e3855_24 : Rule := ⟨.encourage, "", none, "外商投资企业依法在境内进行再投资"⟩
theorem rule_c9d2e14e3855_24 (e : Evidence) (c : Claim) :
    review check_c9d2e14e3855_24 e c = .matchesText ↔ applies check_c9d2e14e3855_24 e c :=
  matches_iff check_c9d2e14e3855_24 e c
example : tests check_c9d2e14e3855_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第十九条（节选）　本市鼓励开展重点大气污染物排放总量指标交易。
鼓励事项
-/
def check_8cf39f0bccc5_19 : Rule := ⟨.encourage, "本市", none, "开展重点大气污染物排放总量指标交易"⟩
theorem rule_8cf39f0bccc5_19 (e : Evidence) (c : Claim) :
    review check_8cf39f0bccc5_19 e c = .matchesText ↔ applies check_8cf39f0bccc5_19 e c :=
  matches_iff check_8cf39f0bccc5_19 e c
example : tests check_8cf39f0bccc5_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第八条（节选）　本市支持和鼓励社会组织为妇女提供专业化、个性化服务。
鼓励与支持事项
-/
def check_60170d42a2fb_8 : Rule := ⟨.both, "本市", none, "社会组织为妇女提供专业化、个性化服务"⟩
theorem rule_60170d42a2fb_8 (e : Evidence) (c : Claim) :
    review check_60170d42a2fb_8 e c = .matchesText ↔ applies check_60170d42a2fb_8 e c :=
  matches_iff check_60170d42a2fb_8 e c
example : tests check_60170d42a2fb_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三十八条（节选）　鼓励用人单位有计划地对女职工进行上岗、在岗、转岗的职业教育和技能等培训。
鼓励事项
-/
def check_60170d42a2fb_38 : Rule := ⟨.encourage, "", none, "用人单位有计划地对女职工进行上岗、在岗、转岗的职业教育和技能等培训"⟩
theorem rule_60170d42a2fb_38 (e : Evidence) (c : Claim) :
    review check_60170d42a2fb_38 e c = .matchesText ↔ applies check_60170d42a2fb_38 e c :=
  matches_iff check_60170d42a2fb_38 e c
example : tests check_60170d42a2fb_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第四十七条（节选）　鼓励群团组织、企业事业单位为生活困难的妇女生育提供帮助。
鼓励事项
-/
def check_60170d42a2fb_47 : Rule := ⟨.encourage, "", none, "群团组织、企业事业单位为生活困难的妇女生育提供帮助"⟩
theorem rule_60170d42a2fb_47 (e : Evidence) (c : Claim) :
    review check_60170d42a2fb_47 e c = .matchesText ↔ applies check_60170d42a2fb_47 e c :=
  matches_iff check_60170d42a2fb_47 e c
example : tests check_60170d42a2fb_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第十一条（节选）　本市支持开展学前教育与托育服务相关基础理论、实务应用、行业管理等方向和领域的科学研究活动。
支持事项
-/
def check_c1af9d7fab8a_11 : Rule := ⟨.support, "本市", none, "开展学前教育与托育服务相关基础理论、实务应用、行业管理等方向和领域的科学研究活动"⟩
theorem rule_c1af9d7fab8a_11 (e : Evidence) (c : Claim) :
    review check_c1af9d7fab8a_11 e c = .matchesText ↔ applies check_c1af9d7fab8a_11 e c :=
  matches_iff check_c1af9d7fab8a_11 e c
example : tests check_c1af9d7fab8a_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十八条（节选）　鼓励具有学前教育、保育、卫生保健等专业背景的人员参与家庭科学育儿指导服务工作。
鼓励事项
-/
def check_c1af9d7fab8a_48 : Rule := ⟨.encourage, "", none, "具有学前教育、保育、卫生保健等专业背景的人员参与家庭科学育儿指导服务工作"⟩
theorem rule_c1af9d7fab8a_48 (e : Evidence) (c : Claim) :
    review check_c1af9d7fab8a_48 e c = .matchesText ↔ applies check_c1af9d7fab8a_48 e c :=
  matches_iff check_c1af9d7fab8a_48 e c
example : tests check_c1af9d7fab8a_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十二条（节选）　鼓励和支持托育机构为家庭经济困难儿童减免托育费用。
鼓励与支持事项
-/
def check_c1af9d7fab8a_52 : Rule := ⟨.both, "", none, "托育机构为家庭经济困难儿童减免托育费用"⟩
theorem rule_c1af9d7fab8a_52 (e : Evidence) (c : Claim) :
    review check_c1af9d7fab8a_52 e c = .matchesText ↔ applies check_c1af9d7fab8a_52 e c :=
  matches_iff check_c1af9d7fab8a_52 e c
example : tests check_c1af9d7fab8a_52 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第二十八条（节选）　本市支持中介服务机构依法开展安全生产评价、检测、检验、监理、培训等社会化服务。
支持事项
-/
def check_52431c4bad2c_28 : Rule := ⟨.support, "本市", none, "中介服务机构依法开展安全生产评价、检测、检验、监理、培训等社会化服务"⟩
theorem rule_52431c4bad2c_28 (e : Evidence) (c : Claim) :
    review check_52431c4bad2c_28 e c = .matchesText ↔ applies check_52431c4bad2c_28 e c :=
  matches_iff check_52431c4bad2c_28 e c
example : tests check_52431c4bad2c_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十二条（节选）　鼓励大型企业集团、连锁经营企业制定、实施、推广严于国家标准、行业标准的安全生产企业标准。
鼓励事项
-/
def check_52431c4bad2c_32 : Rule := ⟨.encourage, "", none, "大型企业集团、连锁经营企业制定、实施、推广严于国家标准、行业标准的安全生产企业标准"⟩
theorem rule_52431c4bad2c_32 (e : Evidence) (c : Claim) :
    review check_52431c4bad2c_32 e c = .matchesText ↔ applies check_52431c4bad2c_32 e c :=
  matches_iff check_52431c4bad2c_32 e c
example : tests check_52431c4bad2c_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第五十九条（节选）　鼓励使用灵活用工人员的生产经营单位为其提供购置相关保险等保障措施。
鼓励事项
-/
def check_52431c4bad2c_59 : Rule := ⟨.encourage, "", none, "使用灵活用工人员的生产经营单位为其提供购置相关保险等保障措施"⟩
theorem rule_52431c4bad2c_59 (e : Evidence) (c : Claim) :
    review check_52431c4bad2c_59 e c = .matchesText ↔ applies check_52431c4bad2c_59 e c :=
  matches_iff check_52431c4bad2c_59 e c
example : tests check_52431c4bad2c_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第三十五条（节选）　本市鼓励中心城区学校校长、教师到农村学校支援义务教育工作。
鼓励事项
-/
def check_3cfef4b3db1f_35 : Rule := ⟨.encourage, "本市", none, "中心城区学校校长、教师到农村学校支援义务教育工作"⟩
theorem rule_3cfef4b3db1f_35 (e : Evidence) (c : Claim) :
    review check_3cfef4b3db1f_35 e c = .matchesText ↔ applies check_3cfef4b3db1f_35 e c :=
  matches_iff check_3cfef4b3db1f_35 e c
example : tests check_3cfef4b3db1f_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第六条（节选）　鼓励同业或者产业密切关联的农民专业合作社在自愿前提下开展合作与联合。
鼓励事项
-/
def check_e04cbaf9dbe2_6 : Rule := ⟨.encourage, "", none, "同业或者产业密切关联的农民专业合作社在自愿前提下开展合作与联合"⟩
theorem rule_e04cbaf9dbe2_6 (e : Evidence) (c : Claim) :
    review check_e04cbaf9dbe2_6 e c = .matchesText ↔ applies check_e04cbaf9dbe2_6 e c :=
  matches_iff check_e04cbaf9dbe2_6 e c
example : tests check_e04cbaf9dbe2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十八条（节选）　鼓励农业科技人员和大中专毕业生到农民专业合作社工作。
鼓励事项
-/
def check_e04cbaf9dbe2_28 : Rule := ⟨.encourage, "", none, "农业科技人员和大中专毕业生到农民专业合作社工作"⟩
theorem rule_e04cbaf9dbe2_28 (e : Evidence) (c : Claim) :
    review check_e04cbaf9dbe2_28 e c = .matchesText ↔ applies check_e04cbaf9dbe2_28 e c :=
  matches_iff check_e04cbaf9dbe2_28 e c
example : tests check_e04cbaf9dbe2_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十四条（节选）　鼓励保险机构开展符合农民专业合作社产业升级发展需求的综合保险服务。
鼓励事项
-/
def check_e04cbaf9dbe2_34 : Rule := ⟨.encourage, "", none, "保险机构开展符合农民专业合作社产业升级发展需求的综合保险服务"⟩
theorem rule_e04cbaf9dbe2_34 (e : Evidence) (c : Claim) :
    review check_e04cbaf9dbe2_34 e c = .matchesText ↔ applies check_e04cbaf9dbe2_34 e c :=
  matches_iff check_e04cbaf9dbe2_34 e c
example : tests check_e04cbaf9dbe2_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第四十二条（节选）　支持和鼓励农民专业合作社根据专业特点设立联合会。
鼓励与支持事项
-/
def check_e04cbaf9dbe2_42 : Rule := ⟨.both, "", none, "农民专业合作社根据专业特点设立联合会"⟩
theorem rule_e04cbaf9dbe2_42 (e : Evidence) (c : Claim) :
    review check_e04cbaf9dbe2_42 e c = .matchesText ↔ applies check_e04cbaf9dbe2_42 e c :=
  matches_iff check_e04cbaf9dbe2_42 e c
example : tests check_e04cbaf9dbe2_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第三条（节选）　本市鼓励国家机关、企业、事业单位、社会团体、其他社会组织和公民参与国家通用语言文字的规范化、标准化建设。
鼓励事项
-/
def check_073535fbf1cb_3 : Rule := ⟨.encourage, "本市", none, "国家机关、企业、事业单位、社会团体、其他社会组织和公民参与国家通用语言文字的规范化、标准化建设"⟩
theorem rule_073535fbf1cb_3 (e : Evidence) (c : Claim) :
    review check_073535fbf1cb_3 e c = .matchesText ↔ applies check_073535fbf1cb_3 e c :=
  matches_iff check_073535fbf1cb_3 e c
example : tests check_073535fbf1cb_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十五条（节选）　鼓励土地使用权转让、出租等交易活动在土地交易平台进行。
鼓励事项
-/
def check_0a5e96b40015_25 : Rule := ⟨.encourage, "", none, "土地使用权转让、出租等交易活动在土地交易平台进行"⟩
theorem rule_0a5e96b40015_25 (e : Evidence) (c : Claim) :
    review check_0a5e96b40015_25 e c = .matchesText ↔ applies check_0a5e96b40015_25 e c :=
  matches_iff check_0a5e96b40015_25 e c
example : tests check_0a5e96b40015_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十五条（节选）　本市支持土地生态基底调查、土地资源可持续利用、国土空间优化开发等新技术、新工艺的研发、应用和示范推广。
支持事项
-/
def check_0a5e96b40015_35 : Rule := ⟨.support, "本市", none, "土地生态基底调查、土地资源可持续利用、国土空间优化开发等新技术、新工艺的研发、应用和示范推广"⟩
theorem rule_0a5e96b40015_35 (e : Evidence) (c : Claim) :
    review check_0a5e96b40015_35 e c = .matchesText ↔ applies check_0a5e96b40015_35 e c :=
  matches_iff check_0a5e96b40015_35 e c
example : tests check_0a5e96b40015_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十六条（节选）　本市鼓励社会资本通过自主投资、与政府合作和公益投入等模式参与土地整理、土地复垦、高标准农田建设、低效用地再开发等活动。
鼓励事项
-/
def check_0a5e96b40015_36 : Rule := ⟨.encourage, "本市", none, "社会资本通过自主投资、与政府合作和公益投入等模式参与土地整理、土地复垦、高标准农田建设、低效用地再开发等活动"⟩
theorem rule_0a5e96b40015_36 (e : Evidence) (c : Claim) :
    review check_0a5e96b40015_36 e c = .matchesText ↔ applies check_0a5e96b40015_36 e c :=
  matches_iff check_0a5e96b40015_36 e c
example : tests check_0a5e96b40015_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第十一条（节选）　本市鼓励各类慈善机构以及其他单位和个人对生活困难的归侨、侨眷给予扶助。
鼓励事项
-/
def check_ddbce27c6e02_11 : Rule := ⟨.encourage, "本市", none, "各类慈善机构以及其他单位和个人对生活困难的归侨、侨眷给予扶助"⟩
theorem rule_ddbce27c6e02_11 (e : Evidence) (c : Claim) :
    review check_ddbce27c6e02_11 e c = .matchesText ↔ applies check_ddbce27c6e02_11 e c :=
  matches_iff check_ddbce27c6e02_11 e c
example : tests check_ddbce27c6e02_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第三十四条（节选）　鼓励各级各类职业培训机构举办有助于残疾人就业的职业技能培训项目。
鼓励事项
-/
def check_017a46b6a220_34 : Rule := ⟨.encourage, "", none, "各级各类职业培训机构举办有助于残疾人就业的职业技能培训项目"⟩
theorem rule_017a46b6a220_34 (e : Evidence) (c : Claim) :
    review check_017a46b6a220_34 e c = .matchesText ↔ applies check_017a46b6a220_34 e c :=
  matches_iff check_017a46b6a220_34 e c
example : tests check_017a46b6a220_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第四十七条（节选）　鼓励和支持社会力量兴办残疾人康复、教育、托养、无障碍信息交流、心理咨询等服务机构或项目。
鼓励与支持事项
-/
def check_017a46b6a220_47 : Rule := ⟨.both, "", none, "社会力量兴办残疾人康复、教育、托养、无障碍信息交流、心理咨询等服务机构或项目"⟩
theorem rule_017a46b6a220_47 (e : Evidence) (c : Claim) :
    review check_017a46b6a220_47 e c = .matchesText ↔ applies check_017a46b6a220_47 e c :=
  matches_iff check_017a46b6a220_47 e c
example : tests check_017a46b6a220_47 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第九条（节选）　本市鼓励发展员工制家政服务机构。
鼓励事项
-/
def check_473182527b7b_9 : Rule := ⟨.encourage, "本市", none, "发展员工制家政服务机构"⟩
theorem rule_473182527b7b_9 (e : Evidence) (c : Claim) :
    review check_473182527b7b_9 e c = .matchesText ↔ applies check_473182527b7b_9 e c :=
  matches_iff check_473182527b7b_9 e c
example : tests check_473182527b7b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第十七条（节选）　鼓励直接与用户建立家政服务关系的家政服务人员使用合同示范文本。
鼓励事项
-/
def check_473182527b7b_17 : Rule := ⟨.encourage, "", none, "直接与用户建立家政服务关系的家政服务人员使用合同示范文本"⟩
theorem rule_473182527b7b_17 (e : Evidence) (c : Claim) :
    review check_473182527b7b_17 e c = .matchesText ↔ applies check_473182527b7b_17 e c :=
  matches_iff check_473182527b7b_17 e c
example : tests check_473182527b7b_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第二十条（节选）　鼓励直接与用户建立家政服务关系的家政服务人员将个人基本信息、从业经历等在家政服务管理平台上备案。
鼓励事项
-/
def check_473182527b7b_20 : Rule := ⟨.encourage, "", none, "直接与用户建立家政服务关系的家政服务人员将个人基本信息、从业经历等在家政服务管理平台上备案"⟩
theorem rule_473182527b7b_20 (e : Evidence) (c : Claim) :
    review check_473182527b7b_20 e c = .matchesText ↔ applies check_473182527b7b_20 e c :=
  matches_iff check_473182527b7b_20 e c
example : tests check_473182527b7b_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第二十九条（节选）　本市支持符合条件的家政服务机构发行社会领域产业专项债券。
支持事项
-/
def check_473182527b7b_29 : Rule := ⟨.support, "本市", some "符合条件的", "家政服务机构发行社会领域产业专项债券"⟩
theorem rule_473182527b7b_29 (e : Evidence) (c : Claim) :
    review check_473182527b7b_29 e c = .matchesText ↔ applies check_473182527b7b_29 e c :=
  matches_iff check_473182527b7b_29 e c
example : tests check_473182527b7b_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第三十九条（节选）　鼓励和支持经营性人力资源服务机构为本市引进海内外高层次和急需紧缺人才、提升就业质量提供专业化服务。
鼓励与支持事项
-/
def check_cec54cbf2876_39 : Rule := ⟨.both, "", none, "经营性人力资源服务机构为本市引进海内外高层次和急需紧缺人才、提升就业质量提供专业化服务"⟩
theorem rule_cec54cbf2876_39 (e : Evidence) (c : Claim) :
    review check_cec54cbf2876_39 e c = .matchesText ↔ applies check_cec54cbf2876_39 e c :=
  matches_iff check_cec54cbf2876_39 e c
example : tests check_cec54cbf2876_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十九条（节选）　鼓励灵活就业人员按照规定进行灵活就业登记。
鼓励事项
-/
def check_cec54cbf2876_69 : Rule := ⟨.encourage, "", none, "灵活就业人员按照规定进行灵活就业登记"⟩
theorem rule_cec54cbf2876_69 (e : Evidence) (c : Claim) :
    review check_cec54cbf2876_69 e c = .matchesText ↔ applies check_cec54cbf2876_69 e c :=
  matches_iff check_cec54cbf2876_69 e c
example : tests check_cec54cbf2876_69 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第六十二条（节选）　本市鼓励通过各种方式实行市容环境卫生自我管理。
鼓励事项
-/
def check_99d08ad3a950_62 : Rule := ⟨.encourage, "本市", none, "通过各种方式实行市容环境卫生自我管理"⟩
theorem rule_99d08ad3a950_62 (e : Evidence) (c : Claim) :
    review check_99d08ad3a950_62 e c = .matchesText ↔ applies check_99d08ad3a950_62 e c :=
  matches_iff check_99d08ad3a950_62 e c
example : tests check_99d08ad3a950_62 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第八条（节选）　鼓励市民参加科学、文明、健康的体育健身活动。
鼓励事项
-/
def check_35b03af98b37_8 : Rule := ⟨.encourage, "", none, "市民参加科学、文明、健康的体育健身活动"⟩
theorem rule_35b03af98b37_8 (e : Evidence) (c : Claim) :
    review check_35b03af98b37_8 e c = .matchesText ↔ applies check_35b03af98b37_8 e c :=
  matches_iff check_35b03af98b37_8 e c
example : tests check_35b03af98b37_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第十四条（节选）　鼓励社区体育组织、基层群众性健身团队以及其他社会组织开展市民体育健身活动。
鼓励事项
-/
def check_35b03af98b37_14 : Rule := ⟨.encourage, "", none, "社区体育组织、基层群众性健身团队以及其他社会组织开展市民体育健身活动"⟩
theorem rule_35b03af98b37_14 (e : Evidence) (c : Claim) :
    review check_35b03af98b37_14 e c = .matchesText ↔ applies check_35b03af98b37_14 e c :=
  matches_iff check_35b03af98b37_14 e c
example : tests check_35b03af98b37_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第二十条（节选）　鼓励企业事业单位向市民开放体育健身设施。
鼓励事项
-/
def check_35b03af98b37_20 : Rule := ⟨.encourage, "", none, "企业事业单位向市民开放体育健身设施"⟩
theorem rule_35b03af98b37_20 (e : Evidence) (c : Claim) :
    review check_35b03af98b37_20 e c = .matchesText ↔ applies check_35b03af98b37_20 e c :=
  matches_iff check_35b03af98b37_20 e c
example : tests check_35b03af98b37_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第三十四条（节选）　鼓励企业事业单位、社会团体、其他组织和个人向市民体育健身事业捐赠财产、提供赞助。
鼓励事项
-/
def check_35b03af98b37_34 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体、其他组织和个人向市民体育健身事业捐赠财产、提供赞助"⟩
theorem rule_35b03af98b37_34 (e : Evidence) (c : Claim) :
    review check_35b03af98b37_34 e c = .matchesText ↔ applies check_35b03af98b37_34 e c :=
  matches_iff check_35b03af98b37_34 e c
example : tests check_35b03af98b37_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第三十五条（节选）　鼓励市民体育健身活动组织者和健身场所管理者依法投保有关责任保险。
鼓励事项
-/
def check_35b03af98b37_35 : Rule := ⟨.encourage, "", none, "市民体育健身活动组织者和健身场所管理者依法投保有关责任保险"⟩
theorem rule_35b03af98b37_35 (e : Evidence) (c : Claim) :
    review check_35b03af98b37_35 e c = .matchesText ↔ applies check_35b03af98b37_35 e c :=
  matches_iff check_35b03af98b37_35 e c
example : tests check_35b03af98b37_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第二十一条（节选）　鼓励使用市建设行政管理部门等相关行政管理部门制定的招标示范文本。
鼓励事项
-/
def check_0520e5e1d2ae_21 : Rule := ⟨.encourage, "", none, "使用市建设行政管理部门等相关行政管理部门制定的招标示范文本"⟩
theorem rule_0520e5e1d2ae_21 (e : Evidence) (c : Claim) :
    review check_0520e5e1d2ae_21 e c = .matchesText ↔ applies check_0520e5e1d2ae_21 e c :=
  matches_iff check_0520e5e1d2ae_21 e c
example : tests check_0520e5e1d2ae_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第十三条（节选）　本市鼓励发展和推广应用节约土地、节约能源、科技含量高以及有利于环境保护的新型建设工程材料。
鼓励事项
-/
def check_c911e051243c_13 : Rule := ⟨.encourage, "本市", none, "发展和推广应用节约土地、节约能源、科技含量高以及有利于环境保护的新型建设工程材料"⟩
theorem rule_c911e051243c_13 (e : Evidence) (c : Claim) :
    review check_c911e051243c_13 e c = .matchesText ↔ applies check_c911e051243c_13 e c :=
  matches_iff check_c911e051243c_13 e c
example : tests check_c911e051243c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第五条（节选）　本市鼓励为老年人、未成年人、残疾人、失业人员等有困难需要帮助的社会群体和个人提供志愿服务；
鼓励事项
-/
def check_bfa4b7a34e12_5 : Rule := ⟨.encourage, "本市", none, "为老年人、未成年人、残疾人、失业人员等有困难需要帮助的社会群体和个人提供志愿服务"⟩
theorem rule_bfa4b7a34e12_5 (e : Evidence) (c : Claim) :
    review check_bfa4b7a34e12_5 e c = .matchesText ↔ applies check_bfa4b7a34e12_5 e c :=
  matches_iff check_bfa4b7a34e12_5 e c
example : tests check_bfa4b7a34e12_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第三十条（节选）　鼓励国家机关、社会团体、企业事业单位和其他组织、公共服务机构等根据自身能力和实际情况为有良好志愿服务记录的志愿者提供优待。
鼓励事项
-/
def check_bfa4b7a34e12_30 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企业事业单位和其他组织、公共服务机构等根据自身能力和实际情况为有良好志愿服务记录的志愿者提供优待"⟩
theorem rule_bfa4b7a34e12_30 (e : Evidence) (c : Claim) :
    review check_bfa4b7a34e12_30 e c = .matchesText ↔ applies check_bfa4b7a34e12_30 e c :=
  matches_iff check_bfa4b7a34e12_30 e c
example : tests check_bfa4b7a34e12_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十二条（节选）　鼓励慈善组织和信托公司共同担任受托人。
鼓励事项
-/
def check_c72788648042_32 : Rule := ⟨.encourage, "", none, "慈善组织和信托公司共同担任受托人"⟩
theorem rule_c72788648042_32 (e : Evidence) (c : Claim) :
    review check_c72788648042_32 e c = .matchesText ↔ applies check_c72788648042_32 e c :=
  matches_iff check_c72788648042_32 e c
example : tests check_c72788648042_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十八条（节选）　鼓励社会力量运营慈善超市。
鼓励事项
-/
def check_c72788648042_38 : Rule := ⟨.encourage, "", none, "社会力量运营慈善超市"⟩
theorem rule_c72788648042_38 (e : Evidence) (c : Claim) :
    review check_c72788648042_38 e c = .matchesText ↔ applies check_c72788648042_38 e c :=
  matches_iff check_c72788648042_38 e c
example : tests check_c72788648042_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第六十二条（节选）　鼓励国家机关、企业事业单位和其他组织为开展慈善活动提供场所和其他便利条件。
鼓励事项
-/
def check_c72788648042_62 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织为开展慈善活动提供场所和其他便利条件"⟩
theorem rule_c72788648042_62 (e : Evidence) (c : Claim) :
    review check_c72788648042_62 e c = .matchesText ↔ applies check_c72788648042_62 e c :=
  matches_iff check_c72788648042_62 e c
example : tests check_c72788648042_62 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第十三条（节选）　鼓励设立各类技术交易服务机构。
鼓励事项
-/
def check_2c0142faf49a_13 : Rule := ⟨.encourage, "", none, "设立各类技术交易服务机构"⟩
theorem rule_2c0142faf49a_13 (e : Evidence) (c : Claim) :
    review check_2c0142faf49a_13 e c = .matchesText ↔ applies check_2c0142faf49a_13 e c :=
  matches_iff check_2c0142faf49a_13 e c
example : tests check_2c0142faf49a_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第十五条（节选）　鼓励本市仲裁机构提供商事争议解决、法律风险防范的公益性咨询服务。
鼓励事项
-/
def check_901fbde0c448_15 : Rule := ⟨.encourage, "", none, "本市仲裁机构提供商事争议解决、法律风险防范的公益性咨询服务"⟩
theorem rule_901fbde0c448_15 (e : Evidence) (c : Claim) :
    review check_901fbde0c448_15 e c = .matchesText ↔ applies check_901fbde0c448_15 e c :=
  matches_iff check_901fbde0c448_15 e c
example : tests check_901fbde0c448_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第三十四条（节选）　鼓励行业主管部门和行业组织在合同示范文本中将仲裁列为争议解决方式。
鼓励事项
-/
def check_901fbde0c448_34 : Rule := ⟨.encourage, "", none, "行业主管部门和行业组织在合同示范文本中将仲裁列为争议解决方式"⟩
theorem rule_901fbde0c448_34 (e : Evidence) (c : Claim) :
    review check_901fbde0c448_34 e c = .matchesText ↔ applies check_901fbde0c448_34 e c :=
  matches_iff check_901fbde0c448_34 e c
example : tests check_901fbde0c448_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十八条（节选）　支持建立以本市为总部、全球主要航运企业及航运机构参加的国际航运组织。
支持事项
-/
def check_508530a13f21_28 : Rule := ⟨.support, "", none, "建立以本市为总部、全球主要航运企业及航运机构参加的国际航运组织"⟩
theorem rule_508530a13f21_28 (e : Evidence) (c : Claim) :
    review check_508530a13f21_28 e c = .matchesText ↔ applies check_508530a13f21_28 e c :=
  matches_iff check_508530a13f21_28 e c
example : tests check_508530a13f21_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十八条（节选）　鼓励第三方信用服务机构提供信用评价评级、信用管理咨询等服务。
鼓励事项
-/
def check_508530a13f21_38 : Rule := ⟨.encourage, "", none, "第三方信用服务机构提供信用评价评级、信用管理咨询等服务"⟩
theorem rule_508530a13f21_38 (e : Evidence) (c : Claim) :
    review check_508530a13f21_38 e c = .matchesText ↔ applies check_508530a13f21_38 e c :=
  matches_iff check_508530a13f21_38 e c
example : tests check_508530a13f21_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十八条（节选）　鼓励国内外数字贸易企业在本市设立总部或者区域总部。
鼓励事项
-/
def check_3fad0a1087d9_28 : Rule := ⟨.encourage, "", none, "国内外数字贸易企业在本市设立总部或者区域总部"⟩
theorem rule_3fad0a1087d9_28 (e : Evidence) (c : Claim) :
    review check_3fad0a1087d9_28 e c = .matchesText ↔ applies check_3fad0a1087d9_28 e c :=
  matches_iff check_3fad0a1087d9_28 e c
example : tests check_3fad0a1087d9_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第十二条（节选）　本市鼓励金融基础设施运营机构、金融机构、地方金融组织、行业组织、金融教育研究机构、金融相关智库等开展国际合作交流。
鼓励事项
-/
def check_7d11432b70f0_12 : Rule := ⟨.encourage, "本市", none, "金融基础设施运营机构、金融机构、地方金融组织、行业组织、金融教育研究机构、金融相关智库等开展国际合作交流"⟩
theorem rule_7d11432b70f0_12 (e : Evidence) (c : Claim) :
    review check_7d11432b70f0_12 e c = .matchesText ↔ applies check_7d11432b70f0_12 e c :=
  matches_iff check_7d11432b70f0_12 e c
example : tests check_7d11432b70f0_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第二十三条（节选）　支持商业银行等在本市设立专营托管机构。
支持事项
-/
def check_7d11432b70f0_23 : Rule := ⟨.support, "", none, "商业银行等在本市设立专营托管机构"⟩
theorem rule_7d11432b70f0_23 (e : Evidence) (c : Claim) :
    review check_7d11432b70f0_23 e c = .matchesText ↔ applies check_7d11432b70f0_23 e c :=
  matches_iff check_7d11432b70f0_23 e c
example : tests check_7d11432b70f0_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三十条（节选）　支持科技企业在境内外多层次资本市场挂牌上市、发行债券、并购重组、再融资等。
支持事项
-/
def check_7d11432b70f0_30 : Rule := ⟨.support, "", none, "科技企业在境内外多层次资本市场挂牌上市、发行债券、并购重组、再融资等"⟩
theorem rule_7d11432b70f0_30 (e : Evidence) (c : Claim) :
    review check_7d11432b70f0_30 e c = .matchesText ↔ applies check_7d11432b70f0_30 e c :=
  matches_iff check_7d11432b70f0_30 e c
example : tests check_7d11432b70f0_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三十一条（节选）　支持建设天使投资专业化服务平台。
支持事项
-/
def check_7d11432b70f0_31 : Rule := ⟨.support, "", none, "建设天使投资专业化服务平台"⟩
theorem rule_7d11432b70f0_31 (e : Evidence) (c : Claim) :
    review check_7d11432b70f0_31 e c = .matchesText ↔ applies check_7d11432b70f0_31 e c :=
  matches_iff check_7d11432b70f0_31 e c
example : tests check_7d11432b70f0_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三十三条（节选）　鼓励保险机构为投保企业提供环境风险减量服务。
鼓励事项
-/
def check_7d11432b70f0_33 : Rule := ⟨.encourage, "", none, "保险机构为投保企业提供环境风险减量服务"⟩
theorem rule_7d11432b70f0_33 (e : Evidence) (c : Claim) :
    review check_7d11432b70f0_33 e c = .matchesText ↔ applies check_7d11432b70f0_33 e c :=
  matches_iff check_7d11432b70f0_33 e c
example : tests check_7d11432b70f0_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三十九条（节选）　支持高等院校、金融机构、金融科技企业、行业组织等联合搭建创新研发平台。
支持事项
-/
def check_7d11432b70f0_39 : Rule := ⟨.support, "", none, "高等院校、金融机构、金融科技企业、行业组织等联合搭建创新研发平台"⟩
theorem rule_7d11432b70f0_39 (e : Evidence) (c : Claim) :
    review check_7d11432b70f0_39 e c = .matchesText ↔ applies check_7d11432b70f0_39 e c :=
  matches_iff check_7d11432b70f0_39 e c
example : tests check_7d11432b70f0_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第五十四条（节选）　本市鼓励金融机构以及相关单位从境内外引进各类高层次、紧缺金融人才。
鼓励事项
-/
def check_7d11432b70f0_54 : Rule := ⟨.encourage, "本市", none, "金融机构以及相关单位从境内外引进各类高层次、紧缺金融人才"⟩
theorem rule_7d11432b70f0_54 (e : Evidence) (c : Claim) :
    review check_7d11432b70f0_54 e c = .matchesText ↔ applies check_7d11432b70f0_54 e c :=
  matches_iff check_7d11432b70f0_54 e c
example : tests check_7d11432b70f0_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十四条（节选）　本市支持投资主体多元化、运行机制市场化、管理机制现代化的新型研发机构发展。
支持事项
-/
def check_4201e9beaee2_14 : Rule := ⟨.support, "本市", none, "投资主体多元化、运行机制市场化、管理机制现代化的新型研发机构发展"⟩
theorem rule_4201e9beaee2_14 (e : Evidence) (c : Claim) :
    review check_4201e9beaee2_14 e c = .matchesText ↔ applies check_4201e9beaee2_14 e c :=
  matches_iff check_4201e9beaee2_14 e c
example : tests check_4201e9beaee2_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十五条（节选）　鼓励老旧商业设施、闲置楼宇、存量工业房产转型为创新创业载体。
鼓励事项
-/
def check_4201e9beaee2_15 : Rule := ⟨.encourage, "", none, "老旧商业设施、闲置楼宇、存量工业房产转型为创新创业载体"⟩
theorem rule_4201e9beaee2_15 (e : Evidence) (c : Claim) :
    review check_4201e9beaee2_15 e c = .matchesText ↔ applies check_4201e9beaee2_15 e c :=
  matches_iff check_4201e9beaee2_15 e c
example : tests check_4201e9beaee2_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
