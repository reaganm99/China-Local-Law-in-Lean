import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第四条（节选）　专利快速预审服务不得收取费用。
直接禁止行为
-/
def check_710ef395e3dc_4 : Rule := ⟨.direct, "专利快速预审服务", "", "收取费用"⟩
theorem rule_710ef395e3dc_4 (e : Evidence) :
    review check_710ef395e3dc_4 e = .conflict ↔ conflictFacts check_710ef395e3dc_4 e :=
  conflict_iff check_710ef395e3dc_4 e
example : tests check_710ef395e3dc_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第十二条（节选）　不得打骂、贬损、侮辱、讥讽或者实施冷暴力。
直接禁止行为
-/
def check_bdab1d75184a_12 : Rule := ⟨.direct, "", "", "打骂、贬损、侮辱、讥讽或者实施冷暴力"⟩
theorem rule_bdab1d75184a_12 (e : Evidence) :
    review check_bdab1d75184a_12 e = .conflict ↔ conflictFacts check_bdab1d75184a_12 e :=
  conflict_iff check_bdab1d75184a_12 e
example : tests check_bdab1d75184a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三十七条（节选）　物业服务人不得以业主欠缴物业管理费用为由中断用户的正常用电。
直接禁止行为
-/
def check_29dd1a75d8ad_37 : Rule := ⟨.direct, "物业服务人", "", "以业主欠缴物业管理费用为由中断用户的正常用电"⟩
theorem rule_29dd1a75d8ad_37 (e : Evidence) :
    review check_29dd1a75d8ad_37 e = .conflict ↔ conflictFacts check_29dd1a75d8ad_37 e :=
  conflict_iff check_29dd1a75d8ad_37 e
example : tests check_29dd1a75d8ad_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第五十条（节选）　金融、保险、电信、供水、供电、供气、医院、房产中介、物业服务以及其他掌握公众信息的单位，不得将其在提供服务过程中获得的公民、法人和其他组织的信息出售或者以其他方式非法提供给他人。
直接禁止行为
-/
def check_ee33a9bef93f_50 : Rule := ⟨.direct, "金融、保险、电信、供水、供电、供气、医院、房产中介、物业服务以及其他掌握公众信息的单位，", "", "将其在提供服务过程中获得的公民、法人和其他组织的信息出售或者以其他方式非法提供给他人"⟩
theorem rule_ee33a9bef93f_50 (e : Evidence) :
    review check_ee33a9bef93f_50 e = .conflict ↔ conflictFacts check_ee33a9bef93f_50 e :=
  conflict_iff check_ee33a9bef93f_50 e
example : tests check_ee33a9bef93f_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第十七条（节选）　禁止任何组织和个人利用全民健身活动进行封建迷信、邪教、赌博等违法活动。
直接禁止行为
-/
def check_f8e710213dd4_17 : Rule := ⟨.direct, "", "", "任何组织和个人利用全民健身活动进行封建迷信、邪教、赌博等违法活动"⟩
theorem rule_f8e710213dd4_17 (e : Evidence) :
    review check_f8e710213dd4_17 e = .conflict ↔ conflictFacts check_f8e710213dd4_17 e :=
  conflict_iff check_f8e710213dd4_17 e
example : tests check_f8e710213dd4_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第十三条（节选）　城市管理综合执法机关聘用的人员不得穿着与城市管理综合执法人员相同或者相近的制服。
直接禁止行为
-/
def check_cc21165aaf13_13 : Rule := ⟨.direct, "城市管理综合执法机关聘用的人员", "", "穿着与城市管理综合执法人员相同或者相近的制服"⟩
theorem rule_cc21165aaf13_13 (e : Evidence) :
    review check_cc21165aaf13_13 e = .conflict ↔ conflictFacts check_cc21165aaf13_13 e :=
  conflict_iff check_cc21165aaf13_13 e
