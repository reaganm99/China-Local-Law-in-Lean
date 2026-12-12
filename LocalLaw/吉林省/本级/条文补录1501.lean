import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第九条（节选）　鼓励和支持单位或者个人依法组建专利运营服务机构；
鼓励与支持事项
-/
def check_8ba98cc32898_9 : Rule := ⟨.both, "", none, "单位或者个人依法组建专利运营服务机构"⟩
theorem rule_8ba98cc32898_9 (e : Evidence) (c : Claim) :
    review check_8ba98cc32898_9 e c = .matchesText ↔ applies check_8ba98cc32898_9 e c :=
  matches_iff check_8ba98cc32898_9 e c
example : tests check_8ba98cc32898_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第十一条（节选）　鼓励建立专利激励机制。
鼓励事项
-/
def check_8ba98cc32898_11 : Rule := ⟨.encourage, "", none, "建立专利激励机制"⟩
theorem rule_8ba98cc32898_11 (e : Evidence) (c : Claim) :
    review check_8ba98cc32898_11 e c = .matchesText ↔ applies check_8ba98cc32898_11 e c :=
  matches_iff check_8ba98cc32898_11 e c
example : tests check_8ba98cc32898_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第十二条（节选）　鼓励建立健全专利实施运用的激励分配机制。
鼓励事项
-/
def check_8ba98cc32898_12 : Rule := ⟨.encourage, "", none, "建立健全专利实施运用的激励分配机制"⟩
theorem rule_8ba98cc32898_12 (e : Evidence) (c : Claim) :
    review check_8ba98cc32898_12 e c = .matchesText ↔ applies check_8ba98cc32898_12 e c :=
  matches_iff check_8ba98cc32898_12 e c
example : tests check_8ba98cc32898_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第四十一条（节选）　鼓励依法设立专利中介服务机构。
鼓励事项
-/
def check_8ba98cc32898_41 : Rule := ⟨.encourage, "", none, "依法设立专利中介服务机构"⟩
theorem rule_8ba98cc32898_41 (e : Evidence) (c : Claim) :
    review check_8ba98cc32898_41 e c = .matchesText ↔ applies check_8ba98cc32898_41 e c :=
  matches_iff check_8ba98cc32898_41 e c
example : tests check_8ba98cc32898_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第十条（节选）　鼓励社会资本举办中医诊所、门诊部和特色专科医院等中医医疗机构。
鼓励事项
-/
def check_e13ee705a9d1_10 : Rule := ⟨.encourage, "", none, "社会资本举办中医诊所、门诊部和特色专科医院等中医医疗机构"⟩
theorem rule_e13ee705a9d1_10 (e : Evidence) (c : Claim) :
    review check_e13ee705a9d1_10 e c = .matchesText ↔ applies check_e13ee705a9d1_10 e c :=
  matches_iff check_e13ee705a9d1_10 e c
example : tests check_e13ee705a9d1_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第十一条（节选）　鼓励县级以上人民政府举办的中医医疗机构以医疗联合体等方式提升基层医疗卫生机构和民营中医医疗机构的中医药服务能力和水平。
鼓励事项
-/
def check_e13ee705a9d1_11 : Rule := ⟨.encourage, "", none, "县级以上人民政府举办的中医医疗机构以医疗联合体等方式提升基层医疗卫生机构和民营中医医疗机构的中医药服务能力和水平"⟩
theorem rule_e13ee705a9d1_11 (e : Evidence) (c : Claim) :
    review check_e13ee705a9d1_11 e c = .matchesText ↔ applies check_e13ee705a9d1_11 e c :=
  matches_iff check_e13ee705a9d1_11 e c
example : tests check_e13ee705a9d1_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第十九条（节选）　鼓励有条件的医疗机构和中医医师运用互联网等技术开展中医远程医疗、智慧医疗等服务。
鼓励事项
-/
def check_e13ee705a9d1_19 : Rule := ⟨.encourage, "", some "有条件的", "医疗机构和中医医师运用互联网等技术开展中医远程医疗、智慧医疗等服务"⟩
theorem rule_e13ee705a9d1_19 (e : Evidence) (c : Claim) :
    review check_e13ee705a9d1_19 e c = .matchesText ↔ applies check_e13ee705a9d1_19 e c :=
  matches_iff check_e13ee705a9d1_19 e c
example : tests check_e13ee705a9d1_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第三十六条（节选）　支持著名中医药专家学术思想和临床诊疗经验以及中医药民间特色诊疗经验和技术的挖掘、整理、研究、利用。
支持事项
-/
def check_e13ee705a9d1_36 : Rule := ⟨.support, "", none, "著名中医药专家学术思想和临床诊疗经验以及中医药民间特色诊疗经验和技术的挖掘、整理、研究、利用"⟩
theorem rule_e13ee705a9d1_36 (e : Evidence) (c : Claim) :
    review check_e13ee705a9d1_36 e c = .matchesText ↔ applies check_e13ee705a9d1_36 e c :=
  matches_iff check_e13ee705a9d1_36 e c
example : tests check_e13ee705a9d1_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第四十五条（节选）　支持林下山参纳入全省医保支付范围。
支持事项
-/
def check_2e4d9cf7473b_45 : Rule := ⟨.support, "", none, "林下山参纳入全省医保支付范围"⟩
theorem rule_2e4d9cf7473b_45 (e : Evidence) (c : Claim) :
    review check_2e4d9cf7473b_45 e c = .matchesText ↔ applies check_2e4d9cf7473b_45 e c :=
  matches_iff check_2e4d9cf7473b_45 e c
example : tests check_2e4d9cf7473b_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第三十条（节选）　鼓励用人单位采取协议工资、项目工资等方式柔性引进高层次人才。
鼓励事项
-/
def check_50c38a60dc92_30 : Rule := ⟨.encourage, "", none, "用人单位采取协议工资、项目工资等方式柔性引进高层次人才"⟩
theorem rule_50c38a60dc92_30 (e : Evidence) (c : Claim) :
    review check_50c38a60dc92_30 e c = .matchesText ↔ applies check_50c38a60dc92_30 e c :=
  matches_iff check_50c38a60dc92_30 e c
example : tests check_50c38a60dc92_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第四十二条（节选）　支持科研人员离岗或者兼职到企业从事重大科技工程、关键核心技术攻关、成果转化等任务。
支持事项
-/
def check_50c38a60dc92_42 : Rule := ⟨.support, "", none, "科研人员离岗或者兼职到企业从事重大科技工程、关键核心技术攻关、成果转化等任务"⟩
theorem rule_50c38a60dc92_42 (e : Evidence) (c : Claim) :
    review check_50c38a60dc92_42 e c = .matchesText ↔ applies check_50c38a60dc92_42 e c :=
  matches_iff check_50c38a60dc92_42 e c
example : tests check_50c38a60dc92_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第四十九条（节选）　鼓励县级以上人民政府或用人单位通过新建、购买、租赁人才公寓以及发放住房补贴等形式多渠道解决人才居住需求。
鼓励事项
-/
def check_50c38a60dc92_49 : Rule := ⟨.encourage, "", none, "县级以上人民政府或用人单位通过新建、购买、租赁人才公寓以及发放住房补贴等形式多渠道解决人才居住需求"⟩
theorem rule_50c38a60dc92_49 (e : Evidence) (c : Claim) :
    review check_50c38a60dc92_49 e c = .matchesText ↔ applies check_50c38a60dc92_49 e c :=
  matches_iff check_50c38a60dc92_49 e c
example : tests check_50c38a60dc92_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第六十条（节选）　鼓励金融机构依托应收账款融资服务平台为中小企业供应商提供政府采购应收账款融资服务。
鼓励事项
-/
def check_f3f86511181f_60 : Rule := ⟨.encourage, "", none, "金融机构依托应收账款融资服务平台为中小企业供应商提供政府采购应收账款融资服务"⟩
theorem rule_f3f86511181f_60 (e : Evidence) (c : Claim) :
    review check_f3f86511181f_60 e c = .matchesText ↔ applies check_f3f86511181f_60 e c :=
  matches_iff check_f3f86511181f_60 e c
