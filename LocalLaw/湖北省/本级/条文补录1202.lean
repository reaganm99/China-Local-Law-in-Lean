import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第二十四条（节选）　因事故或者其他突发性事件，造成耕地环境污染的，当事人必须立即采取处理措施，
立即办理
-/
def check_bfd734c6c040_24 : Rule := ⟨.time, "因事故或者其他突发性事件，造成耕地环境污染的，当事人", "立即", "采取处理措施"⟩
theorem rule_bfd734c6c040_24 (e : Evidence) :
    review check_bfd734c6c040_24 e = .complete ↔ fulfilled check_bfd734c6c040_24 e :=
  complete_iff check_bfd734c6c040_24 e
example : tests check_bfd734c6c040_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第二十四条（节选）　英雄烈士纪念设施应当免费向社会开放，
免费办理
-/
def check_ebb28f10c8a3_24 : Rule := ⟨.free, "英雄烈士纪念设施", "免费", "向社会开放"⟩
theorem rule_ebb28f10c8a3_24 (e : Evidence) :
    review check_ebb28f10c8a3_24 e = .complete ↔ fulfilled check_ebb28f10c8a3_24 e :=
  complete_iff check_ebb28f10c8a3_24 e
example : tests check_ebb28f10c8a3_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第七条（节选）　工业废弃物排放单位和从事资源综合利用的单位，应当定期向统计主管部门报道资源综合利用的统计报表。
周期办理
-/
def check_1e422418cc69_7 : Rule := ⟨.period, "工业废弃物排放单位和从事资源综合利用的单位，", "定期", "向统计主管部门报道资源综合利用的统计报表"⟩
theorem rule_1e422418cc69_7 (e : Evidence) :
    review check_1e422418cc69_7 e = .complete ↔ fulfilled check_1e422418cc69_7 e :=
  complete_iff check_1e422418cc69_7 e
example : tests check_1e422418cc69_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第二十六条（节选）　从事营运的车辆应当按照国家规定定期进行综合性能检测。
依指定依据办理
-/
def check_6c94a8a8a5c2_26 : Rule := ⟨.basis, "从事营运的车辆", "按照国家规定", "定期进行综合性能检测"⟩
theorem rule_6c94a8a8a5c2_26 (e : Evidence) :
    review check_6c94a8a8a5c2_26 e = .complete ↔ fulfilled check_6c94a8a8a5c2_26 e :=
  complete_iff check_6c94a8a8a5c2_26 e
example : tests check_6c94a8a8a5c2_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第三十六条（节选）　运管机构工作人员实施监督检查时，被检查单位和个人应当如实提供有关资料和情况，
如实提供
-/
def check_6c94a8a8a5c2_36 : Rule := ⟨.truthful, "运管机构工作人员实施监督检查时，被检查单位和个人", "如实", "提供有关资料和情况"⟩
theorem rule_6c94a8a8a5c2_36 (e : Evidence) :
    review check_6c94a8a8a5c2_36 e = .complete ↔ fulfilled check_6c94a8a8a5c2_36 e :=
  complete_iff check_6c94a8a8a5c2_36 e
example : tests check_6c94a8a8a5c2_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第三十七条（节选）　运管机构工作人员在实施监督检查过程中发现车辆超载行为的，应当立即予以制止，
立即办理
-/
def check_6c94a8a8a5c2_37 : Rule := ⟨.time, "运管机构工作人员在实施监督检查过程中发现车辆超载行为的，", "立即", "予以制止"⟩
theorem rule_6c94a8a8a5c2_37 (e : Evidence) :
    review check_6c94a8a8a5c2_37 e = .complete ↔ fulfilled check_6c94a8a8a5c2_37 e :=
  complete_iff check_6c94a8a8a5c2_37 e
example : tests check_6c94a8a8a5c2_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第十九条（节选）　单位收发人员、邮件代收人、收件人对无法转交或者误收的邮件，应当及时通知邮政企业收回。
及时办理
-/
def check_2c9507505cfe_19 : Rule := ⟨.time, "单位收发人员、邮件代收人、收件人对无法转交或者误收的邮件，", "及时", "通知邮政企业收回"⟩
theorem rule_2c9507505cfe_19 (e : Evidence) :
    review check_2c9507505cfe_19 e = .complete ↔ fulfilled check_2c9507505cfe_19 e :=
  complete_iff check_2c9507505cfe_19 e
