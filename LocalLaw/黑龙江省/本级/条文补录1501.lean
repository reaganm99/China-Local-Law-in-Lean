import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十条（节选）　鼓励企业在自贸试验区设立总部基地、地区总部、运营总部、研发总部以及销售中心、物流中心和结算中心。
鼓励事项
-/
def check_113d7b3ae463_20 : Rule := ⟨.encourage, "", none, "企业在自贸试验区设立总部基地、地区总部、运营总部、研发总部以及销售中心、物流中心和结算中心"⟩
theorem rule_113d7b3ae463_20 (e : Evidence) (c : Claim) :
    review check_113d7b3ae463_20 e c = .matchesText ↔ applies check_113d7b3ae463_20 e c :=
  matches_iff check_113d7b3ae463_20 e c
example : tests check_113d7b3ae463_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十一条（节选）　支持自贸试验区内银行开展大宗商品贸易融资、全供应链贸易融资、外保内贷、内保外贷以及跨境并购贷款和项目贷款、跨境资产管理等跨境投融资金融服务。
支持事项
-/
def check_113d7b3ae463_31 : Rule := ⟨.support, "", none, "自贸试验区内银行开展大宗商品贸易融资、全供应链贸易融资、外保内贷、内保外贷以及跨境并购贷款和项目贷款、跨境资产管理等跨境投融资金融服务"⟩
theorem rule_113d7b3ae463_31 (e : Evidence) (c : Claim) :
    review check_113d7b3ae463_31 e c = .matchesText ↔ applies check_113d7b3ae463_31 e c :=
  matches_iff check_113d7b3ae463_31 e c
example : tests check_113d7b3ae463_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四十八条（节选）　支持自贸试验区培育和发展专业化、国际化的律师事务所、仲裁、调解、公证、鉴定等法律服务机构。
支持事项
-/
def check_113d7b3ae463_48 : Rule := ⟨.support, "", none, "自贸试验区培育和发展专业化、国际化的律师事务所、仲裁、调解、公证、鉴定等法律服务机构"⟩
theorem rule_113d7b3ae463_48 (e : Evidence) (c : Claim) :
    review check_113d7b3ae463_48 e c = .matchesText ↔ applies check_113d7b3ae463_48 e c :=
  matches_iff check_113d7b3ae463_48 e c
example : tests check_113d7b3ae463_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第七条（节选）　鼓励组织和个人对假冒他人专利或者冒充专利行为向专利管理部门举报。
鼓励事项
-/
def check_5798946539f6_7 : Rule := ⟨.encourage, "", none, "组织和个人对假冒他人专利或者冒充专利行为向专利管理部门举报"⟩
theorem rule_5798946539f6_7 (e : Evidence) (c : Claim) :
    review check_5798946539f6_7 e c = .matchesText ↔ applies check_5798946539f6_7 e c :=
  matches_iff check_5798946539f6_7 e c
example : tests check_5798946539f6_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第八条（节选）　鼓励单位或者个人将其具备申请专利条件的发明创造及时向国内、国外申请专利。
鼓励事项
-/
def check_5798946539f6_8 : Rule := ⟨.encourage, "", none, "单位或者个人将其具备申请专利条件的发明创造及时向国内、国外申请专利"⟩
theorem rule_5798946539f6_8 (e : Evidence) (c : Claim) :
    review check_5798946539f6_8 e c = .matchesText ↔ applies check_5798946539f6_8 e c :=
  matches_iff check_5798946539f6_8 e c
example : tests check_5798946539f6_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第二十二条（节选）　鼓励依法开展珍稀濒危药用野生动植物的人工种植、养殖以及替代品的研究与开发。
鼓励事项
-/
def check_ff926fcc50f5_22 : Rule := ⟨.encourage, "", none, "依法开展珍稀濒危药用野生动植物的人工种植、养殖以及替代品的研究与开发"⟩
theorem rule_ff926fcc50f5_22 (e : Evidence) (c : Claim) :
    review check_ff926fcc50f5_22 e c = .matchesText ↔ applies check_ff926fcc50f5_22 e c :=
  matches_iff check_ff926fcc50f5_22 e c
example : tests check_ff926fcc50f5_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十七条（节选）　鼓励体育专业研究人员、体育专业院校教师和社会各界人士开展体育科学研究和体育科研成果推广工作。
鼓励事项
-/
def check_bb38994544c2_37 : Rule := ⟨.encourage, "", none, "体育专业研究人员、体育专业院校教师和社会各界人士开展体育科学研究和体育科研成果推广工作"⟩
theorem rule_bb38994544c2_37 (e : Evidence) (c : Claim) :
    review check_bb38994544c2_37 e c = .matchesText ↔ applies check_bb38994544c2_37 e c :=
  matches_iff check_bb38994544c2_37 e c
example : tests check_bb38994544c2_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二十六条（节选）　鼓励中小企业在智慧城市、商贸流通、健康养老、家政服务、文体旅游等方面推进数字化、网络化、智能化改造和跨界融合。
鼓励事项
-/
def check_579466a734db_26 : Rule := ⟨.encourage, "", none, "中小企业在智慧城市、商贸流通、健康养老、家政服务、文体旅游等方面推进数字化、网络化、智能化改造和跨界融合"⟩
theorem rule_579466a734db_26 (e : Evidence) (c : Claim) :
    review check_579466a734db_26 e c = .matchesText ↔ applies check_579466a734db_26 e c :=
  matches_iff check_579466a734db_26 e c
