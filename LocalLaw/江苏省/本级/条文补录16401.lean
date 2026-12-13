import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第十二条（节选）　不动产登记簿采用电子介质，应当定期进行异地备份，并具有唯一、确定的纸质转化形式。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b6702646b86_12 : Rule :=
  ⟨"不动产登记簿采用电子介质，", "本分句依上下文确定的适用主体", "", "定期进行异地备份，并具有唯一、确定的纸质转化形式", .duty⟩
theorem rule_4b6702646b86_12 (e : Evidence) :
    review check_4b6702646b86_12 e = outcome check_4b6702646b86_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_12.context = .yes ∧ e.party check_4b6702646b86_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_12.action = .yes ∧ qualification check_4b6702646b86_12 e = .yes :=
  review_iff check_4b6702646b86_12 e
example : tests check_4b6702646b86_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九十五条（节选）　不动产登记机构应当做好不动产登记现势资料和历史资料的整理以及数字化转化工作，并对数字化资料进行异地备份。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b6702646b86_95 : Rule :=
  ⟨"本条适用范围与共同条件", "不动产登记机构", "", "做好不动产登记现势资料和历史资料的整理以及数字化转化工作，并对数字化资料进行异地备份", .duty⟩
theorem rule_4b6702646b86_95 (e : Evidence) :
    review check_4b6702646b86_95 e = outcome check_4b6702646b86_95.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_95.context = .yes ∧ e.party check_4b6702646b86_95.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_95.action = .yes ∧ qualification check_4b6702646b86_95 e = .yes :=
  review_iff check_4b6702646b86_95 e
example : tests check_4b6702646b86_95 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九十八条（节选）　不动产权利人、利害关系人或者其委托的律师、其他代理人，可以按照国家有关规定查询、复制不动产登记资料。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b6702646b86_98 : Rule :=
  ⟨"不动产权利人、利害关系人或者其委托的律师、其他代理人，", "本分句依上下文确定的适用主体", "", "按照国家有关规定查询、复制不动产登记资料", .choice⟩
theorem rule_4b6702646b86_98 (e : Evidence) :
    review check_4b6702646b86_98 e = outcome check_4b6702646b86_98.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_98.context = .yes ∧ e.party check_4b6702646b86_98.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_98.action = .yes ∧ qualification check_4b6702646b86_98 e = .yes :=
  review_iff check_4b6702646b86_98 e
example : tests check_4b6702646b86_98 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第二十五条（节选）　任何单位和个人不得阻挠、干涉依法对学生伤害事故进行的调查处理，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_14effadbe613_25 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "阻挠、干涉依法对学生伤害事故进行的调查处理", .ban⟩
theorem rule_14effadbe613_25 (e : Evidence) :
    review check_14effadbe613_25 e = outcome check_14effadbe613_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_14effadbe613_25.context = .yes ∧ e.party check_14effadbe613_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14effadbe613_25.action = .yes ∧ qualification check_14effadbe613_25 e = .yes :=
  review_iff check_14effadbe613_25 e
example : tests check_14effadbe613_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第十八条（节选）　风景区内的林木，应当进行抚育管理，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5b45b057b67_18 : Rule :=
  ⟨"风景区内的林木，", "本分句依上下文确定的适用主体", "", "进行抚育管理", .duty⟩
theorem rule_e5b45b057b67_18 (e : Evidence) :
    review check_e5b45b057b67_18 e = outcome check_e5b45b057b67_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5b45b057b67_18.context = .yes ∧ e.party check_e5b45b057b67_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5b45b057b67_18.action = .yes ∧ qualification check_e5b45b057b67_18 e = .yes :=
  review_iff check_e5b45b057b67_18 e
example : tests check_e5b45b057b67_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三十八条（节选）　禁止利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eb2e8e50a99c_38 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_eb2e8e50a99c_38 (e : Evidence) :
    review check_eb2e8e50a99c_38 e = outcome check_eb2e8e50a99c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb2e8e50a99c_38.context = .yes ∧ e.party check_eb2e8e50a99c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb2e8e50a99c_38.action = .yes ∧ qualification check_eb2e8e50a99c_38 e = .yes :=
  review_iff check_eb2e8e50a99c_38 e