example : tests check_f3f86511181f_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第七十条（节选）　鼓励各类企业在本省设立总部机构以及研发、营销和结算等功能机构。
鼓励事项
-/
def check_f3f86511181f_70 : Rule := ⟨.encourage, "", none, "各类企业在本省设立总部机构以及研发、营销和结算等功能机构"⟩
theorem rule_f3f86511181f_70 (e : Evidence) (c : Claim) :
    review check_f3f86511181f_70 e c = .matchesText ↔ applies check_f3f86511181f_70 e c :=
  matches_iff check_f3f86511181f_70 e c
example : tests check_f3f86511181f_70 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第二十条（节选）　鼓励融资租赁、典当、信托等机构为中小企业提供融资服务。
鼓励事项
-/
def check_29f2b5dcb97a_20 : Rule := ⟨.encourage, "", none, "融资租赁、典当、信托等机构为中小企业提供融资服务"⟩
theorem rule_29f2b5dcb97a_20 (e : Evidence) (c : Claim) :
    review check_29f2b5dcb97a_20 e c = .matchesText ↔ applies check_29f2b5dcb97a_20 e c :=
  matches_iff check_29f2b5dcb97a_20 e c
example : tests check_29f2b5dcb97a_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第二十一条（节选）　鼓励第三方评级机构开展中小企业评级服务。
鼓励事项
-/
def check_29f2b5dcb97a_21 : Rule := ⟨.encourage, "", none, "第三方评级机构开展中小企业评级服务"⟩
theorem rule_29f2b5dcb97a_21 (e : Evidence) (c : Claim) :
    review check_29f2b5dcb97a_21 e c = .matchesText ↔ applies check_29f2b5dcb97a_21 e c :=
  matches_iff check_29f2b5dcb97a_21 e c
example : tests check_29f2b5dcb97a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十条（节选）　支持从事具有公益性、研发周期长、风险高等特点的智能产品以及关键基础材料、核心基础零部件、先进基础工艺和产业技术基础研发制造企业开展技术创新。
支持事项
-/
def check_29f2b5dcb97a_30 : Rule := ⟨.support, "", none, "从事具有公益性、研发周期长、风险高等特点的智能产品以及关键基础材料、核心基础零部件、先进基础工艺和产业技术基础研发制造企业开展技术创新"⟩
theorem rule_29f2b5dcb97a_30 (e : Evidence) (c : Claim) :
    review check_29f2b5dcb97a_30 e c = .matchesText ↔ applies check_29f2b5dcb97a_30 e c :=
  matches_iff check_29f2b5dcb97a_30 e c
example : tests check_29f2b5dcb97a_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十一条（节选）　鼓励中小企业参与产业关键共性技术研发和国家科研项目实施。
鼓励事项
-/
def check_29f2b5dcb97a_31 : Rule := ⟨.encourage, "", none, "中小企业参与产业关键共性技术研发和国家科研项目实施"⟩
theorem rule_29f2b5dcb97a_31 (e : Evidence) (c : Claim) :
    review check_29f2b5dcb97a_31 e c = .matchesText ↔ applies check_29f2b5dcb97a_31 e c :=
  matches_iff check_29f2b5dcb97a_31 e c
example : tests check_29f2b5dcb97a_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十二条（节选）　支持中小企业申报地理标志注册商标、地理标志保护产品和老字号等。
支持事项
-/
def check_29f2b5dcb97a_32 : Rule := ⟨.support, "", none, "中小企业申报地理标志注册商标、地理标志保护产品和老字号等"⟩
theorem rule_29f2b5dcb97a_32 (e : Evidence) (c : Claim) :
    review check_29f2b5dcb97a_32 e c = .matchesText ↔ applies check_29f2b5dcb97a_32 e c :=
  matches_iff check_29f2b5dcb97a_32 e c
example : tests check_29f2b5dcb97a_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十四条（节选）　鼓励企业与研究开发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才合作交流机制。
鼓励事项
-/
def check_4624ad00a18e_24 : Rule := ⟨.encourage, "", none, "企业与研究开发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才合作交流机制"⟩
theorem rule_4624ad00a18e_24 (e : Evidence) (c : Claim) :
    review check_4624ad00a18e_24 e c = .matchesText ↔ applies check_4624ad00a18e_24 e c :=
  matches_iff check_4624ad00a18e_24 e c
example : tests check_4624ad00a18e_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十六条（节选）　鼓励各市（州）和县（市、区）建设符合本地发展需要、特色突出的技术市场。
鼓励事项
-/
def check_4624ad00a18e_26 : Rule := ⟨.encourage, "", none, "各市（州）和县（市、区）建设符合本地发展需要、特色突出的技术市场"⟩
theorem rule_4624ad00a18e_26 (e : Evidence) (c : Claim) :
    review check_4624ad00a18e_26 e c = .matchesText ↔ applies check_4624ad00a18e_26 e c :=
  matches_iff check_4624ad00a18e_26 e c
example : tests check_4624ad00a18e_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第三十条（节选）　鼓励和支持国际、国内其他地区科技成果转化服务机构在本省设立分支机构或者建立合作机构。
鼓励与支持事项
-/
def check_4624ad00a18e_30 : Rule := ⟨.both, "", none, "国际、国内其他地区科技成果转化服务机构在本省设立分支机构或者建立合作机构"⟩
theorem rule_4624ad00a18e_30 (e : Evidence) (c : Claim) :
    review check_4624ad00a18e_30 e c = .matchesText ↔ applies check_4624ad00a18e_30 e c :=
  matches_iff check_4624ad00a18e_30 e c
example : tests check_4624ad00a18e_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第十二条（节选）　鼓励和支持全民阅读协会、读书俱乐部等群众组织开展全民阅读推广、研究和服务等相关工作。
鼓励与支持事项
-/
def check_e2c4a707c4fe_12 : Rule := ⟨.both, "", none, "全民阅读协会、读书俱乐部等群众组织开展全民阅读推广、研究和服务等相关工作"⟩
theorem rule_e2c4a707c4fe_12 (e : Evidence) (c : Claim) :
    review check_e2c4a707c4fe_12 e c = .matchesText ↔ applies check_e2c4a707c4fe_12 e c :=
  matches_iff check_e2c4a707c4fe_12 e c
example : tests check_e2c4a707c4fe_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第十四条（节选）　鼓励和支持互联网运营机构开放公共阅读服务平台。
鼓励与支持事项
-/
def check_e2c4a707c4fe_14 : Rule := ⟨.both, "", none, "互联网运营机构开放公共阅读服务平台"⟩
theorem rule_e2c4a707c4fe_14 (e : Evidence) (c : Claim) :
    review check_e2c4a707c4fe_14 e c = .matchesText ↔ applies check_e2c4a707c4fe_14 e c :=
  matches_iff check_e2c4a707c4fe_14 e c
example : tests check_e2c4a707c4fe_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第三十二条（节选）　鼓励和支持社会力量建设出版物发行网点和经营性阅读设施。
鼓励与支持事项
-/
def check_e2c4a707c4fe_32 : Rule := ⟨.both, "", none, "社会力量建设出版物发行网点和经营性阅读设施"⟩
theorem rule_e2c4a707c4fe_32 (e : Evidence) (c : Claim) :
    review check_e2c4a707c4fe_32 e c = .matchesText ↔ applies check_e2c4a707c4fe_32 e c :=
  matches_iff check_e2c4a707c4fe_32 e c
example : tests check_e2c4a707c4fe_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第三十三条（节选）　鼓励公共图书馆、农家书屋、社区书屋等公益阅读服务场所在双休日、法定节假日延长开放时间。
鼓励事项
-/
def check_e2c4a707c4fe_33 : Rule := ⟨.encourage, "", none, "公共图书馆、农家书屋、社区书屋等公益阅读服务场所在双休日、法定节假日延长开放时间"⟩
theorem rule_e2c4a707c4fe_33 (e : Evidence) (c : Claim) :
    review check_e2c4a707c4fe_33 e c = .matchesText ↔ applies check_e2c4a707c4fe_33 e c :=
  matches_iff check_e2c4a707c4fe_33 e c