example : tests check_cc21165aaf13_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二十一条（节选）　农村集体经济组织在改制为公司的过程中不得侵害农村集体经济组织中女性成员的合法权益。
直接禁止行为
-/
def check_9b8b8c0ce158_21 : Rule := ⟨.direct, "农村集体经济组织在改制为公司的过程中", "", "侵害农村集体经济组织中女性成员的合法权益"⟩
theorem rule_9b8b8c0ce158_21 (e : Evidence) :
    review check_9b8b8c0ce158_21 e = .conflict ↔ conflictFacts check_9b8b8c0ce158_21 e :=
  conflict_iff check_9b8b8c0ce158_21 e
example : tests check_9b8b8c0ce158_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二十五条（节选）　禁止以语言、文字、肢体行为、图像、电子信息等方式对女性实施性骚扰。
直接禁止行为
-/
def check_9b8b8c0ce158_25 : Rule := ⟨.direct, "", "", "以语言、文字、肢体行为、图像、电子信息等方式对女性实施性骚扰"⟩
theorem rule_9b8b8c0ce158_25 (e : Evidence) :
    review check_9b8b8c0ce158_25 e = .conflict ↔ conflictFacts check_9b8b8c0ce158_25 e :=
  conflict_iff check_9b8b8c0ce158_25 e
example : tests check_9b8b8c0ce158_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十二条（节选）　财务管理小组与财务监督小组的成员，不得相互兼任。
直接禁止行为
-/
def check_e73e734fcea9_22 : Rule := ⟨.direct, "财务管理小组与财务监督小组的成员，", "", "相互兼任"⟩
theorem rule_e73e734fcea9_22 (e : Evidence) :
    review check_e73e734fcea9_22 e = .conflict ↔ conflictFacts check_e73e734fcea9_22 e :=
  conflict_iff check_e73e734fcea9_22 e
example : tests check_e73e734fcea9_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三十一条（节选）　任何组织或者个人捐资修建宗教活动场所，不得干预宗教活动场所的内部事务。
直接禁止行为
-/
def check_e73e734fcea9_31 : Rule := ⟨.direct, "任何组织或者个人捐资修建宗教活动场所，", "", "干预宗教活动场所的内部事务"⟩
theorem rule_e73e734fcea9_31 (e : Evidence) :
    review check_e73e734fcea9_31 e = .conflict ↔ conflictFacts check_e73e734fcea9_31 e :=
  conflict_iff check_e73e734fcea9_31 e
example : tests check_e73e734fcea9_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第十三条（节选）　巡游出租汽车运力指标不得转让、出租。
直接禁止行为
-/
def check_78c65d315673_13 : Rule := ⟨.direct, "巡游出租汽车运力指标", "", "转让、出租"⟩
theorem rule_78c65d315673_13 (e : Evidence) :
    review check_78c65d315673_13 e = .conflict ↔ conflictFacts check_78c65d315673_13 e :=
  conflict_iff check_78c65d315673_13 e
example : tests check_78c65d315673_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第二十六条（节选）　禁止在公共场所的护栏、电线杆、绿篱等设施和树木上吊挂、晾晒物品。
直接禁止行为
-/
def check_96bfb17d468d_26 : Rule := ⟨.direct, "", "", "在公共场所的护栏、电线杆、绿篱等设施和树木上吊挂、晾晒物品"⟩
theorem rule_96bfb17d468d_26 (e : Evidence) :
    review check_96bfb17d468d_26 e = .conflict ↔ conflictFacts check_96bfb17d468d_26 e :=
  conflict_iff check_96bfb17d468d_26 e
example : tests check_96bfb17d468d_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三十五条（节选）　不得将淤泥倾倒在路面或者河涌。
直接禁止行为
-/
def check_96bfb17d468d_35 : Rule := ⟨.direct, "", "", "将淤泥倾倒在路面或者河涌"⟩
theorem rule_96bfb17d468d_35 (e : Evidence) :
    review check_96bfb17d468d_35 e = .conflict ↔ conflictFacts check_96bfb17d468d_35 e :=
  conflict_iff check_96bfb17d468d_35 e