example : tests check_eb2e8e50a99c_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第三十三条（节选）　专门委员会会议主要讨论年度工作计划，拟定议案，提出报告，研究执法检查活动，听取汇报，以及讨论必须由专门委员会会议决定的有关事项。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2fabd448f96_33 : Rule :=
  ⟨"专门委员会会议主要讨论年度工作计划，拟定议案，提出报告，研究执法检查活动，听取汇报，以及讨论", "本分句依上下文确定的适用主体", "", "由专门委员会会议决定的有关事项", .duty⟩
theorem rule_e2fabd448f96_33 (e : Evidence) :
    review check_e2fabd448f96_33 e = outcome check_e2fabd448f96_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2fabd448f96_33.context = .yes ∧ e.party check_e2fabd448f96_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2fabd448f96_33.action = .yes ∧ qualification check_e2fabd448f96_33 e = .yes :=
  review_iff check_e2fabd448f96_33 e
example : tests check_e2fabd448f96_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三条（节选）　示范区建设应当践行新发展理念，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_49cd1e9671ef_3 : Rule :=
  ⟨"本条适用范围与共同条件", "示范区建设", "", "践行新发展理念", .duty⟩
theorem rule_49cd1e9671ef_3 (e : Evidence) :
    review check_49cd1e9671ef_3 e = outcome check_49cd1e9671ef_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_49cd1e9671ef_3.context = .yes ∧ e.party check_49cd1e9671ef_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49cd1e9671ef_3.action = .yes ∧ qualification check_49cd1e9671ef_3 e = .yes :=
  review_iff check_49cd1e9671ef_3 e
example : tests check_49cd1e9671ef_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第二十五条（节选）　未经法定程序，任何单位和个人不得擅自改变养老服务设施的用途。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56e31841522b_25 : Rule :=
  ⟨"未经法定程序", "任何单位和个人", "", "擅自改变养老服务设施的用途", .ban⟩
theorem rule_56e31841522b_25 (e : Evidence) :
    review check_56e31841522b_25 e = outcome check_56e31841522b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e31841522b_25.context = .yes ∧ e.party check_56e31841522b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e31841522b_25.action = .yes ∧ qualification check_56e31841522b_25 e = .yes :=
  review_iff check_56e31841522b_25 e
example : tests check_56e31841522b_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十一条（节选）　危险货物运输船舶的清舱、洗舱及清洗装运容器产生的污物、污水应当分类集中收集处理，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7881c7da7e2e_11 : Rule :=
  ⟨"危险货物运输船舶的清舱、洗舱及清洗装运容器产生的污物、污水", "本分句依上下文确定的适用主体", "", "分类集中收集处理", .duty⟩
theorem rule_7881c7da7e2e_11 (e : Evidence) :
    review check_7881c7da7e2e_11 e = outcome check_7881c7da7e2e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7881c7da7e2e_11.context = .yes ∧ e.party check_7881c7da7e2e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7881c7da7e2e_11.action = .yes ∧ qualification check_7881c7da7e2e_11 e = .yes :=
  review_iff check_7881c7da7e2e_11 e
example : tests check_7881c7da7e2e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第十八条（节选）　必要时，县级以上地方人民政府可以作出封锁决定，并采取扑杀、销毁等措施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1328765c49c7_18 : Rule :=
  ⟨"必要时", "县级以上地方人民政府", "", "作出封锁决定，并采取扑杀、销毁等措施", .choice⟩
theorem rule_1328765c49c7_18 (e : Evidence) :
    review check_1328765c49c7_18 e = outcome check_1328765c49c7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1328765c49c7_18.context = .yes ∧ e.party check_1328765c49c7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1328765c49c7_18.action = .yes ∧ qualification check_1328765c49c7_18 e = .yes :=
  review_iff check_1328765c49c7_18 e
example : tests check_1328765c49c7_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第二十六条（节选）　不予受理的，应当说明理由。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1328765c49c7_26 : Rule :=
  ⟨"不予受理的，", "本分句依上下文确定的适用主体", "", "说明理由", .duty⟩
theorem rule_1328765c49c7_26 (e : Evidence) :
    review check_1328765c49c7_26 e = outcome check_1328765c49c7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1328765c49c7_26.context = .yes ∧ e.party check_1328765c49c7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1328765c49c7_26.action = .yes ∧ qualification check_1328765c49c7_26 e = .yes :=
  review_iff check_1328765c49c7_26 e
example : tests check_1328765c49c7_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十三条（节选）　人大常委会会议审议人事任免案时，如果对被提请任免人员提出不同意见且争议较大的，或者发现被提请任命人员有足以影响其任职问题的，由主任会议提出，经人大常委会会议同意，可以暂不交付表决。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b945cfbd49e3_23 : Rule :=
  ⟨"人大常委会会议审议人事任免案时，如果对被提请任免人员提出不同意见且争议较大的，或者发现被提请任命人员有足以影响其任职问题的，由主任会议提出，经人大常委会会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决", .choice⟩