example : tests check_e2c4a707c4fe_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第三十六条（节选）　鼓励和支持公民、法人和其他组织开展出版物的交换、捐献、赠与。
鼓励与支持事项
-/
def check_e2c4a707c4fe_36 : Rule := ⟨.both, "", none, "公民、法人和其他组织开展出版物的交换、捐献、赠与"⟩
theorem rule_e2c4a707c4fe_36 (e : Evidence) (c : Claim) :
    review check_e2c4a707c4fe_36 e c = .matchesText ↔ applies check_e2c4a707c4fe_36 e c :=
  matches_iff check_e2c4a707c4fe_36 e c
example : tests check_e2c4a707c4fe_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第二十六条（节选）　鼓励具备条件的公共文化设施根据群众需要定期定时实施夜间免费开放。
鼓励事项
-/
def check_46c110c3a547_26 : Rule := ⟨.encourage, "", some "具备条件的", "公共文化设施根据群众需要定期定时实施夜间免费开放"⟩
theorem rule_46c110c3a547_26 (e : Evidence) (c : Claim) :
    review check_46c110c3a547_26 e c = .matchesText ↔ applies check_46c110c3a547_26 e c :=
  matches_iff check_46c110c3a547_26 e c
example : tests check_46c110c3a547_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第三十条（节选）　鼓励和支持在学校、养老院、福利院等场所建设公共文化设施或者设置公共文化活动区域。
鼓励与支持事项
-/
def check_46c110c3a547_30 : Rule := ⟨.both, "", none, "在学校、养老院、福利院等场所建设公共文化设施或者设置公共文化活动区域"⟩
theorem rule_46c110c3a547_30 (e : Evidence) (c : Claim) :
    review check_46c110c3a547_30 e c = .matchesText ↔ applies check_46c110c3a547_30 e c :=
  matches_iff check_46c110c3a547_30 e c
example : tests check_46c110c3a547_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第三十五条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施。
鼓励与支持事项
-/
def check_46c110c3a547_35 : Rule := ⟨.both, "", none, "公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施"⟩
theorem rule_46c110c3a547_35 (e : Evidence) (c : Claim) :
    review check_46c110c3a547_35 e c = .matchesText ↔ applies check_46c110c3a547_35 e c :=
  matches_iff check_46c110c3a547_35 e c
example : tests check_46c110c3a547_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第二十五条（节选）　鼓励有条件的地区为居家高龄、空巢、独居、残疾、失能等老年人提供无线定位、安全监测、实时求助、紧急救援等服务。
鼓励事项
-/
def check_7b8e5a0b6768_25 : Rule := ⟨.encourage, "", some "有条件的", "地区为居家高龄、空巢、独居、残疾、失能等老年人提供无线定位、安全监测、实时求助、紧急救援等服务"⟩
theorem rule_7b8e5a0b6768_25 (e : Evidence) (c : Claim) :
    review check_7b8e5a0b6768_25 e c = .matchesText ↔ applies check_7b8e5a0b6768_25 e c :=
  matches_iff check_7b8e5a0b6768_25 e c
example : tests check_7b8e5a0b6768_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第三十九条（节选）　支持农村区域性养老服务中心建设。
支持事项
-/
def check_7b8e5a0b6768_39 : Rule := ⟨.support, "", none, "农村区域性养老服务中心建设"⟩
theorem rule_7b8e5a0b6768_39 (e : Evidence) (c : Claim) :
    review check_7b8e5a0b6768_39 e c = .matchesText ↔ applies check_7b8e5a0b6768_39 e c :=
  matches_iff check_7b8e5a0b6768_39 e c
example : tests check_7b8e5a0b6768_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第四十条（节选）　鼓励利用自有土地、房屋建设或者运营养老社区。
鼓励事项
-/
def check_7b8e5a0b6768_40 : Rule := ⟨.encourage, "", none, "利用自有土地、房屋建设或者运营养老社区"⟩
theorem rule_7b8e5a0b6768_40 (e : Evidence) (c : Claim) :
    review check_7b8e5a0b6768_40 e c = .matchesText ↔ applies check_7b8e5a0b6768_40 e c :=
  matches_iff check_7b8e5a0b6768_40 e c
example : tests check_7b8e5a0b6768_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第五十九条（节选）　鼓励单位和个人以投资、捐助、捐赠等方式参与养老服务事业。
鼓励事项
-/
def check_7b8e5a0b6768_59 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐助、捐赠等方式参与养老服务事业"⟩
theorem rule_7b8e5a0b6768_59 (e : Evidence) (c : Claim) :
    review check_7b8e5a0b6768_59 e c = .matchesText ↔ applies check_7b8e5a0b6768_59 e c :=
  matches_iff check_7b8e5a0b6768_59 e c
example : tests check_7b8e5a0b6768_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第七条（节选）　鼓励科研机构、高等院校、行业协会等开展种子科普宣传活动。
鼓励事项
-/
def check_77ac511e913e_7 : Rule := ⟨.encourage, "", none, "科研机构、高等院校、行业协会等开展种子科普宣传活动"⟩
theorem rule_77ac511e913e_7 (e : Evidence) (c : Claim) :
    review check_77ac511e913e_7 e c = .matchesText ↔ applies check_77ac511e913e_7 e c :=
  matches_iff check_77ac511e913e_7 e c
example : tests check_77ac511e913e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第二十九条（节选）　鼓励单位、个人采取自愿捐资等方式建设和养护农村公路。
鼓励事项
-/
def check_2bc483dbde76_29 : Rule := ⟨.encourage, "", none, "单位、个人采取自愿捐资等方式建设和养护农村公路"⟩
theorem rule_2bc483dbde76_29 (e : Evidence) (c : Claim) :
    review check_2bc483dbde76_29 e c = .matchesText ↔ applies check_2bc483dbde76_29 e c :=
  matches_iff check_2bc483dbde76_29 e c
example : tests check_2bc483dbde76_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第三十九条（节选）　鼓励融资性担保机构为农民专业合作社贷款提供担保服务。
鼓励事项
-/
def check_9b3e29d2d188_39 : Rule := ⟨.encourage, "", none, "融资性担保机构为农民专业合作社贷款提供担保服务"⟩
theorem rule_9b3e29d2d188_39 (e : Evidence) (c : Claim) :
    review check_9b3e29d2d188_39 e c = .matchesText ↔ applies check_9b3e29d2d188_39 e c :=
  matches_iff check_9b3e29d2d188_39 e c
example : tests check_9b3e29d2d188_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十五条（节选）　鼓励博物馆通过举办讲座、论坛、流动展览、科普宣传等形式开展社会教育活动。
鼓励事项
-/
def check_c585ace03d55_45 : Rule := ⟨.encourage, "", none, "博物馆通过举办讲座、论坛、流动展览、科普宣传等形式开展社会教育活动"⟩
theorem rule_c585ace03d55_45 (e : Evidence) (c : Claim) :
    review check_c585ace03d55_45 e c = .matchesText ↔ applies check_c585ace03d55_45 e c :=
  matches_iff check_c585ace03d55_45 e c
example : tests check_c585ace03d55_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十六条（节选）　鼓励条件成熟的博物馆申报创建国家级旅游景区。
鼓励事项
-/
def check_c585ace03d55_46 : Rule := ⟨.encourage, "", none, "条件成熟的博物馆申报创建国家级旅游景区"⟩
theorem rule_c585ace03d55_46 (e : Evidence) (c : Claim) :
    review check_c585ace03d55_46 e c = .matchesText ↔ applies check_c585ace03d55_46 e c :=
  matches_iff check_c585ace03d55_46 e c
example : tests check_c585ace03d55_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第十条（节选）　鼓励婚姻登记机关开展预防家庭暴力宣传教育。
鼓励事项
-/
def check_11c9488d5318_10 : Rule := ⟨.encourage, "", none, "婚姻登记机关开展预防家庭暴力宣传教育"⟩
theorem rule_11c9488d5318_10 (e : Evidence) (c : Claim) :
    review check_11c9488d5318_10 e c = .matchesText ↔ applies check_11c9488d5318_10 e c :=
  matches_iff check_11c9488d5318_10 e c
