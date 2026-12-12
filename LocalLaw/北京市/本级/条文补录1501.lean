import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十九条（节选）　鼓励示范区内的企业自行或者联合高等院校、科研院所在境内外设立研发机构和成果转化中心。
鼓励事项
-/
def check_735b9808b856_19 : Rule := ⟨.encourage, "", none, "示范区内的企业自行或者联合高等院校、科研院所在境内外设立研发机构和成果转化中心"⟩
theorem rule_735b9808b856_19 (e : Evidence) (c : Claim) :
    review check_735b9808b856_19 e c = .matchesText ↔ applies check_735b9808b856_19 e c :=
  matches_iff check_735b9808b856_19 e c
example : tests check_735b9808b856_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十五条（节选）　鼓励示范区内的企业、高等院校、科研院所依法转让科技成果。
鼓励事项
-/
def check_735b9808b856_25 : Rule := ⟨.encourage, "", none, "示范区内的企业、高等院校、科研院所依法转让科技成果"⟩
theorem rule_735b9808b856_25 (e : Evidence) (c : Claim) :
    review check_735b9808b856_25 e c = .matchesText ↔ applies check_735b9808b856_25 e c :=
  matches_iff check_735b9808b856_25 e c
example : tests check_735b9808b856_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十九条（节选）　支持企业、高等院校、科研院所的负责人举荐人才在示范区承担重大科技创新和产业化项目。
支持事项
-/
def check_735b9808b856_39 : Rule := ⟨.support, "", none, "企业、高等院校、科研院所的负责人举荐人才在示范区承担重大科技创新和产业化项目"⟩
theorem rule_735b9808b856_39 (e : Evidence) (c : Claim) :
    review check_735b9808b856_39 e c = .matchesText ↔ applies check_735b9808b856_39 e c :=
  matches_iff check_735b9808b856_39 e c
example : tests check_735b9808b856_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四十四条（节选）　支持商业银行、担保机构、保险机构和小额贷款机构开展针对示范区内企业的知识产权质押、信用贷款等业务。
支持事项
-/
def check_735b9808b856_44 : Rule := ⟨.support, "", none, "商业银行、担保机构、保险机构和小额贷款机构开展针对示范区内企业的知识产权质押、信用贷款等业务"⟩
theorem rule_735b9808b856_44 (e : Evidence) (c : Claim) :
    review check_735b9808b856_44 e c = .matchesText ↔ applies check_735b9808b856_44 e c :=
  matches_iff check_735b9808b856_44 e c
example : tests check_735b9808b856_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四十七条（节选）　支持示范区内的企业购买产品研发责任保险、关键研发设备保险、营业中断保险、信用保险、高管人员和关键研发人员团体健康保险、意外保险、补充医疗保险和补充商业养老保险等保险服务。
支持事项
-/
def check_735b9808b856_47 : Rule := ⟨.support, "", none, "示范区内的企业购买产品研发责任保险、关键研发设备保险、营业中断保险、信用保险、高管人员和关键研发人员团体健康保险、意外保险、补充医疗保险和补充商业养老保险等保险服务"⟩
theorem rule_735b9808b856_47 (e : Evidence) (c : Claim) :
    review check_735b9808b856_47 e c = .matchesText ↔ applies check_735b9808b856_47 e c :=
  matches_iff check_735b9808b856_47 e c
example : tests check_735b9808b856_47 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五十九条（节选）　鼓励商业银行、担保机构、小额贷款机构在融资服务中使用企业信用报告。
鼓励事项
-/
def check_735b9808b856_59 : Rule := ⟨.encourage, "", none, "商业银行、担保机构、小额贷款机构在融资服务中使用企业信用报告"⟩
theorem rule_735b9808b856_59 (e : Evidence) (c : Claim) :
    review check_735b9808b856_59 e c = .matchesText ↔ applies check_735b9808b856_59 e c :=
  matches_iff check_735b9808b856_59 e c
example : tests check_735b9808b856_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第六十二条（节选）　市人民政府支持产学研用创新体系建设、科技成果研发、转化和股权激励、科技金融改革、科技经费改革、新型产业组织参与国家重大科技项目、政府采购、工商管理、社会组织管理等体制机制创新的政策和措施在核心区先行先试。
支持事项
-/
def check_735b9808b856_62 : Rule := ⟨.support, "市人民政府", none, "产学研用创新体系建设、科技成果研发、转化和股权激励、科技金融改革、科技经费改革、新型产业组织参与国家重大科技项目、政府采购、工商管理、社会组织管理等体制机制创新的政策和措施在核心区先行先试"⟩
theorem rule_735b9808b856_62 (e : Evidence) (c : Claim) :
    review check_735b9808b856_62 e c = .matchesText ↔ applies check_735b9808b856_62 e c :=
  matches_iff check_735b9808b856_62 e c
example : tests check_735b9808b856_62 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十一条（节选）　支持学校开展与历史文化名城保护相关的实践教育活动。
支持事项
-/
def check_dfbd274d6aa0_11 : Rule := ⟨.support, "", none, "学校开展与历史文化名城保护相关的实践教育活动"⟩
theorem rule_dfbd274d6aa0_11 (e : Evidence) (c : Claim) :
    review check_dfbd274d6aa0_11 e c = .matchesText ↔ applies check_dfbd274d6aa0_11 e c :=
  matches_iff check_dfbd274d6aa0_11 e c
example : tests check_dfbd274d6aa0_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五十八条（节选）　本市鼓励和支持历史建筑、历史文化街区、名镇、名村和传统村落等北京历史文化名城保护对象的合理利用和有序开放。
鼓励与支持事项
-/
def check_dfbd274d6aa0_58 : Rule := ⟨.both, "本市", none, "历史建筑、历史文化街区、名镇、名村和传统村落等北京历史文化名城保护对象的合理利用和有序开放"⟩
theorem rule_dfbd274d6aa0_58 (e : Evidence) (c : Claim) :
    review check_dfbd274d6aa0_58 e c = .matchesText ↔ applies check_dfbd274d6aa0_58 e c :=
  matches_iff check_dfbd274d6aa0_58 e c
example : tests check_dfbd274d6aa0_58 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十七条（节选）　鼓励当地居民、村民参与历史文化街区、名镇、名村、传统村落和历史建筑的保护利用。
鼓励事项
-/
def check_dfbd274d6aa0_67 : Rule := ⟨.encourage, "", none, "当地居民、村民参与历史文化街区、名镇、名村、传统村落和历史建筑的保护利用"⟩
theorem rule_dfbd274d6aa0_67 (e : Evidence) (c : Claim) :
    review check_dfbd274d6aa0_67 e c = .matchesText ↔ applies check_dfbd274d6aa0_67 e c :=
  matches_iff check_dfbd274d6aa0_67 e c
example : tests check_dfbd274d6aa0_67 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十八条（节选）　鼓励老字号原址、原貌保护。
鼓励事项
-/
def check_dfbd274d6aa0_68 : Rule := ⟨.encourage, "", none, "老字号原址、原貌保护"⟩
theorem rule_dfbd274d6aa0_68 (e : Evidence) (c : Claim) :
    review check_dfbd274d6aa0_68 e c = .matchesText ↔ applies check_dfbd274d6aa0_68 e c :=
  matches_iff check_dfbd274d6aa0_68 e c
example : tests check_dfbd274d6aa0_68 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第八条（节选）　本市支持设立北京仲裁协会。
支持事项
-/
def check_fa5052356a3c_8 : Rule := ⟨.support, "本市", none, "设立北京仲裁协会"⟩
theorem rule_fa5052356a3c_8 (e : Evidence) (c : Claim) :
    review check_fa5052356a3c_8 e c = .matchesText ↔ applies check_fa5052356a3c_8 e c :=
  matches_iff check_fa5052356a3c_8 e c
example : tests check_fa5052356a3c_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第二十八条（节选）　本市支持金融机构为在京仲裁机构、境外仲裁业务机构、仲裁员及其他仲裁从业人员开展仲裁活动提供方便快捷的用汇服务。
支持事项
-/
def check_fa5052356a3c_28 : Rule := ⟨.support, "本市", none, "金融机构为在京仲裁机构、境外仲裁业务机构、仲裁员及其他仲裁从业人员开展仲裁活动提供方便快捷的用汇服务"⟩
theorem rule_fa5052356a3c_28 (e : Evidence) (c : Claim) :
    review check_fa5052356a3c_28 e c = .matchesText ↔ applies check_fa5052356a3c_28 e c :=
  matches_iff check_fa5052356a3c_28 e c
example : tests check_fa5052356a3c_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第三十二条（节选）　本市鼓励行业主管部门、行业协会、商会等在合同示范文本中将仲裁列为争议解决方式。
鼓励事项
-/
def check_fa5052356a3c_32 : Rule := ⟨.encourage, "本市", none, "行业主管部门、行业协会、商会等在合同示范文本中将仲裁列为争议解决方式"⟩
theorem rule_fa5052356a3c_32 (e : Evidence) (c : Claim) :
    review check_fa5052356a3c_32 e c = .matchesText ↔ applies check_fa5052356a3c_32 e c :=
  matches_iff check_fa5052356a3c_32 e c
example : tests check_fa5052356a3c_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第十二条（节选）　鼓励国内外组织或者个人在京依法发起设立科学技术奖项。
鼓励事项
-/
def check_a06ed38236a5_12 : Rule := ⟨.encourage, "", none, "国内外组织或者个人在京依法发起设立科学技术奖项"⟩
theorem rule_a06ed38236a5_12 (e : Evidence) (c : Claim) :
    review check_a06ed38236a5_12 e c = .matchesText ↔ applies check_a06ed38236a5_12 e c :=
  matches_iff check_a06ed38236a5_12 e c
example : tests check_a06ed38236a5_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第二十一条（节选）　支持依法利用集体建设用地发展科技创新产业。
支持事项
-/
def check_a06ed38236a5_21 : Rule := ⟨.support, "", none, "依法利用集体建设用地发展科技创新产业"⟩
theorem rule_a06ed38236a5_21 (e : Evidence) (c : Claim) :
    review check_a06ed38236a5_21 e c = .matchesText ↔ applies check_a06ed38236a5_21 e c :=
  matches_iff check_a06ed38236a5_21 e c
example : tests check_a06ed38236a5_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十四条（节选）　支持符合条件的科技企业在境内外多层次资本市场开展上市挂牌、发行债券、并购重组、再融资等活动。
支持事项
-/
def check_a06ed38236a5_54 : Rule := ⟨.support, "", some "符合条件的", "科技企业在境内外多层次资本市场开展上市挂牌、发行债券、并购重组、再融资等活动"⟩
theorem rule_a06ed38236a5_54 (e : Evidence) (c : Claim) :
    review check_a06ed38236a5_54 e c = .matchesText ↔ applies check_a06ed38236a5_54 e c :=
  matches_iff check_a06ed38236a5_54 e c