theorem rule_b945cfbd49e3_23 (e : Evidence) :
    review check_b945cfbd49e3_23 e = outcome check_b945cfbd49e3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b945cfbd49e3_23.context = .yes ∧ e.party check_b945cfbd49e3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b945cfbd49e3_23.action = .yes ∧ qualification check_b945cfbd49e3_23 e = .yes :=
  review_iff check_b945cfbd49e3_23 e
example : tests check_b945cfbd49e3_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第三十六条（节选）　对存在地下水污染的，应当责令相关单位采取管控措施，阻止污染扩散，并对造成的地下水污染进行治理和修复。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3aa230e66e8c_36 : Rule :=
  ⟨"对存在地下水污染的，", "本分句依上下文确定的适用主体", "", "责令相关单位采取管控措施，阻止污染扩散，并对造成的地下水污染进行治理和修复", .duty⟩
theorem rule_3aa230e66e8c_36 (e : Evidence) :
    review check_3aa230e66e8c_36 e = outcome check_3aa230e66e8c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3aa230e66e8c_36.context = .yes ∧ e.party check_3aa230e66e8c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3aa230e66e8c_36.action = .yes ∧ qualification check_3aa230e66e8c_36 e = .yes :=
  review_iff check_3aa230e66e8c_36 e
example : tests check_3aa230e66e8c_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五十一条（节选）　拆除房屋或者其他建（构）筑物时应当设置围挡，采取持续加压喷淋等措施，抑制扬尘产生。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_30fd59594ff7_51 : Rule :=
  ⟨"拆除房屋或者其他建（构）筑物时", "本分句依上下文确定的适用主体", "", "设置围挡，采取持续加压喷淋等措施，抑制扬尘产生", .duty⟩
theorem rule_30fd59594ff7_51 (e : Evidence) :
    review check_30fd59594ff7_51 e = outcome check_30fd59594ff7_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_30fd59594ff7_51.context = .yes ∧ e.party check_30fd59594ff7_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30fd59594ff7_51.action = .yes ∧ qualification check_30fd59594ff7_51 e = .yes :=
  review_iff check_30fd59594ff7_51 e
example : tests check_30fd59594ff7_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十三条（节选）　直接或者间接向水体排放污染物，不得超过国家和地方规定的水污染物排放标准，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5c26ac4078e_23 : Rule :=
  ⟨"直接或者间接向水体排放污染物，", "本分句依上下文确定的适用主体", "", "超过国家和地方规定的水污染物排放标准", .ban⟩
theorem rule_f5c26ac4078e_23 (e : Evidence) :
    review check_f5c26ac4078e_23 e = outcome check_f5c26ac4078e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c26ac4078e_23.context = .yes ∧ e.party check_f5c26ac4078e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c26ac4078e_23.action = .yes ∧ qualification check_f5c26ac4078e_23 e = .yes :=
  review_iff check_f5c26ac4078e_23 e
example : tests check_f5c26ac4078e_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十五条（节选）　归侨、侨眷依法继承或者接受境外亲友的遗产、遗赠或者赠与，以及处分其境外财产，有关部门应当根据当事人的申请给予协助。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b8f62231854_15 : Rule :=
  ⟨"归侨、侨眷依法继承或者接受境外亲友的遗产、遗赠或者赠与，以及处分其境外财产", "有关部门", "", "根据当事人的申请给予协助", .duty⟩
theorem rule_1b8f62231854_15 (e : Evidence) :
    review check_1b8f62231854_15 e = outcome check_1b8f62231854_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b8f62231854_15.context = .yes ∧ e.party check_1b8f62231854_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b8f62231854_15.action = .yes ∧ qualification check_1b8f62231854_15 e = .yes :=
  review_iff check_1b8f62231854_15 e
example : tests check_1b8f62231854_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第十七条（节选）　禁止非医学需要的胎儿性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74545fd0383b_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_74545fd0383b_17 (e : Evidence) :
    review check_74545fd0383b_17 e = outcome check_74545fd0383b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_74545fd0383b_17.context = .yes ∧ e.party check_74545fd0383b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74545fd0383b_17.action = .yes ∧ qualification check_74545fd0383b_17 e = .yes :=
  review_iff check_74545fd0383b_17 e
