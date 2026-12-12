import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十五条（节选）　鼓励在自贸试验区设立各类金融法人机构、区域总部、业务总部、专业子公司、离岸金融中心、财富管理总部等；
鼓励事项
-/
def check_15853e7aa7af_35 : Rule := ⟨.encourage, "", none, "在自贸试验区设立各类金融法人机构、区域总部、业务总部、专业子公司、离岸金融中心、财富管理总部等"⟩
theorem rule_15853e7aa7af_35 (e : Evidence) (c : Claim) :
    review check_15853e7aa7af_35 e c = .matchesText ↔ applies check_15853e7aa7af_35 e c :=
  matches_iff check_15853e7aa7af_35 e c
example : tests check_15853e7aa7af_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六十五条（节选）　鼓励企业和个人使用信用产品和服务。
鼓励事项
-/
def check_15853e7aa7af_65 : Rule := ⟨.encourage, "", none, "企业和个人使用信用产品和服务"⟩
theorem rule_15853e7aa7af_65 (e : Evidence) (c : Claim) :
    review check_15853e7aa7af_65 e c = .matchesText ↔ applies check_15853e7aa7af_65 e c :=
  matches_iff check_15853e7aa7af_65 e c
example : tests check_15853e7aa7af_65 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第八十条（节选）　鼓励自贸试验区的商事纠纷当事人协议选择通过仲裁或者调解等方式解决商事纠纷。
鼓励事项
-/
def check_15853e7aa7af_80 : Rule := ⟨.encourage, "", none, "自贸试验区的商事纠纷当事人协议选择通过仲裁或者调解等方式解决商事纠纷"⟩
theorem rule_15853e7aa7af_80 (e : Evidence) (c : Claim) :
    review check_15853e7aa7af_80 e c = .matchesText ↔ applies check_15853e7aa7af_80 e c :=
  matches_iff check_15853e7aa7af_80 e c
example : tests check_15853e7aa7af_80 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第八十一条（节选）　鼓励商事纠纷当事人遵循意思自治原则化解商事纠纷。
鼓励事项
-/
def check_15853e7aa7af_81 : Rule := ⟨.encourage, "", none, "商事纠纷当事人遵循意思自治原则化解商事纠纷"⟩
theorem rule_15853e7aa7af_81 (e : Evidence) (c : Claim) :
    review check_15853e7aa7af_81 e c = .matchesText ↔ applies check_15853e7aa7af_81 e c :=
  matches_iff check_15853e7aa7af_81 e c
example : tests check_15853e7aa7af_81 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十五条（节选）　支持南沙建设集聚全品类的国际分拨中心。
支持事项
-/
def check_c761efce7b55_25 : Rule := ⟨.support, "", none, "南沙建设集聚全品类的国际分拨中心"⟩
theorem rule_c761efce7b55_25 (e : Evidence) (c : Claim) :
    review check_c761efce7b55_25 e c = .matchesText ↔ applies check_c761efce7b55_25 e c :=
  matches_iff check_c761efce7b55_25 e c
example : tests check_c761efce7b55_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十九条（节选）　支持港澳服务提供者在南沙开办养老、残疾人康复服务机构。
支持事项
-/
def check_c761efce7b55_39 : Rule := ⟨.support, "", none, "港澳服务提供者在南沙开办养老、残疾人康复服务机构"⟩
theorem rule_c761efce7b55_39 (e : Evidence) (c : Claim) :
    review check_c761efce7b55_39 e c = .matchesText ↔ applies check_c761efce7b55_39 e c :=
  matches_iff check_c761efce7b55_39 e c
example : tests check_c761efce7b55_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第四十四条（节选）　支持南沙依法开展粤港澳数据流动便利化和跨境应用；
支持事项
-/
def check_c761efce7b55_44 : Rule := ⟨.support, "", none, "南沙依法开展粤港澳数据流动便利化和跨境应用"⟩
theorem rule_c761efce7b55_44 (e : Evidence) (c : Claim) :
    review check_c761efce7b55_44 e c = .matchesText ↔ applies check_c761efce7b55_44 e c :=
  matches_iff check_c761efce7b55_44 e c
example : tests check_c761efce7b55_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第五十七条（节选）　支持境外商事调解组织经登记备案后依法合规开展业务。
支持事项
-/
def check_c761efce7b55_57 : Rule := ⟨.support, "", none, "境外商事调解组织经登记备案后依法合规开展业务"⟩
theorem rule_c761efce7b55_57 (e : Evidence) (c : Claim) :
    review check_c761efce7b55_57 e c = .matchesText ↔ applies check_c761efce7b55_57 e c :=
  matches_iff check_c761efce7b55_57 e c
example : tests check_c761efce7b55_57 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第七条（节选）　鼓励企业事业单位建立内部专利人才绩效评价和激励机制。
鼓励事项
-/
def check_507b1c70ffe5_7 : Rule := ⟨.encourage, "", none, "企业事业单位建立内部专利人才绩效评价和激励机制"⟩
theorem rule_507b1c70ffe5_7 (e : Evidence) (c : Claim) :
    review check_507b1c70ffe5_7 e c = .matchesText ↔ applies check_507b1c70ffe5_7 e c :=
  matches_iff check_507b1c70ffe5_7 e c
example : tests check_507b1c70ffe5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第十四条（节选）　鼓励企业事业单位和个人进行发明创造并申请专利。
鼓励事项
-/
def check_507b1c70ffe5_14 : Rule := ⟨.encourage, "", none, "企业事业单位和个人进行发明创造并申请专利"⟩
theorem rule_507b1c70ffe5_14 (e : Evidence) (c : Claim) :
    review check_507b1c70ffe5_14 e c = .matchesText ↔ applies check_507b1c70ffe5_14 e c :=
  matches_iff check_507b1c70ffe5_14 e c
example : tests check_507b1c70ffe5_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第十八条（节选）　鼓励担保机构优先为专利技术产业化项目提供融资担保。
鼓励事项
-/
def check_507b1c70ffe5_18 : Rule := ⟨.encourage, "", none, "担保机构优先为专利技术产业化项目提供融资担保"⟩
theorem rule_507b1c70ffe5_18 (e : Evidence) (c : Claim) :
    review check_507b1c70ffe5_18 e c = .matchesText ↔ applies check_507b1c70ffe5_18 e c :=
  matches_iff check_507b1c70ffe5_18 e c
example : tests check_507b1c70ffe5_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第六条（节选）　支持社会力量投资、捐赠、资助中医药事业。
支持事项
-/
def check_a5727a6fbf98_6 : Rule := ⟨.support, "", none, "社会力量投资、捐赠、资助中医药事业"⟩
theorem rule_a5727a6fbf98_6 (e : Evidence) (c : Claim) :
    review check_a5727a6fbf98_6 e c = .matchesText ↔ applies check_a5727a6fbf98_6 e c :=
  matches_iff check_a5727a6fbf98_6 e c
example : tests check_a5727a6fbf98_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第二十七条（节选）　支持研发具有自主知识产权的先进中医器械和中药制药设备；
支持事项
-/
def check_a5727a6fbf98_27 : Rule := ⟨.support, "", none, "研发具有自主知识产权的先进中医器械和中药制药设备"⟩
theorem rule_a5727a6fbf98_27 (e : Evidence) (c : Claim) :
    review check_a5727a6fbf98_27 e c = .matchesText ↔ applies check_a5727a6fbf98_27 e c :=
  matches_iff check_a5727a6fbf98_27 e c
example : tests check_a5727a6fbf98_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第二十四条（节选）　鼓励社会力量通过举办各类国际人才交流会和高新技术成果交易会等形式参与人才引进。
鼓励事项
-/
def check_e065a9c9c60c_24 : Rule := ⟨.encourage, "", none, "社会力量通过举办各类国际人才交流会和高新技术成果交易会等形式参与人才引进"⟩
theorem rule_e065a9c9c60c_24 (e : Evidence) (c : Claim) :
    review check_e065a9c9c60c_24 e c = .matchesText ↔ applies check_e065a9c9c60c_24 e c :=
  matches_iff check_e065a9c9c60c_24 e c
example : tests check_e065a9c9c60c_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第三十九条（节选）　鼓励实行哲学社会科学研究成果后期资助和事后奖励制度。
鼓励事项
-/
def check_e065a9c9c60c_39 : Rule := ⟨.encourage, "", none, "实行哲学社会科学研究成果后期资助和事后奖励制度"⟩
theorem rule_e065a9c9c60c_39 (e : Evidence) (c : Claim) :
    review check_e065a9c9c60c_39 e c = .matchesText ↔ applies check_e065a9c9c60c_39 e c :=
  matches_iff check_e065a9c9c60c_39 e c
example : tests check_e065a9c9c60c_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第三十八条（节选）　鼓励中小企业以及有关行业协会商会参与国际标准、国家标准、行业标准、地方标准和团体标准的制定。
鼓励事项
-/
def check_319a5831a2b3_38 : Rule := ⟨.encourage, "", none, "中小企业以及有关行业协会商会参与国际标准、国家标准、行业标准、地方标准和团体标准的制定"⟩
theorem rule_319a5831a2b3_38 (e : Evidence) (c : Claim) :
    review check_319a5831a2b3_38 e c = .matchesText ↔ applies check_319a5831a2b3_38 e c :=
  matches_iff check_319a5831a2b3_38 e c
example : tests check_319a5831a2b3_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第四十条（节选）　鼓励中小企业投保知识产权保险。
鼓励事项
-/
def check_319a5831a2b3_40 : Rule := ⟨.encourage, "", none, "中小企业投保知识产权保险"⟩
theorem rule_319a5831a2b3_40 (e : Evidence) (c : Claim) :
    review check_319a5831a2b3_40 e c = .matchesText ↔ applies check_319a5831a2b3_40 e c :=
  matches_iff check_319a5831a2b3_40 e c
example : tests check_319a5831a2b3_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第五十三条（节选）　鼓励中小企业根据发展需要购买社会化服务。
鼓励事项
-/
def check_319a5831a2b3_53 : Rule := ⟨.encourage, "", none, "中小企业根据发展需要购买社会化服务"⟩
theorem rule_319a5831a2b3_53 (e : Evidence) (c : Claim) :
    review check_319a5831a2b3_53 e c = .matchesText ↔ applies check_319a5831a2b3_53 e c :=
  matches_iff check_319a5831a2b3_53 e c