example : tests check_a06ed38236a5_54 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第七十一条（节选）　支持国际科技组织在京设立代表机构。
支持事项
-/
def check_a06ed38236a5_71 : Rule := ⟨.support, "", none, "国际科技组织在京设立代表机构"⟩
theorem rule_a06ed38236a5_71 (e : Evidence) (c : Claim) :
    review check_a06ed38236a5_71 e c = .matchesText ↔ applies check_a06ed38236a5_71 e c :=
  matches_iff check_a06ed38236a5_71 e c
example : tests check_a06ed38236a5_71 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十二条（节选）　支持建设国际化绿色发展交流合作平台；
支持事项
-/
def check_a6bfe7439702_42 : Rule := ⟨.support, "", none, "建设国际化绿色发展交流合作平台"⟩
theorem rule_a6bfe7439702_42 (e : Evidence) (c : Claim) :
    review check_a6bfe7439702_42 e c = .matchesText ↔ applies check_a6bfe7439702_42 e c :=
  matches_iff check_a6bfe7439702_42 e c
example : tests check_a6bfe7439702_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第十四条（节选）　鼓励社会组织和个人资助继续教育事业。
鼓励事项
-/
def check_fb856ee4d24c_14 : Rule := ⟨.encourage, "", none, "社会组织和个人资助继续教育事业"⟩
theorem rule_fb856ee4d24c_14 (e : Evidence) (c : Claim) :
    review check_fb856ee4d24c_14 e c = .matchesText ↔ applies check_fb856ee4d24c_14 e c :=
  matches_iff check_fb856ee4d24c_14 e c
example : tests check_fb856ee4d24c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三十四条（节选）　本市鼓励企业将自主研究开发的专利产品、技术参与政府采购活动。
鼓励事项
-/
def check_a8bf81800eda_34 : Rule := ⟨.encourage, "本市", none, "企业将自主研究开发的专利产品、技术参与政府采购活动"⟩
theorem rule_a8bf81800eda_34 (e : Evidence) (c : Claim) :
    review check_a8bf81800eda_34 e c = .matchesText ↔ applies check_a8bf81800eda_34 e c :=
  matches_iff check_a8bf81800eda_34 e c
example : tests check_a8bf81800eda_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十二条（节选）　本市鼓励社会力量举办中医医疗机构。
鼓励事项
-/
def check_45fd5cbb52ca_12 : Rule := ⟨.encourage, "本市", none, "社会力量举办中医医疗机构"⟩
theorem rule_45fd5cbb52ca_12 (e : Evidence) (c : Claim) :
    review check_45fd5cbb52ca_12 e c = .matchesText ↔ applies check_45fd5cbb52ca_12 e c :=
  matches_iff check_45fd5cbb52ca_12 e c
example : tests check_45fd5cbb52ca_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十八条（节选）　支持基层医疗卫生机构开展中医健康咨询评估、干预调理、随访管理等治未病服务。
支持事项
-/
def check_45fd5cbb52ca_18 : Rule := ⟨.support, "", none, "基层医疗卫生机构开展中医健康咨询评估、干预调理、随访管理等治未病服务"⟩
theorem rule_45fd5cbb52ca_18 (e : Evidence) (c : Claim) :
    review check_45fd5cbb52ca_18 e c = .matchesText ↔ applies check_45fd5cbb52ca_18 e c :=
  matches_iff check_45fd5cbb52ca_18 e c
example : tests check_45fd5cbb52ca_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第五十二条（节选）　本市鼓励旅游业经营者开发中医药健康旅游路线、旅游项目和旅游产品。
鼓励事项
-/
def check_45fd5cbb52ca_52 : Rule := ⟨.encourage, "本市", none, "旅游业经营者开发中医药健康旅游路线、旅游项目和旅游产品"⟩
theorem rule_45fd5cbb52ca_52 (e : Evidence) (c : Claim) :
    review check_45fd5cbb52ca_52 e c = .matchesText ↔ applies check_45fd5cbb52ca_52 e c :=
  matches_iff check_45fd5cbb52ca_52 e c
example : tests check_45fd5cbb52ca_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第五十五条（节选）　支持参与中医药国际标准的研究与制定；
支持事项
-/
def check_45fd5cbb52ca_55 : Rule := ⟨.support, "", none, "参与中医药国际标准的研究与制定"⟩
theorem rule_45fd5cbb52ca_55 (e : Evidence) (c : Claim) :
    review check_45fd5cbb52ca_55 e c = .matchesText ↔ applies check_45fd5cbb52ca_55 e c :=
  matches_iff check_45fd5cbb52ca_55 e c
example : tests check_45fd5cbb52ca_55 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十条（节选）　鼓励机关、企事业单位选派优秀人才到村级组织任职。
鼓励事项
-/
def check_9233738b5baf_30 : Rule := ⟨.encourage, "", none, "机关、企事业单位选派优秀人才到村级组织任职"⟩
theorem rule_9233738b5baf_30 (e : Evidence) (c : Claim) :
    review check_9233738b5baf_30 e c = .matchesText ↔ applies check_9233738b5baf_30 e c :=
  matches_iff check_9233738b5baf_30 e c
example : tests check_9233738b5baf_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第二十五条（节选）　鼓励出租人和承租人投保租赁住房财产保险和人身意外保险。
鼓励事项
-/
def check_22d355d9b812_25 : Rule := ⟨.encourage, "", none, "出租人和承租人投保租赁住房财产保险和人身意外保险"⟩
theorem rule_22d355d9b812_25 (e : Evidence) (c : Claim) :
    review check_22d355d9b812_25 e c = .matchesText ↔ applies check_22d355d9b812_25 e c :=
  matches_iff check_22d355d9b812_25 e c
example : tests check_22d355d9b812_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五十三条（节选）　鼓励互联网信息平台与市住房和城乡建设部门建立开放数据接口等形式的自动化信息报送机制。
鼓励事项
-/
def check_22d355d9b812_53 : Rule := ⟨.encourage, "", none, "互联网信息平台与市住房和城乡建设部门建立开放数据接口等形式的自动化信息报送机制"⟩
theorem rule_22d355d9b812_53 (e : Evidence) (c : Claim) :
    review check_22d355d9b812_53 e c = .matchesText ↔ applies check_22d355d9b812_53 e c :=
  matches_iff check_22d355d9b812_53 e c
example : tests check_22d355d9b812_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五十八条（节选）　本市鼓励商业银行为租赁住房建设和运营提供期限匹配、利率适当、风险可控、商业可持续的信贷产品和服务。
鼓励事项
-/
def check_22d355d9b812_58 : Rule := ⟨.encourage, "本市", none, "商业银行为租赁住房建设和运营提供期限匹配、利率适当、风险可控、商业可持续的信贷产品和服务"⟩
theorem rule_22d355d9b812_58 (e : Evidence) (c : Claim) :
    review check_22d355d9b812_58 e c = .matchesText ↔ applies check_22d355d9b812_58 e c :=
  matches_iff check_22d355d9b812_58 e c
example : tests check_22d355d9b812_58 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第五条（节选）　本市鼓励社会团体、企业事业单位和个人以捐赠、赞助、投资等多种形式兴办体育设施。
鼓励事项
-/
def check_4ef847ad2add_5 : Rule := ⟨.encourage, "本市", none, "社会团体、企业事业单位和个人以捐赠、赞助、投资等多种形式兴办体育设施"⟩
theorem rule_4ef847ad2add_5 (e : Evidence) (c : Claim) :
    review check_4ef847ad2add_5 e c = .matchesText ↔ applies check_4ef847ad2add_5 e c :=
  matches_iff check_4ef847ad2add_5 e c
example : tests check_4ef847ad2add_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四条（节选）　鼓励和支持中小企业专业化、精细化、特色化、新颖化发展。
鼓励与支持事项
-/
def check_6c2c6488da41_4 : Rule := ⟨.both, "", none, "中小企业专业化、精细化、特色化、新颖化发展"⟩
theorem rule_6c2c6488da41_4 (e : Evidence) (c : Claim) :
    review check_6c2c6488da41_4 e c = .matchesText ↔ applies check_6c2c6488da41_4 e c :=
  matches_iff check_6c2c6488da41_4 e c
example : tests check_6c2c6488da41_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十二条（节选）　支持中小企业进行科技研发、工业性试验、中间试验等创业活动。
支持事项
-/
def check_6c2c6488da41_12 : Rule := ⟨.support, "", none, "中小企业进行科技研发、工业性试验、中间试验等创业活动"⟩
theorem rule_6c2c6488da41_12 (e : Evidence) (c : Claim) :
    review check_6c2c6488da41_12 e c = .matchesText ↔ applies check_6c2c6488da41_12 e c :=
  matches_iff check_6c2c6488da41_12 e c
example : tests check_6c2c6488da41_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十九条（节选）　支持金融机构为中小企业提供以应收账款、知识产权、特许经营收益权、收费权、股权、存货、机器设备等为担保品的担保融资。
支持事项
-/
def check_6c2c6488da41_19 : Rule := ⟨.support, "", none, "金融机构为中小企业提供以应收账款、知识产权、特许经营收益权、收费权、股权、存货、机器设备等为担保品的担保融资"⟩
theorem rule_6c2c6488da41_19 (e : Evidence) (c : Claim) :
    review check_6c2c6488da41_19 e c = .matchesText ↔ applies check_6c2c6488da41_19 e c :=
  matches_iff check_6c2c6488da41_19 e c
example : tests check_6c2c6488da41_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第二十三条（节选）　支持有条件的中小企业通过境内外上市挂牌、发行债券、股权融资、票据融资、信托融资、资产证券化等法律、法规允许的方式直接融资。
支持事项
-/
def check_6c2c6488da41_23 : Rule := ⟨.support, "", some "有条件的", "中小企业通过境内外上市挂牌、发行债券、股权融资、票据融资、信托融资、资产证券化等法律、法规允许的方式直接融资"⟩
theorem rule_6c2c6488da41_23 (e : Evidence) (c : Claim) :
    review check_6c2c6488da41_23 e c = .matchesText ↔ applies check_6c2c6488da41_23 e c :=
  matches_iff check_6c2c6488da41_23 e c