example : tests check_74545fd0383b_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第四十三条（节选）　用人单位招用人员，除国家规定的不适合妇女的工种或者岗位外，不得以性别为由拒绝录用妇女或者提高对妇女的录用标准；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_496d2491ef89_43 : Rule :=
  ⟨"用人单位招用人员，除国家规定的不适合妇女的工种或者岗位外，", "本分句依上下文确定的适用主体", "", "以性别为由拒绝录用妇女或者提高对妇女的录用标准", .ban⟩
theorem rule_496d2491ef89_43 (e : Evidence) :
    review check_496d2491ef89_43 e = outcome check_496d2491ef89_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_496d2491ef89_43.context = .yes ∧ e.party check_496d2491ef89_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_496d2491ef89_43.action = .yes ∧ qualification check_496d2491ef89_43 e = .yes :=
  review_iff check_496d2491ef89_43 e
example : tests check_496d2491ef89_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第十三条（节选）　劳动法律监督组织成员应当奉公守法、清正廉洁，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9ceba6c05c3d_13 : Rule :=
  ⟨"劳动法律监督组织成员", "本分句依上下文确定的适用主体", "", "奉公守法、清正廉洁", .duty⟩
theorem rule_9ceba6c05c3d_13 (e : Evidence) :
    review check_9ceba6c05c3d_13 e = outcome check_9ceba6c05c3d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ceba6c05c3d_13.context = .yes ∧ e.party check_9ceba6c05c3d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ceba6c05c3d_13.action = .yes ∧ qualification check_9ceba6c05c3d_13 e = .yes :=
  review_iff check_9ceba6c05c3d_13 e
example : tests check_9ceba6c05c3d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第六条（节选）　对本行政区域内的普通高等学校、技工院校，可以直接分配征兵任务；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_53d5586fa099_6 : Rule :=
  ⟨"对本行政区域内的普通高等学校、技工院校，", "本分句依上下文确定的适用主体", "", "直接分配征兵任务", .choice⟩
theorem rule_53d5586fa099_6 (e : Evidence) :
    review check_53d5586fa099_6 e = outcome check_53d5586fa099_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_53d5586fa099_6.context = .yes ∧ e.party check_53d5586fa099_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53d5586fa099_6.action = .yes ∧ qualification check_53d5586fa099_6 e = .yes :=
  review_iff check_53d5586fa099_6 e
example : tests check_53d5586fa099_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第二十三条（节选）　车辆通过收费站时应当按照交通标志和有关规定减速行驶，主动交纳车辆通行费。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1fe930c4113d_23 : Rule :=
  ⟨"车辆通过收费站时", "本分句依上下文确定的适用主体", "", "按照交通标志和有关规定减速行驶，主动交纳车辆通行费", .duty⟩
theorem rule_1fe930c4113d_23 (e : Evidence) :
    review check_1fe930c4113d_23 e = outcome check_1fe930c4113d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe930c4113d_23.context = .yes ∧ e.party check_1fe930c4113d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe930c4113d_23.action = .yes ∧ qualification check_1fe930c4113d_23 e = .yes :=
  review_iff check_1fe930c4113d_23 e
example : tests check_1fe930c4113d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第十七条（节选）　销售应当取得型号核准的无线电发射设备，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2af60b177f9_17 : Rule :=
  ⟨"销售", "本分句依上下文确定的适用主体", "", "取得型号核准的无线电发射设备", .duty⟩
theorem rule_e2af60b177f9_17 (e : Evidence) :
    review check_e2af60b177f9_17 e = outcome check_e2af60b177f9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2af60b177f9_17.context = .yes ∧ e.party check_e2af60b177f9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2af60b177f9_17.action = .yes ∧ qualification check_e2af60b177f9_17 e = .yes :=
  review_iff check_e2af60b177f9_17 e
example : tests check_e2af60b177f9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第四十六条（节选）　发展改革（能源）、工业和信息化、公安、生态环境、住房城乡建设、交通运输、水利、农业农村、市场监督管理等有关部门，应当将排放检验检测机构、汽车排放性能维护（维修）站、机动车生产企业、机动车营运企业、施工单位、运输企业、非道路移动机械的使用单位的相关违法失信行为以及行政处罚结果，纳入信用信息共享平台、国家企业信用信息公示系统，依法实施失信惩戒。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8efdf5b0b9d4_46 : Rule :=
  ⟨"发展改革（能源）、工业和信息化、公安、生态环境、住房城乡建设、交通运输、水利、农业农村、市场监督管理等有关部门，", "本分句依上下文确定的适用主体", "", "将排放检验检测机构、汽车排放性能维护（维修）站、机动车生产企业、机动车营运企业、施工单位、运输企业、非道路移动机械的使用单位的相关违法失信行为以及行政处罚结果，纳入信用信息共享平台、国家企业信用信息公示系统，依法实施失信惩戒", .duty⟩
