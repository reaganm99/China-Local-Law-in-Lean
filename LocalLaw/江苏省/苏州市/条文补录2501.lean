import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第四十一条（节选）　海关、商务、交通运输等部门应当根据国家有关规定优化通关流程，
行动与明示依据核对
-/
def check_2395f509a9ed_41 : Rule := ⟨"海关、商务、交通运输等部门", .reference, "根据国家有关规定", "优化通关流程"⟩
theorem rule_2395f509a9ed_41 (e : Evidence) :
    review check_2395f509a9ed_41 e = .met ↔ fulfilled check_2395f509a9ed_41 e :=
  met_iff check_2395f509a9ed_41 e
example : tests check_2395f509a9ed_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十五条（节选）　完善执行联动机制，政府相关部门、企事业单位应当依法配合人民法院查询市场主体的身份、财产、交易、联系方式等信息，
行动合法性核对
-/
def check_2395f509a9ed_55 : Rule := ⟨"完善执行联动机制，政府相关部门、企事业单位", .lawful, "依法", "配合人民法院查询市场主体的身份、财产、交易、联系方式等信息"⟩
theorem rule_2395f509a9ed_55 (e : Evidence) :
    review check_2395f509a9ed_55 e = .met ↔ fulfilled check_2395f509a9ed_55 e :=
  met_iff check_2395f509a9ed_55 e
example : tests check_2395f509a9ed_55 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二十五条（节选）　市人民代表大会代表应当认真研究地方性法规草案，
办理程度核对
-/
def check_7b2fa61a8f39_25 : Rule := ⟨"市人民代表大会代表", .quality, "认真", "研究地方性法规草案"⟩
theorem rule_7b2fa61a8f39_25 (e : Evidence) :
    review check_7b2fa61a8f39_25 e = .met ↔ fulfilled check_7b2fa61a8f39_25 e :=
  met_iff check_7b2fa61a8f39_25 e
example : tests check_7b2fa61a8f39_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第十二条（节选）　建设单位和施工单位必须按照避让和保护方案进行施工；
行动与明示依据核对
-/
def check_1df5fb211bee_12 : Rule := ⟨"建设单位和施工单位", .reference, "按照避让和保护方案", "进行施工"⟩
theorem rule_1df5fb211bee_12 (e : Evidence) :
    review check_1df5fb211bee_12 e = .met ↔ fulfilled check_1df5fb211bee_12 e :=
  met_iff check_1df5fb211bee_12 e
example : tests check_1df5fb211bee_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第三十一条（节选）　城市管理行政主管部门对由财政资金支付的环卫作业服务项目，应当按照规定采取政府采购、特许经营等方式确定服务单位。
行动与明示依据核对
-/
def check_de15729894bf_31 : Rule := ⟨"城市管理行政主管部门对由财政资金支付的环卫作业服务项目，", .reference, "按照规定", "采取政府采购、特许经营等方式确定服务单位"⟩
theorem rule_de15729894bf_31 (e : Evidence) :
    review check_de15729894bf_31 e = .met ↔ fulfilled check_de15729894bf_31 e :=
  met_iff check_de15729894bf_31 e
example : tests check_de15729894bf_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第十八条（节选）　实施城市更新项目应当依法办理立项、用地、规划、建设等手续。
行动合法性核对
-/
def check_58fa8103b34b_18 : Rule := ⟨"实施城市更新项目", .lawful, "依法", "办理立项、用地、规划、建设等手续"⟩
theorem rule_58fa8103b34b_18 (e : Evidence) :
    review check_58fa8103b34b_18 e = .met ↔ fulfilled check_58fa8103b34b_18 e :=
  met_iff check_58fa8103b34b_18 e
example : tests check_58fa8103b34b_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十六条（节选）　市、县级市（区）人民代表大会常务委员会应当充分发挥人大代表作用，
办理程度核对
-/
def check_58fa8103b34b_46 : Rule := ⟨"市、县级市（区）人民代表大会常务委员会", .quality, "充分", "发挥人大代表作用"⟩
theorem rule_58fa8103b34b_46 (e : Evidence) :
    review check_58fa8103b34b_46 e = .met ↔ fulfilled check_58fa8103b34b_46 e :=
  met_iff check_58fa8103b34b_46 e
example : tests check_58fa8103b34b_46 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第五条（节选）　市、县级市（区）人民政府及其城市绿化行政主管部门应当严格保护绿化成果，
办理程度核对
-/
def check_9df9532956e3_5 : Rule := ⟨"市、县级市（区）人民政府及其城市绿化行政主管部门", .quality, "严格", "保护绿化成果"⟩
theorem rule_9df9532956e3_5 (e : Evidence) :
    review check_9df9532956e3_5 e = .met ↔ fulfilled check_9df9532956e3_5 e :=
  met_iff check_9df9532956e3_5 e
example : tests check_9df9532956e3_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第十二条（节选）　市、县级市城市绿化规划、区城市绿化实施方案应当合理设置公园绿地、防护绿地、广场用地、附属绿地和区域绿地等类型，
办理程度核对
-/
def check_9df9532956e3_12 : Rule := ⟨"市、县级市城市绿化规划、区城市绿化实施方案", .quality, "合理", "设置公园绿地、防护绿地、广场用地、附属绿地和区域绿地等类型"⟩
theorem rule_9df9532956e3_12 (e : Evidence) :
    review check_9df9532956e3_12 e = .met ↔ fulfilled check_9df9532956e3_12 e :=
  met_iff check_9df9532956e3_12 e