example : tests check_6c2c6488da41_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第二十五条（节选）　鼓励第三方评级机构开展中小企业信用评级。
鼓励事项
-/
def check_6c2c6488da41_25 : Rule := ⟨.encourage, "", none, "第三方评级机构开展中小企业信用评级"⟩
theorem rule_6c2c6488da41_25 (e : Evidence) (c : Claim) :
    review check_6c2c6488da41_25 e c = .matchesText ↔ applies check_6c2c6488da41_25 e c :=
  matches_iff check_6c2c6488da41_25 e c
example : tests check_6c2c6488da41_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十三条（节选）　支持中小企业独立或者联合大企业承担科技重大专项、科技基础设施建设、各类科技计划项目和高新技术产业化项目。
支持事项
-/
def check_6c2c6488da41_33 : Rule := ⟨.support, "", none, "中小企业独立或者联合大企业承担科技重大专项、科技基础设施建设、各类科技计划项目和高新技术产业化项目"⟩
theorem rule_6c2c6488da41_33 (e : Evidence) (c : Claim) :
    review check_6c2c6488da41_33 e c = .matchesText ↔ applies check_6c2c6488da41_33 e c :=
  matches_iff check_6c2c6488da41_33 e c
example : tests check_6c2c6488da41_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十六条（节选）　支持中小企业享受技术转让企业所得税先行先试政策。
支持事项
-/
def check_6c2c6488da41_36 : Rule := ⟨.support, "", none, "中小企业享受技术转让企业所得税先行先试政策"⟩
theorem rule_6c2c6488da41_36 (e : Evidence) (c : Claim) :
    review check_6c2c6488da41_36 e c = .matchesText ↔ applies check_6c2c6488da41_36 e c :=
  matches_iff check_6c2c6488da41_36 e c
example : tests check_6c2c6488da41_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十八条（节选）　鼓励法律服务主体为中小企业依法决策、依法经营、依法管理、依法维权提供法律服务。
鼓励事项
-/
def check_6c2c6488da41_48 : Rule := ⟨.encourage, "", none, "法律服务主体为中小企业依法决策、依法经营、依法管理、依法维权提供法律服务"⟩
theorem rule_6c2c6488da41_48 (e : Evidence) (c : Claim) :
    review check_6c2c6488da41_48 e c = .matchesText ↔ applies check_6c2c6488da41_48 e c :=
  matches_iff check_6c2c6488da41_48 e c
example : tests check_6c2c6488da41_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第八条（节选）　鼓励私营企业和个体工商户投资发展高新技术产业、环保产业、现代农业和服务业以及其他符合首都经济发展规划的产业。
鼓励事项
-/
def check_30c186e41709_8 : Rule := ⟨.encourage, "", none, "私营企业和个体工商户投资发展高新技术产业、环保产业、现代农业和服务业以及其他符合首都经济发展规划的产业"⟩
theorem rule_30c186e41709_8 (e : Evidence) (c : Claim) :
    review check_30c186e41709_8 e c = .matchesText ↔ applies check_30c186e41709_8 e c :=
  matches_iff check_30c186e41709_8 e c
example : tests check_30c186e41709_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第十六条（节选）　鼓励私营企业和个体工商户从事社区服务。
鼓励事项
-/
def check_30c186e41709_16 : Rule := ⟨.encourage, "", none, "私营企业和个体工商户从事社区服务"⟩
theorem rule_30c186e41709_16 (e : Evidence) (c : Claim) :
    review check_30c186e41709_16 e c = .matchesText ↔ applies check_30c186e41709_16 e c :=
  matches_iff check_30c186e41709_16 e c
example : tests check_30c186e41709_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第二十条（节选）　鼓励外地私营企业和公民在本市投资开办私营企业。
鼓励事项
-/
def check_30c186e41709_20 : Rule := ⟨.encourage, "", none, "外地私营企业和公民在本市投资开办私营企业"⟩
theorem rule_30c186e41709_20 (e : Evidence) (c : Claim) :
    review check_30c186e41709_20 e c = .matchesText ↔ applies check_30c186e41709_20 e c :=
  matches_iff check_30c186e41709_20 e c
example : tests check_30c186e41709_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十条（节选）　本市鼓励企业与研发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才合作交流机制。
鼓励事项
-/
def check_832c2986d018_20 : Rule := ⟨.encourage, "本市", none, "企业与研发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才合作交流机制"⟩
theorem rule_832c2986d018_20 (e : Evidence) (c : Claim) :
    review check_832c2986d018_20 e c = .matchesText ↔ applies check_832c2986d018_20 e c :=
  matches_iff check_832c2986d018_20 e c
example : tests check_832c2986d018_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十三条（节选）　本市鼓励研发机构、高等院校优先向中小微企业转移科技成果。
鼓励事项
-/
def check_832c2986d018_23 : Rule := ⟨.encourage, "本市", none, "研发机构、高等院校优先向中小微企业转移科技成果"⟩
theorem rule_832c2986d018_23 (e : Evidence) (c : Claim) :
    review check_832c2986d018_23 e c = .matchesText ↔ applies check_832c2986d018_23 e c :=
  matches_iff check_832c2986d018_23 e c
example : tests check_832c2986d018_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十八条（节选）　支持企业、研发机构、高等院校、行业协会等单位通过技术交易市场开展信息发布、供需对接、询价、招标、拍卖、挂牌等活动。
支持事项
-/
def check_832c2986d018_28 : Rule := ⟨.support, "", none, "企业、研发机构、高等院校、行业协会等单位通过技术交易市场开展信息发布、供需对接、询价、招标、拍卖、挂牌等活动"⟩
theorem rule_832c2986d018_28 (e : Evidence) (c : Claim) :
    review check_832c2986d018_28 e c = .matchesText ↔ applies check_832c2986d018_28 e c :=
  matches_iff check_832c2986d018_28 e c
example : tests check_832c2986d018_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三十六条（节选）　鼓励和支持利用非本市财政资金建设、购买的重大科研基础设施、大型科研仪器等纳入首都科技条件平台。
鼓励与支持事项
-/
def check_832c2986d018_36 : Rule := ⟨.both, "", none, "利用非本市财政资金建设、购买的重大科研基础设施、大型科研仪器等纳入首都科技条件平台"⟩
theorem rule_832c2986d018_36 (e : Evidence) (c : Claim) :
    review check_832c2986d018_36 e c = .matchesText ↔ applies check_832c2986d018_36 e c :=
  matches_iff check_832c2986d018_36 e c
example : tests check_832c2986d018_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第七条（节选）　本市鼓励社会各界以宣传、教育、慈善、赞助、志愿服务等多种形式促进全民健身活动。
鼓励事项
-/
def check_a0ef8dd9b933_7 : Rule := ⟨.encourage, "本市", none, "社会各界以宣传、教育、慈善、赞助、志愿服务等多种形式促进全民健身活动"⟩
theorem rule_a0ef8dd9b933_7 (e : Evidence) (c : Claim) :
    review check_a0ef8dd9b933_7 e c = .matchesText ↔ applies check_a0ef8dd9b933_7 e c :=
  matches_iff check_a0ef8dd9b933_7 e c
example : tests check_a0ef8dd9b933_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第八条（节选）　本市鼓励和支持单位和个人利用市场机制为全民健身活动提供产品和服务。
鼓励与支持事项
-/
def check_a0ef8dd9b933_8 : Rule := ⟨.both, "本市", none, "单位和个人利用市场机制为全民健身活动提供产品和服务"⟩
theorem rule_a0ef8dd9b933_8 (e : Evidence) (c : Claim) :
    review check_a0ef8dd9b933_8 e c = .matchesText ↔ applies check_a0ef8dd9b933_8 e c :=
  matches_iff check_a0ef8dd9b933_8 e c
example : tests check_a0ef8dd9b933_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十二条（节选）　本市鼓励社会体育指导员、专业运动队、运动员、教练员、体育科技工作者、体育教师、体育专业学生、医务工作者及其他社会热心人士为全民健身提供志愿服务。
鼓励事项
-/
def check_a0ef8dd9b933_32 : Rule := ⟨.encourage, "本市", none, "社会体育指导员、专业运动队、运动员、教练员、体育科技工作者、体育教师、体育专业学生、医务工作者及其他社会热心人士为全民健身提供志愿服务"⟩
theorem rule_a0ef8dd9b933_32 (e : Evidence) (c : Claim) :
    review check_a0ef8dd9b933_32 e c = .matchesText ↔ applies check_a0ef8dd9b933_32 e c :=
  matches_iff check_a0ef8dd9b933_32 e c
example : tests check_a0ef8dd9b933_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第十七条（节选）　鼓励合理利用文化广场、公共服务大厅、商业综合体、产业园区、教育机构、医疗机构、养老机构、遗址公园等场所提供公共文化服务。
鼓励事项
-/
def check_70b7445c1a91_17 : Rule := ⟨.encourage, "", none, "合理利用文化广场、公共服务大厅、商业综合体、产业园区、教育机构、医疗机构、养老机构、遗址公园等场所提供公共文化服务"⟩
theorem rule_70b7445c1a91_17 (e : Evidence) (c : Claim) :
    review check_70b7445c1a91_17 e c = .matchesText ↔ applies check_70b7445c1a91_17 e c :=
  matches_iff check_70b7445c1a91_17 e c
example : tests check_70b7445c1a91_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第二十九条（节选）　支持具有北京特色的公共文化产品创作、生产和传播。
支持事项
-/
def check_70b7445c1a91_29 : Rule := ⟨.support, "", none, "具有北京特色的公共文化产品创作、生产和传播"⟩
theorem rule_70b7445c1a91_29 (e : Evidence) (c : Claim) :
    review check_70b7445c1a91_29 e c = .matchesText ↔ applies check_70b7445c1a91_29 e c :=
  matches_iff check_70b7445c1a91_29 e c
example : tests check_70b7445c1a91_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第五十四条（节选）　鼓励专业文化艺术工作者开展文化艺术普及推广等活动。
鼓励事项
-/
def check_70b7445c1a91_54 : Rule := ⟨.encourage, "", none, "专业文化艺术工作者开展文化艺术普及推广等活动"⟩
theorem rule_70b7445c1a91_54 (e : Evidence) (c : Claim) :
    review check_70b7445c1a91_54 e c = .matchesText ↔ applies check_70b7445c1a91_54 e c :=
  matches_iff check_70b7445c1a91_54 e c
example : tests check_70b7445c1a91_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第十二条（节选）　鼓励利用荒滩、荒地、废弃地、垃圾填埋场等建造公园。
鼓励事项
-/
def check_ddf273c16e37_12 : Rule := ⟨.encourage, "", none, "利用荒滩、荒地、废弃地、垃圾填埋场等建造公园"⟩
theorem rule_ddf273c16e37_12 (e : Evidence) (c : Claim) :
    review check_ddf273c16e37_12 e c = .matchesText ↔ applies check_ddf273c16e37_12 e c :=
  matches_iff check_ddf273c16e37_12 e c