theorem rule_8efdf5b0b9d4_46 (e : Evidence) :
    review check_8efdf5b0b9d4_46 e = outcome check_8efdf5b0b9d4_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_8efdf5b0b9d4_46.context = .yes ∧ e.party check_8efdf5b0b9d4_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8efdf5b0b9d4_46.action = .yes ∧ qualification check_8efdf5b0b9d4_46 e = .yes :=
  review_iff check_8efdf5b0b9d4_46 e
example : tests check_8efdf5b0b9d4_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第二十条（节选）　检验检测机构应当诚信经营、公平竞争，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b8e7e3acf88d_20 : Rule :=
  ⟨"本条适用范围与共同条件", "检验检测机构", "", "诚信经营、公平竞争", .duty⟩
theorem rule_b8e7e3acf88d_20 (e : Evidence) :
    review check_b8e7e3acf88d_20 e = outcome check_b8e7e3acf88d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8e7e3acf88d_20.context = .yes ∧ e.party check_b8e7e3acf88d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8e7e3acf88d_20.action = .yes ∧ qualification check_b8e7e3acf88d_20 e = .yes :=
  review_iff check_b8e7e3acf88d_20 e
example : tests check_b8e7e3acf88d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第三十六条（节选）　危险货物港口经营人还应当在其作业场所设置通信、报警装置，并保证其处于适用状态。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cea0c0e1bcaa_36 : Rule :=
  ⟨"危险货物港口经营人还", "本分句依上下文确定的适用主体", "", "在其作业场所设置通信、报警装置，并保证其处于适用状态", .duty⟩
theorem rule_cea0c0e1bcaa_36 (e : Evidence) :
    review check_cea0c0e1bcaa_36 e = outcome check_cea0c0e1bcaa_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_cea0c0e1bcaa_36.context = .yes ∧ e.party check_cea0c0e1bcaa_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cea0c0e1bcaa_36.action = .yes ∧ qualification check_cea0c0e1bcaa_36 e = .yes :=
  review_iff check_cea0c0e1bcaa_36 e
example : tests check_cea0c0e1bcaa_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十六条（节选）　设置保持开启状态的防火门的，应当保证火灾时能自动关闭。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01a9c73ee46d_46 : Rule :=
  ⟨"设置保持开启状态的防火门的，", "本分句依上下文确定的适用主体", "", "保证火灾时能自动关闭", .duty⟩
theorem rule_01a9c73ee46d_46 (e : Evidence) :
    review check_01a9c73ee46d_46 e = outcome check_01a9c73ee46d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_46.context = .yes ∧ e.party check_01a9c73ee46d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_46.action = .yes ∧ qualification check_01a9c73ee46d_46 e = .yes :=
  review_iff check_01a9c73ee46d_46 e
example : tests check_01a9c73ee46d_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第九十三条（节选）　符合消防安全重点单位界定标准的个体工商户，应当依法履行消防安全重点单位的消防安全职责，承担单位法律责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01a9c73ee46d_93 : Rule :=
  ⟨"符合消防安全重点单位界定标准的个体工商户，", "本分句依上下文确定的适用主体", "", "依法履行消防安全重点单位的消防安全职责，承担单位法律责任", .duty⟩
theorem rule_01a9c73ee46d_93 (e : Evidence) :
    review check_01a9c73ee46d_93 e = outcome check_01a9c73ee46d_93.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_93.context = .yes ∧ e.party check_01a9c73ee46d_93.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_93.action = .yes ∧ qualification check_01a9c73ee46d_93 e = .yes :=
  review_iff check_01a9c73ee46d_93 e
example : tests check_01a9c73ee46d_93 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十二条（节选）　禁止通过暗管、渗井、渗坑、灌注、裂隙、溶洞、雨水排放口、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_494db03361b4_52 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、雨水排放口、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物", .ban⟩
theorem rule_494db03361b4_52 (e : Evidence) :
    review check_494db03361b4_52 e = outcome check_494db03361b4_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_494db03361b4_52.context = .yes ∧ e.party check_494db03361b4_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_494db03361b4_52.action = .yes ∧ qualification check_494db03361b4_52 e = .yes :=
  review_iff check_494db03361b4_52 e