example : tests check_579466a734db_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第四十四条（节选）　支持商业银行建立小额票据贴现中心专门为中小企业持有的小额商业汇票进行贴现。
支持事项
-/
def check_579466a734db_44 : Rule := ⟨.support, "", none, "商业银行建立小额票据贴现中心专门为中小企业持有的小额商业汇票进行贴现"⟩
theorem rule_579466a734db_44 (e : Evidence) (c : Claim) :
    review check_579466a734db_44 e c = .matchesText ↔ applies check_579466a734db_44 e c :=
  matches_iff check_579466a734db_44 e c
example : tests check_579466a734db_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第五十五条（节选）　鼓励中小企业的产品和服务进入大型企业的产业链。
鼓励事项
-/
def check_579466a734db_55 : Rule := ⟨.encourage, "", none, "中小企业的产品和服务进入大型企业的产业链"⟩
theorem rule_579466a734db_55 (e : Evidence) (c : Claim) :
    review check_579466a734db_55 e c = .matchesText ↔ applies check_579466a734db_55 e c :=
  matches_iff check_579466a734db_55 e c
example : tests check_579466a734db_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六条（节选）　鼓励自然人、法人和非法人组织在数据汇聚共享、开放开发、发展应用工作中依法先行先试、探索创新。
鼓励事项
-/
def check_c60da1b0126d_6 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织在数据汇聚共享、开放开发、发展应用工作中依法先行先试、探索创新"⟩
theorem rule_c60da1b0126d_6 (e : Evidence) (c : Claim) :
    review check_c60da1b0126d_6 e c = .matchesText ↔ applies check_c60da1b0126d_6 e c :=
  matches_iff check_c60da1b0126d_6 e c
example : tests check_c60da1b0126d_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第三十六条（节选）　鼓励数据处理者委托第三方机构进行数据质量评估认证；
鼓励事项
-/
def check_c60da1b0126d_36 : Rule := ⟨.encourage, "", none, "数据处理者委托第三方机构进行数据质量评估认证"⟩
theorem rule_c60da1b0126d_36 (e : Evidence) (c : Claim) :
    review check_c60da1b0126d_36 e c = .matchesText ↔ applies check_c60da1b0126d_36 e c :=
  matches_iff check_c60da1b0126d_36 e c
example : tests check_c60da1b0126d_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第五十五条（节选）　鼓励国际和国家级大数据科研机构或者企业在本省设立研发机构。
鼓励事项
-/
def check_c60da1b0126d_55 : Rule := ⟨.encourage, "", none, "国际和国家级大数据科研机构或者企业在本省设立研发机构"⟩
theorem rule_c60da1b0126d_55 (e : Evidence) (c : Claim) :
    review check_c60da1b0126d_55 e c = .matchesText ↔ applies check_c60da1b0126d_55 e c :=
  matches_iff check_c60da1b0126d_55 e c
example : tests check_c60da1b0126d_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第五十九条（节选）　支持具备条件的数据中心开展新能源电力专线供电。
支持事项
-/
def check_c60da1b0126d_59 : Rule := ⟨.support, "", some "具备条件的", "数据中心开展新能源电力专线供电"⟩
theorem rule_c60da1b0126d_59 (e : Evidence) (c : Claim) :
    review check_c60da1b0126d_59 e c = .matchesText ↔ applies check_c60da1b0126d_59 e c :=
  matches_iff check_c60da1b0126d_59 e c
example : tests check_c60da1b0126d_59 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六十一条（节选）　支持学会、协会、商会、联合会、产业技术联盟等社会团体协调相关市场主体共同制定满足市场和创新需要的团体标准。
支持事项
-/
def check_c60da1b0126d_61 : Rule := ⟨.support, "", none, "学会、协会、商会、联合会、产业技术联盟等社会团体协调相关市场主体共同制定满足市场和创新需要的团体标准"⟩
theorem rule_c60da1b0126d_61 (e : Evidence) (c : Claim) :
    review check_c60da1b0126d_61 e c = .matchesText ↔ applies check_c60da1b0126d_61 e c :=
  matches_iff check_c60da1b0126d_61 e c
example : tests check_c60da1b0126d_61 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第二十八条（节选）　支持担保机构或者保险机构为转化科技成果提供担保或者保险服务。
支持事项
-/
def check_e2406d99cb28_28 : Rule := ⟨.support, "", none, "担保机构或者保险机构为转化科技成果提供担保或者保险服务"⟩
theorem rule_e2406d99cb28_28 (e : Evidence) (c : Claim) :
    review check_e2406d99cb28_28 e c = .matchesText ↔ applies check_e2406d99cb28_28 e c :=
  matches_iff check_e2406d99cb28_28 e c
example : tests check_e2406d99cb28_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第八条（节选）　鼓励和支持农村用能单位和个人使用先进适用的农村可再生能源技术、设备和产品。
鼓励与支持事项
-/
def check_fbffbd5cd8bd_8 : Rule := ⟨.both, "", none, "农村用能单位和个人使用先进适用的农村可再生能源技术、设备和产品"⟩
theorem rule_fbffbd5cd8bd_8 (e : Evidence) (c : Claim) :
    review check_fbffbd5cd8bd_8 e c = .matchesText ↔ applies check_fbffbd5cd8bd_8 e c :=
  matches_iff check_fbffbd5cd8bd_8 e c