example : tests check_ddf273c16e37_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第十三条（节选）　本市鼓励自然人、法人和其他组织投资建设公益性公园或者以捐赠、认养等方式参与公园建设。
鼓励事项
-/
def check_ddf273c16e37_13 : Rule := ⟨.encourage, "本市", none, "自然人、法人和其他组织投资建设公益性公园或者以捐赠、认养等方式参与公园建设"⟩
theorem rule_ddf273c16e37_13 (e : Evidence) (c : Claim) :
    review check_ddf273c16e37_13 e c = .matchesText ↔ applies check_ddf273c16e37_13 e c :=
  matches_iff check_ddf273c16e37_13 e c
example : tests check_ddf273c16e37_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十五条（节选）　鼓励老年人按照《中华人民共和国民法典》的规定与相关个人或者组织协商确定意定监护人。
鼓励事项
-/
def check_a5d1e412c3da_55 : Rule := ⟨.encourage, "", none, "老年人按照《中华人民共和国民法典》的规定与相关个人或者组织协商确定意定监护人"⟩
theorem rule_a5d1e412c3da_55 (e : Evidence) (c : Claim) :
    review check_a5d1e412c3da_55 e c = .matchesText ↔ applies check_a5d1e412c3da_55 e c :=
  matches_iff check_a5d1e412c3da_55 e c
example : tests check_a5d1e412c3da_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第五条（节选）　鼓励和支持开发、推广先进适用、安全可靠、节能环保的农业机械。
鼓励与支持事项
-/
def check_7a1870422274_5 : Rule := ⟨.both, "", none, "开发、推广先进适用、安全可靠、节能环保的农业机械"⟩
theorem rule_7a1870422274_5 (e : Evidence) (c : Claim) :
    review check_7a1870422274_5 e c = .matchesText ↔ applies check_7a1870422274_5 e c :=
  matches_iff check_7a1870422274_5 e c
example : tests check_7a1870422274_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第十三条（节选）　支持在本市举办农业机械化高科技产品展览会、演示会或者技术交流研讨活动。
支持事项
-/
def check_7a1870422274_13 : Rule := ⟨.support, "", none, "在本市举办农业机械化高科技产品展览会、演示会或者技术交流研讨活动"⟩
theorem rule_7a1870422274_13 (e : Evidence) (c : Claim) :
    review check_7a1870422274_13 e c = .matchesText ↔ applies check_7a1870422274_13 e c :=
  matches_iff check_7a1870422274_13 e c
example : tests check_7a1870422274_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第二十九条（节选）　鼓励和支持农业机械生产者增加新技术、新产品、新工艺的研究开发投入。
鼓励与支持事项
-/
def check_7a1870422274_29 : Rule := ⟨.both, "", none, "农业机械生产者增加新技术、新产品、新工艺的研究开发投入"⟩
theorem rule_7a1870422274_29 (e : Evidence) (c : Claim) :
    review check_7a1870422274_29 e c = .matchesText ↔ applies check_7a1870422274_29 e c :=
  matches_iff check_7a1870422274_29 e c
example : tests check_7a1870422274_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第三十条（节选）　鼓励农民和农业生产经营组织购买先进适用的农业机械。
鼓励事项
-/
def check_7a1870422274_30 : Rule := ⟨.encourage, "", none, "农民和农业生产经营组织购买先进适用的农业机械"⟩
theorem rule_7a1870422274_30 (e : Evidence) (c : Claim) :
    review check_7a1870422274_30 e c = .matchesText ↔ applies check_7a1870422274_30 e c :=
  matches_iff check_7a1870422274_30 e c
example : tests check_7a1870422274_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第三十三条（节选）　鼓励各类保险机构研究开发适合本市农业机械特点的保险产品。
鼓励事项
-/
def check_7a1870422274_33 : Rule := ⟨.encourage, "", none, "各类保险机构研究开发适合本市农业机械特点的保险产品"⟩
theorem rule_7a1870422274_33 (e : Evidence) (c : Claim) :
    review check_7a1870422274_33 e c = .matchesText ↔ applies check_7a1870422274_33 e c :=
  matches_iff check_7a1870422274_33 e c
example : tests check_7a1870422274_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第四条（节选）　本市鼓励单位和个人资助古树名木的管护。
鼓励事项
-/
def check_f821c3e47422_4 : Rule := ⟨.encourage, "本市", none, "单位和个人资助古树名木的管护"⟩
theorem rule_f821c3e47422_4 (e : Evidence) (c : Claim) :
    review check_f821c3e47422_4 e c = .matchesText ↔ applies check_f821c3e47422_4 e c :=
  matches_iff check_f821c3e47422_4 e c
example : tests check_f821c3e47422_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十三条（节选）　鼓励和支持开展跨区域绿色电力交易；
鼓励与支持事项
-/
def check_b70f2588d1a3_13 : Rule := ⟨.both, "", none, "开展跨区域绿色电力交易"⟩
theorem rule_b70f2588d1a3_13 (e : Evidence) (c : Claim) :
    review check_b70f2588d1a3_13 e c = .matchesText ↔ applies check_b70f2588d1a3_13 e c :=
  matches_iff check_b70f2588d1a3_13 e c
example : tests check_b70f2588d1a3_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十五条（节选）　本市支持电网企业、电力调度机构按照国家有关规定优先接纳、调度可再生能源发电项目的上网电量。
支持事项
-/
def check_b70f2588d1a3_15 : Rule := ⟨.support, "本市", none, "电网企业、电力调度机构按照国家有关规定优先接纳、调度可再生能源发电项目的上网电量"⟩
theorem rule_b70f2588d1a3_15 (e : Evidence) (c : Claim) :
    review check_b70f2588d1a3_15 e c = .matchesText ↔ applies check_b70f2588d1a3_15 e c :=
  matches_iff check_b70f2588d1a3_15 e c
example : tests check_b70f2588d1a3_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第三十二条（节选）　支持高等学校、科研机构、企业与天津市、河北省以及其他地区的相关单位在可再生能源主要设备、关键部件研发、生产制造和回收利用等领域开展产业合作。
支持事项
-/
def check_b70f2588d1a3_32 : Rule := ⟨.support, "", none, "高等学校、科研机构、企业与天津市、河北省以及其他地区的相关单位在可再生能源主要设备、关键部件研发、生产制造和回收利用等领域开展产业合作"⟩
theorem rule_b70f2588d1a3_32 (e : Evidence) (c : Claim) :
    review check_b70f2588d1a3_32 e c = .matchesText ↔ applies check_b70f2588d1a3_32 e c :=
  matches_iff check_b70f2588d1a3_32 e c
example : tests check_b70f2588d1a3_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第七条（节选）　本市鼓励司法鉴定机构、司法鉴定人开展、参与各类公益活动。
鼓励事项
-/
def check_366595abd7c7_7 : Rule := ⟨.encourage, "本市", none, "司法鉴定机构、司法鉴定人开展、参与各类公益活动"⟩
theorem rule_366595abd7c7_7 (e : Evidence) (c : Claim) :
    review check_366595abd7c7_7 e c = .matchesText ↔ applies check_366595abd7c7_7 e c :=
  matches_iff check_366595abd7c7_7 e c
example : tests check_366595abd7c7_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十九条（节选）　鼓励公共场所经营管理者聘请语言翻译专业服务机构提供外语标识译写服务。
鼓励事项
-/
def check_e7e0c051a5c6_19 : Rule := ⟨.encourage, "", none, "公共场所经营管理者聘请语言翻译专业服务机构提供外语标识译写服务"⟩
theorem rule_e7e0c051a5c6_19 (e : Evidence) (c : Claim) :
    review check_e7e0c051a5c6_19 e c = .matchesText ↔ applies check_e7e0c051a5c6_19 e c :=
  matches_iff check_e7e0c051a5c6_19 e c
example : tests check_e7e0c051a5c6_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第二十七条（节选）　鼓励志愿服务组织开展外语志愿服务活动；
鼓励事项
-/
def check_e7e0c051a5c6_27 : Rule := ⟨.encourage, "", none, "志愿服务组织开展外语志愿服务活动"⟩
theorem rule_e7e0c051a5c6_27 (e : Evidence) (c : Claim) :
    review check_e7e0c051a5c6_27 e c = .matchesText ↔ applies check_e7e0c051a5c6_27 e c :=
  matches_iff check_e7e0c051a5c6_27 e c
example : tests check_e7e0c051a5c6_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第二十九条（节选）　鼓励外籍人员就学、就业、居住较多的学校、企业、社区等开展介绍中华文化、风俗习惯和便利在京生活等方面的交流活动。
鼓励事项
-/
def check_e7e0c051a5c6_29 : Rule := ⟨.encourage, "", none, "外籍人员就学、就业、居住较多的学校、企业、社区等开展介绍中华文化、风俗习惯和便利在京生活等方面的交流活动"⟩
theorem rule_e7e0c051a5c6_29 (e : Evidence) (c : Claim) :
    review check_e7e0c051a5c6_29 e c = .matchesText ↔ applies check_e7e0c051a5c6_29 e c :=
  matches_iff check_e7e0c051a5c6_29 e c
example : tests check_e7e0c051a5c6_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第十条（节选）　本市鼓励学校、科学研究机构以及社会团体、企业、事业单位的图书馆（室）向社会开放。
鼓励事项
-/
def check_f4d13b260f20_10 : Rule := ⟨.encourage, "本市", none, "学校、科学研究机构以及社会团体、企业、事业单位的图书馆（室）向社会开放"⟩
theorem rule_f4d13b260f20_10 (e : Evidence) (c : Claim) :
    review check_f4d13b260f20_10 e c = .matchesText ↔ applies check_f4d13b260f20_10 e c :=
  matches_iff check_f4d13b260f20_10 e c
example : tests check_f4d13b260f20_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第十一条（节选）　本市鼓励自然人、法人和其他组织兴办图书馆或者以捐赠资金、文献信息资料、设备等形式资助图书馆事业发展。
鼓励事项
-/
def check_f4d13b260f20_11 : Rule := ⟨.encourage, "本市", none, "自然人、法人和其他组织兴办图书馆或者以捐赠资金、文献信息资料、设备等形式资助图书馆事业发展"⟩
theorem rule_f4d13b260f20_11 (e : Evidence) (c : Claim) :
    review check_f4d13b260f20_11 e c = .matchesText ↔ applies check_f4d13b260f20_11 e c :=
  matches_iff check_f4d13b260f20_11 e c
