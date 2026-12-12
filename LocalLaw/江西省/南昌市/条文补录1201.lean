import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四十九条（节选）　市、县（区）人民政府商务主管部门应当会同其他有关部门制定农贸市场联合监督检查制度，
会同办理
-/
def check_738bdd90df0a_49 : Rule := ⟨.joint, "市、县（区）人民政府商务主管部门", "会同其他有关部门", "制定农贸市场联合监督检查制度"⟩
theorem rule_738bdd90df0a_49 (e : Evidence) :
    review check_738bdd90df0a_49 e = .complete ↔ fulfilled check_738bdd90df0a_49 e :=
  complete_iff check_738bdd90df0a_49 e
example : tests check_738bdd90df0a_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第五十一条（节选）　市、县（区）人民政府商务主管部门应当会同市场监督管理等有关部门建立农贸市场开办者、场内经营者经营信息档案。
会同办理
-/
def check_738bdd90df0a_51 : Rule := ⟨.joint, "市、县（区）人民政府商务主管部门", "会同市场监督管理等有关部门", "建立农贸市场开办者、场内经营者经营信息档案"⟩
theorem rule_738bdd90df0a_51 (e : Evidence) :
    review check_738bdd90df0a_51 e = .complete ↔ fulfilled check_738bdd90df0a_51 e :=
  complete_iff check_738bdd90df0a_51 e
example : tests check_738bdd90df0a_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第二十条（节选）　职工住房公积金月缴存额应当每年核定、调整一次，
逐年办理
-/
def check_f9e05c0efb2a_20 : Rule := ⟨.period, "职工住房公积金月缴存额", "每年", "核定、调整一次"⟩
theorem rule_f9e05c0efb2a_20 (e : Evidence) :
    review check_f9e05c0efb2a_20 e = .complete ↔ fulfilled check_f9e05c0efb2a_20 e :=
  complete_iff check_f9e05c0efb2a_20 e
example : tests check_f9e05c0efb2a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第十二条（节选）　公园建设项目的设计、施工，应当按照建设工程招投标的有关规定确定设计、施工单位。
依指定依据办理
-/
def check_448c2ac7e967_12 : Rule := ⟨.basis, "公园建设项目的设计、施工，", "按照建设工程招投标的有关规定", "确定设计、施工单位"⟩
theorem rule_448c2ac7e967_12 (e : Evidence) :
    review check_448c2ac7e967_12 e = .complete ↔ fulfilled check_448c2ac7e967_12 e :=
  complete_iff check_448c2ac7e967_12 e
example : tests check_448c2ac7e967_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第十四条（节选）　养犬人应当定期携带犬只到动物疫病预防控制机构或者其依法委托的动物诊疗机构进行狂犬病免疫接种，
周期办理
-/
def check_9646b249413f_14 : Rule := ⟨.period, "养犬人", "定期", "携带犬只到动物疫病预防控制机构或者其依法委托的动物诊疗机构进行狂犬病免疫接种"⟩
theorem rule_9646b249413f_14 (e : Evidence) :
    review check_9646b249413f_14 e = .complete ↔ fulfilled check_9646b249413f_14 e :=
  complete_iff check_9646b249413f_14 e
example : tests check_9646b249413f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第三十四条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_9646b249413f_34 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_9646b249413f_34 (e : Evidence) :
    review check_9646b249413f_34 e = .complete ↔ fulfilled check_9646b249413f_34 e :=
  complete_iff check_9646b249413f_34 e
example : tests check_9646b249413f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第三十五条（节选）　养犬人发现饲养的犬只患有或者疑似患有狂犬病的，应当立即采取隔离控制措施，
立即办理
-/
def check_9646b249413f_35 : Rule := ⟨.time, "养犬人发现饲养的犬只患有或者疑似患有狂犬病的，", "立即", "采取隔离控制措施"⟩
theorem rule_9646b249413f_35 (e : Evidence) :
    review check_9646b249413f_35 e = .complete ↔ fulfilled check_9646b249413f_35 e :=
  complete_iff check_9646b249413f_35 e