example : tests check_319a5831a2b3_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十条（节选）　支持产业承接地在产业转出地建设产业、科创、运营等载体。
支持事项
-/
def check_267877168b3a_10 : Rule := ⟨.support, "", none, "产业承接地在产业转出地建设产业、科创、运营等载体"⟩
theorem rule_267877168b3a_10 (e : Evidence) (c : Claim) :
    review check_267877168b3a_10 e c = .matchesText ↔ applies check_267877168b3a_10 e c :=
  matches_iff check_267877168b3a_10 e c
example : tests check_267877168b3a_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第二十条（节选）　鼓励各类农业经营主体合作建立农业生产、加工、仓储、销售等产业链供应链体系。
鼓励事项
-/
def check_267877168b3a_20 : Rule := ⟨.encourage, "", none, "各类农业经营主体合作建立农业生产、加工、仓储、销售等产业链供应链体系"⟩
theorem rule_267877168b3a_20 (e : Evidence) (c : Claim) :
    review check_267877168b3a_20 e c = .matchesText ↔ applies check_267877168b3a_20 e c :=
  matches_iff check_267877168b3a_20 e c
example : tests check_267877168b3a_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第二十一条（节选）　支持产业承接地和产业转出地合力培育助推产业有序转移的工业设计、工艺美术、文化创意、信息技术、融资租赁等现代服务业。
支持事项
-/
def check_267877168b3a_21 : Rule := ⟨.support, "", none, "产业承接地和产业转出地合力培育助推产业有序转移的工业设计、工艺美术、文化创意、信息技术、融资租赁等现代服务业"⟩
theorem rule_267877168b3a_21 (e : Evidence) (c : Claim) :
    review check_267877168b3a_21 e c = .matchesText ↔ applies check_267877168b3a_21 e c :=
  matches_iff check_267877168b3a_21 e c
example : tests check_267877168b3a_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第二十三条（节选）　支持产业帮扶协作双方在被帮扶方共建产业转移合作园区。
支持事项
-/
def check_267877168b3a_23 : Rule := ⟨.support, "", none, "产业帮扶协作双方在被帮扶方共建产业转移合作园区"⟩
theorem rule_267877168b3a_23 (e : Evidence) (c : Claim) :
    review check_267877168b3a_23 e c = .matchesText ↔ applies check_267877168b3a_23 e c :=
  matches_iff check_267877168b3a_23 e c
example : tests check_267877168b3a_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第九条（节选）　鼓励和支持各类市场主体投资海洋经济领域。
鼓励与支持事项
-/
def check_16d08a6506ba_9 : Rule := ⟨.both, "", none, "各类市场主体投资海洋经济领域"⟩
theorem rule_16d08a6506ba_9 (e : Evidence) (c : Claim) :
    review check_16d08a6506ba_9 e c = .matchesText ↔ applies check_16d08a6506ba_9 e c :=
  matches_iff check_16d08a6506ba_9 e c
example : tests check_16d08a6506ba_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第七条（节选）　鼓励和支持社会组织参与促进港澳青年来内地九市就业创业相关工作。
鼓励与支持事项
-/
def check_7f7d8a5744a6_7 : Rule := ⟨.both, "", none, "社会组织参与促进港澳青年来内地九市就业创业相关工作"⟩
theorem rule_7f7d8a5744a6_7 (e : Evidence) (c : Claim) :
    review check_7f7d8a5744a6_7 e c = .matchesText ↔ applies check_7f7d8a5744a6_7 e c :=
  matches_iff check_7f7d8a5744a6_7 e c
example : tests check_7f7d8a5744a6_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第二十条（节选）　支持在内地九市探索建立港澳地区职业技能类证书认可清单制度。
支持事项
-/
def check_7f7d8a5744a6_20 : Rule := ⟨.support, "", none, "在内地九市探索建立港澳地区职业技能类证书认可清单制度"⟩
theorem rule_7f7d8a5744a6_20 (e : Evidence) (c : Claim) :
    review check_7f7d8a5744a6_20 e c = .matchesText ↔ applies check_7f7d8a5744a6_20 e c :=
  matches_iff check_7f7d8a5744a6_20 e c
example : tests check_7f7d8a5744a6_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第二十九条（节选）　支持内地九市在荣誉表彰评选中结合实际推选在本地就业创业的港澳青年。
支持事项
-/
def check_7f7d8a5744a6_29 : Rule := ⟨.support, "", none, "内地九市在荣誉表彰评选中结合实际推选在本地就业创业的港澳青年"⟩
theorem rule_7f7d8a5744a6_29 (e : Evidence) (c : Claim) :
    review check_7f7d8a5744a6_29 e c = .matchesText ↔ applies check_7f7d8a5744a6_29 e c :=
  matches_iff check_7f7d8a5744a6_29 e c
example : tests check_7f7d8a5744a6_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第二十四条（节选）　支持大型企业联合中小微企业承担科技重大专项、科技基础设施建设、各类科技计划项目和高新技术产业化项目。
支持事项
-/
def check_2f3252d08cc9_24 : Rule := ⟨.support, "", none, "大型企业联合中小微企业承担科技重大专项、科技基础设施建设、各类科技计划项目和高新技术产业化项目"⟩
theorem rule_2f3252d08cc9_24 (e : Evidence) (c : Claim) :
    review check_2f3252d08cc9_24 e c = .matchesText ↔ applies check_2f3252d08cc9_24 e c :=
  matches_iff check_2f3252d08cc9_24 e c
example : tests check_2f3252d08cc9_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十八条（节选）　鼓励企业建立健全科技成果转化奖励机制。
鼓励事项
-/
def check_2f3252d08cc9_38 : Rule := ⟨.encourage, "", none, "企业建立健全科技成果转化奖励机制"⟩
theorem rule_2f3252d08cc9_38 (e : Evidence) (c : Claim) :
    review check_2f3252d08cc9_38 e c = .matchesText ↔ applies check_2f3252d08cc9_38 e c :=
  matches_iff check_2f3252d08cc9_38 e c
example : tests check_2f3252d08cc9_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第八条（节选）　支持在口岸、跨境公共交通工具的显著位置播报或者显示粤港澳相关地区气象预报、灾害性天气预警等信息。
支持事项
-/
def check_4559c37c485e_8 : Rule := ⟨.support, "", none, "在口岸、跨境公共交通工具的显著位置播报或者显示粤港澳相关地区气象预报、灾害性天气预警等信息"⟩
theorem rule_4559c37c485e_8 (e : Evidence) (c : Claim) :
    review check_4559c37c485e_8 e c = .matchesText ↔ applies check_4559c37c485e_8 e c :=
  matches_iff check_4559c37c485e_8 e c
example : tests check_4559c37c485e_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第八条（节选）　鼓励和支持公民、法人或者其他组织利用市场机制或者社会资源为全民健身活动提供产品和服务。
鼓励与支持事项
-/
def check_38b348623363_8 : Rule := ⟨.both, "", none, "公民、法人或者其他组织利用市场机制或者社会资源为全民健身活动提供产品和服务"⟩
theorem rule_38b348623363_8 (e : Evidence) (c : Claim) :
    review check_38b348623363_8 e c = .matchesText ↔ applies check_38b348623363_8 e c :=
  matches_iff check_38b348623363_8 e c
example : tests check_38b348623363_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第二十七条（节选）　鼓励社会各界通过开展志愿者助读、发放购书券、组织出版物捐赠等方式为重点群体阅读提供捐助和服务。
鼓励事项
-/
def check_ef7378746420_27 : Rule := ⟨.encourage, "", none, "社会各界通过开展志愿者助读、发放购书券、组织出版物捐赠等方式为重点群体阅读提供捐助和服务"⟩
theorem rule_ef7378746420_27 (e : Evidence) (c : Claim) :
    review check_ef7378746420_27 e c = .matchesText ↔ applies check_ef7378746420_27 e c :=
  matches_iff check_ef7378746420_27 e c
example : tests check_ef7378746420_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第三十三条（节选）　鼓励和支持教师、公务员、科技工作者、文艺工作者、新闻出版工作者、图书馆工作人员和高等院校学生等作为志愿者加入阅读推广人队伍。
鼓励与支持事项
-/
def check_ef7378746420_33 : Rule := ⟨.both, "", none, "教师、公务员、科技工作者、文艺工作者、新闻出版工作者、图书馆工作人员和高等院校学生等作为志愿者加入阅读推广人队伍"⟩
theorem rule_ef7378746420_33 (e : Evidence) (c : Claim) :
    review check_ef7378746420_33 e c = .matchesText ↔ applies check_ef7378746420_33 e c :=
  matches_iff check_ef7378746420_33 e c
example : tests check_ef7378746420_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第四十条（节选）　鼓励和支持在公共文化服务领域的学术研究、活动举办、资源互通、项目共建等方面加强国际交流合作。
鼓励与支持事项
-/
def check_984b277318d8_40 : Rule := ⟨.both, "", none, "在公共文化服务领域的学术研究、活动举办、资源互通、项目共建等方面加强国际交流合作"⟩
theorem rule_984b277318d8_40 (e : Evidence) (c : Claim) :
    review check_984b277318d8_40 e c = .matchesText ↔ applies check_984b277318d8_40 e c :=
  matches_iff check_984b277318d8_40 e c
example : tests check_984b277318d8_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第十六条（节选）　鼓励村民委员会、居民委员会、社会组织以及志愿者开展养老服务设施选址相关法律、法规和政策、知识的宣传。
鼓励事项
-/
def check_5097f06455cc_16 : Rule := ⟨.encourage, "", none, "村民委员会、居民委员会、社会组织以及志愿者开展养老服务设施选址相关法律、法规和政策、知识的宣传"⟩
theorem rule_5097f06455cc_16 (e : Evidence) (c : Claim) :
    review check_5097f06455cc_16 e c = .matchesText ↔ applies check_5097f06455cc_16 e c :=
  matches_iff check_5097f06455cc_16 e c
example : tests check_5097f06455cc_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第四十六条（节选）　支持符合条件的执业医师、注册护士到养老机构设立的医疗卫生机构多机构执业或者在养老机构内开办诊所、护理站。
支持事项
-/
def check_5097f06455cc_46 : Rule := ⟨.support, "", some "符合条件的", "执业医师、注册护士到养老机构设立的医疗卫生机构多机构执业或者在养老机构内开办诊所、护理站"⟩
theorem rule_5097f06455cc_46 (e : Evidence) (c : Claim) :
    review check_5097f06455cc_46 e c = .matchesText ↔ applies check_5097f06455cc_46 e c :=
  matches_iff check_5097f06455cc_46 e c
