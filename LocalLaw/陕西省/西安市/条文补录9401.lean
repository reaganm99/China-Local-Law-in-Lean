import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十五条（节选）　因保护等级、保护状态变化等确需调整的，按照前款规定执行。
按明文援引核对办理
-/
def check_d27836e9ba4b_15 : Rule :=
  ⟨"因保护等级、保护状态变化等确需调整的，", "按照", "前款规定", "执行", .direct⟩
theorem rule_d27836e9ba4b_15 (e : Evidence) :
    review check_d27836e9ba4b_15 e = success check_d27836e9ba4b_15.mode ↔
    e.scope check_d27836e9ba4b_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d27836e9ba4b_15.authority = .yes ∧ e.version check_d27836e9ba4b_15.authority = .yes ∧
    route check_d27836e9ba4b_15 e = .yes ∧ e.performed check_d27836e9ba4b_15.act = .yes ∧
    e.conformity check_d27836e9ba4b_15.authority check_d27836e9ba4b_15.act = .yes :=
  success_iff check_d27836e9ba4b_15 e
example : tests check_d27836e9ba4b_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三十五条（节选）　公园门票、展览以及其他活动的收费，按照价格主管部门的规定执行。
按明文援引核对办理
-/
def check_429505fb179b_35 : Rule :=
  ⟨"公园门票、展览以及其他活动的收费，", "按照", "价格主管部门的规定", "执行", .direct⟩
theorem rule_429505fb179b_35 (e : Evidence) :
    review check_429505fb179b_35 e = success check_429505fb179b_35.mode ↔
    e.scope check_429505fb179b_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_429505fb179b_35.authority = .yes ∧ e.version check_429505fb179b_35.authority = .yes ∧
    route check_429505fb179b_35 e = .yes ∧ e.performed check_429505fb179b_35.act = .yes ∧
    e.conformity check_429505fb179b_35.authority check_429505fb179b_35.act = .yes :=
  success_iff check_429505fb179b_35 e
example : tests check_429505fb179b_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十二条（节选）　市、区县人民政府按照有关规定给予补贴。
按明文援引核对办理
-/
def check_9d9c457ca49c_42 : Rule :=
  ⟨"市、区县人民政府", "按照", "有关规定", "给予补贴", .direct⟩
theorem rule_9d9c457ca49c_42 (e : Evidence) :
    review check_9d9c457ca49c_42 e = success check_9d9c457ca49c_42.mode ↔
    e.scope check_9d9c457ca49c_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9d9c457ca49c_42.authority = .yes ∧ e.version check_9d9c457ca49c_42.authority = .yes ∧
    route check_9d9c457ca49c_42 e = .yes ∧ e.performed check_9d9c457ca49c_42.act = .yes ∧
    e.conformity check_9d9c457ca49c_42.authority check_9d9c457ca49c_42.act = .yes :=
  success_iff check_9d9c457ca49c_42 e
example : tests check_9d9c457ca49c_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第二十条（节选）　出租汽车经营权招投标、经营权收回和服务质量信誉考核办法由市人民政府依照有关规定制定。
按明文援引核对办理
-/
def check_64a2967834fa_20 : Rule :=
  ⟨"出租汽车经营权招投标、经营权收回和服务质量信誉考核办法由市人民政府", "依照", "有关规定", "制定", .direct⟩
theorem rule_64a2967834fa_20 (e : Evidence) :
    review check_64a2967834fa_20 e = success check_64a2967834fa_20.mode ↔
    e.scope check_64a2967834fa_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_64a2967834fa_20.authority = .yes ∧ e.version check_64a2967834fa_20.authority = .yes ∧
    route check_64a2967834fa_20 e = .yes ∧ e.performed check_64a2967834fa_20.act = .yes ∧
    e.conformity check_64a2967834fa_20.authority check_64a2967834fa_20.act = .yes :=
  success_iff check_64a2967834fa_20 e
example : tests check_64a2967834fa_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第二十四条（节选）　集中式地下水饮用水水源保护区的划定、调整、撤销和监督管理，依照饮用水水源保护区管理的有关规定执行。
按明文援引核对办理
-/
def check_c565a1d273ee_24 : Rule :=
  ⟨"集中式地下水饮用水水源保护区的划定、调整、撤销和监督管理，", "依照", "饮用水水源保护区管理的有关规定", "执行", .direct⟩
theorem rule_c565a1d273ee_24 (e : Evidence) :
    review check_c565a1d273ee_24 e = success check_c565a1d273ee_24.mode ↔
    e.scope check_c565a1d273ee_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c565a1d273ee_24.authority = .yes ∧ e.version check_c565a1d273ee_24.authority = .yes ∧
    route check_c565a1d273ee_24 e = .yes ∧ e.performed check_c565a1d273ee_24.act = .yes ∧
    e.conformity check_c565a1d273ee_24.authority check_c565a1d273ee_24.act = .yes :=
  success_iff check_c565a1d273ee_24 e