example : tests check_f4d13b260f20_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第四十一条（节选）　鼓励本市图书馆按照有关规定与国内、外图书馆开展文献信息资源的交换业务。
鼓励事项
-/
def check_f4d13b260f20_41 : Rule := ⟨.encourage, "", none, "本市图书馆按照有关规定与国内、外图书馆开展文献信息资源的交换业务"⟩
theorem rule_f4d13b260f20_41 (e : Evidence) (c : Claim) :
    review check_f4d13b260f20_41 e c = .matchesText ↔ applies check_f4d13b260f20_41 e c :=
  matches_iff check_f4d13b260f20_41 e c
example : tests check_f4d13b260f20_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第八条（节选）　本市支持土壤污染监测、预防、评估、风险管控和修复等科学技术的研究开发、成果转化应用以及国际交流与合作。
支持事项
-/
def check_d51425112e1d_8 : Rule := ⟨.support, "本市", none, "土壤污染监测、预防、评估、风险管控和修复等科学技术的研究开发、成果转化应用以及国际交流与合作"⟩
theorem rule_d51425112e1d_8 (e : Evidence) (c : Claim) :
    review check_d51425112e1d_8 e c = .matchesText ↔ applies check_d51425112e1d_8 e c :=
  matches_iff check_d51425112e1d_8 e c
example : tests check_d51425112e1d_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第八条（节选）　鼓励社会资本参与城市更新活动、投资建设运营城市更新项目；
鼓励事项
-/
def check_491eeed24ef3_8 : Rule := ⟨.encourage, "", none, "社会资本参与城市更新活动、投资建设运营城市更新项目"⟩
theorem rule_491eeed24ef3_8 (e : Evidence) (c : Claim) :
    review check_491eeed24ef3_8 e c = .matchesText ↔ applies check_491eeed24ef3_8 e c :=
  matches_iff check_491eeed24ef3_8 e c
example : tests check_491eeed24ef3_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十五条（节选）　本市鼓励外国投资者、外商投资企业与高等院校、科研机构、其他企业基于自愿原则和商业规则开展技术合作。
鼓励事项
-/
def check_2139762f0f55_15 : Rule := ⟨.encourage, "本市", none, "外国投资者、外商投资企业与高等院校、科研机构、其他企业基于自愿原则和商业规则开展技术合作"⟩
theorem rule_2139762f0f55_15 (e : Evidence) (c : Claim) :
    review check_2139762f0f55_15 e c = .matchesText ↔ applies check_2139762f0f55_15 e c :=
  matches_iff check_2139762f0f55_15 e c
example : tests check_2139762f0f55_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十六条（节选）　本市鼓励符合条件的外国投资者设立投资性公司。
鼓励事项
-/
def check_2139762f0f55_16 : Rule := ⟨.encourage, "本市", some "符合条件的", "外国投资者设立投资性公司"⟩
theorem rule_2139762f0f55_16 (e : Evidence) (c : Claim) :
    review check_2139762f0f55_16 e c = .matchesText ↔ applies check_2139762f0f55_16 e c :=
  matches_iff check_2139762f0f55_16 e c
example : tests check_2139762f0f55_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十七条（节选）　本市鼓励淘汰高排放机动车和非道路移动机械。
鼓励事项
-/
def check_070b03337fb1_77 : Rule := ⟨.encourage, "本市", none, "淘汰高排放机动车和非道路移动机械"⟩
theorem rule_070b03337fb1_77 (e : Evidence) (c : Claim) :
    review check_070b03337fb1_77 e c = .matchesText ↔ applies check_070b03337fb1_77 e c :=
  matches_iff check_070b03337fb1_77 e c
example : tests check_070b03337fb1_77 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第二十条（节选）　鼓励农业技术推广机构以技术在股份制、股份合作制的农业企业中参股。
鼓励事项
-/
def check_d0c79d6bb059_20 : Rule := ⟨.encourage, "", none, "农业技术推广机构以技术在股份制、股份合作制的农业企业中参股"⟩
theorem rule_d0c79d6bb059_20 (e : Evidence) (c : Claim) :
    review check_d0c79d6bb059_20 e c = .matchesText ↔ applies check_d0c79d6bb059_20 e c :=
  matches_iff check_d0c79d6bb059_20 e c
example : tests check_d0c79d6bb059_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第三十七条（节选）　鼓励农业产业化龙头企业为农民专业合作社及其成员提供技术、信息、农业生产资料等多种服务。
鼓励事项
-/
def check_964a54902e2e_37 : Rule := ⟨.encourage, "", none, "农业产业化龙头企业为农民专业合作社及其成员提供技术、信息、农业生产资料等多种服务"⟩
theorem rule_964a54902e2e_37 (e : Evidence) (c : Claim) :
    review check_964a54902e2e_37 e c = .matchesText ↔ applies check_964a54902e2e_37 e c :=
  matches_iff check_964a54902e2e_37 e c
example : tests check_964a54902e2e_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第三十八条（节选）　鼓励高等院校、中等职业学校和科研院所与本市农民专业合作社开展技术合作。
鼓励事项
-/
def check_964a54902e2e_38 : Rule := ⟨.encourage, "", none, "高等院校、中等职业学校和科研院所与本市农民专业合作社开展技术合作"⟩
theorem rule_964a54902e2e_38 (e : Evidence) (c : Claim) :
    review check_964a54902e2e_38 e c = .matchesText ↔ applies check_964a54902e2e_38 e c :=
  matches_iff check_964a54902e2e_38 e c
example : tests check_964a54902e2e_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第九条（节选）　鼓励具备相应专业能力的人员参与下属委员会工作。
鼓励事项
-/
def check_d951e40849cc_9 : Rule := ⟨.encourage, "", none, "具备相应专业能力的人员参与下属委员会工作"⟩
theorem rule_d951e40849cc_9 (e : Evidence) (c : Claim) :
    review check_d951e40849cc_9 e c = .matchesText ↔ applies check_d951e40849cc_9 e c :=
  matches_iff check_d951e40849cc_9 e c
example : tests check_d951e40849cc_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第七条（节选）　鼓励志愿者组织以心理咨询、法律援助、教育培训等方式开展妇女权益保障工作。
鼓励事项
-/
def check_608c67bfe4b5_7 : Rule := ⟨.encourage, "", none, "志愿者组织以心理咨询、法律援助、教育培训等方式开展妇女权益保障工作"⟩
theorem rule_608c67bfe4b5_7 (e : Evidence) (c : Claim) :
    review check_608c67bfe4b5_7 e c = .matchesText ↔ applies check_608c67bfe4b5_7 e c :=
  matches_iff check_608c67bfe4b5_7 e c
example : tests check_608c67bfe4b5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第九条（节选）　鼓励具备相应专业能力的人员参与下属委员会工作。
鼓励事项
-/
def check_7a1c3c943ebe_9 : Rule := ⟨.encourage, "", none, "具备相应专业能力的人员参与下属委员会工作"⟩
theorem rule_7a1c3c943ebe_9 (e : Evidence) (c : Claim) :
    review check_7a1c3c943ebe_9 e c = .matchesText ↔ applies check_7a1c3c943ebe_9 e c :=
  matches_iff check_7a1c3c943ebe_9 e c
example : tests check_7a1c3c943ebe_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第二十八条（节选）　鼓励和支持教育机构通过远程教育等方式为残疾人接受教育提供便利。
鼓励与支持事项
-/
def check_d4c0b22ca88a_28 : Rule := ⟨.both, "", none, "教育机构通过远程教育等方式为残疾人接受教育提供便利"⟩
theorem rule_d4c0b22ca88a_28 (e : Evidence) (c : Claim) :
    review check_d4c0b22ca88a_28 e c = .matchesText ↔ applies check_d4c0b22ca88a_28 e c :=
  matches_iff check_d4c0b22ca88a_28 e c
example : tests check_d4c0b22ca88a_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三十二条（节选）　鼓励社会组织和个人购买残疾人福利性单位的产品或者服务。
鼓励事项
-/
def check_d4c0b22ca88a_32 : Rule := ⟨.encourage, "", none, "社会组织和个人购买残疾人福利性单位的产品或者服务"⟩
theorem rule_d4c0b22ca88a_32 (e : Evidence) (c : Claim) :
    review check_d4c0b22ca88a_32 e c = .matchesText ↔ applies check_d4c0b22ca88a_32 e c :=
  matches_iff check_d4c0b22ca88a_32 e c
example : tests check_d4c0b22ca88a_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三十九条（节选）　鼓励、支持社会就业服务机构为残疾人提供职业介绍等服务。
鼓励与支持事项
-/
def check_d4c0b22ca88a_39 : Rule := ⟨.both, "", none, "社会就业服务机构为残疾人提供职业介绍等服务"⟩
theorem rule_d4c0b22ca88a_39 (e : Evidence) (c : Claim) :
    review check_d4c0b22ca88a_39 e c = .matchesText ↔ applies check_d4c0b22ca88a_39 e c :=
  matches_iff check_d4c0b22ca88a_39 e c
example : tests check_d4c0b22ca88a_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第五十二条（节选）　鼓励和支持无障碍技术产品的研发、推广和应用。
鼓励与支持事项
-/
def check_d4c0b22ca88a_52 : Rule := ⟨.both, "", none, "无障碍技术产品的研发、推广和应用"⟩
theorem rule_d4c0b22ca88a_52 (e : Evidence) (c : Claim) :
    review check_d4c0b22ca88a_52 e c = .matchesText ↔ applies check_d4c0b22ca88a_52 e c :=
  matches_iff check_d4c0b22ca88a_52 e c
example : tests check_d4c0b22ca88a_52 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三条（节选）　本市鼓励实行母婴保健保偿责任制。
鼓励事项
-/
def check_2d953da17fac_3 : Rule := ⟨.encourage, "本市", none, "实行母婴保健保偿责任制"⟩
theorem rule_2d953da17fac_3 (e : Evidence) (c : Claim) :
    review check_2d953da17fac_3 e c = .matchesText ↔ applies check_2d953da17fac_3 e c :=
  matches_iff check_2d953da17fac_3 e c
example : tests check_2d953da17fac_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第三十三条（节选）　本市鼓励单位和个人充分利用太阳能、风能等气候资源；
鼓励事项
-/
def check_de0bb4aa3ade_33 : Rule := ⟨.encourage, "本市", none, "单位和个人充分利用太阳能、风能等气候资源"⟩
theorem rule_de0bb4aa3ade_33 (e : Evidence) (c : Claim) :
    review check_de0bb4aa3ade_33 e c = .matchesText ↔ applies check_de0bb4aa3ade_33 e c :=
  matches_iff check_de0bb4aa3ade_33 e c
