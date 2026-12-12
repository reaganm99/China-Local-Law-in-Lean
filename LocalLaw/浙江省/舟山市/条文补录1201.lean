import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第十七条（节选）　公安机关应当向社会公布犬只准养登记办理场所，
社会公开
-/
def check_771c48d5516c_17 : Rule := ⟨.publicNotice, "公安机关", "向社会", "公布犬只准养登记办理场所"⟩
theorem rule_771c48d5516c_17 (e : Evidence) :
    review check_771c48d5516c_17 e = .complete ↔ fulfilled check_771c48d5516c_17 e :=
  complete_iff check_771c48d5516c_17 e
example : tests check_771c48d5516c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第二十二条（节选）　因犬吠等干扰他人正常生活的，养犬人应当及时采取有效措施予以处理。
及时办理
-/
def check_771c48d5516c_22 : Rule := ⟨.time, "因犬吠等干扰他人正常生活的，养犬人", "及时", "采取有效措施予以处理"⟩
theorem rule_771c48d5516c_22 (e : Evidence) :
    review check_771c48d5516c_22 e = .complete ↔ fulfilled check_771c48d5516c_22 e :=
  complete_iff check_771c48d5516c_22 e
example : tests check_771c48d5516c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第二十七条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_771c48d5516c_27 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_771c48d5516c_27 (e : Evidence) :
    review check_771c48d5516c_27 e = .complete ↔ fulfilled check_771c48d5516c_27 e :=
  complete_iff check_771c48d5516c_27 e
example : tests check_771c48d5516c_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第四十七条（节选）　市人民代表大会常务委员会公告及其颁布的地方性法规，其文本以及草案的说明、审议结果报告等，应当及时在舟山市人民代表大会常务委员会公报和中国人大网、舟山人大网以及《舟山日报》上全文刊载。
及时办理
-/
def check_f406f8e72cc4_47 : Rule := ⟨.time, "市人民代表大会常务委员会公告及其颁布的地方性法规，其文本以及草案的说明、审议结果报告等，", "及时", "在舟山市人民代表大会常务委员会公报和中国人大网、舟山人大网以及《舟山日报》上全文刊载"⟩
theorem rule_f406f8e72cc4_47 (e : Evidence) :
    review check_f406f8e72cc4_47 e = .complete ↔ fulfilled check_f406f8e72cc4_47 e :=
  complete_iff check_f406f8e72cc4_47 e
example : tests check_f406f8e72cc4_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第二十五条（节选）　城市绿化行政主管部门应当定期对城市绿地等生态空间开展普查、识别，
周期办理
-/
def check_c4dc3e24eb88_25 : Rule := ⟨.period, "城市绿化行政主管部门", "定期", "对城市绿地等生态空间开展普查、识别"⟩
theorem rule_c4dc3e24eb88_25 (e : Evidence) :
    review check_c4dc3e24eb88_25 e = .complete ↔ fulfilled check_c4dc3e24eb88_25 e :=
  complete_iff check_c4dc3e24eb88_25 e
example : tests check_c4dc3e24eb88_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十三条（节选）　民政部门应当会同卫生健康、应急管理等部门制定社区(村)养老服务领域应急管理预案,重点明确居家老年人的应急服务流程。
会同办理
-/
def check_85b183fcd6e9_33 : Rule := ⟨.joint, "民政部门", "会同卫生健康、应急管理等部门", "制定社区(村)养老服务领域应急管理预案,重点明确居家老年人的应急服务流程"⟩
theorem rule_85b183fcd6e9_33 (e : Evidence) :
    review check_85b183fcd6e9_33 e = .complete ↔ fulfilled check_85b183fcd6e9_33 e :=
  complete_iff check_85b183fcd6e9_33 e
example : tests check_85b183fcd6e9_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第四十六条（节选）　民政部门应当会同发展和改革、人力资源和社会保障、市场监管等部门建立居家养老服务机构及其从业人员信用管理制度,加强动态监管,依法实施失信联合惩戒。
会同办理
-/
def check_85b183fcd6e9_46 : Rule := ⟨.joint, "民政部门", "会同发展和改革、人力资源和社会保障、市场监管等部门", "建立居家养老服务机构及其从业人员信用管理制度,加强动态监管,依法实施失信联合惩戒"⟩
theorem rule_85b183fcd6e9_46 (e : Evidence) :
    review check_85b183fcd6e9_46 e = .complete ↔ fulfilled check_85b183fcd6e9_46 e :=
  complete_iff check_85b183fcd6e9_46 e
example : tests check_85b183fcd6e9_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第二十五条（节选）　户外广告和招牌的文字、图案显示不全或者出现破损、污渍、褪色、变形等情况时，设置人应当及时修复或者更换。
及时办理
-/
def check_ac2e5769b9c7_25 : Rule := ⟨.time, "户外广告和招牌的文字、图案显示不全或者出现破损、污渍、褪色、变形等情况时，设置人", "及时", "修复或者更换"⟩
theorem rule_ac2e5769b9c7_25 (e : Evidence) :
    review check_ac2e5769b9c7_25 e = .complete ↔ fulfilled check_ac2e5769b9c7_25 e :=
  complete_iff check_ac2e5769b9c7_25 e
