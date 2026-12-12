import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十二条（节选）　对服务对象提出的热线事项，能够当场答复或者处理的，应当当场答复、处理；
当场办理
-/
def check_7cec47f9997d_22 : Rule := ⟨.time, "对服务对象提出的热线事项，能够当场答复或者处理的，", "当场", "答复、处理"⟩
theorem rule_7cec47f9997d_22 (e : Evidence) :
    review check_7cec47f9997d_22 e = .complete ↔ fulfilled check_7cec47f9997d_22 e :=
  complete_iff check_7cec47f9997d_22 e
example : tests check_7cec47f9997d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十五条（节选）　承办单位办理热线事项应当及时联系服务对象，
及时办理
-/
def check_7cec47f9997d_25 : Rule := ⟨.time, "承办单位办理热线事项", "及时", "联系服务对象"⟩
theorem rule_7cec47f9997d_25 (e : Evidence) :
    review check_7cec47f9997d_25 e = .complete ↔ fulfilled check_7cec47f9997d_25 e :=
  complete_iff check_7cec47f9997d_25 e
example : tests check_7cec47f9997d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第三十二条（节选）　市热线工作机构应当定期通报考核结果，
周期办理
-/
def check_7cec47f9997d_32 : Rule := ⟨.period, "市热线工作机构", "定期", "通报考核结果"⟩
theorem rule_7cec47f9997d_32 (e : Evidence) :
    review check_7cec47f9997d_32 e = .complete ↔ fulfilled check_7cec47f9997d_32 e :=
  complete_iff check_7cec47f9997d_32 e
example : tests check_7cec47f9997d_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十一条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同有关部门对旅游资源进行普查、评估，
会同办理
-/
def check_6d8022041311_11 : Rule := ⟨.joint, "市、县（区）人民政府文化和旅游主管部门", "会同有关部门", "对旅游资源进行普查、评估"⟩
theorem rule_6d8022041311_11 (e : Evidence) :
    review check_6d8022041311_11 e = .complete ↔ fulfilled check_6d8022041311_11 e :=
  complete_iff check_6d8022041311_11 e
example : tests check_6d8022041311_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十五条（节选）　文化和旅游主管部门应当定期汇总道路旅游标志设置需求，
周期办理
-/
def check_6d8022041311_15 : Rule := ⟨.period, "文化和旅游主管部门", "定期", "汇总道路旅游标志设置需求"⟩
theorem rule_6d8022041311_15 (e : Evidence) :
    review check_6d8022041311_15 e = .complete ↔ fulfilled check_6d8022041311_15 e :=
  complete_iff check_6d8022041311_15 e
example : tests check_6d8022041311_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十八条（节选）　政府投资运营的景区应当按照有关规定对残疾人、老年人、军人军属、退役军人和其他优抚对象、消防救援人员、未成年人、全日制在校学生等旅游者优惠或者免费开放。
依指定依据办理
-/
def check_6d8022041311_38 : Rule := ⟨.basis, "政府投资运营的景区", "按照有关规定", "对残疾人、老年人、军人军属、退役军人和其他优抚对象、消防救援人员、未成年人、全日制在校学生等旅游者优惠或者免费开放"⟩
theorem rule_6d8022041311_38 (e : Evidence) :
    review check_6d8022041311_38 e = .complete ↔ fulfilled check_6d8022041311_38 e :=
  complete_iff check_6d8022041311_38 e
example : tests check_6d8022041311_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十一条（节选）　市、县（区）人民政府应当每年组织举办全民健身运动会和冬季全民健身运动会，
逐年办理
-/
def check_786d8fad970a_11 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "组织举办全民健身运动会和冬季全民健身运动会"⟩
theorem rule_786d8fad970a_11 (e : Evidence) :
    review check_786d8fad970a_11 e = .complete ↔ fulfilled check_786d8fad970a_11 e :=
  complete_iff check_786d8fad970a_11 e