example : tests check_9646b249413f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第二十九条（节选）　进贤县水行政主管部门接到举报后应当及时依法处理。
及时办理
-/
def check_ec0337586ab5_29 : Rule := ⟨.time, "进贤县水行政主管部门接到举报后", "及时", "依法处理"⟩
theorem rule_ec0337586ab5_29 (e : Evidence) :
    review check_ec0337586ab5_29 e = .complete ↔ fulfilled check_ec0337586ab5_29 e :=
  complete_iff check_ec0337586ab5_29 e
example : tests check_ec0337586ab5_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第十一条（节选）　县人民政府批准的保护对象应当及时报市人民政府，
及时办理
-/
def check_1b54e1fab548_11 : Rule := ⟨.time, "县人民政府批准的保护对象", "及时", "报市人民政府"⟩
theorem rule_1b54e1fab548_11 (e : Evidence) :
    review check_1b54e1fab548_11 e = .complete ↔ fulfilled check_1b54e1fab548_11 e :=
  complete_iff check_1b54e1fab548_11 e
example : tests check_1b54e1fab548_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第五条（节选）　市交通运输主管部门应当会同有关部门根据城市总体规划和社会经济发展的实际情况编制出租汽车数量、档次、停车场、营业站和调度网络等的发展规划和计划，
会同办理
-/
def check_0f9b0e745a36_5 : Rule := ⟨.joint, "市交通运输主管部门", "会同有关部门", "根据城市总体规划和社会经济发展的实际情况编制出租汽车数量、档次、停车场、营业站和调度网络等的发展规划和计划"⟩
theorem rule_0f9b0e745a36_5 (e : Evidence) :
    review check_0f9b0e745a36_5 e = .complete ↔ fulfilled check_0f9b0e745a36_5 e :=
  complete_iff check_0f9b0e745a36_5 e
example : tests check_0f9b0e745a36_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第三十四条（节选）　飞机场、火车站、长途汽车站、公共汽车始末站、港口、影剧院、图书馆、博物馆、展览馆、纪念馆、体育馆（场）、市（商）场和公园等公共场所，经营或者管理者应当按照国家规定的标准设置公共厕所、果壳箱等环境卫生设施。
依指定依据办理
-/
def check_839286ba6fc9_34 : Rule := ⟨.basis, "飞机场、火车站、长途汽车站、公共汽车始末站、港口、影剧院、图书馆、博物馆、展览馆、纪念馆、体育馆（场）、市（商）场和公园等公共场所，经营或者管理者", "按照国家规定的标准", "设置公共厕所、果壳箱等环境卫生设施"⟩
theorem rule_839286ba6fc9_34 (e : Evidence) :
    review check_839286ba6fc9_34 e = .complete ↔ fulfilled check_839286ba6fc9_34 e :=
  complete_iff check_839286ba6fc9_34 e
example : tests check_839286ba6fc9_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二十条（节选）　运输建筑垃圾过程中沿途遗撒、泄漏或者随意倾倒，造成道路或者环境污染的，责任人应当立即清除污染；
立即办理
-/
def check_d6e0ab594e11_20 : Rule := ⟨.time, "运输建筑垃圾过程中沿途遗撒、泄漏或者随意倾倒，造成道路或者环境污染的，责任人", "立即", "清除污染"⟩
theorem rule_d6e0ab594e11_20 (e : Evidence) :
    review check_d6e0ab594e11_20 e = .complete ↔ fulfilled check_d6e0ab594e11_20 e :=
  complete_iff check_d6e0ab594e11_20 e
example : tests check_d6e0ab594e11_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十九条（节选）　区级数字化城市管理平台对市级数字化城市管理平台下派的城市管理问题应当及时转派、督导和反馈。
及时办理
-/
def check_9618c25b6bd6_49 : Rule := ⟨.time, "区级数字化城市管理平台对市级数字化城市管理平台下派的城市管理问题", "及时", "转派、督导和反馈"⟩
theorem rule_9618c25b6bd6_49 (e : Evidence) :
    review check_9618c25b6bd6_49 e = .complete ↔ fulfilled check_9618c25b6bd6_49 e :=
  complete_iff check_9618c25b6bd6_49 e