example : tests check_de0bb4aa3ade_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第八条（节选）　鼓励和支持开发、利用、节约、保护、管理水资源的先进科学技术的研究、推广和应用。
鼓励与支持事项
-/
def check_2799126a165f_8 : Rule := ⟨.both, "", none, "开发、利用、节约、保护、管理水资源的先进科学技术的研究、推广和应用"⟩
theorem rule_2799126a165f_8 (e : Evidence) (c : Claim) :
    review check_2799126a165f_8 e c = .matchesText ↔ applies check_2799126a165f_8 e c :=
  matches_iff check_2799126a165f_8 e c
example : tests check_2799126a165f_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十四条（节选）　鼓励投资建设污水集中处理设施、再生水输配水管线和再生水利用设施。
鼓励事项
-/
def check_2799126a165f_24 : Rule := ⟨.encourage, "", none, "投资建设污水集中处理设施、再生水输配水管线和再生水利用设施"⟩
theorem rule_2799126a165f_24 (e : Evidence) (c : Claim) :
    review check_2799126a165f_24 e c = .matchesText ↔ applies check_2799126a165f_24 e c :=
  matches_iff check_2799126a165f_24 e c
example : tests check_2799126a165f_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第七条（节选）　鼓励、支持开发利用新能源、可再生能源。
鼓励与支持事项
-/
def check_5f0023bddd78_7 : Rule := ⟨.both, "", none, "开发利用新能源、可再生能源"⟩
theorem rule_5f0023bddd78_7 (e : Evidence) (c : Claim) :
    review check_5f0023bddd78_7 e c = .matchesText ↔ applies check_5f0023bddd78_7 e c :=
  matches_iff check_5f0023bddd78_7 e c
example : tests check_5f0023bddd78_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十一条（节选）　本市鼓励和支持公共交通等公共服务行业优先采购和使用电动车、混合动力车、天然气车等节能环保型汽车。
鼓励与支持事项
-/
def check_5f0023bddd78_41 : Rule := ⟨.both, "本市", none, "公共交通等公共服务行业优先采购和使用电动车、混合动力车、天然气车等节能环保型汽车"⟩
theorem rule_5f0023bddd78_41 (e : Evidence) (c : Claim) :
    review check_5f0023bddd78_41 e c = .matchesText ↔ applies check_5f0023bddd78_41 e c :=
  matches_iff check_5f0023bddd78_41 e c
example : tests check_5f0023bddd78_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十四条（节选）　鼓励、支持新建民用建筑执行绿色建筑标准；
鼓励与支持事项
-/
def check_5f0023bddd78_44 : Rule := ⟨.both, "", none, "新建民用建筑执行绿色建筑标准"⟩
theorem rule_5f0023bddd78_44 (e : Evidence) (c : Claim) :
    review check_5f0023bddd78_44 e c = .matchesText ↔ applies check_5f0023bddd78_44 e c :=
  matches_iff check_5f0023bddd78_44 e c
example : tests check_5f0023bddd78_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第五十八条（节选）　本市鼓励采用高效照明、高效电机、蓄能设备等节能技术和产品；
鼓励事项
-/
def check_5f0023bddd78_58 : Rule := ⟨.encourage, "本市", none, "采用高效照明、高效电机、蓄能设备等节能技术和产品"⟩
theorem rule_5f0023bddd78_58 (e : Evidence) (c : Claim) :
    review check_5f0023bddd78_58 e c = .matchesText ↔ applies check_5f0023bddd78_58 e c :=
  matches_iff check_5f0023bddd78_58 e c
example : tests check_5f0023bddd78_58 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第六十二条（节选）　本市鼓励和支持消费者购买和使用能源效率等级较高或者有节能认证标志的用能产品。
鼓励与支持事项
-/
def check_5f0023bddd78_62 : Rule := ⟨.both, "本市", none, "消费者购买和使用能源效率等级较高或者有节能认证标志的用能产品"⟩
theorem rule_5f0023bddd78_62 (e : Evidence) (c : Claim) :
    review check_5f0023bddd78_62 e c = .matchesText ↔ applies check_5f0023bddd78_62 e c :=
  matches_iff check_5f0023bddd78_62 e c
example : tests check_5f0023bddd78_62 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第七条（节选）　鼓励小规模食品生产经营者组建或者加入行业协会商会。
鼓励事项
-/
def check_02061cc0a627_7 : Rule := ⟨.encourage, "", none, "小规模食品生产经营者组建或者加入行业协会商会"⟩
theorem rule_02061cc0a627_7 (e : Evidence) (c : Claim) :
    review check_02061cc0a627_7 e c = .matchesText ↔ applies check_02061cc0a627_7 e c :=
  matches_iff check_02061cc0a627_7 e c
example : tests check_02061cc0a627_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第六十二条（节选）　本市鼓励单位和个人兴办市容环境卫生专业作业企业。
鼓励事项
-/
def check_eece1816ecf7_62 : Rule := ⟨.encourage, "本市", none, "单位和个人兴办市容环境卫生专业作业企业"⟩
theorem rule_eece1816ecf7_62 (e : Evidence) (c : Claim) :
    review check_eece1816ecf7_62 e c = .matchesText ↔ applies check_eece1816ecf7_62 e c :=
  matches_iff check_eece1816ecf7_62 e c
example : tests check_eece1816ecf7_62 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十四条（节选）　支持跨行业、跨领域、跨地域的产学研用合作和国际交流；
支持事项
-/
def check_869b4067cc8c_34 : Rule := ⟨.support, "", none, "跨行业、跨领域、跨地域的产学研用合作和国际交流"⟩
theorem rule_869b4067cc8c_34 (e : Evidence) (c : Claim) :
    review check_869b4067cc8c_34 e c = .matchesText ↔ applies check_869b4067cc8c_34 e c :=
  matches_iff check_869b4067cc8c_34 e c
example : tests check_869b4067cc8c_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第六条（节选）　本市鼓励第三方机构开展建设工程质量认证、检测、咨询、培训、保险、担保、信用评价等服务。
鼓励事项
-/
def check_635dcb8af2d1_6 : Rule := ⟨.encourage, "本市", none, "第三方机构开展建设工程质量认证、检测、咨询、培训、保险、担保、信用评价等服务"⟩
theorem rule_635dcb8af2d1_6 (e : Evidence) (c : Claim) :
    review check_635dcb8af2d1_6 e c = .matchesText ↔ applies check_635dcb8af2d1_6 e c :=
  matches_iff check_635dcb8af2d1_6 e c
example : tests check_635dcb8af2d1_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十条（节选）　本市鼓励机关、团体、企业事业单位以及其他组织和个人开展拥军优属活动。
鼓励事项
-/
def check_c8e0383d6045_30 : Rule := ⟨.encourage, "本市", none, "机关、团体、企业事业单位以及其他组织和个人开展拥军优属活动"⟩
theorem rule_c8e0383d6045_30 (e : Evidence) (c : Claim) :
    review check_c8e0383d6045_30 e c = .matchesText ↔ applies check_c8e0383d6045_30 e c :=
  matches_iff check_c8e0383d6045_30 e c
example : tests check_c8e0383d6045_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第十一条（节选）　本市鼓励通信运营商、广告发布者、互联网信息服务提供者免费向社会发布志愿服务公益宣传信息。
鼓励事项
-/
def check_1c2eccfbe339_11 : Rule := ⟨.encourage, "本市", none, "通信运营商、广告发布者、互联网信息服务提供者免费向社会发布志愿服务公益宣传信息"⟩
theorem rule_1c2eccfbe339_11 (e : Evidence) (c : Claim) :
    review check_1c2eccfbe339_11 e c = .matchesText ↔ applies check_1c2eccfbe339_11 e c :=
  matches_iff check_1c2eccfbe339_11 e c
example : tests check_1c2eccfbe339_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二十一条（节选）　本市鼓励志愿服务组织使用全市统一的志愿服务标志和志愿者誓词。
鼓励事项
-/
def check_1c2eccfbe339_21 : Rule := ⟨.encourage, "本市", none, "志愿服务组织使用全市统一的志愿服务标志和志愿者誓词"⟩
theorem rule_1c2eccfbe339_21 (e : Evidence) (c : Claim) :
    review check_1c2eccfbe339_21 e c = .matchesText ↔ applies check_1c2eccfbe339_21 e c :=
  matches_iff check_1c2eccfbe339_21 e c
example : tests check_1c2eccfbe339_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二十四条（节选）　本市鼓励志愿服务组织开展应急救援、语言翻译、医疗救护、全民健身、心理疏导、法律服务、科技推广、公交出行等专业志愿服务活动；
鼓励事项
-/
def check_1c2eccfbe339_24 : Rule := ⟨.encourage, "本市", none, "志愿服务组织开展应急救援、语言翻译、医疗救护、全民健身、心理疏导、法律服务、科技推广、公交出行等专业志愿服务活动"⟩
theorem rule_1c2eccfbe339_24 (e : Evidence) (c : Claim) :
    review check_1c2eccfbe339_24 e c = .matchesText ↔ applies check_1c2eccfbe339_24 e c :=
  matches_iff check_1c2eccfbe339_24 e c
example : tests check_1c2eccfbe339_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第四十三条（节选）　支持学生志愿服务社团开展关爱困难学生、自尊自爱教育、互帮互助等为宗旨的学生志愿服务；
支持事项
-/
def check_1c2eccfbe339_43 : Rule := ⟨.support, "", none, "学生志愿服务社团开展关爱困难学生、自尊自爱教育、互帮互助等为宗旨的学生志愿服务"⟩
theorem rule_1c2eccfbe339_43 (e : Evidence) (c : Claim) :
    review check_1c2eccfbe339_43 e c = .matchesText ↔ applies check_1c2eccfbe339_43 e c :=
  matches_iff check_1c2eccfbe339_43 e c
example : tests check_1c2eccfbe339_43 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十五条（节选）　本市鼓励房屋建筑使用安全责任人等主体投保房屋建筑使用安全相关保险。
鼓励事项
-/
def check_0358d2cfdd3e_25 : Rule := ⟨.encourage, "本市", none, "房屋建筑使用安全责任人等主体投保房屋建筑使用安全相关保险"⟩
theorem rule_0358d2cfdd3e_25 (e : Evidence) (c : Claim) :
    review check_0358d2cfdd3e_25 e c = .matchesText ↔ applies check_0358d2cfdd3e_25 e c :=
  matches_iff check_0358d2cfdd3e_25 e c