example : tests check_c565a1d273ee_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十一条（节选）　清扫街道上的积雪、积冰，由街道办事处和镇人民政府划分责任区，并组织单位和个人按照规定及时清扫。
按明文援引核对办理
-/
def check_1ea097c8c981_31 : Rule :=
  ⟨"清扫街道上的积雪、积冰，由街道办事处和镇人民政府划分责任区，并组织单位和个人", "按照", "规定", "及时清扫", .direct⟩
theorem rule_1ea097c8c981_31 (e : Evidence) :
    review check_1ea097c8c981_31 e = success check_1ea097c8c981_31.mode ↔
    e.scope check_1ea097c8c981_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1ea097c8c981_31.authority = .yes ∧ e.version check_1ea097c8c981_31.authority = .yes ∧
    route check_1ea097c8c981_31 e = .yes ∧ e.performed check_1ea097c8c981_31.act = .yes ∧
    e.conformity check_1ea097c8c981_31.authority check_1ea097c8c981_31.act = .yes :=
  success_iff check_1ea097c8c981_31 e
example : tests check_1ea097c8c981_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十四条（节选）　转租期间，原租赁合同变更、解除或者终止，转租合同相应变更、解除或者终止，并应按照本条例第九条规定办理变更登记或者注销登记手续。
按明文援引核对办理
-/
def check_43c3ff0b4ddb_34 : Rule :=
  ⟨"转租期间，原租赁合同变更、解除或者终止，转租合同相应变更、解除或者终止，并应", "按照", "本条例第九条规定", "办理变更登记或者注销登记手续", .direct⟩
theorem rule_43c3ff0b4ddb_34 (e : Evidence) :
    review check_43c3ff0b4ddb_34 e = success check_43c3ff0b4ddb_34.mode ↔
    e.scope check_43c3ff0b4ddb_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43c3ff0b4ddb_34.authority = .yes ∧ e.version check_43c3ff0b4ddb_34.authority = .yes ∧
    route check_43c3ff0b4ddb_34 e = .yes ∧ e.performed check_43c3ff0b4ddb_34.act = .yes ∧
    e.conformity check_43c3ff0b4ddb_34.authority check_43c3ff0b4ddb_34.act = .yes :=
  success_iff check_43c3ff0b4ddb_34 e
example : tests check_43c3ff0b4ddb_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十五条（节选）　建设工程勘察、设计的招标发包，依照《陕西省实施〈中华人民共和国招标投标法〉办法》的有关规定进行。
按明文援引核对办理
-/
def check_09679902a487_15 : Rule :=
  ⟨"建设工程勘察、设计的招标发包，", "依照", "《陕西省实施〈中华人民共和国招标投标法〉办法》的有关规定", "进行", .direct⟩
theorem rule_09679902a487_15 (e : Evidence) :
    review check_09679902a487_15 e = success check_09679902a487_15.mode ↔
    e.scope check_09679902a487_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_09679902a487_15.authority = .yes ∧ e.version check_09679902a487_15.authority = .yes ∧
    route check_09679902a487_15 e = .yes ∧ e.performed check_09679902a487_15.act = .yes ∧
    e.conformity check_09679902a487_15.authority check_09679902a487_15.act = .yes :=
  success_iff check_09679902a487_15 e
example : tests check_09679902a487_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第二十五条（节选）　国家湿地公园、省级湿地公园的建立、管理，依照国家、省有关规定执行。
按明文援引核对办理
-/
def check_216763adea20_25 : Rule :=
  ⟨"国家湿地公园、省级湿地公园的建立、管理，", "依照", "国家、省有关规定", "执行", .direct⟩
theorem rule_216763adea20_25 (e : Evidence) :
    review check_216763adea20_25 e = success check_216763adea20_25.mode ↔
    e.scope check_216763adea20_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_216763adea20_25.authority = .yes ∧ e.version check_216763adea20_25.authority = .yes ∧
    route check_216763adea20_25 e = .yes ∧ e.performed check_216763adea20_25.act = .yes ∧
    e.conformity check_216763adea20_25.authority check_216763adea20_25.act = .yes :=
  success_iff check_216763adea20_25 e
example : tests check_216763adea20_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八十三条（节选）　利用物业共用部位、共用设施设备设置广告、车位车库和进行其他经营活动的，应当在征得相关业主、业主大会同意，并征求物业服务企业的意见后，按照规定办理有关手续。
按明文援引核对办理
-/
def check_299bd6a0a564_83 : Rule :=
  ⟨"利用物业共用部位、共用设施设备设置广告、车位车库和进行其他经营活动的，应当在征得相关业主、业主大会同意，并征求物业服务企业的意见后，", "按照", "规定", "办理有关手续", .direct⟩
