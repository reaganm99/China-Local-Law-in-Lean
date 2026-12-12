import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第八条（节选）　专门委员会和常务委员会工作机构进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_1085f4ddfce7_8 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_1085f4ddfce7_8 (e : Evidence) :
    review check_1085f4ddfce7_8 e = .met ↔ fulfilled check_1085f4ddfce7_8 e :=
  met_iff check_1085f4ddfce7_8 e
example : tests check_1085f4ddfce7_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1085f4ddfce7_9 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1085f4ddfce7_9 (e : Evidence) :
    review check_1085f4ddfce7_9 e = .met ↔ fulfilled check_1085f4ddfce7_9 e :=
  met_iff check_1085f4ddfce7_9 e
example : tests check_1085f4ddfce7_9 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第十九条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的人大代表列席会议。
邀请职责核对
-/
def check_1085f4ddfce7_19 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的人大代表列席会议"⟩
theorem rule_1085f4ddfce7_19 (e : Evidence) :
    review check_1085f4ddfce7_19 e = .met ↔ fulfilled check_1085f4ddfce7_19 e :=
  met_iff check_1085f4ddfce7_19 e
example : tests check_1085f4ddfce7_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第二十二条（节选）　市人民代表大会常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1085f4ddfce7_22 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1085f4ddfce7_22 (e : Evidence) :
    review check_1085f4ddfce7_22 e = .met ↔ fulfilled check_1085f4ddfce7_22 e :=
  met_iff check_1085f4ddfce7_22 e
example : tests check_1085f4ddfce7_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第四条（节选）　市、县（市、区）人民政府应当加大财政投入和资金补贴力度，
加强工作力度核对
-/
def check_d9b303518fd9_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "财政投入和资金补贴力度"⟩
theorem rule_d9b303518fd9_4 (e : Evidence) :
    review check_d9b303518fd9_4 e = .met ↔ fulfilled check_d9b303518fd9_4 e :=
  met_iff check_d9b303518fd9_4 e
example : tests check_d9b303518fd9_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会和新闻媒体应当加强历史文化名城保护的宣传教育，
加强工作力度核对
-/
def check_691de0cbc7a1_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会和新闻媒体", .strengthen, "加强", "历史文化名城保护的宣传教育"⟩
theorem rule_691de0cbc7a1_6 (e : Evidence) :
    review check_691de0cbc7a1_6 e = .met ↔ fulfilled check_691de0cbc7a1_6 e :=
  met_iff check_691de0cbc7a1_6 e
example : tests check_691de0cbc7a1_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第六条（节选）　城市管理、教育、文化、新闻、卫生计生等部门以及机场、车站、体育馆等公共场所的管理单位，应当加强市容环境卫生法律法规的宣传教育，
加强工作力度核对
-/
def check_756c57fa6d76_6 : Rule := ⟨"城市管理、教育、文化、新闻、卫生计生等部门以及机场、车站、体育馆等公共场所的管理单位，", .strengthen, "加强", "市容环境卫生法律法规的宣传教育"⟩
theorem rule_756c57fa6d76_6 (e : Evidence) :
    review check_756c57fa6d76_6 e = .met ↔ fulfilled check_756c57fa6d76_6 e :=
  met_iff check_756c57fa6d76_6 e
example : tests check_756c57fa6d76_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文节选
第六条（节选）　县（市、区）人民政府、乡（镇）人民政府、街道办事处应当指导村、社区制订村规民约、居民公约，
指导职责核对
-/
def check_59f11169e48f_6 : Rule := ⟨"县（市、区）人民政府、乡（镇）人民政府、街道办事处", .assistance, "指导", "村、社区制订村规民约、居民公约"⟩
theorem rule_59f11169e48f_6 (e : Evidence) :
    review check_59f11169e48f_6 e = .met ↔ fulfilled check_59f11169e48f_6 e :=
  met_iff check_59f11169e48f_6 e
example : tests check_59f11169e48f_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市慈善促进若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc
原文节选
第四条（节选）　市、县（市、区）人民政府及其有关部门、企事业单位、慈善组织等应当加强慈善宣传，
加强工作力度核对
-/
def check_972c0a77ac30_4 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、企事业单位、慈善组织等", .strengthen, "加强", "慈善宣传"⟩
theorem rule_972c0a77ac30_4 (e : Evidence) :
    review check_972c0a77ac30_4 e = .met ↔ fulfilled check_972c0a77ac30_4 e :=
  met_iff check_972c0a77ac30_4 e
example : tests check_972c0a77ac30_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第十八条（节选）　设施管理单位应当加强日常检查、维护，
加强工作力度核对
-/
def check_5c08062ae83b_18 : Rule := ⟨"设施管理单位", .strengthen, "加强", "日常检查、维护"⟩
theorem rule_5c08062ae83b_18 (e : Evidence) :
    review check_5c08062ae83b_18 e = .met ↔ fulfilled check_5c08062ae83b_18 e :=
  met_iff check_5c08062ae83b_18 e
example : tests check_5c08062ae83b_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第十七条（节选）　在机动车停车供需紧张的区域，县（市、区）人民政府、乡（镇）人民政府和街道办事处应当协调权属单位、个人利用待建土地、空闲场地、边角空地设置临时公共停车设施。
协调职责核对
-/
def check_6354d1eb0403_17 : Rule := ⟨"在机动车停车供需紧张的区域，县（市、区）人民政府、乡（镇）人民政府和街道办事处", .coordination, "协调", "权属单位、个人利用待建土地、空闲场地、边角空地设置临时公共停车设施"⟩
theorem rule_6354d1eb0403_17 (e : Evidence) :
    review check_6354d1eb0403_17 e = .met ↔ fulfilled check_6354d1eb0403_17 e :=
  met_iff check_6354d1eb0403_17 e
example : tests check_6354d1eb0403_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第二十二条（节选）　森林火灾扑灭后，乡（镇）人民政府、街道办事处、国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理机构应当组织扑救人员对火灾现场进行全面检查，
组织职责核对
-/
def check_87b13c36a89b_22 : Rule := ⟨"森林火灾扑灭后，乡（镇）人民政府、街道办事处、国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理机构", .coordination, "组织", "扑救人员对火灾现场进行全面检查"⟩
theorem rule_87b13c36a89b_22 (e : Evidence) :
    review check_87b13c36a89b_22 e = .met ↔ fulfilled check_87b13c36a89b_22 e :=
  met_iff check_87b13c36a89b_22 e
example : tests check_87b13c36a89b_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第四条（节选）　街道办事处应当配合违法建设的防控与查处，
配合职责核对
-/
def check_bb257f50462f_4 : Rule := ⟨"街道办事处", .assistance, "配合", "违法建设的防控与查处"⟩
theorem rule_bb257f50462f_4 (e : Evidence) :
    review check_bb257f50462f_4 e = .met ↔ fulfilled check_bb257f50462f_4 e :=
  met_iff check_bb257f50462f_4 e
example : tests check_bb257f50462f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