example : tests check_96bfb17d468d_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第十一条（节选）　禁止伪造、变造、出租、出借或者以其他形式非法转让建筑废弃物处置证和建筑废弃物运输车辆标识。
直接禁止行为
-/
def check_a50098e4f01b_11 : Rule := ⟨.direct, "", "", "伪造、变造、出租、出借或者以其他形式非法转让建筑废弃物处置证和建筑废弃物运输车辆标识"⟩
theorem rule_a50098e4f01b_11 (e : Evidence) :
    review check_a50098e4f01b_11 e = .conflict ↔ conflictFacts check_a50098e4f01b_11 e :=
  conflict_iff check_a50098e4f01b_11 e
example : tests check_a50098e4f01b_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二十二条（节选）　水运中转码头不得接收不具有有效建筑废弃物车辆标识的运输车辆或者不具有建筑废弃物处置证的船舶转运建筑废弃物。
直接禁止行为
-/
def check_a50098e4f01b_22 : Rule := ⟨.direct, "水运中转码头", "", "接收不具有有效建筑废弃物车辆标识的运输车辆或者不具有建筑废弃物处置证的船舶转运建筑废弃物"⟩
theorem rule_a50098e4f01b_22 (e : Evidence) :
    review check_a50098e4f01b_22 e = .conflict ↔ conflictFacts check_a50098e4f01b_22 e :=
  conflict_iff check_a50098e4f01b_22 e
example : tests check_a50098e4f01b_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第三十三条（节选）　慈善组织或者开展慈善活动的其他组织的发起人、主要捐赠人以及管理人员不得利用关联关系损害该组织、受益人的合法权益和社会公共利益。
直接禁止行为
-/
def check_c057acaf272e_33 : Rule := ⟨.direct, "慈善组织或者开展慈善活动的其他组织的发起人、主要捐赠人以及管理人员", "", "利用关联关系损害该组织、受益人的合法权益和社会公共利益"⟩
theorem rule_c057acaf272e_33 (e : Evidence) :
    review check_c057acaf272e_33 e = .conflict ↔ conflictFacts check_c057acaf272e_33 e :=
  conflict_iff check_c057acaf272e_33 e
example : tests check_c057acaf272e_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十八条（节选）　房地产中介服务机构未经委托人同意，不得将受委托的中介服务业务转托给其他中介服务机构。
须事先取得同意
-/
def check_b8ecd6139c28_18 : Rule := ⟨.prior .consent, "房地产中介服务机构未经委托人同意，", "未经委托人同意", "将受委托的中介服务业务转托给其他中介服务机构"⟩
theorem rule_b8ecd6139c28_18 (e : Evidence) :
    review check_b8ecd6139c28_18 e = .conflict ↔ conflictFacts check_b8ecd6139c28_18 e :=
  conflict_iff check_b8ecd6139c28_18 e
example : tests check_b8ecd6139c28_18 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第十七条（节选）　在实行雨水、污水分流的区域，禁止混接污水管网与雨水管网。
直接禁止行为
-/
def check_a15888d3b283_17 : Rule := ⟨.direct, "在实行雨水、污水分流的区域，", "", "混接污水管网与雨水管网"⟩
theorem rule_a15888d3b283_17 (e : Evidence) :
    review check_a15888d3b283_17 e = .conflict ↔ conflictFacts check_a15888d3b283_17 e :=
  conflict_iff check_a15888d3b283_17 e
example : tests check_a15888d3b283_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三十一条（节选）　排入公共排水设施的工业废水、医疗污水等类型的污水不得影响公共排水与污水处理设施安全运行。
直接禁止行为
-/
def check_a15888d3b283_31 : Rule := ⟨.direct, "排入公共排水设施的工业废水、医疗污水等类型的污水", "", "影响公共排水与污水处理设施安全运行"⟩
theorem rule_a15888d3b283_31 (e : Evidence) :
    review check_a15888d3b283_31 e = .conflict ↔ conflictFacts check_a15888d3b283_31 e :=
  conflict_iff check_a15888d3b283_31 e