example : tests check_fbffbd5cd8bd_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第二十八条（节选）　鼓励企业或者个人参与农村可再生能源工程项目的管理和经营。
鼓励事项
-/
def check_fbffbd5cd8bd_28 : Rule := ⟨.encourage, "", none, "企业或者个人参与农村可再生能源工程项目的管理和经营"⟩
theorem rule_fbffbd5cd8bd_28 (e : Evidence) (c : Claim) :
    review check_fbffbd5cd8bd_28 e c = .matchesText ↔ applies check_fbffbd5cd8bd_28 e c :=
  matches_iff check_fbffbd5cd8bd_28 e c
example : tests check_fbffbd5cd8bd_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第八条（节选）　鼓励和支持有劳动能力的农村集体经济组织成员参与农村集体公益事业建设。
鼓励与支持事项
-/
def check_dfdb2f762c2a_8 : Rule := ⟨.both, "", none, "有劳动能力的农村集体经济组织成员参与农村集体公益事业建设"⟩
theorem rule_dfdb2f762c2a_8 (e : Evidence) (c : Claim) :
    review check_dfdb2f762c2a_8 e c = .matchesText ↔ applies check_dfdb2f762c2a_8 e c :=
  matches_iff check_dfdb2f762c2a_8 e c
example : tests check_dfdb2f762c2a_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第十九条（节选）　鼓励和支持大专院校、科研单位和政府设立的科技园区将有关先进的科研成果和适用的生产技术优先依托农民专业合作社进行实验示范和推广应用。
鼓励与支持事项
-/
def check_6d6745983cbc_19 : Rule := ⟨.both, "", none, "大专院校、科研单位和政府设立的科技园区将有关先进的科研成果和适用的生产技术优先依托农民专业合作社进行实验示范和推广应用"⟩
theorem rule_6d6745983cbc_19 (e : Evidence) (c : Claim) :
    review check_6d6745983cbc_19 e c = .matchesText ↔ applies check_6d6745983cbc_19 e c :=
  matches_iff check_6d6745983cbc_19 e c
example : tests check_6d6745983cbc_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第三十三条（节选）　支持定点医疗机构按照规定开展远程诊疗、在线复诊、处方线上流转等互联网医疗服务。
支持事项
-/
def check_afcbd31cdcbd_33 : Rule := ⟨.support, "", none, "定点医疗机构按照规定开展远程诊疗、在线复诊、处方线上流转等互联网医疗服务"⟩
theorem rule_afcbd31cdcbd_33 (e : Evidence) (c : Claim) :
    review check_afcbd31cdcbd_33 e c = .matchesText ↔ applies check_afcbd31cdcbd_33 e c :=
  matches_iff check_afcbd31cdcbd_33 e c
example : tests check_afcbd31cdcbd_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第三十五条（节选）　鼓励发掘、收集、整理、研究和利用与历史文化建筑有关的历史事件、典故、传统文化、艺术和民俗等非物质文化遗产。
鼓励事项
-/
def check_6a7768162515_35 : Rule := ⟨.encourage, "", none, "发掘、收集、整理、研究和利用与历史文化建筑有关的历史事件、典故、传统文化、艺术和民俗等非物质文化遗产"⟩
theorem rule_6a7768162515_35 (e : Evidence) (c : Claim) :
    review check_6a7768162515_35 e c = .matchesText ↔ applies check_6a7768162515_35 e c :=
  matches_iff check_6a7768162515_35 e c
example : tests check_6a7768162515_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第七条（节选）　鼓励、支持社会组织、企业事业单位和个人通过出资、捐赠、提供志愿服务等方式参与反家庭暴力工作。
鼓励与支持事项
-/
def check_b1f945b5241f_7 : Rule := ⟨.both, "", none, "社会组织、企业事业单位和个人通过出资、捐赠、提供志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_b1f945b5241f_7 (e : Evidence) (c : Claim) :
    review check_b1f945b5241f_7 e c = .matchesText ↔ applies check_b1f945b5241f_7 e c :=
  matches_iff check_b1f945b5241f_7 e c
example : tests check_b1f945b5241f_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十五条（节选）　鼓励社会资本投资建设新区公共服务设施项目。
鼓励事项
-/
def check_f25e31399f35_35 : Rule := ⟨.encourage, "", none, "社会资本投资建设新区公共服务设施项目"⟩
theorem rule_f25e31399f35_35 (e : Evidence) (c : Claim) :
    review check_f25e31399f35_35 e c = .matchesText ↔ applies check_f25e31399f35_35 e c :=
  matches_iff check_f25e31399f35_35 e c
example : tests check_f25e31399f35_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十七条（节选）　鼓励高等院校、科研院所和其他各类人才培训机构为新区内企业培训、输送技术人才和管理人才；
鼓励事项
-/
def check_f25e31399f35_47 : Rule := ⟨.encourage, "", none, "高等院校、科研院所和其他各类人才培训机构为新区内企业培训、输送技术人才和管理人才"⟩
theorem rule_f25e31399f35_47 (e : Evidence) (c : Claim) :
    review check_f25e31399f35_47 e c = .matchesText ↔ applies check_f25e31399f35_47 e c :=
  matches_iff check_f25e31399f35_47 e c
example : tests check_f25e31399f35_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第十九条（节选）　鼓励采取充填、回填、发电、生产建筑材料、回收矿产品、制取化工产品、筑路等途径对煤矸石进行综合利用。
鼓励事项
-/
def check_9e85cf7fb87a_19 : Rule := ⟨.encourage, "", none, "采取充填、回填、发电、生产建筑材料、回收矿产品、制取化工产品、筑路等途径对煤矸石进行综合利用"⟩
theorem rule_9e85cf7fb87a_19 (e : Evidence) (c : Claim) :
    review check_9e85cf7fb87a_19 e c = .matchesText ↔ applies check_9e85cf7fb87a_19 e c :=
  matches_iff check_9e85cf7fb87a_19 e c