example : tests check_9618c25b6bd6_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三十八条（节选）　城市道路出现塌陷、断裂等情形，负责城市道路养护、维修的单位应当立即设置明显的安全警示标志，
立即办理
-/
def check_40c423ded152_38 : Rule := ⟨.time, "城市道路出现塌陷、断裂等情形，负责城市道路养护、维修的单位", "立即", "设置明显的安全警示标志"⟩
theorem rule_40c423ded152_38 (e : Evidence) :
    review check_40c423ded152_38 e = .complete ↔ fulfilled check_40c423ded152_38 e :=
  complete_iff check_40c423ded152_38 e
example : tests check_40c423ded152_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第四十一条（节选）　负责桥梁、隧道养护、维修的单位应当按照国家有关规定建立健全桥梁、隧道检测评估制度，
依指定依据办理
-/
def check_40c423ded152_41 : Rule := ⟨.basis, "负责桥梁、隧道养护、维修的单位", "按照国家有关规定", "建立健全桥梁、隧道检测评估制度"⟩
theorem rule_40c423ded152_41 (e : Evidence) :
    review check_40c423ded152_41 e = .complete ↔ fulfilled check_40c423ded152_41 e :=
  complete_iff check_40c423ded152_41 e
example : tests check_40c423ded152_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第四十三条（节选）　桥梁、隧道遭遇车船撞击事故或者其他损坏的，有关责任人员应当立即报告城市道路主管部门，
立即办理
-/
def check_40c423ded152_43 : Rule := ⟨.time, "桥梁、隧道遭遇车船撞击事故或者其他损坏的，有关责任人员", "立即", "报告城市道路主管部门"⟩
theorem rule_40c423ded152_43 (e : Evidence) :
    review check_40c423ded152_43 e = .complete ↔ fulfilled check_40c423ded152_43 e :=
  complete_iff check_40c423ded152_43 e
example : tests check_40c423ded152_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第十七条（节选）　水主管部门检查时，被检查者应当如实提供有关的情况和资料。
如实提供
-/
def check_0baf3510cd0c_17 : Rule := ⟨.truthful, "水主管部门检查时，被检查者", "如实", "提供有关的情况和资料"⟩
theorem rule_0baf3510cd0c_17 (e : Evidence) :
    review check_0baf3510cd0c_17 e = .complete ↔ fulfilled check_0baf3510cd0c_17 e :=
  complete_iff check_0baf3510cd0c_17 e
example : tests check_0baf3510cd0c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第十条（节选）　对申请举行集会、游行、示威要求解决的具体问题，有关机关或者单位应当立即派人进行协商，
立即办理
-/
def check_372f3d8903c5_10 : Rule := ⟨.time, "对申请举行集会、游行、示威要求解决的具体问题，有关机关或者单位", "立即", "派人进行协商"⟩
theorem rule_372f3d8903c5_10 (e : Evidence) :
    review check_372f3d8903c5_10 e = .complete ↔ fulfilled check_372f3d8903c5_10 e :=
  complete_iff check_372f3d8903c5_10 e
example : tests check_372f3d8903c5_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第二十一条（节选）　市、县（区）生态环境主管部门应当定期向同级人民政府报告工业园区环境质量和污染物排放情况，
周期办理
-/
def check_6c695ef1562d_21 : Rule := ⟨.period, "市、县（区）生态环境主管部门", "定期", "向同级人民政府报告工业园区环境质量和污染物排放情况"⟩
theorem rule_6c695ef1562d_21 (e : Evidence) :
    review check_6c695ef1562d_21 e = .complete ↔ fulfilled check_6c695ef1562d_21 e :=
  complete_iff check_6c695ef1562d_21 e
example : tests check_6c695ef1562d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十三条（节选）　单位、住宅小区、开发区内的市政工程设施的变化情况应当及时告知市政行政管理部门。
及时办理
-/
def check_626236e74fa5_13 : Rule := ⟨.time, "单位、住宅小区、开发区内的市政工程设施的变化情况", "及时", "告知市政行政管理部门"⟩
theorem rule_626236e74fa5_13 (e : Evidence) :
    review check_626236e74fa5_13 e = .complete ↔ fulfilled check_626236e74fa5_13 e :=
  complete_iff check_626236e74fa5_13 e
