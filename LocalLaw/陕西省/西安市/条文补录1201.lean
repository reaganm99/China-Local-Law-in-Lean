import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第五十六条（节选）　市文物行政部门应当会同市资源规划、住建、农业农村等有关部门对建设方案进行审查。
会同办理
-/
def check_d27836e9ba4b_56 : Rule := ⟨.joint, "市文物行政部门", "会同市资源规划、住建、农业农村等有关部门", "对建设方案进行审查"⟩
theorem rule_d27836e9ba4b_56 (e : Evidence) :
    review check_d27836e9ba4b_56 e = .complete ↔ fulfilled check_d27836e9ba4b_56 e :=
  complete_iff check_d27836e9ba4b_56 e
example : tests check_d27836e9ba4b_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第二十三条（节选）　需要利用西安城墙拍摄电影、电视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办者应当按照法律法规的规定履行报批手续。
依指定依据办理
-/
def check_277ff1d04d15_23 : Rule := ⟨.basis, "需要利用西安城墙拍摄电影、电视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办者", "按照法律法规的规定", "履行报批手续"⟩
theorem rule_277ff1d04d15_23 (e : Evidence) :
    review check_277ff1d04d15_23 e = .complete ↔ fulfilled check_277ff1d04d15_23 e :=
  complete_iff check_277ff1d04d15_23 e
example : tests check_277ff1d04d15_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十二条（节选）　市、区县人民政府应当及时核定公布本级新增文物保护单位。
及时办理
-/
def check_01dfc3440344_12 : Rule := ⟨.time, "市、区县人民政府", "及时", "核定公布本级新增文物保护单位"⟩
theorem rule_01dfc3440344_12 (e : Evidence) :
    review check_01dfc3440344_12 e = .complete ↔ fulfilled check_01dfc3440344_12 e :=
  complete_iff check_01dfc3440344_12 e
example : tests check_01dfc3440344_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第二十条（节选）　发生学生伤害事故，学校应当及时救助受伤害学生，
及时办理
-/
def check_143a44566586_20 : Rule := ⟨.time, "发生学生伤害事故，学校", "及时", "救助受伤害学生"⟩
theorem rule_143a44566586_20 (e : Evidence) :
    review check_143a44566586_20 e = .complete ↔ fulfilled check_143a44566586_20 e :=
  complete_iff check_143a44566586_20 e
example : tests check_143a44566586_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第三十七条（节选）　管理中心应当定期对受委托银行、担保机构、评估机构办理委托合同约定的业务和分中心在授权范围内履行职责的情况，
周期办理
-/
def check_aa3fb0c3dd9d_37 : Rule := ⟨.period, "管理中心", "定期", "对受委托银行、担保机构、评估机构办理委托合同约定的业务和分中心在授权范围内履行职责的情况"⟩
theorem rule_aa3fb0c3dd9d_37 (e : Evidence) :
    review check_aa3fb0c3dd9d_37 e = .complete ↔ fulfilled check_aa3fb0c3dd9d_37 e :=
  complete_iff check_aa3fb0c3dd9d_37 e
example : tests check_aa3fb0c3dd9d_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第四十三条（节选）　公共汽车在线路运营途中发生故障无法继续运营时，驾驶员、乘务员应当及时向乘客说明原因，
及时办理
-/
def check_deb1de553f84_43 : Rule := ⟨.time, "公共汽车在线路运营途中发生故障无法继续运营时，驾驶员、乘务员", "及时", "向乘客说明原因"⟩
theorem rule_deb1de553f84_43 (e : Evidence) :
    review check_deb1de553f84_43 e = .complete ↔ fulfilled check_deb1de553f84_43 e :=
  complete_iff check_deb1de553f84_43 e
example : tests check_deb1de553f84_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第七条（节选）　市公园行政主管部门应当向社会公布公园的管理单位及其地址、电话等相关信息。
社会公开
-/
def check_429505fb179b_7 : Rule := ⟨.publicNotice, "市公园行政主管部门", "向社会", "公布公园的管理单位及其地址、电话等相关信息"⟩
theorem rule_429505fb179b_7 (e : Evidence) :
    review check_429505fb179b_7 e = .complete ↔ fulfilled check_429505fb179b_7 e :=
  complete_iff check_429505fb179b_7 e
example : tests check_429505fb179b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第十四条（节选）　居住区配套建设的养老服务设施，由开发建设单位代为建设的，建成后应当无偿移交所在地民政部门。
无偿办理
-/
def check_9d9c457ca49c_14 : Rule := ⟨.free, "居住区配套建设的养老服务设施，由开发建设单位代为建设的，建成后", "无偿", "移交所在地民政部门"⟩
theorem rule_9d9c457ca49c_14 (e : Evidence) :
    review check_9d9c457ca49c_14 e = .complete ↔ fulfilled check_9d9c457ca49c_14 e :=
  complete_iff check_9d9c457ca49c_14 e
example : tests check_9d9c457ca49c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第六十八条（节选）　财政部门、审计部门应当按照国家和省、市有关规定对政府举办或者接受政府补贴的养老机构、居家社区养老服务组织的资金使用情况进行审计监督，
依指定依据办理
-/
def check_9d9c457ca49c_68 : Rule := ⟨.basis, "财政部门、审计部门", "按照国家和省、市有关规定", "对政府举办或者接受政府补贴的养老机构、居家社区养老服务组织的资金使用情况进行审计监督"⟩
theorem rule_9d9c457ca49c_68 (e : Evidence) :
    review check_9d9c457ca49c_68 e = .complete ↔ fulfilled check_9d9c457ca49c_68 e :=
  complete_iff check_9d9c457ca49c_68 e