theorem rule_299bd6a0a564_83 (e : Evidence) :
    review check_299bd6a0a564_83 e = success check_299bd6a0a564_83.mode ↔
    e.scope check_299bd6a0a564_83.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_299bd6a0a564_83.authority = .yes ∧ e.version check_299bd6a0a564_83.authority = .yes ∧
    route check_299bd6a0a564_83 e = .yes ∧ e.performed check_299bd6a0a564_83.act = .yes ∧
    e.conformity check_299bd6a0a564_83.authority check_299bd6a0a564_83.act = .yes :=
  success_iff check_299bd6a0a564_83 e
example : tests check_299bd6a0a564_83 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十三条（节选）　农村生活垃圾按照相关规定，实行户分类投放、村分类收集、镇分类转运、区县分类处理的方式。
按明文援引核对办理
-/
def check_bd90f033091b_43 : Rule :=
  ⟨"农村生活垃圾", "按照", "相关规定", "实行户分类投放、村分类收集、镇分类转运、区县分类处理的方式", .direct⟩
theorem rule_bd90f033091b_43 (e : Evidence) :
    review check_bd90f033091b_43 e = success check_bd90f033091b_43.mode ↔
    e.scope check_bd90f033091b_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bd90f033091b_43.authority = .yes ∧ e.version check_bd90f033091b_43.authority = .yes ∧
    route check_bd90f033091b_43 e = .yes ∧ e.performed check_bd90f033091b_43.act = .yes ∧
    e.conformity check_bd90f033091b_43.authority check_bd90f033091b_43.act = .yes :=
  success_iff check_bd90f033091b_43 e
example : tests check_bd90f033091b_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第十四条（节选）　股份合作制企业可依照章程规定将部分集体股份划到职工个人名下，进行分红。
按明文援引核对办理
-/
def check_76c98eb6d021_14 : Rule :=
  ⟨"股份合作制企业可", "依照", "章程规定", "将部分集体股份划到职工个人名下，进行分红", .direct⟩
theorem rule_76c98eb6d021_14 (e : Evidence) :
    review check_76c98eb6d021_14 e = success check_76c98eb6d021_14.mode ↔
    e.scope check_76c98eb6d021_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_76c98eb6d021_14.authority = .yes ∧ e.version check_76c98eb6d021_14.authority = .yes ∧
    route check_76c98eb6d021_14 e = .yes ∧ e.performed check_76c98eb6d021_14.act = .yes ∧
    e.conformity check_76c98eb6d021_14.authority check_76c98eb6d021_14.act = .yes :=
  success_iff check_76c98eb6d021_14 e
example : tests check_76c98eb6d021_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第四十四条（节选）　本条例实施前设立的股份合作制企业，应当依照本条例的规定进行规范。
按明文援引核对办理
-/
def check_76c98eb6d021_44 : Rule :=
  ⟨"本条例实施前设立的股份合作制企业，应当", "依照", "本条例的规定", "进行规范", .direct⟩
theorem rule_76c98eb6d021_44 (e : Evidence) :
    review check_76c98eb6d021_44 e = success check_76c98eb6d021_44.mode ↔
    e.scope check_76c98eb6d021_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_76c98eb6d021_44.authority = .yes ∧ e.version check_76c98eb6d021_44.authority = .yes ∧
    route check_76c98eb6d021_44 e = .yes ∧ e.performed check_76c98eb6d021_44.act = .yes ∧
    e.conformity check_76c98eb6d021_44.authority check_76c98eb6d021_44.act = .yes :=
  success_iff check_76c98eb6d021_44 e
example : tests check_76c98eb6d021_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第十六条（节选）　一年以上未动工兴建而闲置未用的，由所在地税务部门按照有关规定收取土地闲置费。
按明文援引核对办理
-/
def check_3b62a3db8c7f_16 : Rule :=
  ⟨"一年以上未动工兴建而闲置未用的，由所在地税务部门", "按照", "有关规定", "收取土地闲置费", .direct⟩
theorem rule_3b62a3db8c7f_16 (e : Evidence) :
    review check_3b62a3db8c7f_16 e = success check_3b62a3db8c7f_16.mode ↔
    e.scope check_3b62a3db8c7f_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3b62a3db8c7f_16.authority = .yes ∧ e.version check_3b62a3db8c7f_16.authority = .yes ∧
    route check_3b62a3db8c7f_16 e = .yes ∧ e.performed check_3b62a3db8c7f_16.act = .yes ∧
    e.conformity check_3b62a3db8c7f_16.authority check_3b62a3db8c7f_16.act = .yes :=
  success_iff check_3b62a3db8c7f_16 e
example : tests check_3b62a3db8c7f_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