example : tests check_626236e74fa5_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第十八条（节选）　建设工程开工前，建设、勘察、设计、施工、监理等单位的法定代表人必须及时签署授权书，
及时办理
-/
def check_dd59a274bea0_18 : Rule := ⟨.time, "建设工程开工前，建设、勘察、设计、施工、监理等单位的法定代表人", "及时", "签署授权书"⟩
theorem rule_dd59a274bea0_18 (e : Evidence) :
    review check_dd59a274bea0_18 e = .complete ↔ fulfilled check_dd59a274bea0_18 e :=
  complete_iff check_dd59a274bea0_18 e
example : tests check_dd59a274bea0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第二十八条（节选）　经鉴定为危险房屋的，房屋安全鉴定机构应当立即将鉴定报告或者相关信息送达委托人，
立即办理
-/
def check_b95c3b1f5bf4_28 : Rule := ⟨.time, "经鉴定为危险房屋的，房屋安全鉴定机构", "立即", "将鉴定报告或者相关信息送达委托人"⟩
theorem rule_b95c3b1f5bf4_28 (e : Evidence) :
    review check_b95c3b1f5bf4_28 e = .complete ↔ fulfilled check_b95c3b1f5bf4_28 e :=
  complete_iff check_b95c3b1f5bf4_28 e
example : tests check_b95c3b1f5bf4_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第三十四条（节选）　优抚对象享受的抚恤、补助、优待金应当按时按标准发放，
按时办理
-/
def check_608bec242744_34 : Rule := ⟨.time, "优抚对象享受的抚恤、补助、优待金", "按时", "按标准发放"⟩
theorem rule_608bec242744_34 (e : Evidence) :
    review check_608bec242744_34 e = .complete ↔ fulfilled check_608bec242744_34 e :=
  complete_iff check_608bec242744_34 e
example : tests check_608bec242744_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第九条（节选）　市散装水泥主管部门应当向社会公布本市预拌混凝土、预拌砂浆生产企业、产品目录，
社会公开
-/
def check_1f655f44a267_9 : Rule := ⟨.publicNotice, "市散装水泥主管部门", "向社会", "公布本市预拌混凝土、预拌砂浆生产企业、产品目录"⟩
theorem rule_1f655f44a267_9 (e : Evidence) :
    review check_1f655f44a267_9 e = .complete ↔ fulfilled check_1f655f44a267_9 e :=
  complete_iff check_1f655f44a267_9 e
example : tests check_1f655f44a267_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第十条（节选）　水泥、预拌混凝土和预拌砂浆生产企业，应当按照国家和省有关规定定期向市散装水泥管理机构报送统计表。
依指定依据办理
-/
def check_1f655f44a267_10 : Rule := ⟨.basis, "水泥、预拌混凝土和预拌砂浆生产企业，", "按照国家和省有关规定", "定期向市散装水泥管理机构报送统计表"⟩
theorem rule_1f655f44a267_10 (e : Evidence) :
    review check_1f655f44a267_10 e = .complete ↔ fulfilled check_1f655f44a267_10 e :=
  complete_iff check_1f655f44a267_10 e
example : tests check_1f655f44a267_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二十三条（节选）　散装水泥管理机构应当按照财政主管部门的规定编制专项资金年度预、决算，
依指定依据办理
-/
def check_1f655f44a267_23 : Rule := ⟨.basis, "散装水泥管理机构", "按照财政主管部门的规定", "编制专项资金年度预、决算"⟩
theorem rule_1f655f44a267_23 (e : Evidence) :
    review check_1f655f44a267_23 e = .complete ↔ fulfilled check_1f655f44a267_23 e :=
  complete_iff check_1f655f44a267_23 e
example : tests check_1f655f44a267_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第十九条（节选）　市、县（区）人民政府及有关部门、精神文明建设工作机构应当按照国家和省有关规定对文明行为及文明行为促进工作进行表彰奖励。
依指定依据办理
-/
def check_ba6bf778f9ca_19 : Rule := ⟨.basis, "市、县（区）人民政府及有关部门、精神文明建设工作机构", "按照国家和省有关规定", "对文明行为及文明行为促进工作进行表彰奖励"⟩
theorem rule_ba6bf778f9ca_19 (e : Evidence) :
    review check_ba6bf778f9ca_19 e = .complete ↔ fulfilled check_ba6bf778f9ca_19 e :=
  complete_iff check_ba6bf778f9ca_19 e