example : tests check_2c9507505cfe_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第十四条（节选）　铁路建设工程竣工，应当按照国家和省有关规定组织验收，
依指定依据办理
-/
def check_de1fa597a792_14 : Rule := ⟨.basis, "铁路建设工程竣工，", "按照国家和省有关规定", "组织验收"⟩
theorem rule_de1fa597a792_14 (e : Evidence) :
    review check_de1fa597a792_14 e = .complete ↔ fulfilled check_de1fa597a792_14 e :=
  complete_iff check_de1fa597a792_14 e
example : tests check_de1fa597a792_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第十五条（节选）　在道路以及其他工程设施与铁路并行交汇地段，应当按照国家和省有关规定设置防止车辆以及其他物体进入、坠入铁路线路或者碰撞铁路设备的安全防护设施和警示标志。
依指定依据办理
-/
def check_de1fa597a792_15 : Rule := ⟨.basis, "在道路以及其他工程设施与铁路并行交汇地段，", "按照国家和省有关规定", "设置防止车辆以及其他物体进入、坠入铁路线路或者碰撞铁路设备的安全防护设施和警示标志"⟩
theorem rule_de1fa597a792_15 (e : Evidence) :
    review check_de1fa597a792_15 e = .complete ↔ fulfilled check_de1fa597a792_15 e :=
  complete_iff check_de1fa597a792_15 e
example : tests check_de1fa597a792_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第十六条（节选）　铁路建设工程施工完毕后，建设单位或者施工单位应当及时清理现场，
及时办理
-/
def check_de1fa597a792_16 : Rule := ⟨.time, "铁路建设工程施工完毕后，建设单位或者施工单位", "及时", "清理现场"⟩
theorem rule_de1fa597a792_16 (e : Evidence) :
    review check_de1fa597a792_16 e = .complete ↔ fulfilled check_de1fa597a792_16 e :=
  complete_iff check_de1fa597a792_16 e
example : tests check_de1fa597a792_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三十七条（节选）　运输危险货物应当按照法律法规和国家有关规定使用专用的设施设备，
依指定依据办理
-/
def check_de1fa597a792_37 : Rule := ⟨.basis, "运输危险货物", "按照法律法规和国家有关规定", "使用专用的设施设备"⟩
theorem rule_de1fa597a792_37 (e : Evidence) :
    review check_de1fa597a792_37 e = .complete ↔ fulfilled check_de1fa597a792_37 e :=
  complete_iff check_de1fa597a792_37 e
example : tests check_de1fa597a792_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第十四条（节选）　船舶所有人、经营人或者管理人和港口、码头、水上服务区以及船舶有关作业活动单位，应当按照国家和本省有关规定配备相应的污染防治设施设备和器材，
依指定依据办理
-/
def check_5dcb054b2bcb_14 : Rule := ⟨.basis, "船舶所有人、经营人或者管理人和港口、码头、水上服务区以及船舶有关作业活动单位，", "按照国家和本省有关规定", "配备相应的污染防治设施设备和器材"⟩
theorem rule_5dcb054b2bcb_14 (e : Evidence) :
    review check_5dcb054b2bcb_14 e = .complete ↔ fulfilled check_5dcb054b2bcb_14 e :=
  complete_iff check_5dcb054b2bcb_14 e
example : tests check_5dcb054b2bcb_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第十三条（节选）　重点水库及江河堤防、油（气）田及油（气）储备、矿山、石油化工、高速铁路、城市轨道交通、超高层建筑以及核电站等重大建设工程的建设单位，应当按照国家和省有关规定建设专用地震监测台网或者强震动监测设施，
依指定依据办理
-/
def check_2a344d7569b3_13 : Rule := ⟨.basis, "重点水库及江河堤防、油（气）田及油（气）储备、矿山、石油化工、高速铁路、城市轨道交通、超高层建筑以及核电站等重大建设工程的建设单位，", "按照国家和省有关规定", "建设专用地震监测台网或者强震动监测设施"⟩
theorem rule_2a344d7569b3_13 (e : Evidence) :
    review check_2a344d7569b3_13 e = .complete ↔ fulfilled check_2a344d7569b3_13 e :=
  complete_iff check_2a344d7569b3_13 e