example : tests check_5097f06455cc_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第四十五条（节选）　鼓励建设集农村客运、物流、电商、旅游、餐饮购物、养护等多功能为一体的综合服务站。
鼓励事项
-/
def check_03304b9e1c24_45 : Rule := ⟨.encourage, "", none, "建设集农村客运、物流、电商、旅游、餐饮购物、养护等多功能为一体的综合服务站"⟩
theorem rule_03304b9e1c24_45 (e : Evidence) (c : Claim) :
    review check_03304b9e1c24_45 e c = .matchesText ↔ applies check_03304b9e1c24_45 e c :=
  matches_iff check_03304b9e1c24_45 e c
example : tests check_03304b9e1c24_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第七条（节选）　鼓励高等学校、职业学校（含技工学校）、科研机构、行业协会、商会以及其他组织开展制造业相关的政策咨询、协同创新、产业分析、交流合作等活动。
鼓励事项
-/
def check_6c2d48c4bdde_7 : Rule := ⟨.encourage, "", none, "高等学校、职业学校（含技工学校）、科研机构、行业协会、商会以及其他组织开展制造业相关的政策咨询、协同创新、产业分析、交流合作等活动"⟩
theorem rule_6c2d48c4bdde_7 (e : Evidence) (c : Claim) :
    review check_6c2d48c4bdde_7 e c = .matchesText ↔ applies check_6c2d48c4bdde_7 e c :=
  matches_iff check_6c2d48c4bdde_7 e c
example : tests check_6c2d48c4bdde_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第九条（节选）　鼓励专业机构、社会组织依法提供化妆品研究开发、标准制定、试验实验、检验检测、认证认可、培训教育等服务。
鼓励事项
-/
def check_da649505dfcc_9 : Rule := ⟨.encourage, "", none, "专业机构、社会组织依法提供化妆品研究开发、标准制定、试验实验、检验检测、认证认可、培训教育等服务"⟩
theorem rule_da649505dfcc_9 (e : Evidence) (c : Claim) :
    review check_da649505dfcc_9 e c = .matchesText ↔ applies check_da649505dfcc_9 e c :=
  matches_iff check_da649505dfcc_9 e c
example : tests check_da649505dfcc_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十一条（节选）　鼓励和支持华侨投资兴办产业。
鼓励与支持事项
-/
def check_09e86461a432_21 : Rule := ⟨.both, "", none, "华侨投资兴办产业"⟩
theorem rule_09e86461a432_21 (e : Evidence) (c : Claim) :
    review check_09e86461a432_21 e c = .matchesText ↔ applies check_09e86461a432_21 e c :=
  matches_iff check_09e86461a432_21 e c
example : tests check_09e86461a432_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第十六条（节选）　鼓励和支持保险企业开展与固体废物污染环境防治相关的责任保险工作。
鼓励与支持事项
-/
def check_1a1749b365d1_16 : Rule := ⟨.both, "", none, "保险企业开展与固体废物污染环境防治相关的责任保险工作"⟩
theorem rule_1a1749b365d1_16 (e : Evidence) (c : Claim) :
    review check_1a1749b365d1_16 e c = .matchesText ↔ applies check_1a1749b365d1_16 e c :=
  matches_iff check_1a1749b365d1_16 e c
example : tests check_1a1749b365d1_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第十九条（节选）　鼓励社会力量依法投资、建设和运营固体废物处置设施。
鼓励事项
-/
def check_1a1749b365d1_19 : Rule := ⟨.encourage, "", none, "社会力量依法投资、建设和运营固体废物处置设施"⟩
theorem rule_1a1749b365d1_19 (e : Evidence) (c : Claim) :
    review check_1a1749b365d1_19 e c = .matchesText ↔ applies check_1a1749b365d1_19 e c :=
  matches_iff check_1a1749b365d1_19 e c
example : tests check_1a1749b365d1_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第二十四条（节选）　鼓励、支持社会组织和个人依法开展国防教育活动。
鼓励与支持事项
-/
def check_39cdaeadabad_24 : Rule := ⟨.both, "", none, "社会组织和个人依法开展国防教育活动"⟩
theorem rule_39cdaeadabad_24 (e : Evidence) (c : Claim) :
    review check_39cdaeadabad_24 e c = .matchesText ↔ applies check_39cdaeadabad_24 e c :=
  matches_iff check_39cdaeadabad_24 e c
example : tests check_39cdaeadabad_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第四十五条（节选）　鼓励土地储备机构指导农村集体经济组织开展集体经营性建设用地的前期开发、管护等工作。
鼓励事项
-/
def check_1495b88b4382_45 : Rule := ⟨.encourage, "", none, "土地储备机构指导农村集体经济组织开展集体经营性建设用地的前期开发、管护等工作"⟩
theorem rule_1495b88b4382_45 (e : Evidence) (c : Claim) :
    review check_1495b88b4382_45 e c = .matchesText ↔ applies check_1495b88b4382_45 e c :=
  matches_iff check_1495b88b4382_45 e c
example : tests check_1495b88b4382_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第二十二条（节选）　鼓励乡镇人民政府、街道办事处建立方志馆。
鼓励事项
-/
def check_86e00acbdc40_22 : Rule := ⟨.encourage, "", none, "乡镇人民政府、街道办事处建立方志馆"⟩
theorem rule_86e00acbdc40_22 (e : Evidence) (c : Claim) :
    review check_86e00acbdc40_22 e c = .matchesText ↔ applies check_86e00acbdc40_22 e c :=
  matches_iff check_86e00acbdc40_22 e c
example : tests check_86e00acbdc40_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文节选
第十八条（节选）　鼓励地理标志管理人探索开展地理标志产区等级划分。
鼓励事项
-/
def check_10d10634e36c_18 : Rule := ⟨.encourage, "", none, "地理标志管理人探索开展地理标志产区等级划分"⟩
theorem rule_10d10634e36c_18 (e : Evidence) (c : Claim) :
    review check_10d10634e36c_18 e c = .matchesText ↔ applies check_10d10634e36c_18 e c :=
  matches_iff check_10d10634e36c_18 e c
example : tests check_10d10634e36c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第九条（节选）　鼓励志愿服务组织和志愿者开展生活垃圾分类的宣传、示范和监督等活动。
鼓励事项
-/
def check_f58a6e422c0b_9 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者开展生活垃圾分类的宣传、示范和监督等活动"⟩
theorem rule_f58a6e422c0b_9 (e : Evidence) (c : Claim) :
    review check_f58a6e422c0b_9 e c = .matchesText ↔ applies check_f58a6e422c0b_9 e c :=
  matches_iff check_f58a6e422c0b_9 e c
example : tests check_f58a6e422c0b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第二十二条（节选）　鼓励有条件的产生餐厨垃圾的单位对餐厨垃圾进行分选、脱水等预处理。
鼓励事项
-/
def check_f58a6e422c0b_22 : Rule := ⟨.encourage, "", some "有条件的", "产生餐厨垃圾的单位对餐厨垃圾进行分选、脱水等预处理"⟩
theorem rule_f58a6e422c0b_22 (e : Evidence) (c : Claim) :
    review check_f58a6e422c0b_22 e c = .matchesText ↔ applies check_f58a6e422c0b_22 e c :=
  matches_iff check_f58a6e422c0b_22 e c
example : tests check_f58a6e422c0b_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第四条（节选）　鼓励开展城市设计工作。
鼓励事项
-/
def check_af315c3996bd_4 : Rule := ⟨.encourage, "", none, "开展城市设计工作"⟩
theorem rule_af315c3996bd_4 (e : Evidence) (c : Claim) :
    review check_af315c3996bd_4 e c = .matchesText ↔ applies check_af315c3996bd_4 e c :=
  matches_iff check_af315c3996bd_4 e c
example : tests check_af315c3996bd_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第七条（节选）　鼓励单位和个人通过造林绿化、抚育管护、自然保护、认种认养、设施修建、捐资捐物、志愿服务等形式参与城市绿化。
鼓励事项
-/
def check_1048d414593e_7 : Rule := ⟨.encourage, "", none, "单位和个人通过造林绿化、抚育管护、自然保护、认种认养、设施修建、捐资捐物、志愿服务等形式参与城市绿化"⟩
theorem rule_1048d414593e_7 (e : Evidence) (c : Claim) :
    review check_1048d414593e_7 e c = .matchesText ↔ applies check_1048d414593e_7 e c :=
  matches_iff check_1048d414593e_7 e c
example : tests check_1048d414593e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第二十三条（节选）　鼓励有条件的机关、企业事业单位向社会开放共享本单位附属绿地。
鼓励事项
-/
def check_1048d414593e_23 : Rule := ⟨.encourage, "", some "有条件的", "机关、企业事业单位向社会开放共享本单位附属绿地"⟩
theorem rule_1048d414593e_23 (e : Evidence) (c : Claim) :
    review check_1048d414593e_23 e c = .matchesText ↔ applies check_1048d414593e_23 e c :=
  matches_iff check_1048d414593e_23 e c
example : tests check_1048d414593e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十六条（节选）　鼓励学生、学生父母或者其他监护人投保学生意外伤害和疾病等保险。
鼓励事项
-/
def check_1f6be3fb7d81_66 : Rule := ⟨.encourage, "", none, "学生、学生父母或者其他监护人投保学生意外伤害和疾病等保险"⟩
theorem rule_1f6be3fb7d81_66 (e : Evidence) (c : Claim) :
    review check_1f6be3fb7d81_66 e c = .matchesText ↔ applies check_1f6be3fb7d81_66 e c :=
  matches_iff check_1f6be3fb7d81_66 e c
example : tests check_1f6be3fb7d81_66 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第九条（节选）　鼓励和支持单位、个人通过捐赠、志愿服务等方式参与反家庭暴力工作。
鼓励与支持事项
-/
def check_ba712d508c39_9 : Rule := ⟨.both, "", none, "单位、个人通过捐赠、志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_ba712d508c39_9 (e : Evidence) (c : Claim) :
    review check_ba712d508c39_9 e c = .matchesText ↔ applies check_ba712d508c39_9 e c :=
  matches_iff check_ba712d508c39_9 e c