example : tests check_9e85cf7fb87a_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第七条（节选）　鼓励和支持社会资本参与大气污染防治。
鼓励与支持事项
-/
def check_97badc8bd6e7_7 : Rule := ⟨.both, "", none, "社会资本参与大气污染防治"⟩
theorem rule_97badc8bd6e7_7 (e : Evidence) (c : Claim) :
    review check_97badc8bd6e7_7 e c = .matchesText ↔ applies check_97badc8bd6e7_7 e c :=
  matches_iff check_97badc8bd6e7_7 e c
example : tests check_97badc8bd6e7_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第十五条（节选）　鼓励用人单位每年给予子女三周岁以下夫妻双方各十日父母育儿假。
鼓励事项
-/
def check_5fdd8cd342ff_15 : Rule := ⟨.encourage, "", none, "用人单位每年给予子女三周岁以下夫妻双方各十日父母育儿假"⟩
theorem rule_5fdd8cd342ff_15 (e : Evidence) (c : Claim) :
    review check_5fdd8cd342ff_15 e c = .matchesText ↔ applies check_5fdd8cd342ff_15 e c :=
  matches_iff check_5fdd8cd342ff_15 e c
example : tests check_5fdd8cd342ff_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第三十五条（节选）　鼓励机关、事业、企业单位和居民生活用水使用节水型设备和器具。
鼓励事项
-/
def check_abb45b412ec9_35 : Rule := ⟨.encourage, "", none, "机关、事业、企业单位和居民生活用水使用节水型设备和器具"⟩
theorem rule_abb45b412ec9_35 (e : Evidence) (c : Claim) :
    review check_abb45b412ec9_35 e c = .matchesText ↔ applies check_abb45b412ec9_35 e c :=
  matches_iff check_abb45b412ec9_35 e c
example : tests check_abb45b412ec9_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第六条（节选）　鼓励和支持养老服务行业协会、老年人组织、慈善组织、志愿服务组织、社会工作机构、社会工作者、志愿者参与居家和社区养老服务。
鼓励与支持事项
-/
def check_fce799a30c2e_6 : Rule := ⟨.both, "", none, "养老服务行业协会、老年人组织、慈善组织、志愿服务组织、社会工作机构、社会工作者、志愿者参与居家和社区养老服务"⟩
theorem rule_fce799a30c2e_6 (e : Evidence) (c : Claim) :
    review check_fce799a30c2e_6 e c = .matchesText ↔ applies check_fce799a30c2e_6 e c :=
  matches_iff check_fce799a30c2e_6 e c
example : tests check_fce799a30c2e_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第十四条（节选）　鼓励将多层住宅的一层以调换的方式调整为居家和社区养老服务用房。
鼓励事项
-/
def check_fce799a30c2e_14 : Rule := ⟨.encourage, "", none, "将多层住宅的一层以调换的方式调整为居家和社区养老服务用房"⟩
theorem rule_fce799a30c2e_14 (e : Evidence) (c : Claim) :
    review check_fce799a30c2e_14 e c = .matchesText ↔ applies check_fce799a30c2e_14 e c :=
  matches_iff check_fce799a30c2e_14 e c
example : tests check_fce799a30c2e_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第十条（节选）　鼓励非政府投资工程实行工程总承包和全过程工程咨询。
鼓励事项
-/
def check_ad3088d52116_10 : Rule := ⟨.encourage, "", none, "非政府投资工程实行工程总承包和全过程工程咨询"⟩
theorem rule_ad3088d52116_10 (e : Evidence) (c : Claim) :
    review check_ad3088d52116_10 e c = .matchesText ↔ applies check_ad3088d52116_10 e c :=
  matches_iff check_ad3088d52116_10 e c
example : tests check_ad3088d52116_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第三十三条（节选）　鼓励非国有资金投资的工程实行施工过程结算。
鼓励事项
-/
def check_ad3088d52116_33 : Rule := ⟨.encourage, "", none, "非国有资金投资的工程实行施工过程结算"⟩
theorem rule_ad3088d52116_33 (e : Evidence) (c : Claim) :
    review check_ad3088d52116_33 e c = .matchesText ↔ applies check_ad3088d52116_33 e c :=
  matches_iff check_ad3088d52116_33 e c
example : tests check_ad3088d52116_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十七条（节选）　鼓励老年人积极参与理论宣讲、助老养老、邻里互助、社区治理、全民健身等力所能及的志愿服务活动。
鼓励事项
-/
def check_73d48fc7b4ed_17 : Rule := ⟨.encourage, "", none, "老年人积极参与理论宣讲、助老养老、邻里互助、社区治理、全民健身等力所能及的志愿服务活动"⟩
theorem rule_73d48fc7b4ed_17 (e : Evidence) (c : Claim) :
    review check_73d48fc7b4ed_17 e c = .matchesText ↔ applies check_73d48fc7b4ed_17 e c :=
  matches_iff check_73d48fc7b4ed_17 e c