example : tests check_11c9488d5318_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第十二条（节选）　鼓励单位、个人提供古树名木资源信息。
鼓励事项
-/
def check_0a1b5ce57a17_12 : Rule := ⟨.encourage, "", none, "单位、个人提供古树名木资源信息"⟩
theorem rule_0a1b5ce57a17_12 (e : Evidence) (c : Claim) :
    review check_0a1b5ce57a17_12 e c = .matchesText ↔ applies check_0a1b5ce57a17_12 e c :=
  matches_iff check_0a1b5ce57a17_12 e c
example : tests check_0a1b5ce57a17_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第二十三条（节选）　鼓励哲学社会科学普及和自然科学普及的融合发展。
鼓励事项
-/
def check_1496b6826732_23 : Rule := ⟨.encourage, "", none, "哲学社会科学普及和自然科学普及的融合发展"⟩
theorem rule_1496b6826732_23 (e : Evidence) (c : Claim) :
    review check_1496b6826732_23 e c = .matchesText ↔ applies check_1496b6826732_23 e c :=
  matches_iff check_1496b6826732_23 e c
example : tests check_1496b6826732_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第二十四条（节选）　鼓励和支持志愿服务组织和志愿者参与哲学社会科学普及活动。
鼓励与支持事项
-/
def check_1496b6826732_24 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与哲学社会科学普及活动"⟩
theorem rule_1496b6826732_24 (e : Evidence) (c : Claim) :
    review check_1496b6826732_24 e c = .matchesText ↔ applies check_1496b6826732_24 e c :=
  matches_iff check_1496b6826732_24 e c
example : tests check_1496b6826732_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第七条（节选）　鼓励机关、社会团体、企业事业单位、其他组织和个人编纂部门志、行业志等其他志书和年鉴。
鼓励事项
-/
def check_c89f8631037f_7 : Rule := ⟨.encourage, "", none, "机关、社会团体、企业事业单位、其他组织和个人编纂部门志、行业志等其他志书和年鉴"⟩
theorem rule_c89f8631037f_7 (e : Evidence) (c : Claim) :
    review check_c89f8631037f_7 e c = .matchesText ↔ applies check_c89f8631037f_7 e c :=
  matches_iff check_c89f8631037f_7 e c
example : tests check_c89f8631037f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第五条（节选）　鼓励多元投资兴建地方铁路和从事地方铁路运营。
鼓励事项
-/
def check_3e23d8a78fae_5 : Rule := ⟨.encourage, "", none, "多元投资兴建地方铁路和从事地方铁路运营"⟩
theorem rule_3e23d8a78fae_5 (e : Evidence) (c : Claim) :
    review check_3e23d8a78fae_5 e c = .matchesText ↔ applies check_3e23d8a78fae_5 e c :=
  matches_iff check_3e23d8a78fae_5 e c
example : tests check_3e23d8a78fae_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十六条（节选）　鼓励对建筑垃圾实行综合利用。
鼓励事项
-/
def check_fc175734a1ee_46 : Rule := ⟨.encourage, "", none, "对建筑垃圾实行综合利用"⟩
theorem rule_fc175734a1ee_46 (e : Evidence) (c : Claim) :
    review check_fc175734a1ee_46 e c = .matchesText ↔ applies check_fc175734a1ee_46 e c :=
  matches_iff check_fc175734a1ee_46 e c
example : tests check_fc175734a1ee_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第五十条（节选）　鼓励建立发展专业化、职业化的调解培训机构。
鼓励事项
-/
def check_7e9aa5386f95_50 : Rule := ⟨.encourage, "", none, "建立发展专业化、职业化的调解培训机构"⟩
theorem rule_7e9aa5386f95_50 (e : Evidence) (c : Claim) :
    review check_7e9aa5386f95_50 e c = .matchesText ↔ applies check_7e9aa5386f95_50 e c :=
  matches_iff check_7e9aa5386f95_50 e c
example : tests check_7e9aa5386f95_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第十条（节选）　鼓励自然人、法人和其他组织在数据汇聚共享、开放开发、发展应用工作中依法先行先试、探索创新。
鼓励事项
-/
def check_d64efb7df639_10 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织在数据汇聚共享、开放开发、发展应用工作中依法先行先试、探索创新"⟩
theorem rule_d64efb7df639_10 (e : Evidence) (c : Claim) :
    review check_d64efb7df639_10 e c = .matchesText ↔ applies check_d64efb7df639_10 e c :=
  matches_iff check_d64efb7df639_10 e c
example : tests check_d64efb7df639_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第七十二条（节选）　支持符合条件的大数据企业依法进入资本市场融资。
支持事项
-/
def check_d64efb7df639_72 : Rule := ⟨.support, "", some "符合条件的", "大数据企业依法进入资本市场融资"⟩
theorem rule_d64efb7df639_72 (e : Evidence) (c : Claim) :
    review check_d64efb7df639_72 e c = .matchesText ↔ applies check_d64efb7df639_72 e c :=
  matches_iff check_d64efb7df639_72 e c
example : tests check_d64efb7df639_72 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第七十三条（节选）　支持大数据企业参与申报国家专项资金项目。
支持事项
-/
def check_d64efb7df639_73 : Rule := ⟨.support, "", none, "大数据企业参与申报国家专项资金项目"⟩
theorem rule_d64efb7df639_73 (e : Evidence) (c : Claim) :
    review check_d64efb7df639_73 e c = .matchesText ↔ applies check_d64efb7df639_73 e c :=
  matches_iff check_d64efb7df639_73 e c
example : tests check_d64efb7df639_73 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第七十七条（节选）　支持科研院所培育大数据领域创新创业型、技术技能型人才；
支持事项
-/
def check_d64efb7df639_77 : Rule := ⟨.support, "", none, "科研院所培育大数据领域创新创业型、技术技能型人才"⟩
theorem rule_d64efb7df639_77 (e : Evidence) (c : Claim) :
    review check_d64efb7df639_77 e c = .matchesText ↔ applies check_d64efb7df639_77 e c :=
  matches_iff check_d64efb7df639_77 e c
example : tests check_d64efb7df639_77 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第五条（节选）　鼓励社会力量兴办各种形式的学前教育。
鼓励事项
-/
def check_fa9cb7ce2361_5 : Rule := ⟨.encourage, "", none, "社会力量兴办各种形式的学前教育"⟩
theorem rule_fa9cb7ce2361_5 (e : Evidence) (c : Claim) :
    review check_fa9cb7ce2361_5 e c = .matchesText ↔ applies check_fa9cb7ce2361_5 e c :=
  matches_iff check_fa9cb7ce2361_5 e c
example : tests check_fa9cb7ce2361_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十五条（节选）　鼓励归侨、侨眷开展国外资金、技术、设备、人才等引进工作。
鼓励事项
-/
def check_76896c41a232_25 : Rule := ⟨.encourage, "", none, "归侨、侨眷开展国外资金、技术、设备、人才等引进工作"⟩
theorem rule_76896c41a232_25 (e : Evidence) (c : Claim) :
    review check_76896c41a232_25 e c = .matchesText ↔ applies check_76896c41a232_25 e c :=
  matches_iff check_76896c41a232_25 e c
example : tests check_76896c41a232_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第十九条（节选）　鼓励和支持开展反映地方历史文化遗产、民族风貌、历史人物、重大事件、特色品牌等具有地域特色的各类档案资源建设。
鼓励与支持事项
-/
def check_beb67fa0e75a_19 : Rule := ⟨.both, "", none, "开展反映地方历史文化遗产、民族风貌、历史人物、重大事件、特色品牌等具有地域特色的各类档案资源建设"⟩
theorem rule_beb67fa0e75a_19 (e : Evidence) (c : Claim) :
    review check_beb67fa0e75a_19 e c = .matchesText ↔ applies check_beb67fa0e75a_19 e c :=
  matches_iff check_beb67fa0e75a_19 e c
example : tests check_beb67fa0e75a_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第二十二条（节选）　鼓励单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆。
鼓励事项
-/
def check_beb67fa0e75a_22 : Rule := ⟨.encourage, "", none, "单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆"⟩
theorem rule_beb67fa0e75a_22 (e : Evidence) (c : Claim) :
    review check_beb67fa0e75a_22 e c = .matchesText ↔ applies check_beb67fa0e75a_22 e c :=
  matches_iff check_beb67fa0e75a_22 e c