example : tests check_786d8fad970a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第二十一条（节选）　体育主管部门应当会同城市管理、住房城乡建设等部门推进智慧健身路径、智慧健身步道、智慧体育公园等智慧体育设施建设。
会同办理
-/
def check_786d8fad970a_21 : Rule := ⟨.joint, "体育主管部门", "会同城市管理、住房城乡建设等部门", "推进智慧健身路径、智慧健身步道、智慧体育公园等智慧体育设施建设"⟩
theorem rule_786d8fad970a_21 (e : Evidence) :
    review check_786d8fad970a_21 e = .complete ↔ fulfilled check_786d8fad970a_21 e :=
  complete_iff check_786d8fad970a_21 e
example : tests check_786d8fad970a_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第十八条（节选）　民政部门应当会同市场监督管理部门建立居家养老助餐服务质量评价和监督体系。
会同办理
-/
def check_3d1a6aedcaf1_18 : Rule := ⟨.joint, "民政部门", "会同市场监督管理部门", "建立居家养老助餐服务质量评价和监督体系"⟩
theorem rule_3d1a6aedcaf1_18 (e : Evidence) :
    review check_3d1a6aedcaf1_18 e = .complete ↔ fulfilled check_3d1a6aedcaf1_18 e :=
  complete_iff check_3d1a6aedcaf1_18 e
example : tests check_3d1a6aedcaf1_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第十六条（节选）　市发展改革部门应当会同生态环境部门根据省下达的煤炭消费总量控制目标，
会同办理
-/
def check_0246cfbb068a_16 : Rule := ⟨.joint, "市发展改革部门", "会同生态环境部门", "根据省下达的煤炭消费总量控制目标"⟩
theorem rule_0246cfbb068a_16 (e : Evidence) :
    review check_0246cfbb068a_16 e = .complete ↔ fulfilled check_0246cfbb068a_16 e :=
  complete_iff check_0246cfbb068a_16 e
example : tests check_0246cfbb068a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第二十八条（节选）　在用机动车应当按照有关规定定期进行排放检验。
依指定依据办理
-/
def check_0246cfbb068a_28 : Rule := ⟨.basis, "在用机动车", "按照有关规定", "定期进行排放检验"⟩
theorem rule_0246cfbb068a_28 (e : Evidence) :
    review check_0246cfbb068a_28 e = .complete ↔ fulfilled check_0246cfbb068a_28 e :=
  complete_iff check_0246cfbb068a_28 e
example : tests check_0246cfbb068a_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十条（节选）　非道路移动机械所有人或者使用人应当定期对作业机械进行维修养护和排放检测，
周期办理
-/
def check_0246cfbb068a_30 : Rule := ⟨.period, "非道路移动机械所有人或者使用人", "定期", "对作业机械进行维修养护和排放检测"⟩
theorem rule_0246cfbb068a_30 (e : Evidence) :
    review check_0246cfbb068a_30 e = .complete ↔ fulfilled check_0246cfbb068a_30 e :=
  complete_iff check_0246cfbb068a_30 e
example : tests check_0246cfbb068a_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第二十五条（节选）　住宅小区内发生的不文明行为，物业服务企业、业主委员会（物业管理委员会）应当及时予以劝阻；
及时办理
-/
def check_bae0ef3174bd_25 : Rule := ⟨.time, "住宅小区内发生的不文明行为，物业服务企业、业主委员会（物业管理委员会）", "及时", "予以劝阻"⟩
theorem rule_bae0ef3174bd_25 (e : Evidence) :
    review check_bae0ef3174bd_25 e = .complete ↔ fulfilled check_bae0ef3174bd_25 e :=
  complete_iff check_bae0ef3174bd_25 e
example : tests check_bae0ef3174bd_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第二十七条（节选）　机场、车站、医院、商场等公共场所应当按照有关规定配备独立的母婴室。
依指定依据办理
-/
def check_bae0ef3174bd_27 : Rule := ⟨.basis, "机场、车站、医院、商场等公共场所", "按照有关规定", "配备独立的母婴室"⟩
theorem rule_bae0ef3174bd_27 (e : Evidence) :
    review check_bae0ef3174bd_27 e = .complete ↔ fulfilled check_bae0ef3174bd_27 e :=
  complete_iff check_bae0ef3174bd_27 e