example : tests check_a15888d3b283_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三十二条（节选）　在实行雨水、污水分流的区域，排水单位和个人不得将污水排入雨水管网。
直接禁止行为
-/
def check_a15888d3b283_32 : Rule := ⟨.direct, "在实行雨水、污水分流的区域，排水单位和个人", "", "将污水排入雨水管网"⟩
theorem rule_a15888d3b283_32 (e : Evidence) :
    review check_a15888d3b283_32 e = .conflict ↔ conflictFacts check_a15888d3b283_32 e :=
  conflict_iff check_a15888d3b283_32 e
example : tests check_a15888d3b283_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第十六条（节选）　禁止吸烟标志、警示标识的制作标准以及张贴规范由市爱国卫生运动委员会统一规定。
直接禁止行为
-/
def check_6da637f67460_16 : Rule := ⟨.direct, "", "", "吸烟标志、警示标识的制作标准以及张贴规范由市爱国卫生运动委员会统一规定"⟩
theorem rule_6da637f67460_16 (e : Evidence) :
    review check_6da637f67460_16 e = .conflict ↔ conflictFacts check_6da637f67460_16 e :=
  conflict_iff check_6da637f67460_16 e
example : tests check_6da637f67460_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十条（节选）　禁止在大众传播媒介和公共场所、公共交通工具、户外发布烟草广告。
直接禁止行为
-/
def check_6da637f67460_20 : Rule := ⟨.direct, "", "", "在大众传播媒介和公共场所、公共交通工具、户外发布烟草广告"⟩
theorem rule_6da637f67460_20 (e : Evidence) :
    review check_6da637f67460_20 e = .conflict ↔ conflictFacts check_6da637f67460_20 e :=
  conflict_iff check_6da637f67460_20 e
example : tests check_6da637f67460_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十六条（节选）　任何单位和个人不得编造、传播有关民营经济组织及其经营管理者的虚假信息和误导性信息；
直接禁止行为
-/
def check_74a02a9f1691_36 : Rule := ⟨.direct, "任何单位和个人", "", "编造、传播有关民营经济组织及其经营管理者的虚假信息和误导性信息"⟩
theorem rule_74a02a9f1691_36 (e : Evidence) :
    review check_74a02a9f1691_36 e = .conflict ↔ conflictFacts check_74a02a9f1691_36 e :=
  conflict_iff check_74a02a9f1691_36 e
example : tests check_74a02a9f1691_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十条（节选）　任何学校和其他教育机构不得违反规定增加收费项目或者提高收费标准。
直接禁止行为
-/
def check_82e2f0530a7e_20 : Rule := ⟨.direct, "任何学校和其他教育机构", "", "违反规定增加收费项目或者提高收费标准"⟩
theorem rule_82e2f0530a7e_20 (e : Evidence) :
    review check_82e2f0530a7e_20 e = .conflict ↔ conflictFacts check_82e2f0530a7e_20 e :=
  conflict_iff check_82e2f0530a7e_20 e
example : tests check_82e2f0530a7e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六十七条（节选）　市场主体不得利用数据分析对交易条件相同的交易相对人实施差别待遇。
直接禁止行为
-/
def check_7fd2a85a6232_67 : Rule := ⟨.direct, "市场主体", "", "利用数据分析对交易条件相同的交易相对人实施差别待遇"⟩
theorem rule_7fd2a85a6232_67 (e : Evidence) :
    review check_7fd2a85a6232_67 e = .conflict ↔ conflictFacts check_7fd2a85a6232_67 e :=
  conflict_iff check_7fd2a85a6232_67 e
example : tests check_7fd2a85a6232_67 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第十四条（节选）　未通过公共数据开放或者公共数据授权运营等法定渠道，公共管理和服务机构不得将公共数据提供给数据处理者。
直接禁止行为
-/
def check_97846c2bffa8_14 : Rule := ⟨.direct, "未通过公共数据开放或者公共数据授权运营等法定渠道，公共管理和服务机构", "", "将公共数据提供给数据处理者"⟩
theorem rule_97846c2bffa8_14 (e : Evidence) :
    review check_97846c2bffa8_14 e = .conflict ↔ conflictFacts check_97846c2bffa8_14 e :=
  conflict_iff check_97846c2bffa8_14 e