example : tests check_beb67fa0e75a_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第二十七条（节选）　鼓励档案馆间开展档案数据共享、学术研究和业务交流。
鼓励事项
-/
def check_beb67fa0e75a_27 : Rule := ⟨.encourage, "", none, "档案馆间开展档案数据共享、学术研究和业务交流"⟩
theorem rule_beb67fa0e75a_27 (e : Evidence) (c : Claim) :
    review check_beb67fa0e75a_27 e c = .matchesText ↔ applies check_beb67fa0e75a_27 e c :=
  matches_iff check_beb67fa0e75a_27 e c
example : tests check_beb67fa0e75a_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第三十条（节选）　鼓励有条件的机关、团体、企业事业单位和其他组织开展数字档案室建设。
鼓励事项
-/
def check_beb67fa0e75a_30 : Rule := ⟨.encourage, "", some "有条件的", "机关、团体、企业事业单位和其他组织开展数字档案室建设"⟩
theorem rule_beb67fa0e75a_30 (e : Evidence) (c : Claim) :
    review check_beb67fa0e75a_30 e c = .matchesText ↔ applies check_beb67fa0e75a_30 e c :=
  matches_iff check_beb67fa0e75a_30 e c
example : tests check_beb67fa0e75a_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十八条（节选）　鼓励社会或者个人投资停车场建设。
鼓励事项
-/
def check_cf489207f45e_38 : Rule := ⟨.encourage, "", none, "社会或者个人投资停车场建设"⟩
theorem rule_cf489207f45e_38 (e : Evidence) (c : Claim) :
    review check_cf489207f45e_38 e c = .matchesText ↔ applies check_cf489207f45e_38 e c :=
  matches_iff check_cf489207f45e_38 e c
example : tests check_cf489207f45e_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第十四条（节选）　鼓励劳动者自谋职业、自主创业；
鼓励事项
-/
def check_e90f7417c287_14 : Rule := ⟨.encourage, "", none, "劳动者自谋职业、自主创业"⟩
theorem rule_e90f7417c287_14 (e : Evidence) (c : Claim) :
    review check_e90f7417c287_14 e c = .matchesText ↔ applies check_e90f7417c287_14 e c :=
  matches_iff check_e90f7417c287_14 e c
example : tests check_e90f7417c287_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第三十四条（节选）　鼓励职业中介机构提供公益性就业服务。
鼓励事项
-/
def check_e90f7417c287_34 : Rule := ⟨.encourage, "", none, "职业中介机构提供公益性就业服务"⟩
theorem rule_e90f7417c287_34 (e : Evidence) (c : Claim) :
    review check_e90f7417c287_34 e c = .matchesText ↔ applies check_e90f7417c287_34 e c :=
  matches_iff check_e90f7417c287_34 e c
example : tests check_e90f7417c287_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三十四条（节选）　鼓励勘察设计单位参与编制工程建设标准及标准设计。
鼓励事项
-/
def check_35b941641280_34 : Rule := ⟨.encourage, "", none, "勘察设计单位参与编制工程建设标准及标准设计"⟩
theorem rule_35b941641280_34 (e : Evidence) (c : Claim) :
    review check_35b941641280_34 e c = .matchesText ↔ applies check_35b941641280_34 e c :=
  matches_iff check_35b941641280_34 e c
example : tests check_35b941641280_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第十六条（节选）　鼓励社会公众以电子支付或者其他合法形式开展捐赠。
鼓励事项
-/
def check_5fa4f7e55716_16 : Rule := ⟨.encourage, "", none, "社会公众以电子支付或者其他合法形式开展捐赠"⟩
theorem rule_5fa4f7e55716_16 (e : Evidence) (c : Claim) :
    review check_5fa4f7e55716_16 e c = .matchesText ↔ applies check_5fa4f7e55716_16 e c :=
  matches_iff check_5fa4f7e55716_16 e c
example : tests check_5fa4f7e55716_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第三十三条（节选）　鼓励慈善组织、慈善行业组织建立应急机制。
鼓励事项
-/
def check_5fa4f7e55716_33 : Rule := ⟨.encourage, "", none, "慈善组织、慈善行业组织建立应急机制"⟩
theorem rule_5fa4f7e55716_33 (e : Evidence) (c : Claim) :
    review check_5fa4f7e55716_33 e c = .matchesText ↔ applies check_5fa4f7e55716_33 e c :=
  matches_iff check_5fa4f7e55716_33 e c
example : tests check_5fa4f7e55716_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第三十七条（节选）　鼓励和支持慈善组织委托有服务专长的社会工作服务机构提供医疗康复、教育培训等专业化慈善服务。
鼓励与支持事项
-/
def check_5fa4f7e55716_37 : Rule := ⟨.both, "", none, "慈善组织委托有服务专长的社会工作服务机构提供医疗康复、教育培训等专业化慈善服务"⟩
theorem rule_5fa4f7e55716_37 (e : Evidence) (c : Claim) :
    review check_5fa4f7e55716_37 e c = .matchesText ↔ applies check_5fa4f7e55716_37 e c :=
  matches_iff check_5fa4f7e55716_37 e c
example : tests check_5fa4f7e55716_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第七条（节选）　鼓励技术交易服务机构、技术经纪人为农村技术转移和科技成果转化提供服务。
鼓励事项
-/
def check_aa89eb196cb2_7 : Rule := ⟨.encourage, "", none, "技术交易服务机构、技术经纪人为农村技术转移和科技成果转化提供服务"⟩
theorem rule_aa89eb196cb2_7 (e : Evidence) (c : Claim) :
    review check_aa89eb196cb2_7 e c = .matchesText ↔ applies check_aa89eb196cb2_7 e c :=
  matches_iff check_aa89eb196cb2_7 e c
example : tests check_aa89eb196cb2_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十条（节选）　鼓励企业事业组织、社会团体和自然人开展促进技术交易以及其他与技术市场相关的活动。
鼓励事项
-/
def check_aa89eb196cb2_10 : Rule := ⟨.encourage, "", none, "企业事业组织、社会团体和自然人开展促进技术交易以及其他与技术市场相关的活动"⟩
theorem rule_aa89eb196cb2_10 (e : Evidence) (c : Claim) :
    review check_aa89eb196cb2_10 e c = .matchesText ↔ applies check_aa89eb196cb2_10 e c :=
  matches_iff check_aa89eb196cb2_10 e c
example : tests check_aa89eb196cb2_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第五条（节选）　鼓励公民、法人和其他组织对文物保护事业进行捐赠。
鼓励事项
-/
def check_79b0a8d5c013_5 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织对文物保护事业进行捐赠"⟩
theorem rule_79b0a8d5c013_5 (e : Evidence) (c : Claim) :
    review check_79b0a8d5c013_5 e c = .matchesText ↔ applies check_79b0a8d5c013_5 e c :=
  matches_iff check_79b0a8d5c013_5 e c
example : tests check_79b0a8d5c013_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十七条（节选）　鼓励旅游经营者投保公众责任险。
鼓励事项
-/
def check_919056f00d1e_47 : Rule := ⟨.encourage, "", none, "旅游经营者投保公众责任险"⟩
theorem rule_919056f00d1e_47 (e : Evidence) (c : Claim) :
    review check_919056f00d1e_47 e c = .matchesText ↔ applies check_919056f00d1e_47 e c :=
  matches_iff check_919056f00d1e_47 e c
example : tests check_919056f00d1e_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第五条（节选）　鼓励和支持新闻媒体、社会组织等单位开展相关公益宣传。
鼓励与支持事项
-/
def check_d42be48565b9_5 : Rule := ⟨.both, "", none, "新闻媒体、社会组织等单位开展相关公益宣传"⟩
theorem rule_d42be48565b9_5 (e : Evidence) (c : Claim) :
    review check_d42be48565b9_5 e c = .matchesText ↔ applies check_d42be48565b9_5 e c :=
  matches_iff check_d42be48565b9_5 e c
example : tests check_d42be48565b9_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第二十条（节选）　鼓励建设能够同时承担机动车排放检验和安全技术检验的机动车检验机构。
鼓励事项
-/
def check_d42be48565b9_20 : Rule := ⟨.encourage, "", none, "建设能够同时承担机动车排放检验和安全技术检验的机动车检验机构"⟩
theorem rule_d42be48565b9_20 (e : Evidence) (c : Claim) :
    review check_d42be48565b9_20 e c = .matchesText ↔ applies check_d42be48565b9_20 e c :=
  matches_iff check_d42be48565b9_20 e c