example : tests check_494db03361b4_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第十三条（节选）　管道分质供水单位应当根据水质情况和制水量及时更换过滤、吸附等水处理材料。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9ee561c83228_13 : Rule :=
  ⟨"本条适用范围与共同条件", "管道分质供水单位", "", "根据水质情况和制水量及时更换过滤、吸附等水处理材料", .duty⟩
theorem rule_9ee561c83228_13 (e : Evidence) :
    review check_9ee561c83228_13 e = outcome check_9ee561c83228_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ee561c83228_13.context = .yes ∧ e.party check_9ee561c83228_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ee561c83228_13.action = .yes ∧ qualification check_9ee561c83228_13 e = .yes :=
  review_iff check_9ee561c83228_13 e
example : tests check_9ee561c83228_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第三十三条（节选）　人民法院应当深入推进知识产权民事、刑事、行政案件“三合一”审判机制改革，促进知识产权案件审判繁简分流，建立健全网上诉讼服务机制，提供网上诉讼指引、诉讼辅助、纠纷解决等服务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_62f02681b3e1_33 : Rule :=
  ⟨"本条适用范围与共同条件", "人民法院", "", "深入推进知识产权民事、刑事、行政案件“三合一”审判机制改革，促进知识产权案件审判繁简分流，建立健全网上诉讼服务机制，提供网上诉讼指引、诉讼辅助、纠纷解决等服务", .duty⟩
theorem rule_62f02681b3e1_33 (e : Evidence) :
    review check_62f02681b3e1_33 e = outcome check_62f02681b3e1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_62f02681b3e1_33.context = .yes ∧ e.party check_62f02681b3e1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62f02681b3e1_33.action = .yes ∧ qualification check_62f02681b3e1_33 e = .yes :=
  review_iff check_62f02681b3e1_33 e
example : tests check_62f02681b3e1_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第二条（节选）　必须动员和组织全社会的力量，运用政治的、法律的、行政的、经济的、文化的和教育的等多种手段，整顿治理社会治安，从根本上预防和减少违法犯罪，保障社会稳定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_04dab6aed38c_2 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "动员和组织全社会的力量，运用政治的、法律的、行政的、经济的、文化的和教育的等多种手段，整顿治理社会治安，从根本上预防和减少违法犯罪，保障社会稳定", .duty⟩
theorem rule_04dab6aed38c_2 (e : Evidence) :
    review check_04dab6aed38c_2 e = outcome check_04dab6aed38c_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_04dab6aed38c_2.context = .yes ∧ e.party check_04dab6aed38c_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04dab6aed38c_2.action = .yes ∧ qualification check_04dab6aed38c_2 e = .yes :=
  review_iff check_04dab6aed38c_2 e
example : tests check_04dab6aed38c_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第二十条（节选）　对利用财政性资金设立的科学技术研究开发机构、高等学校接受企业、其他组织委托项目形成的职务科技成果，合同双方可以自主约定成果归属、使用和收益分配等事项；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ee820d50066_20 : Rule :=
  ⟨"对利用财政性资金设立的科学技术研究开发机构、高等学校接受企业、其他组织委托项目形成的职务科技成果，合同双方", "本分句依上下文确定的适用主体", "", "自主约定成果归属、使用和收益分配等事项", .choice⟩
theorem rule_1ee820d50066_20 (e : Evidence) :
    review check_1ee820d50066_20 e = outcome check_1ee820d50066_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee820d50066_20.context = .yes ∧ e.party check_1ee820d50066_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee820d50066_20.action = .yes ∧ qualification check_1ee820d50066_20 e = .yes :=
  review_iff check_1ee820d50066_20 e
example : tests check_1ee820d50066_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第二十二条（节选）　引用其他机构或者部门资料的，应当注明资料来源。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2af5621c42d_22 : Rule :=
  ⟨"引用其他机构或者部门资料的，", "本分句依上下文确定的适用主体", "", "注明资料来源", .duty⟩
theorem rule_b2af5621c42d_22 (e : Evidence) :
    review check_b2af5621c42d_22 e = outcome check_b2af5621c42d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2af5621c42d_22.context = .yes ∧ e.party check_b2af5621c42d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2af5621c42d_22.action = .yes ∧ qualification check_b2af5621c42d_22 e = .yes :=
  review_iff check_b2af5621c42d_22 e