example : tests check_ba712d508c39_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第九条（节选）　鼓励台湾同胞投资者在职业教育领域与本省开展合作办学。
鼓励事项
-/
def check_96c1fcec6903_9 : Rule := ⟨.encourage, "", none, "台湾同胞投资者在职业教育领域与本省开展合作办学"⟩
theorem rule_96c1fcec6903_9 (e : Evidence) (c : Claim) :
    review check_96c1fcec6903_9 e c = .matchesText ↔ applies check_96c1fcec6903_9 e c :=
  matches_iff check_96c1fcec6903_9 e c
example : tests check_96c1fcec6903_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第十五条（节选）　鼓励和支持在本省工作、居住的港澳妇女加入当地妇女组织。
鼓励与支持事项
-/
def check_085a7ebd5578_15 : Rule := ⟨.both, "", none, "在本省工作、居住的港澳妇女加入当地妇女组织"⟩
theorem rule_085a7ebd5578_15 (e : Evidence) (c : Claim) :
    review check_085a7ebd5578_15 e c = .matchesText ↔ applies check_085a7ebd5578_15 e c :=
  matches_iff check_085a7ebd5578_15 e c
example : tests check_085a7ebd5578_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第四十七条（节选）　鼓励各类就业服务机构为就业困难人员提供免费就业服务。
鼓励事项
-/
def check_2445601d2c54_47 : Rule := ⟨.encourage, "", none, "各类就业服务机构为就业困难人员提供免费就业服务"⟩
theorem rule_2445601d2c54_47 (e : Evidence) (c : Claim) :
    review check_2445601d2c54_47 e c = .matchesText ↔ applies check_2445601d2c54_47 e c :=
  matches_iff check_2445601d2c54_47 e c
example : tests check_2445601d2c54_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十七条（节选）　支持乡镇（街道）工会为劳动者提供法律服务。
支持事项
-/
def check_9aa041a76dfb_17 : Rule := ⟨.support, "", none, "乡镇（街道）工会为劳动者提供法律服务"⟩
theorem rule_9aa041a76dfb_17 (e : Evidence) (c : Claim) :
    review check_9aa041a76dfb_17 e c = .matchesText ↔ applies check_9aa041a76dfb_17 e c :=
  matches_iff check_9aa041a76dfb_17 e c
example : tests check_9aa041a76dfb_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第六条（节选）　鼓励和支持企业、高等院校、科研机构开展循环经济技术研究、开发、创新和推广。
鼓励与支持事项
-/
def check_c16cb11b4deb_6 : Rule := ⟨.both, "", none, "企业、高等院校、科研机构开展循环经济技术研究、开发、创新和推广"⟩
theorem rule_c16cb11b4deb_6 (e : Evidence) (c : Claim) :
    review check_c16cb11b4deb_6 e c = .matchesText ↔ applies check_c16cb11b4deb_6 e c :=
  matches_iff check_c16cb11b4deb_6 e c
example : tests check_c16cb11b4deb_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第三十五条（节选）　鼓励各类节能灯、电池生产使用无毒无害原料。
鼓励事项
-/
def check_c16cb11b4deb_35 : Rule := ⟨.encourage, "", none, "各类节能灯、电池生产使用无毒无害原料"⟩
theorem rule_c16cb11b4deb_35 (e : Evidence) (c : Claim) :
    review check_c16cb11b4deb_35 e c = .matchesText ↔ applies check_c16cb11b4deb_35 e c :=
  matches_iff check_c16cb11b4deb_35 e c
example : tests check_c16cb11b4deb_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第七条（节选）　鼓励利用信息网络进行电子招标投标。
鼓励事项
-/
def check_5a53884468f0_7 : Rule := ⟨.encourage, "", none, "利用信息网络进行电子招标投标"⟩
theorem rule_5a53884468f0_7 (e : Evidence) (c : Claim) :
    review check_5a53884468f0_7 e c = .matchesText ↔ applies check_5a53884468f0_7 e c :=
  matches_iff check_5a53884468f0_7 e c
example : tests check_5a53884468f0_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第二十九条（节选）　鼓励招标人在招标投标活动中应用信用信息和信用评价结果等公共信息。
鼓励事项
-/
def check_5a53884468f0_29 : Rule := ⟨.encourage, "", none, "招标人在招标投标活动中应用信用信息和信用评价结果等公共信息"⟩
theorem rule_5a53884468f0_29 (e : Evidence) (c : Claim) :
    review check_5a53884468f0_29 e c = .matchesText ↔ applies check_5a53884468f0_29 e c :=
  matches_iff check_5a53884468f0_29 e c
example : tests check_5a53884468f0_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第三十一条（节选）　各级人民政府鼓励教育工作者从事残疾人教育工作。
鼓励事项
-/
def check_effc2d126e0f_31 : Rule := ⟨.encourage, "各级人民政府", none, "教育工作者从事残疾人教育工作"⟩
theorem rule_effc2d126e0f_31 (e : Evidence) (c : Claim) :
    review check_effc2d126e0f_31 e c = .matchesText ↔ applies check_effc2d126e0f_31 e c :=
  matches_iff check_effc2d126e0f_31 e c
example : tests check_effc2d126e0f_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第五十九条（节选）　鼓励基础电信运营企业推出适合聋人、盲人的电信消费优惠套餐。
鼓励事项
-/
def check_effc2d126e0f_59 : Rule := ⟨.encourage, "", none, "基础电信运营企业推出适合聋人、盲人的电信消费优惠套餐"⟩
theorem rule_effc2d126e0f_59 (e : Evidence) (c : Claim) :
    review check_effc2d126e0f_59 e c = .matchesText ↔ applies check_effc2d126e0f_59 e c :=
  matches_iff check_effc2d126e0f_59 e c
example : tests check_effc2d126e0f_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二十六条（节选）　鼓励民办学校购买校方责任险等保险。
鼓励事项
-/
def check_3af66db4b8d8_26 : Rule := ⟨.encourage, "", none, "民办学校购买校方责任险等保险"⟩
theorem rule_3af66db4b8d8_26 (e : Evidence) (c : Claim) :
    review check_3af66db4b8d8_26 e c = .matchesText ↔ applies check_3af66db4b8d8_26 e c :=
  matches_iff check_3af66db4b8d8_26 e c
example : tests check_3af66db4b8d8_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十一条（节选）　鼓励企业捐资助学。
鼓励事项
-/
def check_3af66db4b8d8_31 : Rule := ⟨.encourage, "", none, "企业捐资助学"⟩
theorem rule_3af66db4b8d8_31 (e : Evidence) (c : Claim) :
    review check_3af66db4b8d8_31 e c = .matchesText ↔ applies check_3af66db4b8d8_31 e c :=
  matches_iff check_3af66db4b8d8_31 e c
example : tests check_3af66db4b8d8_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十三条（节选）　鼓励科技人员在民族自治地方创办企业。
鼓励事项
-/
def check_20b9e05bf9b0_23 : Rule := ⟨.encourage, "", none, "科技人员在民族自治地方创办企业"⟩
theorem rule_20b9e05bf9b0_23 (e : Evidence) (c : Claim) :
    review check_20b9e05bf9b0_23 e c = .matchesText ↔ applies check_20b9e05bf9b0_23 e c :=
  matches_iff check_20b9e05bf9b0_23 e c
example : tests check_20b9e05bf9b0_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第四十七条（节选）　鼓励城乡居民使用节水型设备和器具。
鼓励事项
-/
def check_f60d1610963a_47 : Rule := ⟨.encourage, "", none, "城乡居民使用节水型设备和器具"⟩
theorem rule_f60d1610963a_47 (e : Evidence) (c : Claim) :
    review check_f60d1610963a_47 e c = .matchesText ↔ applies check_f60d1610963a_47 e c :=
  matches_iff check_f60d1610963a_47 e c
example : tests check_f60d1610963a_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十八条（节选）　鼓励用人单位为职工提供家庭教育服务。
鼓励事项
-/
def check_b7f049e921a7_18 : Rule := ⟨.encourage, "", none, "用人单位为职工提供家庭教育服务"⟩
theorem rule_b7f049e921a7_18 (e : Evidence) (c : Claim) :
    review check_b7f049e921a7_18 e c = .matchesText ↔ applies check_b7f049e921a7_18 e c :=
  matches_iff check_b7f049e921a7_18 e c
example : tests check_b7f049e921a7_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第六条（节选）　鼓励金融、保险机构开展工程质量担保和工程质量保险业务；
鼓励事项
-/
def check_fd2496bc8ea2_6 : Rule := ⟨.encourage, "", none, "金融、保险机构开展工程质量担保和工程质量保险业务"⟩
theorem rule_fd2496bc8ea2_6 (e : Evidence) (c : Claim) :
    review check_fd2496bc8ea2_6 e c = .matchesText ↔ applies check_fd2496bc8ea2_6 e c :=
  matches_iff check_fd2496bc8ea2_6 e c
example : tests check_fd2496bc8ea2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第六条（节选）　鼓励志愿者、志愿服务组织和志愿服务对象通过志愿服务信息系统开展注册登记、信息发布、供需对接、服务记录等活动。
鼓励事项
-/
def check_2965f1952397_6 : Rule := ⟨.encourage, "", none, "志愿者、志愿服务组织和志愿服务对象通过志愿服务信息系统开展注册登记、信息发布、供需对接、服务记录等活动"⟩
theorem rule_2965f1952397_6 (e : Evidence) (c : Claim) :
    review check_2965f1952397_6 e c = .matchesText ↔ applies check_2965f1952397_6 e c :=
  matches_iff check_2965f1952397_6 e c
example : tests check_2965f1952397_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第三十二条（节选）　鼓励和支持新时代文明实践中心开展志愿服务工作。
鼓励与支持事项
-/
def check_2965f1952397_32 : Rule := ⟨.both, "", none, "新时代文明实践中心开展志愿服务工作"⟩
theorem rule_2965f1952397_32 (e : Evidence) (c : Claim) :
    review check_2965f1952397_32 e c = .matchesText ↔ applies check_2965f1952397_32 e c :=
  matches_iff check_2965f1952397_32 e c
example : tests check_2965f1952397_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第三十三条（节选）　鼓励公共服务机构、公共交通单位开展志愿服务公益宣传。
鼓励事项
-/
def check_2965f1952397_33 : Rule := ⟨.encourage, "", none, "公共服务机构、公共交通单位开展志愿服务公益宣传"⟩
theorem rule_2965f1952397_33 (e : Evidence) (c : Claim) :
    review check_2965f1952397_33 e c = .matchesText ↔ applies check_2965f1952397_33 e c :=
  matches_iff check_2965f1952397_33 e c