example : tests check_d42be48565b9_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第四十五条（节选）　鼓励在松花江河道沿岸封山育林和造林绿化。
鼓励事项
-/
def check_d30df981da4e_45 : Rule := ⟨.encourage, "", none, "在松花江河道沿岸封山育林和造林绿化"⟩
theorem rule_d30df981da4e_45 (e : Evidence) (c : Claim) :
    review check_d30df981da4e_45 e c = .matchesText ↔ applies check_d30df981da4e_45 e c :=
  matches_iff check_d30df981da4e_45 e c
example : tests check_d30df981da4e_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第五十四条（节选）　鼓励和支持企业事业单位和其他生产经营者按照国家有关规定投保环境污染责任保险。
鼓励与支持事项
-/
def check_d30df981da4e_54 : Rule := ⟨.both, "", none, "企业事业单位和其他生产经营者按照国家有关规定投保环境污染责任保险"⟩
theorem rule_d30df981da4e_54 (e : Evidence) (c : Claim) :
    review check_d30df981da4e_54 e c = .matchesText ↔ applies check_d30df981da4e_54 e c :=
  matches_iff check_d30df981da4e_54 e c
example : tests check_d30df981da4e_54 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第二十条（节选）　鼓励和支持非林地种植人参。
鼓励与支持事项
-/
def check_ab302f4a14e9_20 : Rule := ⟨.both, "", none, "非林地种植人参"⟩
theorem rule_ab302f4a14e9_20 (e : Evidence) (c : Claim) :
    review check_ab302f4a14e9_20 e c = .matchesText ↔ applies check_ab302f4a14e9_20 e c :=
  matches_iff check_ab302f4a14e9_20 e c
example : tests check_ab302f4a14e9_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第二十四条（节选）　鼓励社会团体按照市场需求制定高于推荐性标准相关技术要求的团体标准。
鼓励事项
-/
def check_ba6f621dd53e_24 : Rule := ⟨.encourage, "", none, "社会团体按照市场需求制定高于推荐性标准相关技术要求的团体标准"⟩
theorem rule_ba6f621dd53e_24 (e : Evidence) (c : Claim) :
    review check_ba6f621dd53e_24 e c = .matchesText ↔ applies check_ba6f621dd53e_24 e c :=
  matches_iff check_ba6f621dd53e_24 e c
example : tests check_ba6f621dd53e_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第三十三条（节选）　鼓励团体标准、企业标准通过国家标准信息公共服务平台向社会公开。
鼓励事项
-/
def check_ba6f621dd53e_33 : Rule := ⟨.encourage, "", none, "团体标准、企业标准通过国家标准信息公共服务平台向社会公开"⟩
theorem rule_ba6f621dd53e_33 (e : Evidence) (c : Claim) :
    review check_ba6f621dd53e_33 e c = .matchesText ↔ applies check_ba6f621dd53e_33 e c :=
  matches_iff check_ba6f621dd53e_33 e c
example : tests check_ba6f621dd53e_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第六条（节选）　鼓励科研机构、高等院校、生产企业等进行民用建筑节能与新型墙体材料的研究、开发与科研成果的转化。
鼓励事项
-/
def check_c31abd5f85ef_6 : Rule := ⟨.encourage, "", none, "科研机构、高等院校、生产企业等进行民用建筑节能与新型墙体材料的研究、开发与科研成果的转化"⟩
theorem rule_c31abd5f85ef_6 (e : Evidence) (c : Claim) :
    review check_c31abd5f85ef_6 e c = .matchesText ↔ applies check_c31abd5f85ef_6 e c :=
  matches_iff check_c31abd5f85ef_6 e c
example : tests check_c31abd5f85ef_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第二十五条（节选）　鼓励社会资金投资既有民用建筑节能改造。
鼓励事项
-/
def check_c31abd5f85ef_25 : Rule := ⟨.encourage, "", none, "社会资金投资既有民用建筑节能改造"⟩
theorem rule_c31abd5f85ef_25 (e : Evidence) (c : Claim) :
    review check_c31abd5f85ef_25 e c = .matchesText ↔ applies check_c31abd5f85ef_25 e c :=
  matches_iff check_c31abd5f85ef_25 e c
example : tests check_c31abd5f85ef_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第二十七条（节选）　鼓励、支持民营经济组织在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用。
鼓励与支持事项
-/
def check_18a634f3a76b_27 : Rule := ⟨.both, "", none, "民营经济组织在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用"⟩
theorem rule_18a634f3a76b_27 (e : Evidence) (c : Claim) :
    review check_18a634f3a76b_27 e c = .matchesText ↔ applies check_18a634f3a76b_27 e c :=
  matches_iff check_18a634f3a76b_27 e c
example : tests check_18a634f3a76b_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第四十条（节选）　鼓励有条件的民营经济组织建立完善中国特色现代企业制度。
鼓励事项
-/
def check_18a634f3a76b_40 : Rule := ⟨.encourage, "", some "有条件的", "民营经济组织建立完善中国特色现代企业制度"⟩
theorem rule_18a634f3a76b_40 (e : Evidence) (c : Claim) :
    review check_18a634f3a76b_40 e c = .matchesText ↔ applies check_18a634f3a76b_40 e c :=
  matches_iff check_18a634f3a76b_40 e c
example : tests check_18a634f3a76b_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第十八条（节选）　鼓励和支持采取秸秆还田、免耕、等高耕作、轮耕轮作、草田轮作、间作套种等保土耕作方法；
鼓励与支持事项
-/
def check_090c60e210c8_18 : Rule := ⟨.both, "", none, "采取秸秆还田、免耕、等高耕作、轮耕轮作、草田轮作、间作套种等保土耕作方法"⟩
theorem rule_090c60e210c8_18 (e : Evidence) (c : Claim) :
    review check_090c60e210c8_18 e c = .matchesText ↔ applies check_090c60e210c8_18 e c :=
  matches_iff check_090c60e210c8_18 e c
example : tests check_090c60e210c8_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第八条（节选）　鼓励和支持人民团体、社会组织利用自身资源和优势开展法律援助工作。
鼓励与支持事项
-/
def check_b04da6b8ebff_8 : Rule := ⟨.both, "", none, "人民团体、社会组织利用自身资源和优势开展法律援助工作"⟩
theorem rule_b04da6b8ebff_8 (e : Evidence) (c : Claim) :
    review check_b04da6b8ebff_8 e c = .matchesText ↔ applies check_b04da6b8ebff_8 e c :=
  matches_iff check_b04da6b8ebff_8 e c
example : tests check_b04da6b8ebff_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第七条（节选）　鼓励单位和个人对公共消防事业进行捐赠。
鼓励事项
-/
def check_25a3e998ed82_7 : Rule := ⟨.encourage, "", none, "单位和个人对公共消防事业进行捐赠"⟩
theorem rule_25a3e998ed82_7 (e : Evidence) (c : Claim) :
    review check_25a3e998ed82_7 e c = .matchesText ↔ applies check_25a3e998ed82_7 e c :=
  matches_iff check_25a3e998ed82_7 e c
example : tests check_25a3e998ed82_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第八条（节选）　鼓励和支持单位、个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动。
鼓励与支持事项
-/
def check_09d8848d4898_8 : Rule := ⟨.both, "", none, "单位、个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动"⟩
theorem rule_09d8848d4898_8 (e : Evidence) (c : Claim) :
    review check_09d8848d4898_8 e c = .matchesText ↔ applies check_09d8848d4898_8 e c :=
  matches_iff check_09d8848d4898_8 e c
example : tests check_09d8848d4898_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第三十条（节选）　鼓励优先安排当地居民参与湿地管护；
鼓励事项
-/
def check_09d8848d4898_30 : Rule := ⟨.encourage, "", none, "优先安排当地居民参与湿地管护"⟩
theorem rule_09d8848d4898_30 (e : Evidence) (c : Claim) :
    review check_09d8848d4898_30 e c = .matchesText ↔ applies check_09d8848d4898_30 e c :=
  matches_iff check_09d8848d4898_30 e c