example : tests check_97846c2bffa8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第四十条（节选）　国有文物收藏单位不得将馆藏文物和新征集未入库文物借给任何个人。
直接禁止行为
-/
def check_e055e87aa3da_40 : Rule := ⟨.direct, "国有文物收藏单位", "", "将馆藏文物和新征集未入库文物借给任何个人"⟩
theorem rule_e055e87aa3da_40 (e : Evidence) :
    review check_e055e87aa3da_40 e = .conflict ↔ conflictFacts check_e055e87aa3da_40 e :=
  conflict_iff check_e055e87aa3da_40 e
example : tests check_e055e87aa3da_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四十九条（节选）　旅行社不得向委派出团的导游人员收取任何形式的费用。
直接禁止行为
-/
def check_f7b9a5611aae_49 : Rule := ⟨.direct, "旅行社", "", "向委派出团的导游人员收取任何形式的费用"⟩
theorem rule_f7b9a5611aae_49 (e : Evidence) :
    review check_f7b9a5611aae_49 e = .conflict ↔ conflictFacts check_f7b9a5611aae_49 e :=
  conflict_iff check_f7b9a5611aae_49 e
example : tests check_f7b9a5611aae_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四十一条（节选）　不得利用兴趣班进行义务教育阶段升学考试科目的补习。
直接禁止行为
-/
def check_d166b0c88325_41 : Rule := ⟨.direct, "", "", "利用兴趣班进行义务教育阶段升学考试科目的补习"⟩
theorem rule_d166b0c88325_41 (e : Evidence) :
    review check_d166b0c88325_41 e = .conflict ↔ conflictFacts check_d166b0c88325_41 e :=
  conflict_iff check_d166b0c88325_41 e
example : tests check_d166b0c88325_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第十五条（节选）　禁止生产、进口、销售不符合标准的车用燃料。
直接禁止行为
-/
def check_a1515c96c81a_15 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的车用燃料"⟩
theorem rule_a1515c96c81a_15 (e : Evidence) :
    review check_a1515c96c81a_15 e = .conflict ↔ conflictFacts check_a1515c96c81a_15 e :=
  conflict_iff check_a1515c96c81a_15 e
example : tests check_a1515c96c81a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四十三条（节选）　农村户籍的残疾人平等享有农村土地承包经营权、集体经济组织收益分配权等权益，任何组织和个人不得侵犯其合法权益。
直接禁止行为
-/
def check_44d37c6babfb_43 : Rule := ⟨.direct, "农村户籍的残疾人平等享有农村土地承包经营权、集体经济组织收益分配权等权益，任何组织和个人", "", "侵犯其合法权益"⟩
theorem rule_44d37c6babfb_43 (e : Evidence) :
    review check_44d37c6babfb_43 e = .conflict ↔ conflictFacts check_44d37c6babfb_43 e :=
  conflict_iff check_44d37c6babfb_43 e
example : tests check_44d37c6babfb_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第十六条（节选）　火葬地区内禁止兴建公益性墓地。
直接禁止行为
-/
def check_32b2fa54186e_16 : Rule := ⟨.direct, "火葬地区内", "", "兴建公益性墓地"⟩
theorem rule_32b2fa54186e_16 (e : Evidence) :
    review check_32b2fa54186e_16 e = .conflict ↔ conflictFacts check_32b2fa54186e_16 e :=
  conflict_iff check_32b2fa54186e_16 e
example : tests check_32b2fa54186e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第十五条（节选）　在本市行政区域内，任何单位和个人不得违反规定排放污水和废水。
直接禁止行为
-/
def check_ec3525720597_15 : Rule := ⟨.direct, "在本市行政区域内，任何单位和个人", "", "违反规定排放污水和废水"⟩
theorem rule_ec3525720597_15 (e : Evidence) :
    review check_ec3525720597_15 e = .conflict ↔ conflictFacts check_ec3525720597_15 e :=
  conflict_iff check_ec3525720597_15 e