example : tests check_b2af5621c42d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第二十四条（节选）　引用其他组织、个人或者机构资料的，应当注明资料来源。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2af5621c42d_24 : Rule :=
  ⟨"引用其他组织、个人或者机构资料的，", "本分句依上下文确定的适用主体", "", "注明资料来源", .duty⟩
theorem rule_b2af5621c42d_24 (e : Evidence) :
    review check_b2af5621c42d_24 e = outcome check_b2af5621c42d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2af5621c42d_24.context = .yes ∧ e.party check_b2af5621c42d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2af5621c42d_24.action = .yes ∧ qualification check_b2af5621c42d_24 e = .yes :=
  review_iff check_b2af5621c42d_24 e
example : tests check_b2af5621c42d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第五十九条（节选）　依照本条例规定受到处罚的单位和个人，主管部门应当将其处罚情况作为不良行为予以记录。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8714c60de370_59 : Rule :=
  ⟨"依照本条例规定受到处罚的单位和个人", "主管部门", "", "将其处罚情况作为不良行为予以记录", .duty⟩
theorem rule_8714c60de370_59 (e : Evidence) :
    review check_8714c60de370_59 e = outcome check_8714c60de370_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_8714c60de370_59.context = .yes ∧ e.party check_8714c60de370_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8714c60de370_59.action = .yes ∧ qualification check_8714c60de370_59 e = .yes :=
  review_iff check_8714c60de370_59 e
example : tests check_8714c60de370_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十五条（节选）　健全行政执法和刑事司法衔接机制，行政处罚实施机关与监察机关、公安机关、检察机关、审判机关之间应当加强协调配合，建立健全信息共享、案情通报、案件移送等制度，加强证据材料移交、接收衔接，及时通报案件处理信息。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9058c6e11002_85 : Rule :=
  ⟨"健全行政执法和刑事司法衔接机制，行政处罚实施机关与监察机关、公安机关、检察机关、审判机关之间", "本分句依上下文确定的适用主体", "", "加强协调配合，建立健全信息共享、案情通报、案件移送等制度，加强证据材料移交、接收衔接，及时通报案件处理信息", .duty⟩
theorem rule_9058c6e11002_85 (e : Evidence) :
    review check_9058c6e11002_85 e = outcome check_9058c6e11002_85.mode true ↔ e.sameEvent = true ∧
    e.applies check_9058c6e11002_85.context = .yes ∧ e.party check_9058c6e11002_85.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9058c6e11002_85.action = .yes ∧ qualification check_9058c6e11002_85 e = .yes :=
  review_iff check_9058c6e11002_85 e
example : tests check_9058c6e11002_85 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第十一条（节选）　发现异常情况的，应当立即采取措施，并在一小时内向生态环境主管部门报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2882868ba6d_11 : Rule :=
  ⟨"发现异常情况的，", "本分句依上下文确定的适用主体", "", "立即采取措施，并在一小时内向生态环境主管部门报告", .duty⟩
theorem rule_b2882868ba6d_11 (e : Evidence) :
    review check_b2882868ba6d_11 e = outcome check_b2882868ba6d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_11.context = .yes ∧ e.party check_b2882868ba6d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_11.action = .yes ∧ qualification check_b2882868ba6d_11 e = .yes :=
  review_iff check_b2882868ba6d_11 e
example : tests check_b2882868ba6d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第二十三条（节选）　发现设备异常，可能造成超剂量照射的，应当立即停止使用，并报告所在地生态环境主管部门和卫生健康主管部门。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2882868ba6d_23 : Rule :=
  ⟨"发现设备异常，可能造成超剂量照射的，", "本分句依上下文确定的适用主体", "", "立即停止使用，并报告所在地生态环境主管部门和卫生健康主管部门", .duty⟩
theorem rule_b2882868ba6d_23 (e : Evidence) :
    review check_b2882868ba6d_23 e = outcome check_b2882868ba6d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_23.context = .yes ∧ e.party check_b2882868ba6d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_23.action = .yes ∧ qualification check_b2882868ba6d_23 e = .yes :=
  review_iff check_b2882868ba6d_23 e
example : tests check_b2882868ba6d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第二十四条（节选）　发现监测结果异常的，不得入炉冶炼，并立即报告所在地设区的市生态环境主管部门。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2882868ba6d_24 : Rule :=
  ⟨"发现监测结果异常的，", "本分句依上下文确定的适用主体", "", "入炉冶炼，并立即报告所在地设区的市生态环境主管部门", .ban⟩