example : tests check_ac2e5769b9c7_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第十九条（节选）　对表现突出、成绩显著的志愿者，市、县（区）人民政府及其有关行政主管部门应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_93f0a4f444e3_19 : Rule := ⟨.basis, "对表现突出、成绩显著的志愿者，市、县（区）人民政府及其有关行政主管部门", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_93f0a4f444e3_19 (e : Evidence) :
    review check_93f0a4f444e3_19 e = .complete ↔ fulfilled check_93f0a4f444e3_19 e :=
  complete_iff check_93f0a4f444e3_19 e
example : tests check_93f0a4f444e3_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十九条（节选）　渔业船舶应当依照相关规定配备并正常使用油污水分离器或者油污水贮存柜（桶）等防污设备和器材。
依指定依据办理
-/
def check_490b523c692c_19 : Rule := ⟨.basis, "渔业船舶", "依照相关规定", "配备并正常使用油污水分离器或者油污水贮存柜（桶）等防污设备和器材"⟩
theorem rule_490b523c692c_19 (e : Evidence) :
    review check_490b523c692c_19 e = .complete ↔ fulfilled check_490b523c692c_19 e :=
  complete_iff check_490b523c692c_19 e
example : tests check_490b523c692c_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第三十二条（节选）　因发生事故或者其他突发性事件，造成或者可能造成船舶污染物污染海洋环境的单位，应当立即采取有效措施消除或者减轻对环境的污染危害，
立即办理
-/
def check_490b523c692c_32 : Rule := ⟨.time, "因发生事故或者其他突发性事件，造成或者可能造成船舶污染物污染海洋环境的单位，", "立即", "采取有效措施消除或者减轻对环境的污染危害"⟩
theorem rule_490b523c692c_32 (e : Evidence) :
    review check_490b523c692c_32 e = .complete ↔ fulfilled check_490b523c692c_32 e :=
  complete_iff check_490b523c692c_32 e
example : tests check_490b523c692c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第十条（节选）　新建物业的物业管理区域划定后，物业管理行政主管部门应当及时告知建设单位，
及时办理
-/
def check_74c4a0b62f43_10 : Rule := ⟨.time, "新建物业的物业管理区域划定后，物业管理行政主管部门", "及时", "告知建设单位"⟩
theorem rule_74c4a0b62f43_10 (e : Evidence) :
    review check_74c4a0b62f43_10 e = .complete ↔ fulfilled check_74c4a0b62f43_10 e :=
  complete_iff check_74c4a0b62f43_10 e
example : tests check_74c4a0b62f43_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三十八条（节选）　市、县（区）人民政府应当每年向本级人民代表大会常务委员会报告科技创新促进工作和财政科技经费的投入、使用情况，
逐年办理
-/
def check_f721f1f9ba54_38 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人民代表大会常务委员会报告科技创新促进工作和财政科技经费的投入、使用情况"⟩
theorem rule_f721f1f9ba54_38 (e : Evidence) :
    review check_f721f1f9ba54_38 e = .complete ↔ fulfilled check_f721f1f9ba54_38 e :=
  complete_iff check_f721f1f9ba54_38 e
example : tests check_f721f1f9ba54_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第十条（节选）　网格的划分和调整情况应当及时报市网格化工作机构备案。
及时办理
-/
def check_17ccaf099dbb_10 : Rule := ⟨.time, "网格的划分和调整情况", "及时", "报市网格化工作机构备案"⟩
theorem rule_17ccaf099dbb_10 (e : Evidence) :
    review check_17ccaf099dbb_10 e = .complete ↔ fulfilled check_17ccaf099dbb_10 e :=
  complete_iff check_17ccaf099dbb_10 e
example : tests check_17ccaf099dbb_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第二十三条（节选）　市、县(区)网格化工作机构应当会同有关业务主管部门制定网格化服务管理事项清单,向社会公布。
会同办理
-/
def check_17ccaf099dbb_23 : Rule := ⟨.joint, "市、县(区)网格化工作机构", "会同有关业务主管部门", "制定网格化服务管理事项清单,向社会公布"⟩
theorem rule_17ccaf099dbb_23 (e : Evidence) :
    review check_17ccaf099dbb_23 e = .complete ↔ fulfilled check_17ccaf099dbb_23 e :=
  complete_iff check_17ccaf099dbb_23 e
example : tests check_17ccaf099dbb_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三十四条（节选）　市网格化服务管理工作主管部门应当会同财政部门建立市级网格化服务管理工作的激励机制。
会同办理
-/
def check_17ccaf099dbb_34 : Rule := ⟨.joint, "市网格化服务管理工作主管部门", "会同财政部门", "建立市级网格化服务管理工作的激励机制"⟩
theorem rule_17ccaf099dbb_34 (e : Evidence) :
    review check_17ccaf099dbb_34 e = .complete ↔ fulfilled check_17ccaf099dbb_34 e :=
  complete_iff check_17ccaf099dbb_34 e
example : tests check_17ccaf099dbb_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