example : tests check_0358d2cfdd3e_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十八条（节选）　本市鼓励房屋建筑使用安全责任人根据房屋类型、功能用途、建成时间等情况进行安全评估。
鼓励事项
-/
def check_0358d2cfdd3e_28 : Rule := ⟨.encourage, "本市", none, "房屋建筑使用安全责任人根据房屋类型、功能用途、建成时间等情况进行安全评估"⟩
theorem rule_0358d2cfdd3e_28 (e : Evidence) (c : Claim) :
    review check_0358d2cfdd3e_28 e c = .matchesText ↔ applies check_0358d2cfdd3e_28 e c :=
  matches_iff check_0358d2cfdd3e_28 e c
example : tests check_0358d2cfdd3e_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第四十四条（节选）　鼓励引导农村房屋实施抗震节能改造。
鼓励事项
-/
def check_0358d2cfdd3e_44 : Rule := ⟨.encourage, "", none, "引导农村房屋实施抗震节能改造"⟩
theorem rule_0358d2cfdd3e_44 (e : Evidence) (c : Claim) :
    review check_0358d2cfdd3e_44 e c = .matchesText ↔ applies check_0358d2cfdd3e_44 e c :=
  matches_iff check_0358d2cfdd3e_44 e c
example : tests check_0358d2cfdd3e_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十三条（节选）　支持建设通用算法、底层技术、软硬件开源等共性平台。
支持事项
-/
def check_38d40b066a52_13 : Rule := ⟨.support, "", none, "建设通用算法、底层技术、软硬件开源等共性平台"⟩
theorem rule_38d40b066a52_13 (e : Evidence) (c : Claim) :
    review check_38d40b066a52_13 e c = .matchesText ↔ applies check_38d40b066a52_13 e c :=
  matches_iff check_38d40b066a52_13 e c
example : tests check_38d40b066a52_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十二条（节选）　支持在依法设立的数据交易机构开展数据交易活动。
支持事项
-/
def check_38d40b066a52_22 : Rule := ⟨.support, "", none, "在依法设立的数据交易机构开展数据交易活动"⟩
theorem rule_38d40b066a52_22 (e : Evidence) (c : Claim) :
    review check_38d40b066a52_22 e c = .matchesText ↔ applies check_38d40b066a52_22 e c :=
  matches_iff check_38d40b066a52_22 e c
example : tests check_38d40b066a52_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十五条（节选）　支持相关专业机构依法提供服务；
支持事项
-/
def check_38d40b066a52_25 : Rule := ⟨.support, "", none, "相关专业机构依法提供服务"⟩
theorem rule_38d40b066a52_25 (e : Evidence) (c : Claim) :
    review check_38d40b066a52_25 e c = .matchesText ↔ applies check_38d40b066a52_25 e c :=
  matches_iff check_38d40b066a52_25 e c
example : tests check_38d40b066a52_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第二十五条（节选）　鼓励居民委员会、村民委员会将文明行为规范纳入居民公约、自治章程和村规民约。
鼓励事项
-/
def check_f169fc7964b5_25 : Rule := ⟨.encourage, "", none, "居民委员会、村民委员会将文明行为规范纳入居民公约、自治章程和村规民约"⟩
theorem rule_f169fc7964b5_25 (e : Evidence) (c : Claim) :
    review check_f169fc7964b5_25 e c = .matchesText ↔ applies check_f169fc7964b5_25 e c :=
  matches_iff check_f169fc7964b5_25 e c
example : tests check_f169fc7964b5_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十一条（节选）　本市鼓励新闻媒体、金融服务、电子商务等网站建设符合无障碍网站设计标准。
鼓励事项
-/
def check_79c697495497_21 : Rule := ⟨.encourage, "本市", none, "新闻媒体、金融服务、电子商务等网站建设符合无障碍网站设计标准"⟩
theorem rule_79c697495497_21 (e : Evidence) (c : Claim) :
    review check_79c697495497_21 e c = .matchesText ↔ applies check_79c697495497_21 e c :=
  matches_iff check_79c697495497_21 e c
example : tests check_79c697495497_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第二十一条（节选）　支持幼儿园对二至三周岁的幼儿提供保育、教育服务；
支持事项
-/
def check_1885527c062b_21 : Rule := ⟨.support, "", none, "幼儿园对二至三周岁的幼儿提供保育、教育服务"⟩
theorem rule_1885527c062b_21 (e : Evidence) (c : Claim) :
    review check_1885527c062b_21 e c = .matchesText ↔ applies check_1885527c062b_21 e c :=
  matches_iff check_1885527c062b_21 e c
example : tests check_1885527c062b_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第二十六条（节选）　鼓励、支持法律服务机构和律师协会为未成年人权益保护提供法律咨询服务。
鼓励与支持事项
-/
def check_1885527c062b_26 : Rule := ⟨.both, "", none, "法律服务机构和律师协会为未成年人权益保护提供法律咨询服务"⟩
theorem rule_1885527c062b_26 (e : Evidence) (c : Claim) :
    review check_1885527c062b_26 e c = .matchesText ↔ applies check_1885527c062b_26 e c :=
  matches_iff check_1885527c062b_26 e c
example : tests check_1885527c062b_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第二十七条（节选）　鼓励出版、制作和传播有利于未成年人健康成长的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等。
鼓励事项
-/
def check_1885527c062b_27 : Rule := ⟨.encourage, "", none, "出版、制作和传播有利于未成年人健康成长的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等"⟩
theorem rule_1885527c062b_27 (e : Evidence) (c : Claim) :
    review check_1885527c062b_27 e c = .matchesText ↔ applies check_1885527c062b_27 e c :=
  matches_iff check_1885527c062b_27 e c
example : tests check_1885527c062b_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第六条（节选）　本市鼓励社会资本投资建设停车设施；
鼓励事项
-/
def check_68a446d89fc1_6 : Rule := ⟨.encourage, "本市", none, "社会资本投资建设停车设施"⟩
theorem rule_68a446d89fc1_6 (e : Evidence) (c : Claim) :
    review check_68a446d89fc1_6 e c = .matchesText ↔ applies check_68a446d89fc1_6 e c :=
  matches_iff check_68a446d89fc1_6 e c
example : tests check_68a446d89fc1_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第十一条（节选）　本市支持公益性社会组织和志愿者队伍等社会力量有序参与气象灾害防御知识宣传、应急演练、灾情收集、灾害救援等气象灾害防御活动。
支持事项
-/
def check_3672cad15814_11 : Rule := ⟨.support, "本市", none, "公益性社会组织和志愿者队伍等社会力量有序参与气象灾害防御知识宣传、应急演练、灾情收集、灾害救援等气象灾害防御活动"⟩
theorem rule_3672cad15814_11 (e : Evidence) (c : Claim) :
    review check_3672cad15814_11 e c = .matchesText ↔ applies check_3672cad15814_11 e c :=
  matches_iff check_3672cad15814_11 e c
example : tests check_3672cad15814_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十八条（节选）　本市鼓励畜禽养殖场、养殖小区采取生态养殖方式。
鼓励事项
-/
def check_c07088b7d566_48 : Rule := ⟨.encourage, "本市", none, "畜禽养殖场、养殖小区采取生态养殖方式"⟩
theorem rule_c07088b7d566_48 (e : Evidence) (c : Claim) :
    review check_c07088b7d566_48 e c = .matchesText ↔ applies check_c07088b7d566_48 e c :=
  matches_iff check_c07088b7d566_48 e c
example : tests check_c07088b7d566_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第六十一条（节选）　鼓励在永定河流域通过生态保护补偿、绿色金融等方式实现生态产品价值。
鼓励事项
-/
def check_a1d28a3cc3d7_61 : Rule := ⟨.encourage, "", none, "在永定河流域通过生态保护补偿、绿色金融等方式实现生态产品价值"⟩
theorem rule_a1d28a3cc3d7_61 (e : Evidence) (c : Claim) :
    review check_a1d28a3cc3d7_61 e c = .matchesText ↔ applies check_a1d28a3cc3d7_61 e c :=
  matches_iff check_a1d28a3cc3d7_61 e c
example : tests check_a1d28a3cc3d7_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十七条（节选）　鼓励企业、科研机构等单位开展电动自行车及蓄电池火灾风险防控技术研发和应用。
鼓励事项
-/
def check_e9ae54ac125c_37 : Rule := ⟨.encourage, "", none, "企业、科研机构等单位开展电动自行车及蓄电池火灾风险防控技术研发和应用"⟩
theorem rule_e9ae54ac125c_37 (e : Evidence) (c : Claim) :
    review check_e9ae54ac125c_37 e c = .matchesText ↔ applies check_e9ae54ac125c_37 e c :=
  matches_iff check_e9ae54ac125c_37 e c
example : tests check_e9ae54ac125c_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第八条（节选）　鼓励公民、法人和其他组织以宣传教育、捐赠、志愿服务等形式参与湿地保护活动。
鼓励事项
-/
def check_89753a224609_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以宣传教育、捐赠、志愿服务等形式参与湿地保护活动"⟩
theorem rule_89753a224609_8 (e : Evidence) (c : Claim) :
    review check_89753a224609_8 e c = .matchesText ↔ applies check_89753a224609_8 e c :=
  matches_iff check_89753a224609_8 e c
example : tests check_89753a224609_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第四条（节选）　支持社会资本参与老旧小区综合整治和物业管理。
支持事项
-/
def check_f6387d871123_4 : Rule := ⟨.support, "", none, "社会资本参与老旧小区综合整治和物业管理"⟩
theorem rule_f6387d871123_4 (e : Evidence) (c : Claim) :
    review check_f6387d871123_4 e c = .matchesText ↔ applies check_f6387d871123_4 e c :=
  matches_iff check_f6387d871123_4 e c
example : tests check_f6387d871123_4 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第五条（节选）　本市支持在物业管理区域内成立业主大会、选举产生业主委员会决定物业管理区域内的重大事项及有关共有部分利用和管理等事项。
支持事项
-/
def check_f6387d871123_5 : Rule := ⟨.support, "本市", none, "在物业管理区域内成立业主大会、选举产生业主委员会决定物业管理区域内的重大事项及有关共有部分利用和管理等事项"⟩
theorem rule_f6387d871123_5 (e : Evidence) (c : Claim) :
    review check_f6387d871123_5 e c = .matchesText ↔ applies check_f6387d871123_5 e c :=
  matches_iff check_f6387d871123_5 e c