example : tests check_2965f1952397_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第四十二条（节选）　鼓励快递经营企业直接向一线快递从业人员支付投递费用。
鼓励事项
-/
def check_cddbaa8c4725_42 : Rule := ⟨.encourage, "", none, "快递经营企业直接向一线快递从业人员支付投递费用"⟩
theorem rule_cddbaa8c4725_42 (e : Evidence) (c : Claim) :
    review check_cddbaa8c4725_42 e c = .matchesText ↔ applies check_cddbaa8c4725_42 e c :=
  matches_iff check_cddbaa8c4725_42 e c
example : tests check_cddbaa8c4725_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第十四条（节选）　支持企业、职业学校建设技能人才培训中心、产教融合实训基地、高技能人才培训基地、公共实训基地、技能大师工作室、劳模和工匠人才创新工作室等。
支持事项
-/
def check_eeaad685b987_14 : Rule := ⟨.support, "", none, "企业、职业学校建设技能人才培训中心、产教融合实训基地、高技能人才培训基地、公共实训基地、技能大师工作室、劳模和工匠人才创新工作室等"⟩
theorem rule_eeaad685b987_14 (e : Evidence) (c : Claim) :
    review check_eeaad685b987_14 e c = .matchesText ↔ applies check_eeaad685b987_14 e c :=
  matches_iff check_eeaad685b987_14 e c
example : tests check_eeaad685b987_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第十九条（节选）　支持有条件的企业设立特级技师和首席技师岗位。
支持事项
-/
def check_eeaad685b987_19 : Rule := ⟨.support, "", some "有条件的", "企业设立特级技师和首席技师岗位"⟩
theorem rule_eeaad685b987_19 (e : Evidence) (c : Claim) :
    review check_eeaad685b987_19 e c = .matchesText ↔ applies check_eeaad685b987_19 e c :=
  matches_iff check_eeaad685b987_19 e c
example : tests check_eeaad685b987_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第二十八条（节选）　鼓励用人单位参照高级管理人员标准落实高技能领军人才待遇。
鼓励事项
-/
def check_eeaad685b987_28 : Rule := ⟨.encourage, "", none, "用人单位参照高级管理人员标准落实高技能领军人才待遇"⟩
theorem rule_eeaad685b987_28 (e : Evidence) (c : Claim) :
    review check_eeaad685b987_28 e c = .matchesText ↔ applies check_eeaad685b987_28 e c :=
  matches_iff check_eeaad685b987_28 e c
example : tests check_eeaad685b987_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第十四条（节选）　鼓励为申请人提供预约办理、延时办理和节假日办理等便利化服务。
鼓励事项
-/
def check_dfc53b17879f_14 : Rule := ⟨.encourage, "", none, "为申请人提供预约办理、延时办理和节假日办理等便利化服务"⟩
theorem rule_dfc53b17879f_14 (e : Evidence) (c : Claim) :
    review check_dfc53b17879f_14 e c = .matchesText ↔ applies check_dfc53b17879f_14 e c :=
  matches_iff check_dfc53b17879f_14 e c
example : tests check_dfc53b17879f_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第八条（节选）　支持和鼓励各类市场主体参与数字经济领域投资建设。
鼓励与支持事项
-/
def check_d52d99da2583_8 : Rule := ⟨.both, "", none, "各类市场主体参与数字经济领域投资建设"⟩
theorem rule_d52d99da2583_8 (e : Evidence) (c : Claim) :
    review check_d52d99da2583_8 e c = .matchesText ↔ applies check_d52d99da2583_8 e c :=
  matches_iff check_d52d99da2583_8 e c
example : tests check_d52d99da2583_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第八条（节选）　鼓励企业事业单位、社会团体、个人和境外社会力量捐资兴建兴办公共文化设施。
鼓励事项
-/
def check_296539ecca20_8 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体、个人和境外社会力量捐资兴建兴办公共文化设施"⟩
theorem rule_296539ecca20_8 (e : Evidence) (c : Claim) :
    review check_296539ecca20_8 e c = .matchesText ↔ applies check_296539ecca20_8 e c :=
  matches_iff check_296539ecca20_8 e c
example : tests check_296539ecca20_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第二十五条（节选）　鼓励机关、社会团体、院校、企业和事业单位的内部文化设施向社会公众开放。
鼓励事项
-/
def check_296539ecca20_25 : Rule := ⟨.encourage, "", none, "机关、社会团体、院校、企业和事业单位的内部文化设施向社会公众开放"⟩
theorem rule_296539ecca20_25 (e : Evidence) (c : Claim) :
    review check_296539ecca20_25 e c = .matchesText ↔ applies check_296539ecca20_25 e c :=
  matches_iff check_296539ecca20_25 e c
example : tests check_296539ecca20_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第四条（节选）　鼓励各类市场主体、社会组织和个人等参与新型农村集体经济发展促进活动。
鼓励事项
-/
def check_dcaef41681b2_4 : Rule := ⟨.encourage, "", none, "各类市场主体、社会组织和个人等参与新型农村集体经济发展促进活动"⟩
theorem rule_dcaef41681b2_4 (e : Evidence) (c : Claim) :
    review check_dcaef41681b2_4 e c = .matchesText ↔ applies check_dcaef41681b2_4 e c :=
  matches_iff check_dcaef41681b2_4 e c
example : tests check_dcaef41681b2_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第十九条（节选）　支持企业事业单位、社会组织、个人等社会力量以捐助、捐赠、组织公益活动、提供志愿服务等方式参与林业资源保护发展工作。
支持事项
-/
def check_bbca3833c592_19 : Rule := ⟨.support, "", none, "企业事业单位、社会组织、个人等社会力量以捐助、捐赠、组织公益活动、提供志愿服务等方式参与林业资源保护发展工作"⟩
theorem rule_bbca3833c592_19 (e : Evidence) (c : Claim) :
    review check_bbca3833c592_19 e c = .matchesText ↔ applies check_bbca3833c592_19 e c :=
  matches_iff check_bbca3833c592_19 e c
example : tests check_bbca3833c592_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第七条（节选）　鼓励行业协会、消费者协会、新闻单位和其他有关组织对生产、销售假冒伪劣商品违法行为进行监督。
鼓励事项
-/
def check_cc1bc7fc310f_7 : Rule := ⟨.encourage, "", none, "行业协会、消费者协会、新闻单位和其他有关组织对生产、销售假冒伪劣商品违法行为进行监督"⟩
theorem rule_cc1bc7fc310f_7 (e : Evidence) (c : Claim) :
    review check_cc1bc7fc310f_7 e c = .matchesText ↔ applies check_cc1bc7fc310f_7 e c :=
  matches_iff check_cc1bc7fc310f_7 e c
example : tests check_cc1bc7fc310f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第三条（节选）　鼓励采用推荐性标准。
鼓励事项
-/
def check_847b7b9ab5dc_3 : Rule := ⟨.encourage, "", none, "采用推荐性标准"⟩
theorem rule_847b7b9ab5dc_3 (e : Evidence) (c : Claim) :
    review check_847b7b9ab5dc_3 e c = .matchesText ↔ applies check_847b7b9ab5dc_3 e c :=
  matches_iff check_847b7b9ab5dc_3 e c
example : tests check_847b7b9ab5dc_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第二十四条（节选）　支持有条件的企业建立科学技术研究与标准研究同步、科技成果转化与标准制定同步、科技成果产业化与标准实施同步的工作机制。
支持事项
-/
def check_847b7b9ab5dc_24 : Rule := ⟨.support, "", some "有条件的", "企业建立科学技术研究与标准研究同步、科技成果转化与标准制定同步、科技成果产业化与标准实施同步的工作机制"⟩
theorem rule_847b7b9ab5dc_24 (e : Evidence) (c : Claim) :
    review check_847b7b9ab5dc_24 e c = .matchesText ↔ applies check_847b7b9ab5dc_24 e c :=
  matches_iff check_847b7b9ab5dc_24 e c
example : tests check_847b7b9ab5dc_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第二十五条（节选）　鼓励社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准。
鼓励事项
-/
def check_847b7b9ab5dc_25 : Rule := ⟨.encourage, "", none, "社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准"⟩
theorem rule_847b7b9ab5dc_25 (e : Evidence) (c : Claim) :
    review check_847b7b9ab5dc_25 e c = .matchesText ↔ applies check_847b7b9ab5dc_25 e c :=
  matches_iff check_847b7b9ab5dc_25 e c
example : tests check_847b7b9ab5dc_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第三十八条（节选）　鼓励和支持本省标准通过认证等方式获得国际认可。
鼓励与支持事项
-/
def check_847b7b9ab5dc_38 : Rule := ⟨.both, "", none, "本省标准通过认证等方式获得国际认可"⟩
theorem rule_847b7b9ab5dc_38 (e : Evidence) (c : Claim) :
    review check_847b7b9ab5dc_38 e c = .matchesText ↔ applies check_847b7b9ab5dc_38 e c :=
  matches_iff check_847b7b9ab5dc_38 e c
example : tests check_847b7b9ab5dc_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十二条（节选）　鼓励公民建立个人档案。
鼓励事项
-/
def check_a0809deadbb0_22 : Rule := ⟨.encourage, "", none, "公民建立个人档案"⟩
theorem rule_a0809deadbb0_22 (e : Evidence) (c : Claim) :
    review check_a0809deadbb0_22 e c = .matchesText ↔ applies check_a0809deadbb0_22 e c :=
  matches_iff check_a0809deadbb0_22 e c
example : tests check_a0809deadbb0_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十四条（节选）　鼓励社会组织和个人向综合档案馆、专门档案馆捐赠档案。
鼓励事项
-/
def check_a0809deadbb0_24 : Rule := ⟨.encourage, "", none, "社会组织和个人向综合档案馆、专门档案馆捐赠档案"⟩
theorem rule_a0809deadbb0_24 (e : Evidence) (c : Claim) :
    review check_a0809deadbb0_24 e c = .matchesText ↔ applies check_a0809deadbb0_24 e c :=
  matches_iff check_a0809deadbb0_24 e c
example : tests check_a0809deadbb0_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第十九条（节选）　鼓励气瓶充装单位定制在瓶体压制充装单位凸型标志的专用气瓶。
鼓励事项
-/
def check_77abbe477540_19 : Rule := ⟨.encourage, "", none, "气瓶充装单位定制在瓶体压制充装单位凸型标志的专用气瓶"⟩
theorem rule_77abbe477540_19 (e : Evidence) (c : Claim) :
    review check_77abbe477540_19 e c = .matchesText ↔ applies check_77abbe477540_19 e c :=
  matches_iff check_77abbe477540_19 e c