example : tests check_ba6bf778f9ca_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第五条（节选）　报刊、广播、电视、网络等媒体应当免费发布水资源保护和节约用水公益广告。
免费办理
-/
def check_05eb593f5e0d_5 : Rule := ⟨.free, "报刊、广播、电视、网络等媒体", "免费", "发布水资源保护和节约用水公益广告"⟩
theorem rule_05eb593f5e0d_5 (e : Evidence) :
    review check_05eb593f5e0d_5 e = .complete ↔ fulfilled check_05eb593f5e0d_5 e :=
  complete_iff check_05eb593f5e0d_5 e
example : tests check_05eb593f5e0d_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第二十五条（节选）　人员密集场所内的厨房排油烟设施、集烟罩等设备应当定期进行安全检查，
周期办理
-/
def check_41fd782ea5b0_25 : Rule := ⟨.period, "人员密集场所内的厨房排油烟设施、集烟罩等设备", "定期", "进行安全检查"⟩
theorem rule_41fd782ea5b0_25 (e : Evidence) :
    review check_41fd782ea5b0_25 e = .complete ↔ fulfilled check_41fd782ea5b0_25 e :=
  complete_iff check_41fd782ea5b0_25 e
example : tests check_41fd782ea5b0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第三十五条（节选）　报刊、广播、电视、网络等媒体应当免费发布消防公益广告。
免费办理
-/
def check_41fd782ea5b0_35 : Rule := ⟨.free, "报刊、广播、电视、网络等媒体", "免费", "发布消防公益广告"⟩
theorem rule_41fd782ea5b0_35 (e : Evidence) :
    review check_41fd782ea5b0_35 e = .complete ↔ fulfilled check_41fd782ea5b0_35 e :=
  complete_iff check_41fd782ea5b0_35 e
example : tests check_41fd782ea5b0_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第二十五条（节选）　管道燃气用户应当按时缴纳燃气费，
按时办理
-/
def check_dfc427545f59_25 : Rule := ⟨.time, "管道燃气用户", "按时", "缴纳燃气费"⟩
theorem rule_dfc427545f59_25 (e : Evidence) :
    review check_dfc427545f59_25 e = .complete ↔ fulfilled check_dfc427545f59_25 e :=
  complete_iff check_dfc427545f59_25 e
example : tests check_dfc427545f59_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第三十二条（节选）　燃气主管部门应当定期向社会公布燃气燃烧器具安装、维修企业目录。
周期办理
-/
def check_dfc427545f59_32 : Rule := ⟨.period, "燃气主管部门", "定期", "向社会公布燃气燃烧器具安装、维修企业目录"⟩
theorem rule_dfc427545f59_32 (e : Evidence) :
    review check_dfc427545f59_32 e = .complete ↔ fulfilled check_dfc427545f59_32 e :=
  complete_iff check_dfc427545f59_32 e
example : tests check_dfc427545f59_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十条（节选）　市、县（区）燃气主管部门应当会同有关部门制定燃气安全事故应急预案，
会同办理
-/
def check_dfc427545f59_40 : Rule := ⟨.joint, "市、县（区）燃气主管部门", "会同有关部门", "制定燃气安全事故应急预案"⟩
theorem rule_dfc427545f59_40 (e : Evidence) :
    review check_dfc427545f59_40 e = .complete ↔ fulfilled check_dfc427545f59_40 e :=
  complete_iff check_dfc427545f59_40 e
example : tests check_dfc427545f59_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十八条（节选）　对不属于本部门职责范围的，应当及时移送并做好记录，
及时办理
-/
def check_dfc427545f59_48 : Rule := ⟨.time, "对不属于本部门职责范围的，", "及时", "移送并做好记录"⟩
theorem rule_dfc427545f59_48 (e : Evidence) :
    review check_dfc427545f59_48 e = .complete ↔ fulfilled check_dfc427545f59_48 e :=
  complete_iff check_dfc427545f59_48 e