example : tests check_f6387d871123_5 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十二条（节选）　支持、鼓励物业服务企业加入行业协会。
鼓励与支持事项
-/
def check_f6387d871123_12 : Rule := ⟨.both, "", none, "物业服务企业加入行业协会"⟩
theorem rule_f6387d871123_12 (e : Evidence) (c : Claim) :
    review check_f6387d871123_12 e c = .matchesText ↔ applies check_f6387d871123_12 e c :=
  matches_iff check_f6387d871123_12 e c
example : tests check_f6387d871123_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第二十二条（节选）　鼓励公共交通工具、公共文化体育设施、公园、景区等的经营管理单位对在本市献血的个人给予优待。
鼓励事项
-/
def check_04091771d681_22 : Rule := ⟨.encourage, "", none, "公共交通工具、公共文化体育设施、公园、景区等的经营管理单位对在本市献血的个人给予优待"⟩
theorem rule_04091771d681_22 (e : Evidence) (c : Claim) :
    review check_04091771d681_22 e c = .matchesText ↔ applies check_04091771d681_22 e c :=
  matches_iff check_04091771d681_22 e c
example : tests check_04091771d681_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第二十四条（节选）　鼓励个人和组织开展献血宣传、献血者关爱以及协助招募献血者等志愿服务活动。
鼓励事项
-/
def check_04091771d681_24 : Rule := ⟨.encourage, "", none, "个人和组织开展献血宣传、献血者关爱以及协助招募献血者等志愿服务活动"⟩
theorem rule_04091771d681_24 (e : Evidence) (c : Claim) :
    review check_04091771d681_24 e c = .matchesText ↔ applies check_04091771d681_24 e c :=
  matches_iff check_04091771d681_24 e c
example : tests check_04091771d681_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第四十四条（节选）　鼓励医疗机构、血站、科研院所和高等学校在提高血液利用效率、保障血液安全、优化献血服务等方面开展科研攻关与合作。
鼓励事项
-/
def check_04091771d681_44 : Rule := ⟨.encourage, "", none, "医疗机构、血站、科研院所和高等学校在提高血液利用效率、保障血液安全、优化献血服务等方面开展科研攻关与合作"⟩
theorem rule_04091771d681_44 (e : Evidence) (c : Claim) :
    review check_04091771d681_44 e c = .matchesText ↔ applies check_04091771d681_44 e c :=
  matches_iff check_04091771d681_44 e c
example : tests check_04091771d681_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第九条（节选）　本市鼓励单位和个人使用再利用产品、再生产品以及其他有利于生活垃圾减量化、资源化的产品。
鼓励事项
-/
def check_1cbc7a1b3f49_9 : Rule := ⟨.encourage, "本市", none, "单位和个人使用再利用产品、再生产品以及其他有利于生活垃圾减量化、资源化的产品"⟩
theorem rule_1cbc7a1b3f49_9 (e : Evidence) (c : Claim) :
    review check_1cbc7a1b3f49_9 e c = .matchesText ↔ applies check_1cbc7a1b3f49_9 e c :=
  matches_iff check_1cbc7a1b3f49_9 e c
example : tests check_1cbc7a1b3f49_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十六条（节选）　鼓励当事人采用时间戳、区块链等电子存证技术获取、固定知识产权保护相关证据。
鼓励事项
-/
def check_37cf4ece56e5_26 : Rule := ⟨.encourage, "", none, "当事人采用时间戳、区块链等电子存证技术获取、固定知识产权保护相关证据"⟩
theorem rule_37cf4ece56e5_26 (e : Evidence) (c : Claim) :
    review check_37cf4ece56e5_26 e c = .matchesText ↔ applies check_37cf4ece56e5_26 e c :=
  matches_iff check_37cf4ece56e5_26 e c
example : tests check_37cf4ece56e5_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十五条（节选）　鼓励有条件的高等院校、科研机构向社会开放知识产权信息服务资源。
鼓励事项
-/
def check_37cf4ece56e5_45 : Rule := ⟨.encourage, "", some "有条件的", "高等院校、科研机构向社会开放知识产权信息服务资源"⟩
theorem rule_37cf4ece56e5_45 (e : Evidence) (c : Claim) :
    review check_37cf4ece56e5_45 e c = .matchesText ↔ applies check_37cf4ece56e5_45 e c :=
  matches_iff check_37cf4ece56e5_45 e c
example : tests check_37cf4ece56e5_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十七条（节选）　鼓励发展高附加值的知识产权服务。
鼓励事项
-/
def check_37cf4ece56e5_47 : Rule := ⟨.encourage, "", none, "发展高附加值的知识产权服务"⟩
theorem rule_37cf4ece56e5_47 (e : Evidence) (c : Claim) :
    review check_37cf4ece56e5_47 e c = .matchesText ↔ applies check_37cf4ece56e5_47 e c :=
  matches_iff check_37cf4ece56e5_47 e c
example : tests check_37cf4ece56e5_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第五十一条（节选）　鼓励知识产权服务机构、法律服务机构等提供便捷、高效的知识产权纠纷调解服务。
鼓励事项
-/
def check_37cf4ece56e5_51 : Rule := ⟨.encourage, "", none, "知识产权服务机构、法律服务机构等提供便捷、高效的知识产权纠纷调解服务"⟩
theorem rule_37cf4ece56e5_51 (e : Evidence) (c : Claim) :
    review check_37cf4ece56e5_51 e c = .matchesText ↔ applies check_37cf4ece56e5_51 e c :=
  matches_iff check_37cf4ece56e5_51 e c
example : tests check_37cf4ece56e5_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第十九条（节选）　鼓励社会单位开展植物新品种测试、种子质量检测工作。
鼓励事项
-/
def check_ea7d5f1b9db0_19 : Rule := ⟨.encourage, "", none, "社会单位开展植物新品种测试、种子质量检测工作"⟩
theorem rule_ea7d5f1b9db0_19 (e : Evidence) (c : Claim) :
    review check_ea7d5f1b9db0_19 e c = .matchesText ↔ applies check_ea7d5f1b9db0_19 e c :=
  matches_iff check_ea7d5f1b9db0_19 e c
example : tests check_ea7d5f1b9db0_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二十五条（节选）　鼓励和支持种业交流交易。
鼓励与支持事项
-/
def check_ea7d5f1b9db0_25 : Rule := ⟨.both, "", none, "种业交流交易"⟩
theorem rule_ea7d5f1b9db0_25 (e : Evidence) (c : Claim) :
    review check_ea7d5f1b9db0_25 e c = .matchesText ↔ applies check_ea7d5f1b9db0_25 e c :=
  matches_iff check_ea7d5f1b9db0_25 e c
example : tests check_ea7d5f1b9db0_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十六条（节选）　本市鼓励志愿者根据其专业知识、技能和志愿开展科普宣传、基层应对、心理疏导、社区服务、交通物流、社会秩序维护等应对突发公共卫生事件志愿服务活动。
鼓励事项
-/
def check_d0d3c410d074_36 : Rule := ⟨.encourage, "本市", none, "志愿者根据其专业知识、技能和志愿开展科普宣传、基层应对、心理疏导、社区服务、交通物流、社会秩序维护等应对突发公共卫生事件志愿服务活动"⟩
theorem rule_d0d3c410d074_36 (e : Evidence) (c : Claim) :
    review check_d0d3c410d074_36 e c = .matchesText ↔ applies check_d0d3c410d074_36 e c :=
  matches_iff check_d0d3c410d074_36 e c
example : tests check_d0d3c410d074_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十三条（节选）　本市鼓励商业保险机构开发突发公共卫生事件应急相关保险产品。
鼓励事项
-/
def check_d0d3c410d074_53 : Rule := ⟨.encourage, "本市", none, "商业保险机构开发突发公共卫生事件应急相关保险产品"⟩
theorem rule_d0d3c410d074_53 (e : Evidence) (c : Claim) :
    review check_d0d3c410d074_53 e c = .matchesText ↔ applies check_d0d3c410d074_53 e c :=
  matches_iff check_d0d3c410d074_53 e c
example : tests check_d0d3c410d074_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十四条（节选）　鼓励和支持社会信息资源的拥有者参与合作开发。
鼓励与支持事项
-/
def check_a87a2afb3323_24 : Rule := ⟨.both, "", none, "社会信息资源的拥有者参与合作开发"⟩
theorem rule_a87a2afb3323_24 (e : Evidence) (c : Claim) :
    review check_a87a2afb3323_24 e c = .matchesText ↔ applies check_a87a2afb3323_24 e c :=
  matches_iff check_a87a2afb3323_24 e c
example : tests check_a87a2afb3323_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十六条（节选）　鼓励屋顶绿化、立体绿化等多种形式的绿化。
鼓励事项
-/
def check_0073d439641f_26 : Rule := ⟨.encourage, "", none, "屋顶绿化、立体绿化等多种形式的绿化"⟩
theorem rule_0073d439641f_26 (e : Evidence) (c : Claim) :
    review check_0073d439641f_26 e c = .matchesText ↔ applies check_0073d439641f_26 e c :=
  matches_iff check_0073d439641f_26 e c
example : tests check_0073d439641f_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十二条（节选）　鼓励个人参加所在地区的义务植树活动。
鼓励事项
-/
def check_0073d439641f_32 : Rule := ⟨.encourage, "", none, "个人参加所在地区的义务植树活动"⟩
theorem rule_0073d439641f_32 (e : Evidence) (c : Claim) :
    review check_0073d439641f_32 e c = .matchesText ↔ applies check_0073d439641f_32 e c :=
  matches_iff check_0073d439641f_32 e c
example : tests check_0073d439641f_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第九条（节选）　本市支持自动驾驶汽车数据依法有序开放、授权使用和流通利用。
支持事项
-/
def check_ef82b6b0f7fb_9 : Rule := ⟨.support, "本市", none, "自动驾驶汽车数据依法有序开放、授权使用和流通利用"⟩
theorem rule_ef82b6b0f7fb_9 (e : Evidence) (c : Claim) :
    review check_ef82b6b0f7fb_9 e c = .matchesText ↔ applies check_ef82b6b0f7fb_9 e c :=
  matches_iff check_ef82b6b0f7fb_9 e c
example : tests check_ef82b6b0f7fb_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四条（节选）　鼓励居民委员会、村民委员会将节水行为规范纳入居民公约、村规民约。
鼓励事项
-/
def check_a06122e15e49_4 : Rule := ⟨.encourage, "", none, "居民委员会、村民委员会将节水行为规范纳入居民公约、村规民约"⟩
theorem rule_a06122e15e49_4 (e : Evidence) (c : Claim) :
    review check_a06122e15e49_4 e c = .matchesText ↔ applies check_a06122e15e49_4 e c :=
  matches_iff check_a06122e15e49_4 e c
example : tests check_a06122e15e49_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