example : tests check_77abbe477540_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十一条（节选）　支持符合法律规定的机关和有关组织依法对污染水环境、破坏水生态等损害社会公共利益的行为提起公益诉讼。
支持事项
-/
def check_fa0ffd2b5a0f_11 : Rule := ⟨.support, "", none, "符合法律规定的机关和有关组织依法对污染水环境、破坏水生态等损害社会公共利益的行为提起公益诉讼"⟩
theorem rule_fa0ffd2b5a0f_11 (e : Evidence) (c : Claim) :
    review check_fa0ffd2b5a0f_11 e c = .matchesText ↔ applies check_fa0ffd2b5a0f_11 e c :=
  matches_iff check_fa0ffd2b5a0f_11 e c
example : tests check_fa0ffd2b5a0f_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第八条（节选）　支持符合条件的志愿者参与法律援助工作。
支持事项
-/
def check_722b769ff7dd_8 : Rule := ⟨.support, "", some "符合条件的", "志愿者参与法律援助工作"⟩
theorem rule_722b769ff7dd_8 (e : Evidence) (c : Claim) :
    review check_722b769ff7dd_8 e c = .matchesText ↔ applies check_722b769ff7dd_8 e c :=
  matches_iff check_722b769ff7dd_8 e c
example : tests check_722b769ff7dd_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十二条（节选）　支持深圳市创新合作区国民经济相关数据统计方式。
支持事项
-/
def check_4b047e1ff6a9_12 : Rule := ⟨.support, "", none, "深圳市创新合作区国民经济相关数据统计方式"⟩
theorem rule_4b047e1ff6a9_12 (e : Evidence) (c : Claim) :
    review check_4b047e1ff6a9_12 e c = .matchesText ↔ applies check_4b047e1ff6a9_12 e c :=
  matches_iff check_4b047e1ff6a9_12 e c
example : tests check_4b047e1ff6a9_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十四条（节选）　支持深圳市依法创新合作区财政预决算编制、审批和执行工作。
支持事项
-/
def check_4b047e1ff6a9_14 : Rule := ⟨.support, "", none, "深圳市依法创新合作区财政预决算编制、审批和执行工作"⟩
theorem rule_4b047e1ff6a9_14 (e : Evidence) (c : Claim) :
    review check_4b047e1ff6a9_14 e c = .matchesText ↔ applies check_4b047e1ff6a9_14 e c :=
  matches_iff check_4b047e1ff6a9_14 e c
example : tests check_4b047e1ff6a9_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十五条（节选）　鼓励和支持从事法律、会计、审计、资产评估、证券、保险、信息咨询、国际标准认证、人才服务等业务的机构或者组织在合作区开展业务。
鼓励与支持事项
-/
def check_4b047e1ff6a9_25 : Rule := ⟨.both, "", none, "从事法律、会计、审计、资产评估、证券、保险、信息咨询、国际标准认证、人才服务等业务的机构或者组织在合作区开展业务"⟩
theorem rule_4b047e1ff6a9_25 (e : Evidence) (c : Claim) :
    review check_4b047e1ff6a9_25 e c = .matchesText ↔ applies check_4b047e1ff6a9_25 e c :=
  matches_iff check_4b047e1ff6a9_25 e c
example : tests check_4b047e1ff6a9_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第三十条（节选）　各级人民政府鼓励开展海上自救互救和船东互保业务。
鼓励事项
-/
def check_47305c5ca850_30 : Rule := ⟨.encourage, "各级人民政府", none, "开展海上自救互救和船东互保业务"⟩
theorem rule_47305c5ca850_30 (e : Evidence) (c : Claim) :
    review check_47305c5ca850_30 e c = .matchesText ↔ applies check_47305c5ca850_30 e c :=
  matches_iff check_47305c5ca850_30 e c
example : tests check_47305c5ca850_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第三十四条（节选）　支持科学营造红树林。
支持事项
-/
def check_282842e0aa2d_34 : Rule := ⟨.support, "", none, "科学营造红树林"⟩
theorem rule_282842e0aa2d_34 (e : Evidence) (c : Claim) :
    review check_282842e0aa2d_34 e c = .matchesText ↔ applies check_282842e0aa2d_34 e c :=
  matches_iff check_282842e0aa2d_34 e c
example : tests check_282842e0aa2d_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第三十四条（节选）　鼓励燃气经营者和从事生产经营的燃气用户投保相关责任险。
鼓励事项
-/
def check_73217265eb57_34 : Rule := ⟨.encourage, "", none, "燃气经营者和从事生产经营的燃气用户投保相关责任险"⟩
theorem rule_73217265eb57_34 (e : Evidence) (c : Claim) :
    review check_73217265eb57_34 e c = .matchesText ↔ applies check_73217265eb57_34 e c :=
  matches_iff check_73217265eb57_34 e c
example : tests check_73217265eb57_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第五条（节选）　鼓励和支持志愿服务组织和志愿者参与爱国卫生工作。
鼓励与支持事项
-/
def check_27e71cb82a11_5 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与爱国卫生工作"⟩
theorem rule_27e71cb82a11_5 (e : Evidence) (c : Claim) :
    review check_27e71cb82a11_5 e c = .matchesText ↔ applies check_27e71cb82a11_5 e c :=
  matches_iff check_27e71cb82a11_5 e c
example : tests check_27e71cb82a11_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第五十四条（节选）　鼓励医疗卫生机构通过开设戒烟门诊、设置戒烟咨询热线等形式向公众提供戒烟服务。
鼓励事项
-/
def check_27e71cb82a11_54 : Rule := ⟨.encourage, "", none, "医疗卫生机构通过开设戒烟门诊、设置戒烟咨询热线等形式向公众提供戒烟服务"⟩
theorem rule_27e71cb82a11_54 (e : Evidence) (c : Claim) :
    review check_27e71cb82a11_54 e c = .matchesText ↔ applies check_27e71cb82a11_54 e c :=
  matches_iff check_27e71cb82a11_54 e c
example : tests check_27e71cb82a11_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第八条（节选）　鼓励特种设备节能技术的研究、开发、示范和推广。
鼓励事项
-/
def check_ecbb29321be5_8 : Rule := ⟨.encourage, "", none, "特种设备节能技术的研究、开发、示范和推广"⟩
theorem rule_ecbb29321be5_8 (e : Evidence) (c : Claim) :
    review check_ecbb29321be5_8 e c = .matchesText ↔ applies check_ecbb29321be5_8 e c :=
  matches_iff check_ecbb29321be5_8 e c
example : tests check_ecbb29321be5_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十一条（节选）　支持按照国家规定通过现场检查、非现场监管、自律管理等方式督促独立董事勤勉尽责。
支持事项
-/
def check_ddb64f830ec8_11 : Rule := ⟨.support, "", none, "按照国家规定通过现场检查、非现场监管、自律管理等方式督促独立董事勤勉尽责"⟩
theorem rule_ddb64f830ec8_11 (e : Evidence) (c : Claim) :
    review check_ddb64f830ec8_11 e c = .matchesText ↔ applies check_ddb64f830ec8_11 e c :=
  matches_iff check_ddb64f830ec8_11 e c
example : tests check_ddb64f830ec8_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十七条（节选）　鼓励企业与客户、供应商等通过签订协议、作出承诺等方式促进商业行为廉洁。
鼓励事项
-/
def check_ddb64f830ec8_17 : Rule := ⟨.encourage, "", none, "企业与客户、供应商等通过签订协议、作出承诺等方式促进商业行为廉洁"⟩
theorem rule_ddb64f830ec8_17 (e : Evidence) (c : Claim) :
    review check_ddb64f830ec8_17 e c = .matchesText ↔ applies check_ddb64f830ec8_17 e c :=
  matches_iff check_ddb64f830ec8_17 e c
example : tests check_ddb64f830ec8_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十八条（节选）　鼓励企业建立健全法律顾问、公司律师、财务顾问等制度机制。
鼓励事项
-/
def check_ddb64f830ec8_18 : Rule := ⟨.encourage, "", none, "企业建立健全法律顾问、公司律师、财务顾问等制度机制"⟩
theorem rule_ddb64f830ec8_18 (e : Evidence) (c : Claim) :
    review check_ddb64f830ec8_18 e c = .matchesText ↔ applies check_ddb64f830ec8_18 e c :=
  matches_iff check_ddb64f830ec8_18 e c
example : tests check_ddb64f830ec8_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十条（节选）　鼓励企业探索适合其发展的期权、限制性股票、员工持股计划等长效激励机制。
鼓励事项
-/
def check_ddb64f830ec8_20 : Rule := ⟨.encourage, "", none, "企业探索适合其发展的期权、限制性股票、员工持股计划等长效激励机制"⟩
theorem rule_ddb64f830ec8_20 (e : Evidence) (c : Claim) :
    review check_ddb64f830ec8_20 e c = .matchesText ↔ applies check_ddb64f830ec8_20 e c :=
  matches_iff check_ddb64f830ec8_20 e c
example : tests check_ddb64f830ec8_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十二条（节选）　支持企业牵头或者参与科技攻关任务、重大创新平台建设。
支持事项
-/
def check_ddb64f830ec8_22 : Rule := ⟨.support, "", none, "企业牵头或者参与科技攻关任务、重大创新平台建设"⟩
theorem rule_ddb64f830ec8_22 (e : Evidence) (c : Claim) :
    review check_ddb64f830ec8_22 e c = .matchesText ↔ applies check_ddb64f830ec8_22 e c :=
  matches_iff check_ddb64f830ec8_22 e c
example : tests check_ddb64f830ec8_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第三十条（节选）　支持企业将文化建设融入战略管理、生产经营、岗位培训、考核评价等全过程。
支持事项
-/
def check_ddb64f830ec8_30 : Rule := ⟨.support, "", none, "企业将文化建设融入战略管理、生产经营、岗位培训、考核评价等全过程"⟩
theorem rule_ddb64f830ec8_30 (e : Evidence) (c : Claim) :
    review check_ddb64f830ec8_30 e c = .matchesText ↔ applies check_ddb64f830ec8_30 e c :=
  matches_iff check_ddb64f830ec8_30 e c