example : tests check_ec3525720597_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第二十二条（节选）　禁止在河道、河涌、湖泊、山塘、水库等水域内进行违法建设。
直接禁止行为
-/
def check_ec3525720597_22 : Rule := ⟨.direct, "", "", "在河道、河涌、湖泊、山塘、水库等水域内进行违法建设"⟩
theorem rule_ec3525720597_22 (e : Evidence) :
    review check_ec3525720597_22 e = .conflict ↔ conflictFacts check_ec3525720597_22 e :=
  conflict_iff check_ec3525720597_22 e
example : tests check_ec3525720597_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第三十四条（节选）　建设单位不得擅自抬高地面标高。
擅自行为限制
-/
def check_ec3525720597_34 : Rule := ⟨.unilateral, "建设单位", "擅自", "抬高地面标高"⟩
theorem rule_ec3525720597_34 (e : Evidence) :
    review check_ec3525720597_34 e = .conflict ↔ conflictFacts check_ec3525720597_34 e :=
  conflict_iff check_ec3525720597_34 e
example : tests check_ec3525720597_34 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三十一条（节选）　禁止在流溪河流域饮用水水源保护区设置排污口。
直接禁止行为
-/
def check_d74ff28c1361_31 : Rule := ⟨.direct, "", "", "在流溪河流域饮用水水源保护区设置排污口"⟩
theorem rule_d74ff28c1361_31 (e : Evidence) :
    review check_d74ff28c1361_31 e = .conflict ↔ conflictFacts check_d74ff28c1361_31 e :=
  conflict_iff check_d74ff28c1361_31 e
example : tests check_d74ff28c1361_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十条（节选）　禁止电动自行车、电动摩托车及其蓄电池在居住、办公等室内场所停放、放置或者充电。
直接禁止行为
-/
def check_6ed59a425910_20 : Rule := ⟨.direct, "", "", "电动自行车、电动摩托车及其蓄电池在居住、办公等室内场所停放、放置或者充电"⟩
theorem rule_6ed59a425910_20 (e : Evidence) :
    review check_6ed59a425910_20 e = .conflict ↔ conflictFacts check_6ed59a425910_20 e :=
  conflict_iff check_6ed59a425910_20 e
example : tests check_6ed59a425910_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第二十九条（节选）　禁止生产、销售国家明令淘汰的燃气燃烧器具、用气设备及配件。
直接禁止行为
-/
def check_bec106dd19b2_29 : Rule := ⟨.direct, "", "", "生产、销售国家明令淘汰的燃气燃烧器具、用气设备及配件"⟩
theorem rule_bec106dd19b2_29 (e : Evidence) :
    review check_bec106dd19b2_29 e = .conflict ↔ conflictFacts check_bec106dd19b2_29 e :=
  conflict_iff check_bec106dd19b2_29 e
example : tests check_bec106dd19b2_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第三十条（节选）　任何人不得伪造或者指使他人伪造选票、表决票、业主签名或者书面委托书。
直接禁止行为
-/
def check_0297df22a88d_30 : Rule := ⟨.direct, "任何人", "", "伪造或者指使他人伪造选票、表决票、业主签名或者书面委托书"⟩
theorem rule_0297df22a88d_30 (e : Evidence) :
    review check_0297df22a88d_30 e = .conflict ↔ conflictFacts check_0297df22a88d_30 e :=
  conflict_iff check_0297df22a88d_30 e
example : tests check_0297df22a88d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第二十五条（节选）　禁止未依法取得排污许可证或者违反排污许可证的要求排放污染物。
直接禁止行为
-/
def check_369481497de3_25 : Rule := ⟨.direct, "", "", "未依法取得排污许可证或者违反排污许可证的要求排放污染物"⟩
theorem rule_369481497de3_25 (e : Evidence) :
    review check_369481497de3_25 e = .conflict ↔ conflictFacts check_369481497de3_25 e :=
  conflict_iff check_369481497de3_25 e