example : tests check_bae0ef3174bd_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十二条（节选）　市人民政府海洋发展部门应当会同自然资源和规划、生态环境部门划定自然岸线保护范围，
会同办理
-/
def check_12cac828da32_22 : Rule := ⟨.joint, "市人民政府海洋发展部门", "会同自然资源和规划、生态环境部门", "划定自然岸线保护范围"⟩
theorem rule_12cac828da32_22 (e : Evidence) :
    review check_12cac828da32_22 e = .complete ↔ fulfilled check_12cac828da32_22 e :=
  complete_iff check_12cac828da32_22 e
example : tests check_12cac828da32_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十八条（节选）　对不属于本部门职责的，应当及时通知并转交有关部门处理，
及时办理
-/
def check_12cac828da32_48 : Rule := ⟨.time, "对不属于本部门职责的，", "及时", "通知并转交有关部门处理"⟩
theorem rule_12cac828da32_48 (e : Evidence) :
    review check_12cac828da32_48 e = .complete ↔ fulfilled check_12cac828da32_48 e :=
  complete_iff check_12cac828da32_48 e
example : tests check_12cac828da32_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十条（节选）　市、县（区）人民政府城市管理主管部门应当会同应急管理等部门编制生活垃圾分类处理应急预案，
会同办理
-/
def check_39147acbc030_20 : Rule := ⟨.joint, "市、县（区）人民政府城市管理主管部门", "会同应急管理等部门", "编制生活垃圾分类处理应急预案"⟩
theorem rule_39147acbc030_20 (e : Evidence) :
    review check_39147acbc030_20 e = .complete ↔ fulfilled check_39147acbc030_20 e :=
  complete_iff check_39147acbc030_20 e
example : tests check_39147acbc030_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十九条（节选）　绿道存在污损、毁坏、安全隐患以及无法正常使用等情形的，负责日常维护的管理单位应当及时修补更换。
及时办理
-/
def check_1fb9812f3fb9_29 : Rule := ⟨.time, "绿道存在污损、毁坏、安全隐患以及无法正常使用等情形的，负责日常维护的管理单位", "及时", "修补更换"⟩
theorem rule_1fb9812f3fb9_29 (e : Evidence) :
    review check_1fb9812f3fb9_29 e = .complete ↔ fulfilled check_1fb9812f3fb9_29 e :=
  complete_iff check_1fb9812f3fb9_29 e
example : tests check_1fb9812f3fb9_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第七条（节选）　饮用水水源保护区、准保护区内的各级河湖长，应当按照河湖长制的有关规定组织领导饮用水水源地保护、水域岸线管理、水污染防治、水环境治理等工作。
依指定依据办理
-/
def check_bf14dc861168_7 : Rule := ⟨.basis, "饮用水水源保护区、准保护区内的各级河湖长，", "按照河湖长制的有关规定", "组织领导饮用水水源地保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_bf14dc861168_7 (e : Evidence) :
    review check_bf14dc861168_7 e = .complete ↔ fulfilled check_bf14dc861168_7 e :=
  complete_iff check_bf14dc861168_7 e
example : tests check_bf14dc861168_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十六条（节选）　市、县（区）人民政府应当定期组织生态环境、水利、住房城乡建设、城市管理、疾病预防控制等有关部门，
周期办理
-/
def check_bf14dc861168_26 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "组织生态环境、水利、住房城乡建设、城市管理、疾病预防控制等有关部门"⟩
theorem rule_bf14dc861168_26 (e : Evidence) :
    review check_bf14dc861168_26 e = .complete ↔ fulfilled check_bf14dc861168_26 e :=
  complete_iff check_bf14dc861168_26 e
example : tests check_bf14dc861168_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