example : tests check_2a344d7569b3_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第十九条（节选）　省、市（州）人民政府地震工作主管部门应当定期召开震情会商会，
周期办理
-/
def check_2a344d7569b3_19 : Rule := ⟨.period, "省、市（州）人民政府地震工作主管部门", "定期", "召开震情会商会"⟩
theorem rule_2a344d7569b3_19 (e : Evidence) :
    review check_2a344d7569b3_19 e = .complete ↔ fulfilled check_2a344d7569b3_19 e :=
  complete_iff check_2a344d7569b3_19 e
example : tests check_2a344d7569b3_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第二十条（节选）　遭受雷电灾害损失的单位和个人，应当及时向当地气象主管机构报告，
及时办理
-/
def check_0be4e1b69f9a_20 : Rule := ⟨.time, "遭受雷电灾害损失的单位和个人，", "及时", "向当地气象主管机构报告"⟩
theorem rule_0be4e1b69f9a_20 (e : Evidence) :
    review check_0be4e1b69f9a_20 e = .complete ↔ fulfilled check_0be4e1b69f9a_20 e :=
  complete_iff check_0be4e1b69f9a_20 e
example : tests check_0be4e1b69f9a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十八条（节选）　跟踪帮扶情况应当定期向专门教育指导委员会报告。
周期办理
-/
def check_cfc90dae5a2f_48 : Rule := ⟨.period, "跟踪帮扶情况", "定期", "向专门教育指导委员会报告"⟩
theorem rule_cfc90dae5a2f_48 (e : Evidence) :
    review check_cfc90dae5a2f_48 e = .complete ↔ fulfilled check_cfc90dae5a2f_48 e :=
  complete_iff check_cfc90dae5a2f_48 e
example : tests check_cfc90dae5a2f_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第三十二条（节选）　风景名胜区对现役军人、残疾人、老年人、未成年人、在校学生等游客，应当按照有关规定实行票价优惠。
依指定依据办理
-/
def check_bb41621a16cb_32 : Rule := ⟨.basis, "风景名胜区对现役军人、残疾人、老年人、未成年人、在校学生等游客，", "按照有关规定", "实行票价优惠"⟩
theorem rule_bb41621a16cb_32 (e : Evidence) :
    review check_bb41621a16cb_32 e = .complete ↔ fulfilled check_bb41621a16cb_32 e :=
  complete_iff check_bb41621a16cb_32 e
example : tests check_bb41621a16cb_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第九条（节选）　高速公路建设项目应当按照国家有关规定实行招投标制度、项目法人及资本金制度、合同管理制度、工程监理制度和工程质量责任追究制度。
依指定依据办理
-/
def check_b3ba3e7c2f82_9 : Rule := ⟨.basis, "高速公路建设项目", "按照国家有关规定", "实行招投标制度、项目法人及资本金制度、合同管理制度、工程监理制度和工程质量责任追究制度"⟩
theorem rule_b3ba3e7c2f82_9 (e : Evidence) :
    review check_b3ba3e7c2f82_9 e = .complete ↔ fulfilled check_b3ba3e7c2f82_9 e :=
  complete_iff check_b3ba3e7c2f82_9 e
example : tests check_b3ba3e7c2f82_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第十八条（节选）　车辆通行费的收费标准，应当依照价格法律、行政法规的规定进行听证，
依指定依据办理
-/
def check_b3ba3e7c2f82_18 : Rule := ⟨.basis, "车辆通行费的收费标准，", "依照价格法律、行政法规的规定", "进行听证"⟩
theorem rule_b3ba3e7c2f82_18 (e : Evidence) :
    review check_b3ba3e7c2f82_18 e = .complete ↔ fulfilled check_b3ba3e7c2f82_18 e :=
  complete_iff check_b3ba3e7c2f82_18 e
example : tests check_b3ba3e7c2f82_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第五十三条（节选）　国家公园管理机构应当会同有关部门建立志愿者平台，
会同办理
-/
def check_c51764d30e3d_53 : Rule := ⟨.joint, "国家公园管理机构", "会同有关部门", "建立志愿者平台"⟩
theorem rule_c51764d30e3d_53 (e : Evidence) :
    review check_c51764d30e3d_53 e = .complete ↔ fulfilled check_c51764d30e3d_53 e :=
  complete_iff check_c51764d30e3d_53 e
example : tests check_c51764d30e3d_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