example : tests check_9d9c457ca49c_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第十六条（节选）　文物行政部门对同意进行工程建设的地段，应当及时进行考古勘探和清理发掘，
及时办理
-/
def check_ae25c5f531da_16 : Rule := ⟨.time, "文物行政部门对同意进行工程建设的地段，", "及时", "进行考古勘探和清理发掘"⟩
theorem rule_ae25c5f531da_16 (e : Evidence) :
    review check_ae25c5f531da_16 e = .complete ↔ fulfilled check_ae25c5f531da_16 e :=
  complete_iff check_ae25c5f531da_16 e
example : tests check_ae25c5f531da_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第十九条（节选）　因疏干排水导致地下水水位下降、水源枯竭或者地面塌陷的，采矿单位或者地下工程建设单位应当及时采取有效措施，
及时办理
-/
def check_c565a1d273ee_19 : Rule := ⟨.time, "因疏干排水导致地下水水位下降、水源枯竭或者地面塌陷的，采矿单位或者地下工程建设单位", "及时", "采取有效措施"⟩
theorem rule_c565a1d273ee_19 (e : Evidence) :
    review check_c565a1d273ee_19 e = .complete ↔ fulfilled check_c565a1d273ee_19 e :=
  complete_iff check_c565a1d273ee_19 e
example : tests check_c565a1d273ee_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第三十条（节选）　监测设施管理单位应当定期向水行政主管部门报送监测数据。
周期办理
-/
def check_c565a1d273ee_30 : Rule := ⟨.period, "监测设施管理单位", "定期", "向水行政主管部门报送监测数据"⟩
theorem rule_c565a1d273ee_30 (e : Evidence) :
    review check_c565a1d273ee_30 e = .complete ↔ fulfilled check_c565a1d273ee_30 e :=
  complete_iff check_c565a1d273ee_30 e
example : tests check_c565a1d273ee_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五十一条（节选）　法规公布后，法规文本以及法规草案的说明、审议结果的报告应当及时在常务委员会公报和中国人大网、陕西人大网、西安日报、西安人大网上刊登。
及时办理
-/
def check_3c64ec771c33_51 : Rule := ⟨.time, "法规公布后，法规文本以及法规草案的说明、审议结果的报告", "及时", "在常务委员会公报和中国人大网、陕西人大网、西安日报、西安人大网上刊登"⟩
theorem rule_3c64ec771c33_51 (e : Evidence) :
    review check_3c64ec771c33_51 e = .complete ↔ fulfilled check_3c64ec771c33_51 e :=
  complete_iff check_3c64ec771c33_51 e
example : tests check_3c64ec771c33_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十条（节选）　建设工程施工中发现未建档的地下建筑物、构筑物、管线工程，应当及时通过建设单位向建设行政管理部门报告。
及时办理
-/
def check_9c186aef0df5_20 : Rule := ⟨.time, "建设工程施工中发现未建档的地下建筑物、构筑物、管线工程，", "及时", "通过建设单位向建设行政管理部门报告"⟩
theorem rule_9c186aef0df5_20 (e : Evidence) :
    review check_9c186aef0df5_20 e = .complete ↔ fulfilled check_9c186aef0df5_20 e :=
  complete_iff check_9c186aef0df5_20 e
example : tests check_9c186aef0df5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十九条（节选）　城建档案馆对接收的档案应当及时登记、编目，
及时办理
-/
def check_9c186aef0df5_29 : Rule := ⟨.time, "城建档案馆对接收的档案", "及时", "登记、编目"⟩
theorem rule_9c186aef0df5_29 (e : Evidence) :
    review check_9c186aef0df5_29 e = .complete ↔ fulfilled check_9c186aef0df5_29 e :=
  complete_iff check_9c186aef0df5_29 e
example : tests check_9c186aef0df5_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十条（节选）　市城建档案馆应当定期向市档案馆报送档案目录。
周期办理
-/
def check_9c186aef0df5_30 : Rule := ⟨.period, "市城建档案馆", "定期", "向市档案馆报送档案目录"⟩
theorem rule_9c186aef0df5_30 (e : Evidence) :
    review check_9c186aef0df5_30 e = .complete ↔ fulfilled check_9c186aef0df5_30 e :=
  complete_iff check_9c186aef0df5_30 e
example : tests check_9c186aef0df5_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第六十一条（节选）　规划行政管理部门或者其他有关部门对举报或者控告，应当及时受理并依法处理。
及时办理
-/
def check_c9ea1e6622f2_61 : Rule := ⟨.time, "规划行政管理部门或者其他有关部门对举报或者控告，", "及时", "受理并依法处理"⟩
theorem rule_c9ea1e6622f2_61 (e : Evidence) :
    review check_c9ea1e6622f2_61 e = .complete ↔ fulfilled check_c9ea1e6622f2_61 e :=
  complete_iff check_c9ea1e6622f2_61 e