example : tests check_73d48fc7b4ed_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第二十三条（节选）　鼓励和支持医院、养老服务机构、儿童福利机构、救助管理机构、残疾人服务机构、法律援助机构、学校、博物馆、图书馆、文化馆、科技馆、纪念馆、机场车站、景区景点等设立志愿服务站点。
鼓励与支持事项
-/
def check_73d48fc7b4ed_23 : Rule := ⟨.both, "", none, "医院、养老服务机构、儿童福利机构、救助管理机构、残疾人服务机构、法律援助机构、学校、博物馆、图书馆、文化馆、科技馆、纪念馆、机场车站、景区景点等设立志愿服务站点"⟩
theorem rule_73d48fc7b4ed_23 (e : Evidence) (c : Claim) :
    review check_73d48fc7b4ed_23 e c = .matchesText ↔ applies check_73d48fc7b4ed_23 e c :=
  matches_iff check_73d48fc7b4ed_23 e c
example : tests check_73d48fc7b4ed_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三十二条（节选）　鼓励志愿者在开展志愿服务时佩戴志愿服务标志。
鼓励事项
-/
def check_73d48fc7b4ed_32 : Rule := ⟨.encourage, "", none, "志愿者在开展志愿服务时佩戴志愿服务标志"⟩
theorem rule_73d48fc7b4ed_32 (e : Evidence) (c : Claim) :
    review check_73d48fc7b4ed_32 e c = .matchesText ↔ applies check_73d48fc7b4ed_32 e c :=
  matches_iff check_73d48fc7b4ed_32 e c
example : tests check_73d48fc7b4ed_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三十九条（节选）　鼓励自然人、法人和非法人组织向志愿服务组织、志愿服务活动、志愿服务基金会、志愿服务发展基金捐赠。
鼓励事项
-/
def check_73d48fc7b4ed_39 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织向志愿服务组织、志愿服务活动、志愿服务基金会、志愿服务发展基金捐赠"⟩
theorem rule_73d48fc7b4ed_39 (e : Evidence) (c : Claim) :
    review check_73d48fc7b4ed_39 e c = .matchesText ↔ applies check_73d48fc7b4ed_39 e c :=
  matches_iff check_73d48fc7b4ed_39 e c
example : tests check_73d48fc7b4ed_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第四十二条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_73d48fc7b4ed_42 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_73d48fc7b4ed_42 (e : Evidence) (c : Claim) :
    review check_73d48fc7b4ed_42 e c = .matchesText ↔ applies check_73d48fc7b4ed_42 e c :=
  matches_iff check_73d48fc7b4ed_42 e c
example : tests check_73d48fc7b4ed_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第七条（节选）　鼓励和支持人大代表、政协委员、政府参事、专家学者、学生及其家长、教师、社会公众以及社会组织和新闻媒体等依法有序参与教育督导相关活动。
鼓励与支持事项
-/
def check_48947e66ee34_7 : Rule := ⟨.both, "", none, "人大代表、政协委员、政府参事、专家学者、学生及其家长、教师、社会公众以及社会组织和新闻媒体等依法有序参与教育督导相关活动"⟩
theorem rule_48947e66ee34_7 (e : Evidence) (c : Claim) :
    review check_48947e66ee34_7 e c = .matchesText ↔ applies check_48947e66ee34_7 e c :=
  matches_iff check_48947e66ee34_7 e c
example : tests check_48947e66ee34_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第十九条（节选）　鼓励单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆。
鼓励事项
-/
def check_ed81c7c294a7_19 : Rule := ⟨.encourage, "", none, "单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆"⟩
theorem rule_ed81c7c294a7_19 (e : Evidence) (c : Claim) :
    review check_ed81c7c294a7_19 e c = .matchesText ↔ applies check_ed81c7c294a7_19 e c :=
  matches_iff check_ed81c7c294a7_19 e c
example : tests check_ed81c7c294a7_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第二十条（节选）　鼓励和支持利用红色档案开展理想信念、爱国主义、党史学习等教育活动。
鼓励与支持事项
-/
def check_ed81c7c294a7_20 : Rule := ⟨.both, "", none, "利用红色档案开展理想信念、爱国主义、党史学习等教育活动"⟩
theorem rule_ed81c7c294a7_20 (e : Evidence) (c : Claim) :
    review check_ed81c7c294a7_20 e c = .matchesText ↔ applies check_ed81c7c294a7_20 e c :=
  matches_iff check_ed81c7c294a7_20 e c
example : tests check_ed81c7c294a7_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十条（节选）　鼓励和支持部门档案馆、企业事业单位档案馆向社会开放档案。
鼓励与支持事项
-/
def check_ed81c7c294a7_30 : Rule := ⟨.both, "", none, "部门档案馆、企业事业单位档案馆向社会开放档案"⟩
theorem rule_ed81c7c294a7_30 (e : Evidence) (c : Claim) :
    review check_ed81c7c294a7_30 e c = .matchesText ↔ applies check_ed81c7c294a7_30 e c :=
  matches_iff check_ed81c7c294a7_30 e c
example : tests check_ed81c7c294a7_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二十九条（节选）　鼓励社会团体和公益组织参与森林防火宣传。
鼓励事项
-/
def check_ca5fde6b4452_29 : Rule := ⟨.encourage, "", none, "社会团体和公益组织参与森林防火宣传"⟩
theorem rule_ca5fde6b4452_29 (e : Evidence) (c : Claim) :
    review check_ca5fde6b4452_29 e c = .matchesText ↔ applies check_ca5fde6b4452_29 e c :=
  matches_iff check_ca5fde6b4452_29 e c