example : tests check_369481497de3_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三十一条（节选）　禁止从事露天焚烧塑料、垃圾等产生烟尘和有毒有害气体的活动。
直接禁止行为
-/
def check_369481497de3_31 : Rule := ⟨.direct, "", "", "从事露天焚烧塑料、垃圾等产生烟尘和有毒有害气体的活动"⟩
theorem rule_369481497de3_31 (e : Evidence) :
    review check_369481497de3_31 e = .conflict ↔ conflictFacts check_369481497de3_31 e :=
  conflict_iff check_369481497de3_31 e
example : tests check_369481497de3_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三十二条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_369481497de3_32 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_369481497de3_32 (e : Evidence) :
    review check_369481497de3_32 e = .conflict ↔ conflictFacts check_369481497de3_32 e :=
  conflict_iff check_369481497de3_32 e
example : tests check_369481497de3_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第二十九条（节选）　本市不得新建、扩建生活垃圾临时堆放点和简易填埋场。
直接禁止行为
-/
def check_b0306e9adc9d_29 : Rule := ⟨.direct, "本市", "", "新建、扩建生活垃圾临时堆放点和简易填埋场"⟩
theorem rule_b0306e9adc9d_29 (e : Evidence) :
    review check_b0306e9adc9d_29 e = .conflict ↔ conflictFacts check_b0306e9adc9d_29 e :=
  conflict_iff check_b0306e9adc9d_29 e
example : tests check_b0306e9adc9d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第十三条（节选）　屠宰厂（场）无正当理由不得拒绝屠宰。
直接禁止行为
-/
def check_03f283a6cda7_13 : Rule := ⟨.direct, "屠宰厂（场）无正当理由", "", "拒绝屠宰"⟩
theorem rule_03f283a6cda7_13 (e : Evidence) :
    review check_03f283a6cda7_13 e = .conflict ↔ conflictFacts check_03f283a6cda7_13 e :=
  conflict_iff check_03f283a6cda7_13 e
example : tests check_03f283a6cda7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第十三条（节选）　禁止投放经营未悬挂本市登记号牌的互联网租赁电动自行车。
直接禁止行为
-/
def check_4d4de3aad202_13 : Rule := ⟨.direct, "", "", "投放经营未悬挂本市登记号牌的互联网租赁电动自行车"⟩
theorem rule_4d4de3aad202_13 (e : Evidence) :
    review check_4d4de3aad202_13 e = .conflict ↔ conflictFacts check_4d4de3aad202_13 e :=
  conflict_iff check_4d4de3aad202_13 e
example : tests check_4d4de3aad202_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第二十一条（节选）　禁止驾驶非法改装、加装、拼装的电动自行车上道路行驶。
直接禁止行为
-/
def check_4d4de3aad202_21 : Rule := ⟨.direct, "", "", "驾驶非法改装、加装、拼装的电动自行车上道路行驶"⟩
theorem rule_4d4de3aad202_21 (e : Evidence) :
    review check_4d4de3aad202_21 e = .conflict ↔ conflictFacts check_4d4de3aad202_21 e :=
  conflict_iff check_4d4de3aad202_21 e
example : tests check_4d4de3aad202_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第二十三条（节选）　禁止买卖、伪造、变造或者使用伪造、变造的电动自行车号牌、行驶证。
直接禁止行为
-/
def check_4d4de3aad202_23 : Rule := ⟨.direct, "", "", "买卖、伪造、变造或者使用伪造、变造的电动自行车号牌、行驶证"⟩
theorem rule_4d4de3aad202_23 (e : Evidence) :
    review check_4d4de3aad202_23 e = .conflict ↔ conflictFacts check_4d4de3aad202_23 e :=
  conflict_iff check_4d4de3aad202_23 e
example : tests check_4d4de3aad202_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第十二条（节选）　外围保护地带内，禁止建设破坏景观景物、污染环境、阻塞交通、破坏生态环境和危及防火安全的工程项目。
直接禁止行为
-/
def check_3eb914793bf4_12 : Rule := ⟨.direct, "外围保护地带内，", "", "建设破坏景观景物、污染环境、阻塞交通、破坏生态环境和危及防火安全的工程项目"⟩
theorem rule_3eb914793bf4_12 (e : Evidence) :
    review check_3eb914793bf4_12 e = .conflict ↔ conflictFacts check_3eb914793bf4_12 e :=
  conflict_iff check_3eb914793bf4_12 e