example : tests check_c9ea1e6622f2_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第二十九条（节选）　城市供水发生水质污染，可能危及人体健康时，有关单位或者责任人应当立即关停城市供水设施，
立即办理
-/
def check_ae05c865e4a8_29 : Rule := ⟨.time, "城市供水发生水质污染，可能危及人体健康时，有关单位或者责任人", "立即", "关停城市供水设施"⟩
theorem rule_ae05c865e4a8_29 (e : Evidence) :
    review check_ae05c865e4a8_29 e = .complete ↔ fulfilled check_ae05c865e4a8_29 e :=
  complete_iff check_ae05c865e4a8_29 e
example : tests check_ae05c865e4a8_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第四十三条（节选）　因拆迁等原因，用户应当及时到城市供水企业办理拆表销户手续，
及时办理
-/
def check_ae05c865e4a8_43 : Rule := ⟨.time, "因拆迁等原因，用户", "及时", "到城市供水企业办理拆表销户手续"⟩
theorem rule_ae05c865e4a8_43 (e : Evidence) :
    review check_ae05c865e4a8_43 e = .complete ↔ fulfilled check_ae05c865e4a8_43 e :=
  complete_iff check_ae05c865e4a8_43 e
example : tests check_ae05c865e4a8_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第三十条（节选）　施工单位应当立即停止施工，
立即办理
-/
def check_917b78c19c03_30 : Rule := ⟨.time, "施工单位", "立即", "停止施工"⟩
theorem rule_917b78c19c03_30 (e : Evidence) :
    review check_917b78c19c03_30 e = .complete ↔ fulfilled check_917b78c19c03_30 e :=
  complete_iff check_917b78c19c03_30 e
example : tests check_917b78c19c03_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第三十三条（节选）　综合管廊内发生事故时，综合管廊运营单位和管线单位应当立即启动应急预案、组织抢险，
立即办理
-/
def check_917b78c19c03_33 : Rule := ⟨.time, "综合管廊内发生事故时，综合管廊运营单位和管线单位", "立即", "启动应急预案、组织抢险"⟩
theorem rule_917b78c19c03_33 (e : Evidence) :
    review check_917b78c19c03_33 e = .complete ↔ fulfilled check_917b78c19c03_33 e :=
  complete_iff check_917b78c19c03_33 e
example : tests check_917b78c19c03_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二十一条（节选）　工程竣工后应当及时清理施工现场，
及时办理
-/
def check_1ea097c8c981_21 : Rule := ⟨.time, "工程竣工后", "及时", "清理施工现场"⟩
theorem rule_1ea097c8c981_21 (e : Evidence) :
    review check_1ea097c8c981_21 e = .complete ↔ fulfilled check_1ea097c8c981_21 e :=
  complete_iff check_1ea097c8c981_21 e
example : tests check_1ea097c8c981_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十六条（节选）　房屋使用人发现安全隐患，应当及时通知房屋使用安全责任人，
及时办理
-/
def check_6308d9e71cf0_16 : Rule := ⟨.time, "房屋使用人发现安全隐患，", "及时", "通知房屋使用安全责任人"⟩
theorem rule_6308d9e71cf0_16 (e : Evidence) :
    review check_6308d9e71cf0_16 e = .complete ↔ fulfilled check_6308d9e71cf0_16 e :=
  complete_iff check_6308d9e71cf0_16 e
example : tests check_6308d9e71cf0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十二条（节选）　有蚁害房屋的房屋使用安全责任人应当及时委托并配合白蚁防治单位进行白蚁的检查和灭治。
及时办理
-/
def check_6308d9e71cf0_22 : Rule := ⟨.time, "有蚁害房屋的房屋使用安全责任人", "及时", "委托并配合白蚁防治单位进行白蚁的检查和灭治"⟩
theorem rule_6308d9e71cf0_22 (e : Evidence) :
    review check_6308d9e71cf0_22 e = .complete ↔ fulfilled check_6308d9e71cf0_22 e :=
  complete_iff check_6308d9e71cf0_22 e
example : tests check_6308d9e71cf0_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第三十二条（节选）　经鉴定属于危险房屋的，房屋安全鉴定机构应当立即告知委托人，
立即办理
-/
def check_6308d9e71cf0_32 : Rule := ⟨.time, "经鉴定属于危险房屋的，房屋安全鉴定机构", "立即", "告知委托人"⟩
theorem rule_6308d9e71cf0_32 (e : Evidence) :
    review check_6308d9e71cf0_32 e = .complete ↔ fulfilled check_6308d9e71cf0_32 e :=
  complete_iff check_6308d9e71cf0_32 e
example : tests check_6308d9e71cf0_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第五十条（节选）　对职责范围内的事项，受理举报或者投诉的部门应当及时核查、处理、反馈；
及时办理
-/
def check_6308d9e71cf0_50 : Rule := ⟨.time, "对职责范围内的事项，受理举报或者投诉的部门", "及时", "核查、处理、反馈"⟩
theorem rule_6308d9e71cf0_50 (e : Evidence) :
    review check_6308d9e71cf0_50 e = .complete ↔ fulfilled check_6308d9e71cf0_50 e :=
  complete_iff check_6308d9e71cf0_50 e
example : tests check_6308d9e71cf0_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二十八条（节选）　房屋租赁合同期满或者房屋租赁合同解除、终止，承租人应当按时退还承租房屋。
按时办理
-/
def check_43c3ff0b4ddb_28 : Rule := ⟨.time, "房屋租赁合同期满或者房屋租赁合同解除、终止，承租人", "按时", "退还承租房屋"⟩
theorem rule_43c3ff0b4ddb_28 (e : Evidence) :
    review check_43c3ff0b4ddb_28 e = .complete ↔ fulfilled check_43c3ff0b4ddb_28 e :=
  complete_iff check_43c3ff0b4ddb_28 e