example : tests check_ca5fde6b4452_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第十六条（节选）　鼓励社会资本加大水生态环境保护投入。
鼓励事项
-/
def check_2c25f6946a96_16 : Rule := ⟨.encourage, "", none, "社会资本加大水生态环境保护投入"⟩
theorem rule_2c25f6946a96_16 (e : Evidence) (c : Claim) :
    review check_2c25f6946a96_16 e c = .matchesText ↔ applies check_2c25f6946a96_16 e c :=
  matches_iff check_2c25f6946a96_16 e c
example : tests check_2c25f6946a96_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第十五条（节选）　鼓励商业保险企业推出符合电动车特点的第三者责任保险、驾驶人员意外伤害保险等保险产品。
鼓励事项
-/
def check_687c4032369b_15 : Rule := ⟨.encourage, "", none, "商业保险企业推出符合电动车特点的第三者责任保险、驾驶人员意外伤害保险等保险产品"⟩
theorem rule_687c4032369b_15 (e : Evidence) (c : Claim) :
    review check_687c4032369b_15 e c = .matchesText ↔ applies check_687c4032369b_15 e c :=
  matches_iff check_687c4032369b_15 e c
example : tests check_687c4032369b_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第十九条（节选）　鼓励国家机关、企业事业单位、社会组织在本单位新建、改建、扩建电动车充电设施。
鼓励事项
-/
def check_687c4032369b_19 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会组织在本单位新建、改建、扩建电动车充电设施"⟩
theorem rule_687c4032369b_19 (e : Evidence) (c : Claim) :
    review check_687c4032369b_19 e c = .matchesText ↔ applies check_687c4032369b_19 e c :=
  matches_iff check_687c4032369b_19 e c
example : tests check_687c4032369b_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第十二条（节选）　鼓励在用电梯配置视频监控设施、应急平层装置和备用电源。
鼓励事项
-/
def check_d706d33accc0_12 : Rule := ⟨.encourage, "", none, "在用电梯配置视频监控设施、应急平层装置和备用电源"⟩
theorem rule_d706d33accc0_12 (e : Evidence) (c : Claim) :
    review check_d706d33accc0_12 e c = .matchesText ↔ applies check_d706d33accc0_12 e c :=
  matches_iff check_d706d33accc0_12 e c
example : tests check_d706d33accc0_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第四十五条（节选）　鼓励各类志愿服务组织参与社会治安综合治理活动。
鼓励事项
-/
def check_ee201675896d_45 : Rule := ⟨.encourage, "", none, "各类志愿服务组织参与社会治安综合治理活动"⟩
theorem rule_ee201675896d_45 (e : Evidence) (c : Claim) :
    review check_ee201675896d_45 e c = .matchesText ↔ applies check_ee201675896d_45 e c :=
  matches_iff check_ee201675896d_45 e c
example : tests check_ee201675896d_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第二十七条（节选）　鼓励各类社会组织和个人兴办科普事业。
鼓励事项
-/
def check_5fb3084b58f7_27 : Rule := ⟨.encourage, "", none, "各类社会组织和个人兴办科普事业"⟩
theorem rule_5fb3084b58f7_27 (e : Evidence) (c : Claim) :
    review check_5fb3084b58f7_27 e c = .matchesText ↔ applies check_5fb3084b58f7_27 e c :=
  matches_iff check_5fb3084b58f7_27 e c
example : tests check_5fb3084b58f7_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第三十七条（节选）　鼓励大学生、专家、学者和专业技术人员参与各种科普志愿活动。
鼓励事项
-/
def check_5fb3084b58f7_37 : Rule := ⟨.encourage, "", none, "大学生、专家、学者和专业技术人员参与各种科普志愿活动"⟩
theorem rule_5fb3084b58f7_37 (e : Evidence) (c : Claim) :
    review check_5fb3084b58f7_37 e c = .matchesText ↔ applies check_5fb3084b58f7_37 e c :=
  matches_iff check_5fb3084b58f7_37 e c
example : tests check_5fb3084b58f7_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十二条（节选）　鼓励和支持省外、境外博物馆、科技馆到我省布展、巡展；
鼓励与支持事项
-/
def check_5fb3084b58f7_42 : Rule := ⟨.both, "", none, "省外、境外博物馆、科技馆到我省布展、巡展"⟩
theorem rule_5fb3084b58f7_42 (e : Evidence) (c : Claim) :
    review check_5fb3084b58f7_42 e c = .matchesText ↔ applies check_5fb3084b58f7_42 e c :=
  matches_iff check_5fb3084b58f7_42 e c
example : tests check_5fb3084b58f7_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第九条（节选）　鼓励企业、高等学校、科学技术研究开发机构等单位围绕全省重点产业建立产业技术创新战略联盟。
鼓励事项
-/
def check_93e5f2919bfa_9 : Rule := ⟨.encourage, "", none, "企业、高等学校、科学技术研究开发机构等单位围绕全省重点产业建立产业技术创新战略联盟"⟩
theorem rule_93e5f2919bfa_9 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_9 e c = .matchesText ↔ applies check_93e5f2919bfa_9 e c :=
  matches_iff check_93e5f2919bfa_9 e c
example : tests check_93e5f2919bfa_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第十三条（节选）　鼓励高等学校、科学技术研究开发机构、农业龙头企业等与乡（镇）、村开展多种形式的技术合作和推广应用；
鼓励事项
-/
def check_93e5f2919bfa_13 : Rule := ⟨.encourage, "", none, "高等学校、科学技术研究开发机构、农业龙头企业等与乡（镇）、村开展多种形式的技术合作和推广应用"⟩
theorem rule_93e5f2919bfa_13 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_13 e c = .matchesText ↔ applies check_93e5f2919bfa_13 e c :=
  matches_iff check_93e5f2919bfa_13 e c