example : tests check_ddb64f830ec8_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第三十一条（节选）　鼓励企业打造健康文明、昂扬向上、全员参与的职工文化；
鼓励事项
-/
def check_ddb64f830ec8_31 : Rule := ⟨.encourage, "", none, "企业打造健康文明、昂扬向上、全员参与的职工文化"⟩
theorem rule_ddb64f830ec8_31 (e : Evidence) (c : Claim) :
    review check_ddb64f830ec8_31 e c = .matchesText ↔ applies check_ddb64f830ec8_31 e c :=
  matches_iff check_ddb64f830ec8_31 e c
example : tests check_ddb64f830ec8_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第五十一条（节选）　鼓励在市场交易、企业管理、行业自律、融资信贷等活动中查询社会信用信息和使用信用报告等信用产品。
鼓励事项
-/
def check_f33edbcd2fa9_51 : Rule := ⟨.encourage, "", none, "在市场交易、企业管理、行业自律、融资信贷等活动中查询社会信用信息和使用信用报告等信用产品"⟩
theorem rule_f33edbcd2fa9_51 (e : Evidence) (c : Claim) :
    review check_f33edbcd2fa9_51 e c = .matchesText ↔ applies check_f33edbcd2fa9_51 e c :=
  matches_iff check_f33edbcd2fa9_51 e c
example : tests check_f33edbcd2fa9_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十一条（节选）　鼓励单位和个人根据自然灾害风险情况投保相应的自然灾害保险。
鼓励事项
-/
def check_2602c837660d_11 : Rule := ⟨.encourage, "", none, "单位和个人根据自然灾害风险情况投保相应的自然灾害保险"⟩
theorem rule_2602c837660d_11 (e : Evidence) (c : Claim) :
    review check_2602c837660d_11 e c = .matchesText ↔ applies check_2602c837660d_11 e c :=
  matches_iff check_2602c837660d_11 e c
example : tests check_2602c837660d_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十五条（节选）　鼓励和支持社会力量通过捐款捐物、设立具有救灾宗旨的基金会和开展义演、义展、义卖等慈善活动的方式进行救灾捐赠。
鼓励与支持事项
-/
def check_2602c837660d_15 : Rule := ⟨.both, "", none, "社会力量通过捐款捐物、设立具有救灾宗旨的基金会和开展义演、义展、义卖等慈善活动的方式进行救灾捐赠"⟩
theorem rule_2602c837660d_15 (e : Evidence) (c : Claim) :
    review check_2602c837660d_15 e c = .matchesText ↔ applies check_2602c837660d_15 e c :=
  matches_iff check_2602c837660d_15 e c
example : tests check_2602c837660d_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十八条（节选）　鼓励社会力量援建因灾损毁的受灾人员住房。
鼓励事项
-/
def check_2602c837660d_18 : Rule := ⟨.encourage, "", none, "社会力量援建因灾损毁的受灾人员住房"⟩
theorem rule_2602c837660d_18 (e : Evidence) (c : Claim) :
    review check_2602c837660d_18 e c = .matchesText ↔ applies check_2602c837660d_18 e c :=
  matches_iff check_2602c837660d_18 e c
example : tests check_2602c837660d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第九条（节选）　鼓励和支持自然人、法人和其他组织参与社会救助。
鼓励与支持事项
-/
def check_8df9b92c80c1_9 : Rule := ⟨.both, "", none, "自然人、法人和其他组织参与社会救助"⟩
theorem rule_8df9b92c80c1_9 (e : Evidence) (c : Claim) :
    review check_8df9b92c80c1_9 e c = .matchesText ↔ applies check_8df9b92c80c1_9 e c :=
  matches_iff check_8df9b92c80c1_9 e c
example : tests check_8df9b92c80c1_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第七十一条（节选）　鼓励慈善组织、志愿者等社会力量参与对流浪、乞讨及其走失人员的生活照料、日常护理、医疗救治、心理辅导等救助服务。
鼓励事项
-/
def check_8df9b92c80c1_71 : Rule := ⟨.encourage, "", none, "慈善组织、志愿者等社会力量参与对流浪、乞讨及其走失人员的生活照料、日常护理、医疗救治、心理辅导等救助服务"⟩
theorem rule_8df9b92c80c1_71 (e : Evidence) (c : Claim) :
    review check_8df9b92c80c1_71 e c = .matchesText ↔ applies check_8df9b92c80c1_71 e c :=
  matches_iff check_8df9b92c80c1_71 e c
example : tests check_8df9b92c80c1_71 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第七十二条（节选）　鼓励依法设立的慈善组织根据法律法规以及章程的规定参与社会救助。
鼓励事项
-/
def check_8df9b92c80c1_72 : Rule := ⟨.encourage, "", none, "依法设立的慈善组织根据法律法规以及章程的规定参与社会救助"⟩
theorem rule_8df9b92c80c1_72 (e : Evidence) (c : Claim) :
    review check_8df9b92c80c1_72 e c = .matchesText ↔ applies check_8df9b92c80c1_72 e c :=
  matches_iff check_8df9b92c80c1_72 e c
example : tests check_8df9b92c80c1_72 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十四条（节选）　鼓励影视生产、发行和放映单位制作、发行、放映社会科学普及影视作品。
鼓励事项
-/
def check_c2e25f8bfe74_24 : Rule := ⟨.encourage, "", none, "影视生产、发行和放映单位制作、发行、放映社会科学普及影视作品"⟩
theorem rule_c2e25f8bfe74_24 (e : Evidence) (c : Claim) :
    review check_c2e25f8bfe74_24 e c = .matchesText ↔ applies check_c2e25f8bfe74_24 e c :=
  matches_iff check_c2e25f8bfe74_24 e c
example : tests check_c2e25f8bfe74_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第三十七条（节选）　鼓励和支持国内外的组织或者个人在本省投资兴建社会科学普及场所。
鼓励与支持事项
-/
def check_c2e25f8bfe74_37 : Rule := ⟨.both, "", none, "国内外的组织或者个人在本省投资兴建社会科学普及场所"⟩
theorem rule_c2e25f8bfe74_37 (e : Evidence) (c : Claim) :
    review check_c2e25f8bfe74_37 e c = .matchesText ↔ applies check_c2e25f8bfe74_37 e c :=
  matches_iff check_c2e25f8bfe74_37 e c
example : tests check_c2e25f8bfe74_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第三十五条（节选）　鼓励和支持获得省级以上科学技术奖的成果、科研重点项目或者重大项目成果科普化。
鼓励与支持事项
-/
def check_f0bfc5e30677_35 : Rule := ⟨.both, "", none, "获得省级以上科学技术奖的成果、科研重点项目或者重大项目成果科普化"⟩
theorem rule_f0bfc5e30677_35 (e : Evidence) (c : Claim) :
    review check_f0bfc5e30677_35 e c = .matchesText ↔ applies check_f0bfc5e30677_35 e c :=
  matches_iff check_f0bfc5e30677_35 e c
example : tests check_f0bfc5e30677_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十三条（节选）　支持高等学校、科研机构统筹科研资金投入基础研究。
支持事项
-/
def check_85cd4dd0c58e_13 : Rule := ⟨.support, "", none, "高等学校、科研机构统筹科研资金投入基础研究"⟩
theorem rule_85cd4dd0c58e_13 (e : Evidence) (c : Claim) :
    review check_85cd4dd0c58e_13 e c = .matchesText ↔ applies check_85cd4dd0c58e_13 e c :=
  matches_iff check_85cd4dd0c58e_13 e c
example : tests check_85cd4dd0c58e_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十九条（节选）　鼓励自然人、法人和非法人组织等社会力量以及地级以上市人民政府和省基础与应用基础研究基金设立联合基金。
鼓励事项
-/
def check_85cd4dd0c58e_19 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织等社会力量以及地级以上市人民政府和省基础与应用基础研究基金设立联合基金"⟩
theorem rule_85cd4dd0c58e_19 (e : Evidence) (c : Claim) :
    review check_85cd4dd0c58e_19 e c = .matchesText ↔ applies check_85cd4dd0c58e_19 e c :=
  matches_iff check_85cd4dd0c58e_19 e c
example : tests check_85cd4dd0c58e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第三十三条（节选）　鼓励首购、订购新技术、新产品、新服务。
鼓励事项
-/
def check_85cd4dd0c58e_33 : Rule := ⟨.encourage, "", none, "首购、订购新技术、新产品、新服务"⟩
theorem rule_85cd4dd0c58e_33 (e : Evidence) (c : Claim) :
    review check_85cd4dd0c58e_33 e c = .matchesText ↔ applies check_85cd4dd0c58e_33 e c :=
  matches_iff check_85cd4dd0c58e_33 e c
example : tests check_85cd4dd0c58e_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第四十四条（节选）　鼓励科技型企业通过知识产权证券化的方式融资。
鼓励事项
-/
def check_85cd4dd0c58e_44 : Rule := ⟨.encourage, "", none, "科技型企业通过知识产权证券化的方式融资"⟩
theorem rule_85cd4dd0c58e_44 (e : Evidence) (c : Claim) :
    review check_85cd4dd0c58e_44 e c = .matchesText ↔ applies check_85cd4dd0c58e_44 e c :=
  matches_iff check_85cd4dd0c58e_44 e c
example : tests check_85cd4dd0c58e_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第四十六条（节选）　鼓励科技型企业通过上市挂牌、发行债券、并购重组、再融资等方式融资。
鼓励事项
-/
def check_85cd4dd0c58e_46 : Rule := ⟨.encourage, "", none, "科技型企业通过上市挂牌、发行债券、并购重组、再融资等方式融资"⟩
theorem rule_85cd4dd0c58e_46 (e : Evidence) (c : Claim) :
    review check_85cd4dd0c58e_46 e c = .matchesText ↔ applies check_85cd4dd0c58e_46 e c :=
  matches_iff check_85cd4dd0c58e_46 e c
example : tests check_85cd4dd0c58e_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第四条（节选）　鼓励有条件的高等学校开展应急管理学科建设。
鼓励事项
-/
def check_200647ffa78f_4 : Rule := ⟨.encourage, "", some "有条件的", "高等学校开展应急管理学科建设"⟩
theorem rule_200647ffa78f_4 (e : Evidence) (c : Claim) :
    review check_200647ffa78f_4 e c = .matchesText ↔ applies check_200647ffa78f_4 e c :=
  matches_iff check_200647ffa78f_4 e c