example : tests check_43c3ff0b4ddb_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十四条（节选）　因紧急情况造成城市污水处理单位减量运行或者停止运行的，城市污水处理单位应当及时向水行政主管部门和生态环境主管部门报告并采取相应措施，
及时办理
-/
def check_c71cad8116bb_24 : Rule := ⟨.time, "因紧急情况造成城市污水处理单位减量运行或者停止运行的，城市污水处理单位", "及时", "向水行政主管部门和生态环境主管部门报告并采取相应措施"⟩
theorem rule_c71cad8116bb_24 (e : Evidence) :
    review check_c71cad8116bb_24 e = .complete ↔ fulfilled check_c71cad8116bb_24 e :=
  complete_iff check_c71cad8116bb_24 e
example : tests check_c71cad8116bb_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三十条（节选）　水行政主管部门应当定期对再生水供水水质进行监测。
周期办理
-/
def check_c71cad8116bb_30 : Rule := ⟨.period, "水行政主管部门", "定期", "对再生水供水水质进行监测"⟩
theorem rule_c71cad8116bb_30 (e : Evidence) :
    review check_c71cad8116bb_30 e = .complete ↔ fulfilled check_c71cad8116bb_30 e :=
  complete_iff check_c71cad8116bb_30 e
example : tests check_c71cad8116bb_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三十八条（节选）　市、区县水行政主管部门、城市污水处理行政主管部门应当会同有关部门编制辖区内污水处理及再生水利用突发事件应急预案，
会同办理
-/
def check_c71cad8116bb_38 : Rule := ⟨.joint, "市、区县水行政主管部门、城市污水处理行政主管部门", "会同有关部门", "编制辖区内污水处理及再生水利用突发事件应急预案"⟩
theorem rule_c71cad8116bb_38 (e : Evidence) :
    review check_c71cad8116bb_38 e = .complete ↔ fulfilled check_c71cad8116bb_38 e :=
  complete_iff check_c71cad8116bb_38 e
example : tests check_c71cad8116bb_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三十九条（节选）　发生再生水水质低于国家规定标准或者其他突发事件时，再生水经营单位应当立即停止供水，
立即办理
-/
def check_c71cad8116bb_39 : Rule := ⟨.time, "发生再生水水质低于国家规定标准或者其他突发事件时，再生水经营单位", "立即", "停止供水"⟩
theorem rule_c71cad8116bb_39 (e : Evidence) :
    review check_c71cad8116bb_39 e = .complete ↔ fulfilled check_c71cad8116bb_39 e :=
  complete_iff check_c71cad8116bb_39 e
example : tests check_c71cad8116bb_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第二十九条（节选）　占用期满后，占用人应当及时退还并恢复绿化原状。
及时办理
-/
def check_b6800c02fabb_29 : Rule := ⟨.time, "占用期满后，占用人", "及时", "退还并恢复绿化原状"⟩
theorem rule_b6800c02fabb_29 (e : Evidence) :
    review check_b6800c02fabb_29 e = .complete ↔ fulfilled check_b6800c02fabb_29 e :=
  complete_iff check_b6800c02fabb_29 e
example : tests check_b6800c02fabb_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第二十一条（节选）　城市轨道交通建设期间，城市轨道交通管理机构应当会同公安、市政公用、交通、城市管理等行政管理部门制定交通疏解方案，
会同办理
-/
def check_8b2372de0ece_21 : Rule := ⟨.joint, "城市轨道交通建设期间，城市轨道交通管理机构", "会同公安、市政公用、交通、城市管理等行政管理部门", "制定交通疏解方案"⟩
theorem rule_8b2372de0ece_21 (e : Evidence) :
    review check_8b2372de0ece_21 e = .complete ↔ fulfilled check_8b2372de0ece_21 e :=
  complete_iff check_8b2372de0ece_21 e
example : tests check_8b2372de0ece_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第五十七条（节选）　有关部门接到报告后应当及时到达现场，
及时办理
-/
def check_8b2372de0ece_57 : Rule := ⟨.time, "有关部门接到报告后", "及时", "到达现场"⟩
theorem rule_8b2372de0ece_57 (e : Evidence) :
    review check_8b2372de0ece_57 e = .complete ↔ fulfilled check_8b2372de0ece_57 e :=
  complete_iff check_8b2372de0ece_57 e
example : tests check_8b2372de0ece_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二十二条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_cb6296618fdc_22 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_cb6296618fdc_22 (e : Evidence) :
    review check_cb6296618fdc_22 e = .complete ↔ fulfilled check_cb6296618fdc_22 e :=
  complete_iff check_cb6296618fdc_22 e
example : tests check_cb6296618fdc_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二十七条（节选）　向大气排放污染物的单位应当按照有关规定设置监测点位和采样监测平台，
依指定依据办理
-/
def check_cb6296618fdc_27 : Rule := ⟨.basis, "向大气排放污染物的单位", "按照有关规定", "设置监测点位和采样监测平台"⟩
theorem rule_cb6296618fdc_27 (e : Evidence) :
    review check_cb6296618fdc_27 e = .complete ↔ fulfilled check_cb6296618fdc_27 e :=
  complete_iff check_cb6296618fdc_27 e