example : tests check_93e5f2919bfa_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第二十九条（节选）　鼓励社会资本设立创业投资企业。
鼓励事项
-/
def check_93e5f2919bfa_29 : Rule := ⟨.encourage, "", none, "社会资本设立创业投资企业"⟩
theorem rule_93e5f2919bfa_29 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_29 e c = .matchesText ↔ applies check_93e5f2919bfa_29 e c :=
  matches_iff check_93e5f2919bfa_29 e c
example : tests check_93e5f2919bfa_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第三十三条（节选）　鼓励企业采取自建或者共建等方式建立科学技术研究开发机构。
鼓励事项
-/
def check_93e5f2919bfa_33 : Rule := ⟨.encourage, "", none, "企业采取自建或者共建等方式建立科学技术研究开发机构"⟩
theorem rule_93e5f2919bfa_33 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_33 e c = .matchesText ↔ applies check_93e5f2919bfa_33 e c :=
  matches_iff check_93e5f2919bfa_33 e c
example : tests check_93e5f2919bfa_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第三十六条（节选）　鼓励企业参与制定国家标准或者国际标准。
鼓励事项
-/
def check_93e5f2919bfa_36 : Rule := ⟨.encourage, "", none, "企业参与制定国家标准或者国际标准"⟩
theorem rule_93e5f2919bfa_36 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_36 e c = .matchesText ↔ applies check_93e5f2919bfa_36 e c :=
  matches_iff check_93e5f2919bfa_36 e c
example : tests check_93e5f2919bfa_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十条（节选）　鼓励省内科学技术研究开发机构在省外、境外设立分支机构。
鼓励事项
-/
def check_93e5f2919bfa_40 : Rule := ⟨.encourage, "", none, "省内科学技术研究开发机构在省外、境外设立分支机构"⟩
theorem rule_93e5f2919bfa_40 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_40 e c = .matchesText ↔ applies check_93e5f2919bfa_40 e c :=
  matches_iff check_93e5f2919bfa_40 e c
example : tests check_93e5f2919bfa_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十一条（节选）　鼓励社会力量依法创办科学技术研究开发机构。
鼓励事项
-/
def check_93e5f2919bfa_41 : Rule := ⟨.encourage, "", none, "社会力量依法创办科学技术研究开发机构"⟩
theorem rule_93e5f2919bfa_41 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_41 e c = .matchesText ↔ applies check_93e5f2919bfa_41 e c :=
  matches_iff check_93e5f2919bfa_41 e c
example : tests check_93e5f2919bfa_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第五十六条（节选）　鼓励、支持社会力量在本省设立科学技术奖励。
鼓励与支持事项
-/
def check_93e5f2919bfa_56 : Rule := ⟨.both, "", none, "社会力量在本省设立科学技术奖励"⟩
theorem rule_93e5f2919bfa_56 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_56 e c = .matchesText ↔ applies check_93e5f2919bfa_56 e c :=
  matches_iff check_93e5f2919bfa_56 e c
example : tests check_93e5f2919bfa_56 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十五条（节选）　鼓励用人单位为赡养人看望、照料老年人提供便利。
鼓励事项
-/
def check_73a0691bbe17_15 : Rule := ⟨.encourage, "", none, "用人单位为赡养人看望、照料老年人提供便利"⟩
theorem rule_73a0691bbe17_15 (e : Evidence) (c : Claim) :
    review check_73a0691bbe17_15 e c = .matchesText ↔ applies check_73a0691bbe17_15 e c :=
  matches_iff check_73a0691bbe17_15 e c
example : tests check_73a0691bbe17_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第二十九条（节选）　鼓励居民家庭使用节水型器具。
鼓励事项
-/
def check_98188cfec13d_29 : Rule := ⟨.encourage, "", none, "居民家庭使用节水型器具"⟩
theorem rule_98188cfec13d_29 (e : Evidence) (c : Claim) :
    review check_98188cfec13d_29 e c = .matchesText ↔ applies check_98188cfec13d_29 e c :=
  matches_iff check_98188cfec13d_29 e c
example : tests check_98188cfec13d_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第二十六条（节选）　鼓励房地产开发企业建设绿色住宅小区。
鼓励事项
-/
def check_bfb2189f743e_26 : Rule := ⟨.encourage, "", none, "房地产开发企业建设绿色住宅小区"⟩
theorem rule_bfb2189f743e_26 (e : Evidence) (c : Claim) :
    review check_bfb2189f743e_26 e c = .matchesText ↔ applies check_bfb2189f743e_26 e c :=
  matches_iff check_bfb2189f743e_26 e c
example : tests check_bfb2189f743e_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第六十三条（节选）　鼓励和支持工矿企业、宾馆、商厦、写字楼等采用高新技术开展节能技术改造。
鼓励与支持事项
-/
def check_bfb2189f743e_63 : Rule := ⟨.both, "", none, "工矿企业、宾馆、商厦、写字楼等采用高新技术开展节能技术改造"⟩
theorem rule_bfb2189f743e_63 (e : Evidence) (c : Claim) :
    review check_bfb2189f743e_63 e c = .matchesText ↔ applies check_bfb2189f743e_63 e c :=
  matches_iff check_bfb2189f743e_63 e c