example : tests check_200647ffa78f_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第二十条（节选）　支持地级以上市和县级人民政府人力资源社会保障部门开发体现区域饮食特色的专项职业能力考核项目。
支持事项
-/
def check_d237fbc480b7_20 : Rule := ⟨.support, "", none, "地级以上市和县级人民政府人力资源社会保障部门开发体现区域饮食特色的专项职业能力考核项目"⟩
theorem rule_d237fbc480b7_20 (e : Evidence) (c : Claim) :
    review check_d237fbc480b7_20 e c = .matchesText ↔ applies check_d237fbc480b7_20 e c :=
  matches_iff check_d237fbc480b7_20 e c
example : tests check_d237fbc480b7_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第二十七条（节选）　鼓励有条件的地方或者社会力量投资建设粤菜主题博物馆、虚拟博物馆等展示体验平台。
鼓励事项
-/
def check_d237fbc480b7_27 : Rule := ⟨.encourage, "", some "有条件的", "地方或者社会力量投资建设粤菜主题博物馆、虚拟博物馆等展示体验平台"⟩
theorem rule_d237fbc480b7_27 (e : Evidence) (c : Claim) :
    review check_d237fbc480b7_27 e c = .matchesText ↔ applies check_d237fbc480b7_27 e c :=
  matches_iff check_d237fbc480b7_27 e c
example : tests check_d237fbc480b7_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第九条（节选）　鼓励企业事业组织、社会团体及其他社会组织和公民等社会力量参与发展职业教育。
鼓励事项
-/
def check_dcad5e46f835_9 : Rule := ⟨.encourage, "", none, "企业事业组织、社会团体及其他社会组织和公民等社会力量参与发展职业教育"⟩
theorem rule_dcad5e46f835_9 (e : Evidence) (c : Claim) :
    review check_dcad5e46f835_9 e c = .matchesText ↔ applies check_dcad5e46f835_9 e c :=
  matches_iff check_dcad5e46f835_9 e c
example : tests check_dcad5e46f835_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第二十七条（节选）　鼓励职业学校联合开设优质课程并推进师资、课程、实训基地的共享与学分互认。
鼓励事项
-/
def check_dcad5e46f835_27 : Rule := ⟨.encourage, "", none, "职业学校联合开设优质课程并推进师资、课程、实训基地的共享与学分互认"⟩
theorem rule_dcad5e46f835_27 (e : Evidence) (c : Claim) :
    review check_dcad5e46f835_27 e c = .matchesText ↔ applies check_dcad5e46f835_27 e c :=
  matches_iff check_dcad5e46f835_27 e c
example : tests check_dcad5e46f835_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第二十九条（节选）　鼓励社会力量以独资、合资、合作等方式依法举办职业教育。
鼓励事项
-/
def check_dcad5e46f835_29 : Rule := ⟨.encourage, "", none, "社会力量以独资、合资、合作等方式依法举办职业教育"⟩
theorem rule_dcad5e46f835_29 (e : Evidence) (c : Claim) :
    review check_dcad5e46f835_29 e c = .matchesText ↔ applies check_dcad5e46f835_29 e c :=
  matches_iff check_dcad5e46f835_29 e c
example : tests check_dcad5e46f835_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第三十二条（节选）　鼓励职业学校与企业事业组织、社会团体、行业组织在人才培养、合作研究、共建机构、共享资源、技术创新、就业创业、社会服务、文化传承等方面开展合作。
鼓励事项
-/
def check_dcad5e46f835_32 : Rule := ⟨.encourage, "", none, "职业学校与企业事业组织、社会团体、行业组织在人才培养、合作研究、共建机构、共享资源、技术创新、就业创业、社会服务、文化传承等方面开展合作"⟩
theorem rule_dcad5e46f835_32 (e : Evidence) (c : Claim) :
    review check_dcad5e46f835_32 e c = .matchesText ↔ applies check_dcad5e46f835_32 e c :=
  matches_iff check_dcad5e46f835_32 e c
example : tests check_dcad5e46f835_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第三十八条（节选）　鼓励有条件的县级以上人民政府健全企业参与校企合作的成本补偿机制。
鼓励事项
-/
def check_dcad5e46f835_38 : Rule := ⟨.encourage, "", some "有条件的", "县级以上人民政府健全企业参与校企合作的成本补偿机制"⟩
theorem rule_dcad5e46f835_38 (e : Evidence) (c : Claim) :
    review check_dcad5e46f835_38 e c = .matchesText ↔ applies check_dcad5e46f835_38 e c :=
  matches_iff check_dcad5e46f835_38 e c
example : tests check_dcad5e46f835_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第四十三条（节选）　鼓励社会力量捐资、出资兴办职业教育。
鼓励事项
-/
def check_dcad5e46f835_43 : Rule := ⟨.encourage, "", none, "社会力量捐资、出资兴办职业教育"⟩
theorem rule_dcad5e46f835_43 (e : Evidence) (c : Claim) :
    review check_dcad5e46f835_43 e c = .matchesText ↔ applies check_dcad5e46f835_43 e c :=
  matches_iff check_dcad5e46f835_43 e c
example : tests check_dcad5e46f835_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十三条（节选）　鼓励和支持企业对节能产品采用国际先进标准。
鼓励与支持事项
-/
def check_50409fafc431_43 : Rule := ⟨.both, "", none, "企业对节能产品采用国际先进标准"⟩
theorem rule_50409fafc431_43 (e : Evidence) (c : Claim) :
    review check_50409fafc431_43 e c = .matchesText ↔ applies check_50409fafc431_43 e c :=
  matches_iff check_50409fafc431_43 e c
example : tests check_50409fafc431_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十五条（节选）　支持企业开展节能产品认证。
支持事项
-/
def check_50409fafc431_45 : Rule := ⟨.support, "", none, "企业开展节能产品认证"⟩
theorem rule_50409fafc431_45 (e : Evidence) (c : Claim) :
    review check_50409fafc431_45 e c = .matchesText ↔ applies check_50409fafc431_45 e c :=
  matches_iff check_50409fafc431_45 e c
example : tests check_50409fafc431_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第十三条（节选）　鼓励和支持科研机构、高等院校、企业和个人引进、选育荔枝果树新品种。
鼓励与支持事项
-/
def check_d7155a6f3d66_13 : Rule := ⟨.both, "", none, "科研机构、高等院校、企业和个人引进、选育荔枝果树新品种"⟩
theorem rule_d7155a6f3d66_13 (e : Evidence) (c : Claim) :
    review check_d7155a6f3d66_13 e c = .matchesText ↔ applies check_d7155a6f3d66_13 e c :=
  matches_iff check_d7155a6f3d66_13 e c
example : tests check_d7155a6f3d66_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第三十条（节选）　鼓励荔枝产区的团体、协会或者其他组织依法申请注册地理标志证明商标、集体商标及地理标志产品专用标志和农产品地理标志保护。
鼓励事项
-/
def check_d7155a6f3d66_30 : Rule := ⟨.encourage, "", none, "荔枝产区的团体、协会或者其他组织依法申请注册地理标志证明商标、集体商标及地理标志产品专用标志和农产品地理标志保护"⟩
theorem rule_d7155a6f3d66_30 (e : Evidence) (c : Claim) :
    review check_d7155a6f3d66_30 e c = .matchesText ↔ applies check_d7155a6f3d66_30 e c :=
  matches_iff check_d7155a6f3d66_30 e c
example : tests check_d7155a6f3d66_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第七条（节选）　鼓励社会力量向见义勇为基金会捐赠。
鼓励事项
-/
def check_7bee37c14c0c_7 : Rule := ⟨.encourage, "", none, "社会力量向见义勇为基金会捐赠"⟩
theorem rule_7bee37c14c0c_7 (e : Evidence) (c : Claim) :
    review check_7bee37c14c0c_7 e c = .matchesText ↔ applies check_7bee37c14c0c_7 e c :=
  matches_iff check_7bee37c14c0c_7 e c
example : tests check_7bee37c14c0c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第九条（节选）　鼓励社会力量和见义勇为人员所在单位、村民委员会、居民委员会对见义勇为人员给予资助、奖励。
鼓励事项
-/
def check_7bee37c14c0c_9 : Rule := ⟨.encourage, "", none, "社会力量和见义勇为人员所在单位、村民委员会、居民委员会对见义勇为人员给予资助、奖励"⟩
theorem rule_7bee37c14c0c_9 (e : Evidence) (c : Claim) :
    review check_7bee37c14c0c_9 e c = .matchesText ↔ applies check_7bee37c14c0c_9 e c :=
  matches_iff check_7bee37c14c0c_9 e c
example : tests check_7bee37c14c0c_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第四十条（节选）　鼓励和支持社会团体、研究机构、大专院校参与与非物质文化遗产有关的科学技术研究和非物质文化遗产保护方法研究。
鼓励与支持事项
-/
def check_f545c813c3d9_40 : Rule := ⟨.both, "", none, "社会团体、研究机构、大专院校参与与非物质文化遗产有关的科学技术研究和非物质文化遗产保护方法研究"⟩
theorem rule_f545c813c3d9_40 (e : Evidence) (c : Claim) :
    review check_f545c813c3d9_40 e c = .matchesText ↔ applies check_f545c813c3d9_40 e c :=
  matches_iff check_f545c813c3d9_40 e c
example : tests check_f545c813c3d9_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十一条（节选）　鼓励开发区的企业事业单位或个人到区外、国外投资兴办企业。
鼓励事项
-/
def check_9c7d64412b9d_11 : Rule := ⟨.encourage, "", none, "开发区的企业事业单位或个人到区外、国外投资兴办企业"⟩
theorem rule_9c7d64412b9d_11 (e : Evidence) (c : Claim) :
    review check_9c7d64412b9d_11 e c = .matchesText ↔ applies check_9c7d64412b9d_11 e c :=
  matches_iff check_9c7d64412b9d_11 e c
example : tests check_9c7d64412b9d_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十二条（节选）　鼓励国内外企业、科研机构、高等院校和工程技术人员以及其他个人在开发区进行各种方式的技术合作或建立科工贸联合体。
鼓励事项
-/
def check_9c7d64412b9d_12 : Rule := ⟨.encourage, "", none, "国内外企业、科研机构、高等院校和工程技术人员以及其他个人在开发区进行各种方式的技术合作或建立科工贸联合体"⟩
theorem rule_9c7d64412b9d_12 (e : Evidence) (c : Claim) :
    review check_9c7d64412b9d_12 e c = .matchesText ↔ applies check_9c7d64412b9d_12 e c :=
  matches_iff check_9c7d64412b9d_12 e c
example : tests check_9c7d64412b9d_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