example : tests check_9df9532956e3_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第六条（节选）　县级市、区人民政府和镇人民政府、街道办事处应当全面建设职能科学、权责法定、执法严明、公开公正、智能高效、廉洁诚信、人民满意的法治政府。
办理程度核对
-/
def check_e1b40d7d1d8a_6 : Rule := ⟨"县级市、区人民政府和镇人民政府、街道办事处", .quality, "全面", "建设职能科学、权责法定、执法严明、公开公正、智能高效、廉洁诚信、人民满意的法治政府"⟩
theorem rule_e1b40d7d1d8a_6 (e : Evidence) :
    review check_e1b40d7d1d8a_6 e = .met ↔ fulfilled check_e1b40d7d1d8a_6 e :=
  met_iff check_e1b40d7d1d8a_6 e
example : tests check_e1b40d7d1d8a_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第十九条（节选）　居家养老服务组织使用水、电、燃气、有线电视、固定电话和网络等，有关单位应当按照居民用户标准收取费用；
行动与明示依据核对
-/
def check_1eea07e43284_19 : Rule := ⟨"居家养老服务组织使用水、电、燃气、有线电视、固定电话和网络等，有关单位", .reference, "按照居民用户标准", "收取费用"⟩
theorem rule_1eea07e43284_19 (e : Evidence) :
    review check_1eea07e43284_19 e = .met ↔ fulfilled check_1eea07e43284_19 e :=
  met_iff check_1eea07e43284_19 e
example : tests check_1eea07e43284_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第四十五条（节选）　布设地下管线应当优先使用已建成的地下公共管廊、弱电管廊。
行动优先性核对
-/
def check_8cac99031325_45 : Rule := ⟨"布设地下管线", .priority, "优先", "使用已建成的地下公共管廊、弱电管廊"⟩
theorem rule_8cac99031325_45 (e : Evidence) :
    review check_8cac99031325_45 e = .met ↔ fulfilled check_8cac99031325_45 e :=
  met_iff check_8cac99031325_45 e
example : tests check_8cac99031325_45 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第二十一条（节选）　公共体育场馆和有条件的单位应当按照项目要求配备社会体育指导员。
行动与明示依据核对
-/
def check_36d476ebea05_21 : Rule := ⟨"公共体育场馆和有条件的单位", .reference, "按照项目要求", "配备社会体育指导员"⟩
theorem rule_36d476ebea05_21 (e : Evidence) :
    review check_36d476ebea05_21 e = .met ↔ fulfilled check_36d476ebea05_21 e :=
  met_iff check_36d476ebea05_21 e
example : tests check_36d476ebea05_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第二十五条（节选）　国家机构、社会团体、企业事业单位和其他组织应当妥善保管人事、劳动、社会保障、医疗等涉及公民权益的档案，
办理程度核对
-/
def check_3bcc3d766935_25 : Rule := ⟨"国家机构、社会团体、企业事业单位和其他组织", .quality, "妥善", "保管人事、劳动、社会保障、医疗等涉及公民权益的档案"⟩
theorem rule_3bcc3d766935_25 (e : Evidence) :
    review check_3bcc3d766935_25 e = .met ↔ fulfilled check_3bcc3d766935_25 e :=
  met_iff check_3bcc3d766935_25 e
example : tests check_3bcc3d766935_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十四条（节选）　河道清淤应当合理选用清淤方式，
办理程度核对
-/
def check_11feb2690c8f_24 : Rule := ⟨"河道清淤", .quality, "合理", "选用清淤方式"⟩
theorem rule_11feb2690c8f_24 (e : Evidence) :
    review check_11feb2690c8f_24 e = .met ↔ fulfilled check_11feb2690c8f_24 e :=
  met_iff check_11feb2690c8f_24 e
example : tests check_11feb2690c8f_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第六条（节选）　红十字会应当依法参与、推动献血工作。
行动合法性核对
-/
def check_c99da1dd989b_6 : Rule := ⟨"红十字会", .lawful, "依法", "参与、推动献血工作"⟩
theorem rule_c99da1dd989b_6 (e : Evidence) :
    review check_c99da1dd989b_6 e = .met ↔ fulfilled check_c99da1dd989b_6 e :=
  met_iff check_c99da1dd989b_6 e
example : tests check_c99da1dd989b_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第七条（节选）　行业协会、学会等社会组织应当积极实施科技创新活动，
办理程度核对
-/
def check_89dce6e46fe9_7 : Rule := ⟨"行业协会、学会等社会组织", .quality, "积极", "实施科技创新活动"⟩
theorem rule_89dce6e46fe9_7 (e : Evidence) :
    review check_89dce6e46fe9_7 e = .met ↔ fulfilled check_89dce6e46fe9_7 e :=
  met_iff check_89dce6e46fe9_7 e
example : tests check_89dce6e46fe9_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十七条（节选）　机关、人民团体、企业事业单位和社会组织应当积极参与终身学习促进工作。
办理程度核对
-/
def check_20e22f94e454_37 : Rule := ⟨"机关、人民团体、企业事业单位和社会组织", .quality, "积极", "参与终身学习促进工作"⟩
theorem rule_20e22f94e454_37 (e : Evidence) :
    review check_20e22f94e454_37 e = .met ↔ fulfilled check_20e22f94e454_37 e :=
  met_iff check_20e22f94e454_37 e
example : tests check_20e22f94e454_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