theorem rule_b2882868ba6d_24 (e : Evidence) :
    review check_b2882868ba6d_24 e = outcome check_b2882868ba6d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_24.context = .yes ∧ e.party check_b2882868ba6d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_24.action = .yes ∧ qualification check_b2882868ba6d_24 e = .yes :=
  review_iff check_b2882868ba6d_24 e
example : tests check_b2882868ba6d_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第五十四条（节选）　确需向城市运送农副产品的拖拉机和经城区过境的其他农业机械，应当按照公安机关交通管理部门指定的路线、时间行驶。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ea992f929534_54 : Rule :=
  ⟨"确需向城市运送农副产品的拖拉机和经城区过境的其他农业机械，", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门指定的路线、时间行驶", .duty⟩
theorem rule_ea992f929534_54 (e : Evidence) :
    review check_ea992f929534_54 e = outcome check_ea992f929534_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea992f929534_54.context = .yes ∧ e.party check_ea992f929534_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea992f929534_54.action = .yes ∧ qualification check_ea992f929534_54 e = .yes :=
  review_iff check_ea992f929534_54 e
example : tests check_ea992f929534_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十八条（节选）　禁止出售、购买、利用国家重点保护野生动物及其制品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb938474e9d3_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "出售、购买、利用国家重点保护野生动物及其制品", .ban⟩
theorem rule_cb938474e9d3_28 (e : Evidence) :
    review check_cb938474e9d3_28 e = outcome check_cb938474e9d3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb938474e9d3_28.context = .yes ∧ e.party check_cb938474e9d3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb938474e9d3_28.action = .yes ∧ qualification check_cb938474e9d3_28 e = .yes :=
  review_iff check_cb938474e9d3_28 e
example : tests check_cb938474e9d3_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第四十五条（节选）　水行政主管部门在实施本条例规定的罚款处罚时，应当使用省财政部门统一印制的收据，罚款上缴国库。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3744af96fb70_45 : Rule :=
  ⟨"水行政主管部门在实施本条例规定的罚款处罚时，", "本分句依上下文确定的适用主体", "", "使用省财政部门统一印制的收据，罚款上缴国库", .duty⟩
theorem rule_3744af96fb70_45 (e : Evidence) :
    review check_3744af96fb70_45 e = outcome check_3744af96fb70_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_3744af96fb70_45.context = .yes ∧ e.party check_3744af96fb70_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3744af96fb70_45.action = .yes ∧ qualification check_3744af96fb70_45 e = .yes :=
  review_iff check_3744af96fb70_45 e
example : tests check_3744af96fb70_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第三十条（节选）　公安机关、人民检察院、人民法院办理未成年人刑事案件，应当根据未成年人的身心特点，结合其平常表现、家庭情况、犯罪原因、悔罪态度等开展矫治教育与身心修复，预防未成年人重新犯罪。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e484e80ff537_30 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人刑事案件，", "本分句依上下文确定的适用主体", "", "根据未成年人的身心特点，结合其平常表现、家庭情况、犯罪原因、悔罪态度等开展矫治教育与身心修复，预防未成年人重新犯罪", .duty⟩
theorem rule_e484e80ff537_30 (e : Evidence) :
    review check_e484e80ff537_30 e = outcome check_e484e80ff537_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e484e80ff537_30.context = .yes ∧ e.party check_e484e80ff537_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e484e80ff537_30.action = .yes ∧ qualification check_e484e80ff537_30 e = .yes :=
  review_iff check_e484e80ff537_30 e
example : tests check_e484e80ff537_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十五条（节选）　其他车辆除因故障、事故等紧急情况和交通信号允许临时通行外，禁止在应急车道内违法行驶、停靠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c88e4faede7c_35 : Rule :=
  ⟨"其他车辆除因故障、事故等紧急情况和交通信号允许临时通行外，", "本分句依上下文确定的适用主体", "", "在应急车道内违法行驶、停靠", .ban⟩
theorem rule_c88e4faede7c_35 (e : Evidence) :
    review check_c88e4faede7c_35 e = outcome check_c88e4faede7c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c88e4faede7c_35.context = .yes ∧ e.party check_c88e4faede7c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c88e4faede7c_35.action = .yes ∧ qualification check_c88e4faede7c_35 e = .yes :=
  review_iff check_c88e4faede7c_35 e
example : tests check_c88e4faede7c_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