example : tests check_dfc427545f59_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三十五条（节选）　市爱卫会及其成员单位对投诉、举报事项应当及时处理并反馈。
及时办理
-/
def check_467c592e8ec3_35 : Rule := ⟨.time, "市爱卫会及其成员单位对投诉、举报事项", "及时", "处理并反馈"⟩
theorem rule_467c592e8ec3_35 (e : Evidence) :
    review check_467c592e8ec3_35 e = .complete ↔ fulfilled check_467c592e8ec3_35 e :=
  complete_iff check_467c592e8ec3_35 e
example : tests check_467c592e8ec3_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第八条（节选）　有关部门应当向社会公布接受投诉举报的方式，
社会公开
-/
def check_fc47150c1b83_8 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布接受投诉举报的方式"⟩
theorem rule_fc47150c1b83_8 (e : Evidence) :
    review check_fc47150c1b83_8 e = .complete ↔ fulfilled check_fc47150c1b83_8 e :=
  complete_iff check_fc47150c1b83_8 e
example : tests check_fc47150c1b83_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第九条（节选）　市人民政府市场监督管理部门应当向社会公开电动自行车强制性产品认证相关信息的查询途径。
社会公开
-/
def check_fc47150c1b83_9 : Rule := ⟨.publicNotice, "市人民政府市场监督管理部门", "向社会", "公开电动自行车强制性产品认证相关信息的查询途径"⟩
theorem rule_fc47150c1b83_9 (e : Evidence) :
    review check_fc47150c1b83_9 e = .complete ↔ fulfilled check_fc47150c1b83_9 e :=
  complete_iff check_fc47150c1b83_9 e
example : tests check_fc47150c1b83_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第三十七条（节选）　市、县（区）人民政府市场监督管理部门接到电梯事故报告后，应当立即赶赴现场调查核实情况，
立即办理
-/
def check_0b990ed5de5e_37 : Rule := ⟨.time, "市、县（区）人民政府市场监督管理部门接到电梯事故报告后，", "立即", "赶赴现场调查核实情况"⟩
theorem rule_0b990ed5de5e_37 (e : Evidence) :
    review check_0b990ed5de5e_37 e = .complete ↔ fulfilled check_0b990ed5de5e_37 e :=
  complete_iff check_0b990ed5de5e_37 e
example : tests check_0b990ed5de5e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十三条（节选）　单位或者个人申报科学技术计划项目，应当按照有关规定如实申报，
依指定依据办理
-/
def check_6314b74d9d4b_23 : Rule := ⟨.basis, "单位或者个人申报科学技术计划项目，", "按照有关规定", "如实申报"⟩
theorem rule_6314b74d9d4b_23 (e : Evidence) :
    review check_6314b74d9d4b_23 e = .complete ↔ fulfilled check_6314b74d9d4b_23 e :=
  complete_iff check_6314b74d9d4b_23 e
example : tests check_6314b74d9d4b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十八条（节选）　建立和完善科学技术投入统计制度，有关部门和单位应当定期向统计部门、科学技术行政部门报送科学技术投入的数据和资料。
周期办理
-/
def check_6314b74d9d4b_28 : Rule := ⟨.period, "建立和完善科学技术投入统计制度，有关部门和单位", "定期", "向统计部门、科学技术行政部门报送科学技术投入的数据和资料"⟩
theorem rule_6314b74d9d4b_28 (e : Evidence) :
    review check_6314b74d9d4b_28 e = .complete ↔ fulfilled check_6314b74d9d4b_28 e :=
  complete_iff check_6314b74d9d4b_28 e
example : tests check_6314b74d9d4b_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第五十一条（节选）　轨道交通建设、运营中发生人员伤亡事故，轨道交通经营单位应当及时实施救助，
及时办理
-/
def check_28c96519ed73_51 : Rule := ⟨.time, "轨道交通建设、运营中发生人员伤亡事故，轨道交通经营单位", "及时", "实施救助"⟩
theorem rule_28c96519ed73_51 (e : Evidence) :
    review check_28c96519ed73_51 e = .complete ↔ fulfilled check_28c96519ed73_51 e :=
  complete_iff check_28c96519ed73_51 e
example : tests check_28c96519ed73_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