example : tests check_cb6296618fdc_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第五十二条（节选）　从事畜禽规模养殖应当及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物，
及时办理
-/
def check_cb6296618fdc_52 : Rule := ⟨.time, "从事畜禽规模养殖", "及时", "收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物"⟩
theorem rule_cb6296618fdc_52 (e : Evidence) :
    review check_cb6296618fdc_52 e = .complete ↔ fulfilled check_cb6296618fdc_52 e :=
  complete_iff check_cb6296618fdc_52 e
example : tests check_cb6296618fdc_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第八条（节选）　负有消防安全监督管理职责的部门应当向社会公布投诉、举报方式。
社会公开
-/
def check_077758eb21d3_8 : Rule := ⟨.publicNotice, "负有消防安全监督管理职责的部门", "向社会", "公布投诉、举报方式"⟩
theorem rule_077758eb21d3_8 (e : Evidence) :
    review check_077758eb21d3_8 e = .complete ↔ fulfilled check_077758eb21d3_8 e :=
  complete_iff check_077758eb21d3_8 e
example : tests check_077758eb21d3_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第十八条（节选）　建筑垃圾运输人在取得《西安市建筑垃圾处置（运输）证》后，应当按照行业规定对运输车辆统一外观标识，
依指定依据办理
-/
def check_d115a318d2bd_18 : Rule := ⟨.basis, "建筑垃圾运输人在取得《西安市建筑垃圾处置（运输）证》后，", "按照行业规定", "对运输车辆统一外观标识"⟩
theorem rule_d115a318d2bd_18 (e : Evidence) :
    review check_d115a318d2bd_18 e = .complete ↔ fulfilled check_d115a318d2bd_18 e :=
  complete_iff check_d115a318d2bd_18 e
example : tests check_d115a318d2bd_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十四条（节选）　城市管理部门应当会同资源规划主管部门制定建筑垃圾消纳场建设规划。
会同办理
-/
def check_d115a318d2bd_24 : Rule := ⟨.joint, "城市管理部门", "会同资源规划主管部门", "制定建筑垃圾消纳场建设规划"⟩
theorem rule_d115a318d2bd_24 (e : Evidence) :
    review check_d115a318d2bd_24 e = .complete ↔ fulfilled check_d115a318d2bd_24 e :=
  complete_iff check_d115a318d2bd_24 e
example : tests check_d115a318d2bd_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三十八条（节选）　户外广告的文字、图案显示不全或者出现破损、污浊、褪色、变形等情况时，设置权人应当及时维修或者更新。
及时办理
-/
def check_99a294d7202d_38 : Rule := ⟨.time, "户外广告的文字、图案显示不全或者出现破损、污浊、褪色、变形等情况时，设置权人", "及时", "维修或者更新"⟩
theorem rule_99a294d7202d_38 (e : Evidence) :
    review check_99a294d7202d_38 e = .complete ↔ fulfilled check_99a294d7202d_38 e :=
  complete_iff check_99a294d7202d_38 e
example : tests check_99a294d7202d_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第十四条（节选）　水泥生产企业应当如实填报散装水泥发放量。
如实提供
-/
def check_dda4074896c1_14 : Rule := ⟨.truthful, "水泥生产企业", "如实", "填报散装水泥发放量"⟩
theorem rule_dda4074896c1_14 (e : Evidence) :
    review check_dda4074896c1_14 e = .complete ↔ fulfilled check_dda4074896c1_14 e :=
  complete_iff check_dda4074896c1_14 e
example : tests check_dda4074896c1_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第三条（节选）　发改、教育、公安、民政、司法行政、财政、人社、资源规划、住建、交通、文化旅游、卫生健康、市场监管、体育、文物、金融、行政审批、医疗保障等有关部门应当及时调整完善敬老优待相关措施，
及时办理
-/
def check_6506d34250ff_3 : Rule := ⟨.time, "发改、教育、公安、民政、司法行政、财政、人社、资源规划、住建、交通、文化旅游、卫生健康、市场监管、体育、文物、金融、行政审批、医疗保障等有关部门", "及时", "调整完善敬老优待相关措施"⟩
theorem rule_6506d34250ff_3 (e : Evidence) :
    review check_6506d34250ff_3 e = .complete ↔ fulfilled check_6506d34250ff_3 e :=
  complete_iff check_6506d34250ff_3 e
example : tests check_6506d34250ff_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十条（节选）　医疗机构对负伤的见义勇为人员，应当及时组织救治，
及时办理
-/
def check_b941546247ee_20 : Rule := ⟨.time, "医疗机构对负伤的见义勇为人员，", "及时", "组织救治"⟩
theorem rule_b941546247ee_20 (e : Evidence) :
    review check_b941546247ee_20 e = .complete ↔ fulfilled check_b941546247ee_20 e :=
  complete_iff check_b941546247ee_20 e
example : tests check_b941546247ee_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第十一条（节选）　旅游发展规划应当及时向社会公布并严格执行。
及时办理
-/
def check_14146639e4df_11 : Rule := ⟨.time, "旅游发展规划", "及时", "向社会公布并严格执行"⟩
theorem rule_14146639e4df_11 (e : Evidence) :
    review check_14146639e4df_11 e = .complete ↔ fulfilled check_14146639e4df_11 e :=
  complete_iff check_14146639e4df_11 e