example : tests check_09d8848d4898_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八条（节选）　鼓励和支持业主委员会成员、物业项目负责人中的中国共产党党员担任社区党组织兼职委员；
鼓励与支持事项
-/
def check_98bb4f2a7df6_8 : Rule := ⟨.both, "", none, "业主委员会成员、物业项目负责人中的中国共产党党员担任社区党组织兼职委员"⟩
theorem rule_98bb4f2a7df6_8 (e : Evidence) (c : Claim) :
    review check_98bb4f2a7df6_8 e c = .matchesText ↔ applies check_98bb4f2a7df6_8 e c :=
  matches_iff check_98bb4f2a7df6_8 e c
example : tests check_98bb4f2a7df6_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第五十五条（节选）　鼓励和支持企业事业单位和其他生产经营者按照国家有关规定投保环境污染责任保险。
鼓励与支持事项
-/
def check_e8d0998cc9fc_55 : Rule := ⟨.both, "", none, "企业事业单位和其他生产经营者按照国家有关规定投保环境污染责任保险"⟩
theorem rule_e8d0998cc9fc_55 (e : Evidence) (c : Claim) :
    review check_e8d0998cc9fc_55 e c = .matchesText ↔ applies check_e8d0998cc9fc_55 e c :=
  matches_iff check_e8d0998cc9fc_55 e c
example : tests check_e8d0998cc9fc_55 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第十二条（节选）　鼓励社会力量依法设立科学技术奖项。
鼓励事项
-/
def check_513a1b55672b_12 : Rule := ⟨.encourage, "", none, "社会力量依法设立科学技术奖项"⟩
theorem rule_513a1b55672b_12 (e : Evidence) (c : Claim) :
    review check_513a1b55672b_12 e c = .matchesText ↔ applies check_513a1b55672b_12 e c :=
  matches_iff check_513a1b55672b_12 e c
example : tests check_513a1b55672b_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第三十八条（节选）　鼓励省内科学技术研究开发机构依法在境内外设立分支机构。
鼓励事项
-/
def check_513a1b55672b_38 : Rule := ⟨.encourage, "", none, "省内科学技术研究开发机构依法在境内外设立分支机构"⟩
theorem rule_513a1b55672b_38 (e : Evidence) (c : Claim) :
    review check_513a1b55672b_38 e c = .matchesText ↔ applies check_513a1b55672b_38 e c :=
  matches_iff check_513a1b55672b_38 e c
example : tests check_513a1b55672b_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四十二条（节选）　鼓励社会力量依法创办各类科学技术研究开发机构。
鼓励事项
-/
def check_513a1b55672b_42 : Rule := ⟨.encourage, "", none, "社会力量依法创办各类科学技术研究开发机构"⟩
theorem rule_513a1b55672b_42 (e : Evidence) (c : Claim) :
    review check_513a1b55672b_42 e c = .matchesText ↔ applies check_513a1b55672b_42 e c :=
  matches_iff check_513a1b55672b_42 e c
example : tests check_513a1b55672b_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四十六条（节选）　鼓励科学技术研究开发机构、高等学校、企业等采取股权、期权、分红等方式激励科学技术人员。
鼓励事项
-/
def check_513a1b55672b_46 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等学校、企业等采取股权、期权、分红等方式激励科学技术人员"⟩
theorem rule_513a1b55672b_46 (e : Evidence) (c : Claim) :
    review check_513a1b55672b_46 e c = .matchesText ↔ applies check_513a1b55672b_46 e c :=
  matches_iff check_513a1b55672b_46 e c
example : tests check_513a1b55672b_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第五十三条（节选）　鼓励各地探索具有区域特色的科技创新发展路径。
鼓励事项
-/
def check_513a1b55672b_53 : Rule := ⟨.encourage, "", none, "各地探索具有区域特色的科技创新发展路径"⟩
theorem rule_513a1b55672b_53 (e : Evidence) (c : Claim) :
    review check_513a1b55672b_53 e c = .matchesText ↔ applies check_513a1b55672b_53 e c :=
  matches_iff check_513a1b55672b_53 e c
example : tests check_513a1b55672b_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第五十六条（节选）　支持科学技术研究开发机构、高等学校、企业和科学技术人员发起或者参与国际大科学计划和大科学工程。
支持事项
-/
def check_513a1b55672b_56 : Rule := ⟨.support, "", none, "科学技术研究开发机构、高等学校、企业和科学技术人员发起或者参与国际大科学计划和大科学工程"⟩
theorem rule_513a1b55672b_56 (e : Evidence) (c : Claim) :
    review check_513a1b55672b_56 e c = .matchesText ↔ applies check_513a1b55672b_56 e c :=
  matches_iff check_513a1b55672b_56 e c
example : tests check_513a1b55672b_56 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十条（节选）　鼓励和支持自然人、法人和非法人组织参与红十字志愿服务活动。
鼓励与支持事项
-/
def check_bdbe34b4f9a2_20 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织参与红十字志愿服务活动"⟩
theorem rule_bdbe34b4f9a2_20 (e : Evidence) (c : Claim) :
    review check_bdbe34b4f9a2_20 e c = .matchesText ↔ applies check_bdbe34b4f9a2_20 e c :=
  matches_iff check_bdbe34b4f9a2_20 e c
example : tests check_bdbe34b4f9a2_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十一条（节选）　鼓励学校建立红十字会基层组织。
鼓励事项
-/
def check_bdbe34b4f9a2_21 : Rule := ⟨.encourage, "", none, "学校建立红十字会基层组织"⟩
theorem rule_bdbe34b4f9a2_21 (e : Evidence) (c : Claim) :
    review check_bdbe34b4f9a2_21 e c = .matchesText ↔ applies check_bdbe34b4f9a2_21 e c :=
  matches_iff check_bdbe34b4f9a2_21 e c
example : tests check_bdbe34b4f9a2_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十九条（节选）　鼓励县级以上红十字会依法设立基金会或者专项基金。
鼓励事项
-/
def check_bdbe34b4f9a2_29 : Rule := ⟨.encourage, "", none, "县级以上红十字会依法设立基金会或者专项基金"⟩
theorem rule_bdbe34b4f9a2_29 (e : Evidence) (c : Claim) :
    review check_bdbe34b4f9a2_29 e c = .matchesText ↔ applies check_bdbe34b4f9a2_29 e c :=
  matches_iff check_bdbe34b4f9a2_29 e c
example : tests check_bdbe34b4f9a2_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第九条（节选）　鼓励支持自然人、法人和非法人组织依法通过捐赠、资助、志愿服务、文艺创作以及学术研究等方式参与红色资源保护传承活动。
鼓励与支持事项
-/
def check_72d025b3457e_9 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织依法通过捐赠、资助、志愿服务、文艺创作以及学术研究等方式参与红色资源保护传承活动"⟩
theorem rule_72d025b3457e_9 (e : Evidence) (c : Claim) :
    review check_72d025b3457e_9 e c = .matchesText ↔ applies check_72d025b3457e_9 e c :=
  matches_iff check_72d025b3457e_9 e c
example : tests check_72d025b3457e_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第三十一条（节选）　鼓励新建住宅以及宾馆、医院等有热水需求的民用建筑设计安装太阳能、空气热能等可再生能源热水系统。
鼓励事项
-/
def check_f4c0d6af6ef0_31 : Rule := ⟨.encourage, "", none, "新建住宅以及宾馆、医院等有热水需求的民用建筑设计安装太阳能、空气热能等可再生能源热水系统"⟩
theorem rule_f4c0d6af6ef0_31 (e : Evidence) (c : Claim) :
    review check_f4c0d6af6ef0_31 e c = .matchesText ↔ applies check_f4c0d6af6ef0_31 e c :=
  matches_iff check_f4c0d6af6ef0_31 e c
