import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第八条（节选）　城市管理和综合执法部门应当及时公布养犬管理和服务的有关信息，
及时办理
-/
def check_f5c7de060190_8 : Rule := ⟨.time, "城市管理和综合执法部门", "及时", "公布养犬管理和服务的有关信息"⟩
theorem rule_f5c7de060190_8 (e : Evidence) :
    review check_f5c7de060190_8 e = .complete ↔ fulfilled check_f5c7de060190_8 e :=
  complete_iff check_f5c7de060190_8 e
example : tests check_f5c7de060190_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第五十五条（节选）　市、区人民政府人力资源社会保障部门应当会同同级民政、公安、住房城乡建设、教育等部门对优秀养老服务从业人员在居住落户、住房保障、子女就学等方面给予优惠政策，
会同办理
-/
def check_cb2e96c044b7_55 : Rule := ⟨.joint, "市、区人民政府人力资源社会保障部门", "会同同级民政、公安、住房城乡建设、教育等部门", "对优秀养老服务从业人员在居住落户、住房保障、子女就学等方面给予优惠政策"⟩
theorem rule_cb2e96c044b7_55 (e : Evidence) :
    review check_cb2e96c044b7_55 e = .complete ↔ fulfilled check_cb2e96c044b7_55 e :=
  complete_iff check_cb2e96c044b7_55 e
example : tests check_cb2e96c044b7_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十七条（节选）　市建设主管部门应当定期对各区历史文化街区和历史建筑的保护情况进行检查评估，
周期办理
-/
def check_998ca2410280_47 : Rule := ⟨.period, "市建设主管部门", "定期", "对各区历史文化街区和历史建筑的保护情况进行检查评估"⟩
theorem rule_998ca2410280_47 (e : Evidence) :
    review check_998ca2410280_47 e = .complete ↔ fulfilled check_998ca2410280_47 e :=
  complete_iff check_998ca2410280_47 e
example : tests check_998ca2410280_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第十二条（节选）　土地或者场地的出租人应当定期检查出租场地，
周期办理
-/
def check_db5909ecc6ec_12 : Rule := ⟨.period, "土地或者场地的出租人", "定期", "检查出租场地"⟩
theorem rule_db5909ecc6ec_12 (e : Evidence) :
    review check_db5909ecc6ec_12 e = .complete ↔ fulfilled check_db5909ecc6ec_12 e :=
  complete_iff check_db5909ecc6ec_12 e
example : tests check_db5909ecc6ec_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二十一条（节选）　供水、供电、供气、通信等公用企事业单位应当向社会公开服务标准、资费标准等信息，
社会公开
-/
def check_72e00d8bb50e_21 : Rule := ⟨.publicNotice, "供水、供电、供气、通信等公用企事业单位", "向社会", "公开服务标准、资费标准等信息"⟩
theorem rule_72e00d8bb50e_21 (e : Evidence) :
    review check_72e00d8bb50e_21 e = .complete ↔ fulfilled check_72e00d8bb50e_21 e :=
  complete_iff check_72e00d8bb50e_21 e
example : tests check_72e00d8bb50e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第四条（节选）　供电企业应当定期对批发市场内属于其产权的供电设施、电气线路进行安全检测；
周期办理
-/
def check_19ca93178b8b_4 : Rule := ⟨.period, "供电企业", "定期", "对批发市场内属于其产权的供电设施、电气线路进行安全检测"⟩
theorem rule_19ca93178b8b_4 (e : Evidence) :
    review check_19ca93178b8b_4 e = .complete ↔ fulfilled check_19ca93178b8b_4 e :=
  complete_iff check_19ca93178b8b_4 e
example : tests check_19ca93178b8b_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第十一条（节选）　排水主管部门应当按照国家有关规定建立排涝风险评估制度和灾害后评估制度，
依指定依据办理
-/
def check_a285240b510d_11 : Rule := ⟨.basis, "排水主管部门", "按照国家有关规定", "建立排涝风险评估制度和灾害后评估制度"⟩
theorem rule_a285240b510d_11 (e : Evidence) :
    review check_a285240b510d_11 e = .complete ↔ fulfilled check_a285240b510d_11 e :=
  complete_iff check_a285240b510d_11 e
example : tests check_a285240b510d_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第二十条（节选）　排水单位和个人因发生事故或者其他突发事件，排放的污水可能危及排水设施安全运行或者造成水环境污染的，应当立即采取措施消除危害，
立即办理
-/
def check_a285240b510d_20 : Rule := ⟨.time, "排水单位和个人因发生事故或者其他突发事件，排放的污水可能危及排水设施安全运行或者造成水环境污染的，", "立即", "采取措施消除危害"⟩
theorem rule_a285240b510d_20 (e : Evidence) :
    review check_a285240b510d_20 e = .complete ↔ fulfilled check_a285240b510d_20 e :=
  complete_iff check_a285240b510d_20 e
example : tests check_a285240b510d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十六条（节选）　人力资源社会保障部门应当会同残疾人联合会及其所属的残疾人就业服务机构按照国家规定，
会同办理
-/
def check_ad368ed28607_26 : Rule := ⟨.joint, "人力资源社会保障部门", "会同残疾人联合会及其所属的残疾人就业服务机构", "按照国家规定"⟩
theorem rule_ad368ed28607_26 (e : Evidence) :
    review check_ad368ed28607_26 e = .complete ↔ fulfilled check_ad368ed28607_26 e :=
  complete_iff check_ad368ed28607_26 e
example : tests check_ad368ed28607_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第九条（节选）　对有可能引起治安案件、刑事案件的矛盾纠纷，应当及时向社会治安综合治理中心或者公安机关报告。
及时办理
-/
def check_2c8d2bc94a76_9 : Rule := ⟨.time, "对有可能引起治安案件、刑事案件的矛盾纠纷，", "及时", "向社会治安综合治理中心或者公安机关报告"⟩
theorem rule_2c8d2bc94a76_9 (e : Evidence) :
    review check_2c8d2bc94a76_9 e = .complete ↔ fulfilled check_2c8d2bc94a76_9 e :=
  complete_iff check_2c8d2bc94a76_9 e
example : tests check_2c8d2bc94a76_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第二十四条（节选）　住房城乡建设部门等相关单位应当向社会公开投诉举报受理方式，
社会公开
-/
def check_e9b4d559a1b3_24 : Rule := ⟨.publicNotice, "住房城乡建设部门等相关单位", "向社会", "公开投诉举报受理方式"⟩
theorem rule_e9b4d559a1b3_24 (e : Evidence) :
    review check_e9b4d559a1b3_24 e = .complete ↔ fulfilled check_e9b4d559a1b3_24 e :=
  complete_iff check_e9b4d559a1b3_24 e
example : tests check_e9b4d559a1b3_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