example : tests check_14146639e4df_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十四条（节选）　文化旅游主管部门应当会同有关部门制定旅游志愿者管理激励制度和志愿服务规范，
会同办理
-/
def check_14146639e4df_34 : Rule := ⟨.joint, "文化旅游主管部门", "会同有关部门", "制定旅游志愿者管理激励制度和志愿服务规范"⟩
theorem rule_14146639e4df_34 (e : Evidence) :
    review check_14146639e4df_34 e = .complete ↔ fulfilled check_14146639e4df_34 e :=
  complete_iff check_14146639e4df_34 e
example : tests check_14146639e4df_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第六十二条（节选）　突发事件或者旅游安全事故发生后，旅游经营者应当及时采取必要的救助和处置措施，
及时办理
-/
def check_14146639e4df_62 : Rule := ⟨.time, "突发事件或者旅游安全事故发生后，旅游经营者", "及时", "采取必要的救助和处置措施"⟩
theorem rule_14146639e4df_62 (e : Evidence) :
    review check_14146639e4df_62 e = .complete ↔ fulfilled check_14146639e4df_62 e :=
  complete_iff check_14146639e4df_62 e
example : tests check_14146639e4df_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第六十三条（节选）　旅行社应当按照国家规定办理旅行社责任保险，
依指定依据办理
-/
def check_14146639e4df_63 : Rule := ⟨.basis, "旅行社", "按照国家规定", "办理旅行社责任保险"⟩
theorem rule_14146639e4df_63 (e : Evidence) :
    review check_14146639e4df_63 e = .complete ↔ fulfilled check_14146639e4df_63 e :=
  complete_iff check_14146639e4df_63 e
example : tests check_14146639e4df_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第三十七条（节选）　非道路移动机械报废或者编码登记信息发生变化的，其登记人应当及时申请注销或者变更。
及时办理
-/
def check_ae33cec9d551_37 : Rule := ⟨.time, "非道路移动机械报废或者编码登记信息发生变化的，其登记人", "及时", "申请注销或者变更"⟩
theorem rule_ae33cec9d551_37 (e : Evidence) :
    review check_ae33cec9d551_37 e = .complete ↔ fulfilled check_ae33cec9d551_37 e :=
  complete_iff check_ae33cec9d551_37 e
example : tests check_ae33cec9d551_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第二十八条（节选）　区县住房建设行政主管部门、镇人民政府、街道办事处对村镇基础设施、公共设施建设中形成的文件、图纸等资料应当及时整理归档。
及时办理
-/
def check_d93acc19c5bc_28 : Rule := ⟨.time, "区县住房建设行政主管部门、镇人民政府、街道办事处对村镇基础设施、公共设施建设中形成的文件、图纸等资料", "及时", "整理归档"⟩
theorem rule_d93acc19c5bc_28 (e : Evidence) :
    review check_d93acc19c5bc_28 e = .complete ↔ fulfilled check_d93acc19c5bc_28 e :=
  complete_iff check_d93acc19c5bc_28 e
example : tests check_d93acc19c5bc_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第二十八条（节选）　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，
周期办理
-/
def check_99e3e5a0c876_28 : Rule := ⟨.period, "机关、团体、企业事业单位和其他组织", "定期", "对本单位保管的保管期限届满的档案进行鉴定"⟩
theorem rule_99e3e5a0c876_28 (e : Evidence) :
    review check_99e3e5a0c876_28 e = .complete ↔ fulfilled check_99e3e5a0c876_28 e :=
  complete_iff check_99e3e5a0c876_28 e
example : tests check_99e3e5a0c876_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第十八条（节选）　对工农业生产和人民生活可能产生重大影响的气象灾害的预报、警报和补充、订正的气象预报，广播、电视、短信平台、公众网络等媒体应当及时增播或者插播。
及时办理
-/
def check_d54a50f9525d_18 : Rule := ⟨.time, "对工农业生产和人民生活可能产生重大影响的气象灾害的预报、警报和补充、订正的气象预报，广播、电视、短信平台、公众网络等媒体", "及时", "增播或者插播"⟩
theorem rule_d54a50f9525d_18 (e : Evidence) :
    review check_d54a50f9525d_18 e = .complete ↔ fulfilled check_d54a50f9525d_18 e :=
  complete_iff check_d54a50f9525d_18 e
example : tests check_d54a50f9525d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十一条（节选）　市、区县生态环境主管部门应当会同有关部门编制水生态保护与修复专项规划，
会同办理
-/
def check_13c7196527c7_51 : Rule := ⟨.joint, "市、区县生态环境主管部门", "会同有关部门", "编制水生态保护与修复专项规划"⟩
theorem rule_13c7196527c7_51 (e : Evidence) :
    review check_13c7196527c7_51 e = .complete ↔ fulfilled check_13c7196527c7_51 e :=
  complete_iff check_13c7196527c7_51 e
example : tests check_13c7196527c7_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第二十一条（节选）　资源规划主管部门或者其他有关部门对投诉举报应当及时受理并组织核查、处理。
及时办理
-/
def check_fb8aa0af7602_21 : Rule := ⟨.time, "资源规划主管部门或者其他有关部门对投诉举报", "及时", "受理并组织核查、处理"⟩
theorem rule_fb8aa0af7602_21 (e : Evidence) :
    review check_fb8aa0af7602_21 e = .complete ↔ fulfilled check_fb8aa0af7602_21 e :=
  complete_iff check_fb8aa0af7602_21 e