example : tests check_f4c0d6af6ef0_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第三十五条（节选）　鼓励绿色建筑的基础垫层、围墙、管井、管沟、挡土坡以及市政道路的路基垫层等工程部位和绿色建筑项目范围内的道路、地面停车场等使用符合相关标准的再生建筑材料。
鼓励事项
-/
def check_f4c0d6af6ef0_35 : Rule := ⟨.encourage, "", none, "绿色建筑的基础垫层、围墙、管井、管沟、挡土坡以及市政道路的路基垫层等工程部位和绿色建筑项目范围内的道路、地面停车场等使用符合相关标准的再生建筑材料"⟩
theorem rule_f4c0d6af6ef0_35 (e : Evidence) (c : Claim) :
    review check_f4c0d6af6ef0_35 e c = .matchesText ↔ applies check_f4c0d6af6ef0_35 e c :=
  matches_iff check_f4c0d6af6ef0_35 e c
example : tests check_f4c0d6af6ef0_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第三十七条（节选）　鼓励和支持绿色建筑在规划、勘察、设计、施工和运营管理中应用建筑信息模型技术。
鼓励与支持事项
-/
def check_f4c0d6af6ef0_37 : Rule := ⟨.both, "", none, "绿色建筑在规划、勘察、设计、施工和运营管理中应用建筑信息模型技术"⟩
theorem rule_f4c0d6af6ef0_37 (e : Evidence) (c : Claim) :
    review check_f4c0d6af6ef0_37 e c = .matchesText ↔ applies check_f4c0d6af6ef0_37 e c :=
  matches_iff check_f4c0d6af6ef0_37 e c
example : tests check_f4c0d6af6ef0_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第二十八条（节选）　鼓励农村集体经济组织安排一定比例的集体经济收入用于老龄事业。
鼓励事项
-/
def check_d20e77ef9e0b_28 : Rule := ⟨.encourage, "", none, "农村集体经济组织安排一定比例的集体经济收入用于老龄事业"⟩
theorem rule_d20e77ef9e0b_28 (e : Evidence) (c : Claim) :
    review check_d20e77ef9e0b_28 e c = .matchesText ↔ applies check_d20e77ef9e0b_28 e c :=
  matches_iff check_d20e77ef9e0b_28 e c
example : tests check_d20e77ef9e0b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五十二条（节选）　鼓励律师事务所、公证处、基层法律服务所和其他法律服务机构为经济困难的老年人提供免费或者优惠服务。
鼓励事项
-/
def check_d20e77ef9e0b_52 : Rule := ⟨.encourage, "", none, "律师事务所、公证处、基层法律服务所和其他法律服务机构为经济困难的老年人提供免费或者优惠服务"⟩
theorem rule_d20e77ef9e0b_52 (e : Evidence) (c : Claim) :
    review check_d20e77ef9e0b_52 e c = .matchesText ↔ applies check_d20e77ef9e0b_52 e c :=
  matches_iff check_d20e77ef9e0b_52 e c
example : tests check_d20e77ef9e0b_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第二十二条（节选）　鼓励和支持使用大型先进农业机械开展田间作业。
鼓励与支持事项
-/
def check_aed8d7f8c4bc_22 : Rule := ⟨.both, "", none, "使用大型先进农业机械开展田间作业"⟩
theorem rule_aed8d7f8c4bc_22 (e : Evidence) (c : Claim) :
    review check_aed8d7f8c4bc_22 e c = .matchesText ↔ applies check_aed8d7f8c4bc_22 e c :=
  matches_iff check_aed8d7f8c4bc_22 e c
example : tests check_aed8d7f8c4bc_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第十三条（节选）　支持行业组织、企业、学校依法牵头组建多元投资主体的职业教育集团或者其他形式的产教联合体。
支持事项
-/
def check_0cf2fb8e93ea_13 : Rule := ⟨.support, "", none, "行业组织、企业、学校依法牵头组建多元投资主体的职业教育集团或者其他形式的产教联合体"⟩
theorem rule_0cf2fb8e93ea_13 (e : Evidence) (c : Claim) :
    review check_0cf2fb8e93ea_13 e c = .matchesText ↔ applies check_0cf2fb8e93ea_13 e c :=
  matches_iff check_0cf2fb8e93ea_13 e c
example : tests check_0cf2fb8e93ea_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十六条（节选）　鼓励金融机构为职业教育提供贷款。
鼓励事项
-/
def check_828c7e744b38_26 : Rule := ⟨.encourage, "", none, "金融机构为职业教育提供贷款"⟩
theorem rule_828c7e744b38_26 (e : Evidence) (c : Claim) :
    review check_828c7e744b38_26 e c = .matchesText ↔ applies check_828c7e744b38_26 e c :=
  matches_iff check_828c7e744b38_26 e c
example : tests check_828c7e744b38_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第二十条（节选）　鼓励单位和个人在体检时自愿选择艾滋病初筛检测免费项目。
鼓励事项
-/
def check_5bf8b144e547_20 : Rule := ⟨.encourage, "", none, "单位和个人在体检时自愿选择艾滋病初筛检测免费项目"⟩
theorem rule_5bf8b144e547_20 (e : Evidence) (c : Claim) :
    review check_5bf8b144e547_20 e c = .matchesText ↔ applies check_5bf8b144e547_20 e c :=
  matches_iff check_5bf8b144e547_20 e c
example : tests check_5bf8b144e547_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第四十条（节选）　鼓励企业根据实际情况为从业人员投保意外伤害等商业保险。
鼓励事项
-/
def check_efd5e265efff_40 : Rule := ⟨.encourage, "", none, "企业根据实际情况为从业人员投保意外伤害等商业保险"⟩
theorem rule_efd5e265efff_40 (e : Evidence) (c : Claim) :
    review check_efd5e265efff_40 e c = .matchesText ↔ applies check_efd5e265efff_40 e c :=
  matches_iff check_efd5e265efff_40 e c
example : tests check_efd5e265efff_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第二十三条（节选）　支持人民检察院和符合法定条件的社会组织依法提起陆生野生动物保护方面的公益诉讼。
支持事项
-/
def check_47e0ed5558c2_23 : Rule := ⟨.support, "", none, "人民检察院和符合法定条件的社会组织依法提起陆生野生动物保护方面的公益诉讼"⟩
theorem rule_47e0ed5558c2_23 (e : Evidence) (c : Claim) :
    review check_47e0ed5558c2_23 e c = .matchesText ↔ applies check_47e0ed5558c2_23 e c :=
  matches_iff check_47e0ed5558c2_23 e c
example : tests check_47e0ed5558c2_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第二十二条（节选）　鼓励和支持街道社区以及其他企事业单位等广泛开展非物质文化遗产保护、传承以及宣传活动。
鼓励与支持事项
-/
def check_fbe185460fad_22 : Rule := ⟨.both, "", none, "街道社区以及其他企事业单位等广泛开展非物质文化遗产保护、传承以及宣传活动"⟩
theorem rule_fbe185460fad_22 (e : Evidence) (c : Claim) :
    review check_fbe185460fad_22 e c = .matchesText ↔ applies check_fbe185460fad_22 e c :=
  matches_iff check_fbe185460fad_22 e c
example : tests check_fbe185460fad_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第八条（节选）　鼓励食品小作坊、小餐饮店、小食杂店和食品摊贩组建行业协会或者加入相关食品行业协会。
鼓励事项
-/
def check_3ca79ad0afe8_8 : Rule := ⟨.encourage, "", none, "食品小作坊、小餐饮店、小食杂店和食品摊贩组建行业协会或者加入相关食品行业协会"⟩
theorem rule_3ca79ad0afe8_8 (e : Evidence) (c : Claim) :
    review check_3ca79ad0afe8_8 e c = .matchesText ↔ applies check_3ca79ad0afe8_8 e c :=
  matches_iff check_3ca79ad0afe8_8 e c
example : tests check_3ca79ad0afe8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第五条（节选）　鼓励境内外的公司、企业和其他经济组织或个人（以下简称投资者）在开发区投资兴办企业和其他各项事业。
鼓励事项
-/
def check_5cb5a7048bcc_5 : Rule := ⟨.encourage, "", none, "境内外的公司、企业和其他经济组织或个人（以下简称投资者）在开发区投资兴办企业和其他各项事业"⟩
theorem rule_5cb5a7048bcc_5 (e : Evidence) (c : Claim) :
    review check_5cb5a7048bcc_5 e c = .matchesText ↔ applies check_5cb5a7048bcc_5 e c :=
  matches_iff check_5cb5a7048bcc_5 e c
example : tests check_5cb5a7048bcc_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