example : tests check_3eb914793bf4_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第二十条（节选）　白云山风景名胜区保护范围内，禁止开山、采石、开矿、采砂、采土、开荒等破坏景观、植被和地形地貌的活动。
直接禁止行为
-/
def check_3eb914793bf4_20 : Rule := ⟨.direct, "白云山风景名胜区保护范围内，", "", "开山、采石、开矿、采砂、采土、开荒等破坏景观、植被和地形地貌的活动"⟩
theorem rule_3eb914793bf4_20 (e : Evidence) :
    review check_3eb914793bf4_20 e = .conflict ↔ conflictFacts check_3eb914793bf4_20 e :=
  conflict_iff check_3eb914793bf4_20 e
example : tests check_3eb914793bf4_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第二十五条（节选）　白云山风景名胜区保护范围内，禁止围填水体、抽取地下水等改变水资源、水环境自然状态的活动。
直接禁止行为
-/
def check_3eb914793bf4_25 : Rule := ⟨.direct, "白云山风景名胜区保护范围内，", "", "围填水体、抽取地下水等改变水资源、水环境自然状态的活动"⟩
theorem rule_3eb914793bf4_25 (e : Evidence) :
    review check_3eb914793bf4_25 e = .conflict ↔ conflictFacts check_3eb914793bf4_25 e :=
  conflict_iff check_3eb914793bf4_25 e
example : tests check_3eb914793bf4_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三十二条（节选）　购买方、第三方评估机构及其评估人员不得向被评估方收取任何费用。
直接禁止行为
-/
def check_6b7cfa451e48_32 : Rule := ⟨.direct, "购买方、第三方评估机构及其评估人员", "", "向被评估方收取任何费用"⟩
theorem rule_6b7cfa451e48_32 (e : Evidence) :
    review check_6b7cfa451e48_32 e = .conflict ↔ conflictFacts check_6b7cfa451e48_32 e :=
  conflict_iff check_6b7cfa451e48_32 e
example : tests check_6b7cfa451e48_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第二十三条（节选）　邮件代投人员和收发人员对所接收的邮件负有迅速传递、依法保密的责任，不得私拆、隐匿、毁弃邮件、撕揭邮票或冒领汇款。
直接禁止行为
-/
def check_34af9452b85c_23 : Rule := ⟨.direct, "邮件代投人员和收发人员对所接收的邮件负有迅速传递、依法保密的责任，", "", "私拆、隐匿、毁弃邮件、撕揭邮票或冒领汇款"⟩
theorem rule_34af9452b85c_23 (e : Evidence) :
    review check_34af9452b85c_23 e = .conflict ↔ conflictFacts check_34af9452b85c_23 e :=
  conflict_iff check_34af9452b85c_23 e
example : tests check_34af9452b85c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三十一条（节选）　禁止使用他人的残疾人机动轮椅车牌证。
直接禁止行为
-/
def check_670724c0a563_31 : Rule := ⟨.direct, "", "", "使用他人的残疾人机动轮椅车牌证"⟩
theorem rule_670724c0a563_31 (e : Evidence) :
    review check_670724c0a563_31 e = .conflict ↔ conflictFacts check_670724c0a563_31 e :=
  conflict_iff check_670724c0a563_31 e
example : tests check_670724c0a563_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三十三条（节选）　专业批发市场的商户经营者不得利用加装动力装置的人力三轮车、残疾人机动轮椅车、电动自行车进行货物配送、运输。
直接禁止行为
-/
def check_670724c0a563_33 : Rule := ⟨.direct, "专业批发市场的商户经营者", "", "利用加装动力装置的人力三轮车、残疾人机动轮椅车、电动自行车进行货物配送、运输"⟩
theorem rule_670724c0a563_33 (e : Evidence) :
    review check_670724c0a563_33 e = .conflict ↔ conflictFacts check_670724c0a563_33 e :=
  conflict_iff check_670724c0a563_33 e
example : tests check_670724c0a563_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