example : tests check_fb8aa0af7602_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第三十五条（节选）　燃气用户应当依照安全用气规定使用用气设备及其附属设施，
依指定依据办理
-/
def check_4e370f67cd8c_35 : Rule := ⟨.basis, "燃气用户", "依照安全用气规定", "使用用气设备及其附属设施"⟩
theorem rule_4e370f67cd8c_35 (e : Evidence) :
    review check_4e370f67cd8c_35 e = .complete ↔ fulfilled check_4e370f67cd8c_35 e :=
  complete_iff check_4e370f67cd8c_35 e
example : tests check_4e370f67cd8c_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第十条（节选）　在库存血液不足或者临床急需用血时，市、区县人民政府应当及时协调有关国家机关、社会团体、企业事业单位组织献血活动，
及时办理
-/
def check_9bda1af5ee4e_10 : Rule := ⟨.time, "在库存血液不足或者临床急需用血时，市、区县人民政府", "及时", "协调有关国家机关、社会团体、企业事业单位组织献血活动"⟩
theorem rule_9bda1af5ee4e_10 (e : Evidence) :
    review check_9bda1af5ee4e_10 e = .complete ↔ fulfilled check_9bda1af5ee4e_10 e :=
  complete_iff check_9bda1af5ee4e_10 e
example : tests check_9bda1af5ee4e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十六条（节选）　生产、销售、进口依法被列入国家强制回收目录的产品和包装物的企业，应当按照国家有关规定对该产品和包装物进行回收。
依指定依据办理
-/
def check_bd90f033091b_46 : Rule := ⟨.basis, "生产、销售、进口依法被列入国家强制回收目录的产品和包装物的企业，", "按照国家有关规定", "对该产品和包装物进行回收"⟩
theorem rule_bd90f033091b_46 (e : Evidence) :
    review check_bd90f033091b_46 e = .complete ↔ fulfilled check_bd90f033091b_46 e :=
  complete_iff check_bd90f033091b_46 e
example : tests check_bd90f033091b_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五十条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_bd90f033091b_50 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_bd90f033091b_50 (e : Evidence) :
    review check_bd90f033091b_50 e = .complete ↔ fulfilled check_bd90f033091b_50 e :=
  complete_iff check_bd90f033091b_50 e
example : tests check_bd90f033091b_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第六十五条（节选）　城市管理部门接到举报、投诉后，应当及时调查和依法处理，
及时办理
-/
def check_bd90f033091b_65 : Rule := ⟨.time, "城市管理部门接到举报、投诉后，", "及时", "调查和依法处理"⟩
theorem rule_bd90f033091b_65 (e : Evidence) :
    review check_bd90f033091b_65 e = .complete ↔ fulfilled check_bd90f033091b_65 e :=
  complete_iff check_bd90f033091b_65 e
example : tests check_bd90f033091b_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第十三条（节选）　市科学技术主管部门应当会同有关部门建立健全科技资源开放共享机制，
会同办理
-/
def check_545fe7bb1520_13 : Rule := ⟨.joint, "市科学技术主管部门", "会同有关部门", "建立健全科技资源开放共享机制"⟩
theorem rule_545fe7bb1520_13 (e : Evidence) :
    review check_545fe7bb1520_13 e = .complete ↔ fulfilled check_545fe7bb1520_13 e :=
  complete_iff check_545fe7bb1520_13 e
example : tests check_545fe7bb1520_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第二十六条（节选）　市人民政府及其有关部门应当向社会发布应用场景建设需求清单，
社会公开
-/
def check_545fe7bb1520_26 : Rule := ⟨.publicNotice, "市人民政府及其有关部门", "向社会", "发布应用场景建设需求清单"⟩
theorem rule_545fe7bb1520_26 (e : Evidence) :
    review check_545fe7bb1520_26 e = .complete ↔ fulfilled check_545fe7bb1520_26 e :=
  complete_iff check_545fe7bb1520_26 e
example : tests check_545fe7bb1520_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二十四条（节选）　市、相关区县人民政府应当每年向本级人民代表大会或者其常务委员会报告秦岭生态环境保护情况。
逐年办理
-/
def check_d3c2dd0ec7f5_24 : Rule := ⟨.period, "市、相关区县人民政府", "每年", "向本级人民代表大会或者其常务委员会报告秦岭生态环境保护情况"⟩
theorem rule_d3c2dd0ec7f5_24 (e : Evidence) :
    review check_d3c2dd0ec7f5_24 e = .complete ↔ fulfilled check_d3c2dd0ec7f5_24 e :=
  complete_iff check_d3c2dd0ec7f5_24 e
example : tests check_d3c2dd0ec7f5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三十八条（节选）　承担市场主体登记工作的部门应当向社会公告企业终止。
社会公开
-/
def check_76c98eb6d021_38 : Rule := ⟨.publicNotice, "承担市场主体登记工作的部门", "向社会", "公告企业终止"⟩
theorem rule_76c98eb6d021_38 (e : Evidence) :
    review check_76c98eb6d021_38 e = .complete ↔ fulfilled check_76c98eb6d021_38 e :=
  complete_iff check_76c98eb6d021_38 e