example : tests check_bfb2189f743e_63 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第六十一条（节选）　鼓励符合条件的人民调解组织、行业性专业性调解组织承接政府购买调解服务。
鼓励事项
-/
def check_018ffe94b876_61 : Rule := ⟨.encourage, "", some "符合条件的", "人民调解组织、行业性专业性调解组织承接政府购买调解服务"⟩
theorem rule_018ffe94b876_61 (e : Evidence) (c : Claim) :
    review check_018ffe94b876_61 e c = .matchesText ↔ applies check_018ffe94b876_61 e c :=
  matches_iff check_018ffe94b876_61 e c
example : tests check_018ffe94b876_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第六十二条（节选）　鼓励单位、个人兴办停车场或者出租自有场地供其他单位或者个人停放车辆。
鼓励事项
-/
def check_d3f68cd1e21b_62 : Rule := ⟨.encourage, "", none, "单位、个人兴办停车场或者出租自有场地供其他单位或者个人停放车辆"⟩
theorem rule_d3f68cd1e21b_62 (e : Evidence) (c : Claim) :
    review check_d3f68cd1e21b_62 e c = .matchesText ↔ applies check_d3f68cd1e21b_62 e c :=
  matches_iff check_d3f68cd1e21b_62 e c
example : tests check_d3f68cd1e21b_62 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第十条（节选）　鼓励有条件的住宅小区建设智能信包箱。
鼓励事项
-/
def check_1189bf0ba1b8_10 : Rule := ⟨.encourage, "", some "有条件的", "住宅小区建设智能信包箱"⟩
theorem rule_1189bf0ba1b8_10 (e : Evidence) (c : Claim) :
    review check_1189bf0ba1b8_10 e c = .matchesText ↔ applies check_1189bf0ba1b8_10 e c :=
  matches_iff check_1189bf0ba1b8_10 e c
example : tests check_1189bf0ba1b8_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十三条（节选）　鼓励经营快递业务的企业为从业人员投保意外人身伤害保险、重大疾病保险以及其他专项商业保险。
鼓励事项
-/
def check_1189bf0ba1b8_33 : Rule := ⟨.encourage, "", none, "经营快递业务的企业为从业人员投保意外人身伤害保险、重大疾病保险以及其他专项商业保险"⟩
theorem rule_1189bf0ba1b8_33 (e : Evidence) (c : Claim) :
    review check_1189bf0ba1b8_33 e c = .matchesText ↔ applies check_1189bf0ba1b8_33 e c :=
  matches_iff check_1189bf0ba1b8_33 e c
example : tests check_1189bf0ba1b8_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第二十八条（节选）　支持研究开发和推广使用符合抗震设防要求、经济实用的新技术、新工艺、新材料；
支持事项
-/
def check_8120980145dc_28 : Rule := ⟨.support, "", none, "研究开发和推广使用符合抗震设防要求、经济实用的新技术、新工艺、新材料"⟩
theorem rule_8120980145dc_28 (e : Evidence) (c : Claim) :
    review check_8120980145dc_28 e c = .matchesText ↔ applies check_8120980145dc_28 e c :=
  matches_iff check_8120980145dc_28 e c
example : tests check_8120980145dc_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第三十七条（节选）　支持保护单位和代表性传承人开展以代表性项目为主题的整理、翻译、出版和艺术创作。
支持事项
-/
def check_6ca64c738f2d_37 : Rule := ⟨.support, "", none, "保护单位和代表性传承人开展以代表性项目为主题的整理、翻译、出版和艺术创作"⟩
theorem rule_6ca64c738f2d_37 (e : Evidence) (c : Claim) :
    review check_6ca64c738f2d_37 e c = .matchesText ↔ applies check_6ca64c738f2d_37 e c :=
  matches_iff check_6ca64c738f2d_37 e c
example : tests check_6ca64c738f2d_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第二十三条（节选）　鼓励检验机构对小型食品生产者委托出厂检验提供价格优惠、程序便捷的服务。
鼓励事项
-/
def check_0060519ef94d_23 : Rule := ⟨.encourage, "", none, "检验机构对小型食品生产者委托出厂检验提供价格优惠、程序便捷的服务"⟩
theorem rule_0060519ef94d_23 (e : Evidence) (c : Claim) :
    review check_0060519ef94d_23 e c = .matchesText ↔ applies check_0060519ef94d_23 e c :=
  matches_iff check_0060519ef94d_23 e c
example : tests check_0060519ef94d_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第七十一条（节选）　鼓励食品生产加工小作坊开展品牌创建活动。
鼓励事项
-/
def check_0060519ef94d_71 : Rule := ⟨.encourage, "", none, "食品生产加工小作坊开展品牌创建活动"⟩
theorem rule_0060519ef94d_71 (e : Evidence) (c : Claim) :
    review check_0060519ef94d_71 e c = .matchesText ↔ applies check_0060519ef94d_71 e c :=
  matches_iff check_0060519ef94d_71 e c
example : tests check_0060519ef94d_71 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第十条（节选）　鼓励县级以上人民政府与粮食主销区建立稳定粮食购销关系和黑土地保护合作机制。
鼓励事项
-/
def check_66727f392d76_10 : Rule := ⟨.encourage, "", none, "县级以上人民政府与粮食主销区建立稳定粮食购销关系和黑土地保护合作机制"⟩
theorem rule_66727f392d76_10 (e : Evidence) (c : Claim) :
    review check_66727f392d76_10 e c = .matchesText ↔ applies check_66727f392d76_10 e c :=
  matches_iff check_66727f392d76_10 e c
example : tests check_66727f392d76_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