example : tests check_76c98eb6d021_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第十七条（节选）　计划用水单位因产品结构、生产规模、人员数量等变化，需要调整用水量的，应当及时向水行政主管部门提出调整建议，
及时办理
-/
def check_4cd559c5f47e_17 : Rule := ⟨.time, "计划用水单位因产品结构、生产规模、人员数量等变化，需要调整用水量的，", "及时", "向水行政主管部门提出调整建议"⟩
theorem rule_4cd559c5f47e_17 (e : Evidence) :
    review check_4cd559c5f47e_17 e = .complete ↔ fulfilled check_4cd559c5f47e_17 e :=
  complete_iff check_4cd559c5f47e_17 e
example : tests check_4cd559c5f47e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十二条（节选）　供水企业和代售企业应当向社会公示阶梯水价、超定额累进加价的计价方式和收费标准；
社会公开
-/
def check_4cd559c5f47e_22 : Rule := ⟨.publicNotice, "供水企业和代售企业", "向社会", "公示阶梯水价、超定额累进加价的计价方式和收费标准"⟩
theorem rule_4cd559c5f47e_22 (e : Evidence) :
    review check_4cd559c5f47e_22 e = .complete ↔ fulfilled check_4cd559c5f47e_22 e :=
  complete_iff check_4cd559c5f47e_22 e
example : tests check_4cd559c5f47e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十四条（节选）　与取用水相关的水利规划、水利工程项目，需要开展水资源论证的相关规划和办理取水许可的非水利建设项目，应当按照国家和本省有关规定开展节水评价。
依指定依据办理
-/
def check_4cd559c5f47e_24 : Rule := ⟨.basis, "与取用水相关的水利规划、水利工程项目，需要开展水资源论证的相关规划和办理取水许可的非水利建设项目，", "按照国家和本省有关规定", "开展节水评价"⟩
theorem rule_4cd559c5f47e_24 (e : Evidence) :
    review check_4cd559c5f47e_24 e = .complete ↔ fulfilled check_4cd559c5f47e_24 e :=
  complete_iff check_4cd559c5f47e_24 e
example : tests check_4cd559c5f47e_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三十一条（节选）　对在用的国家明令淘汰的用水器具，应当及时更新为节水器具，
及时办理
-/
def check_4cd559c5f47e_31 : Rule := ⟨.time, "对在用的国家明令淘汰的用水器具，", "及时", "更新为节水器具"⟩
theorem rule_4cd559c5f47e_31 (e : Evidence) :
    review check_4cd559c5f47e_31 e = .complete ↔ fulfilled check_4cd559c5f47e_31 e :=
  complete_iff check_4cd559c5f47e_31 e
example : tests check_4cd559c5f47e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第二十三条（节选）　养犬人、养犬单位发现饲养的犬只感染或者疑似感染狂犬病的，应当立即采取隔离等控制措施，
立即办理
-/
def check_763c0c26e42b_23 : Rule := ⟨.time, "养犬人、养犬单位发现饲养的犬只感染或者疑似感染狂犬病的，", "立即", "采取隔离等控制措施"⟩
theorem rule_763c0c26e42b_23 (e : Evidence) :
    review check_763c0c26e42b_23 e = .complete ↔ fulfilled check_763c0c26e42b_23 e :=
  complete_iff check_763c0c26e42b_23 e
example : tests check_763c0c26e42b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第三十一条（节选）　犬只伤害他人的，养犬人、养犬单位应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_763c0c26e42b_31 : Rule := ⟨.time, "犬只伤害他人的，养犬人、养犬单位", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_763c0c26e42b_31 (e : Evidence) :
    review check_763c0c26e42b_31 e = .complete ↔ fulfilled check_763c0c26e42b_31 e :=
  complete_iff check_763c0c26e42b_31 e
example : tests check_763c0c26e42b_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第三十八条（节选）　因供热设施故障或者突发事件导致停热的，供热企业应当立即通知受影响区域的用户并组织抢修，
立即办理
-/
def check_e4c0864c3966_38 : Rule := ⟨.time, "因供热设施故障或者突发事件导致停热的，供热企业", "立即", "通知受影响区域的用户并组织抢修"⟩
theorem rule_e4c0864c3966_38 (e : Evidence) :
    review check_e4c0864c3966_38 e = .complete ↔ fulfilled check_e4c0864c3966_38 e :=
  complete_iff check_e4c0864c3966_38 e
example : tests check_e4c0864c3966_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第二十二条（节选）　市政府财政部门在编制预算调整方案时，应当及时向市人大财经委员会通报情况，
及时办理
-/
def check_e4794d8d1fb3_22 : Rule := ⟨.time, "市政府财政部门在编制预算调整方案时，", "及时", "向市人大财经委员会通报情况"⟩
theorem rule_e4794d8d1fb3_22 (e : Evidence) :
    review check_e4794d8d1fb3_22 e = .complete ↔ fulfilled check_e4794d8d1fb3_22 e :=
  complete_iff check_e4794d8d1fb3_22 e
example : tests check_e4794d8d1fb3_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第十五条（节选）　对监测检查资料应当及时整理分析，
及时办理
-/
def check_f1c3fa3435d7_15 : Rule := ⟨.time, "对监测检查资料", "及时", "整理分析"⟩
theorem rule_f1c3fa3435d7_15 (e : Evidence) :
    review check_f1c3fa3435d7_15 e = .complete ↔ fulfilled check_f1c3fa3435d7_15 e :=
  complete_iff check_f1c3fa3435d7_15 e
example : tests check_f1c3fa3435d7_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
