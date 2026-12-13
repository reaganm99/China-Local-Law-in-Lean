import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第二十条（节选）　专利行政部门或者人民法院作出认定侵权成立并责令侵权人立即停止侵权行为的行政裁决或者判决生效后，同一侵权人再次就同一专利权实施相同类型侵权行为，专利权人或者利害关系人请求裁决的，专利行政部门可以直接作出责令立即停止侵权行为的行政裁决，并依据职权处理。
条件与规范方向核对
-/
def check_e0c05f06098e_20 : Rule :=
  ⟨"专利行政部门或者人民法院作出认定侵权成立并责令侵权人立即停止侵权行为的行政裁决或者判决生效后，同一侵权人再次就同一专利权实施相同类型侵权行为，专利权人或者利害关系人请求裁决", .condition, "专利行政部门", .option, "直接作出责令立即停止侵权行为的行政裁决，并依据职权处理"⟩
theorem rule_e0c05f06098e_20 (e : Evidence) :
    (review check_e0c05f06098e_20 e = .missing ∨ review check_e0c05f06098e_20 e = .prohibited) ↔
    conflict check_e0c05f06098e_20 e := conflict_iff check_e0c05f06098e_20 e
example : tests check_e0c05f06098e_20 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十二条（节选）　省人民代表大会常务委员会讨论、决定重大事项前，可以视情况组织省人民代表大会代表、常务委员会组成人员对有关工作进行视察或者专题调研。
事项发生阶段核对
-/
def check_015d39ae1895_12 : Rule :=
  ⟨"省人民代表大会常务委员会讨论、决定重大事项", .before, "", .option, "视情况组织省人民代表大会代表、常务委员会组成人员对有关工作进行视察或者专题调研"⟩
theorem rule_015d39ae1895_12 (e : Evidence) :
    (review check_015d39ae1895_12 e = .missing ∨ review check_015d39ae1895_12 e = .prohibited) ↔
    conflict check_015d39ae1895_12 e := conflict_iff check_015d39ae1895_12 e
example : tests check_015d39ae1895_12 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .permitted, .wrongPhase, .wrongPhase] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六十七条（节选）　代表在每次大会全体会议上发言的，每人可以发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_54d1c01650ec_67 : Rule :=
  ⟨"代表在每次大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_54d1c01650ec_67 (e : Evidence) :
    (review check_54d1c01650ec_67 e = .missing ∨ review check_54d1c01650ec_67 e = .prohibited) ↔
    conflict check_54d1c01650ec_67 e := conflict_iff check_54d1c01650ec_67 e
example : tests check_54d1c01650ec_67 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六十八条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_54d1c01650ec_68 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_54d1c01650ec_68 (e : Evidence) :
    (review check_54d1c01650ec_68 e = .missing ∨ review check_54d1c01650ec_68 e = .prohibited) ↔
    conflict check_54d1c01650ec_68 e := conflict_iff check_54d1c01650ec_68 e
example : tests check_54d1c01650ec_68 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第三十二条（节选）　政府设立的科学技术研究开发机构、高等学校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后，其余部分应当用于研究开发、知识产权管理、人才引进、团队建设、科技成果转移转化等工作。
事项发生阶段核对
-/
def check_e048484a5eee_32 : Rule :=
  ⟨"政府设立的科学技术研究开发机构、高等学校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬", .after, "其余部分", .duty, "用于研究开发、知识产权管理、人才引进、团队建设、科技成果转移转化等工作"⟩
theorem rule_e048484a5eee_32 (e : Evidence) :
    (review check_e048484a5eee_32 e = .missing ∨ review check_e048484a5eee_32 e = .prohibited) ↔
    conflict check_e048484a5eee_32 e := conflict_iff check_e048484a5eee_32 e
example : tests check_e048484a5eee_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第四十二条（节选）　对历史建筑实施原址保护的，建设单位应当事先确定保护措施，报城市、县人民政府保护主管部门会同同级文物主管部门批准。
条件与规范方向核对
-/
def check_0e7762a63ea7_42 : Rule :=
  ⟨"对历史建筑实施原址保护", .condition, "建设单位", .duty, "事先确定保护措施，报城市、县人民政府保护主管部门会同同级文物主管部门批准"⟩
theorem rule_0e7762a63ea7_42 (e : Evidence) :
    (review check_0e7762a63ea7_42 e = .missing ∨ review check_0e7762a63ea7_42 e = .prohibited) ↔
    conflict check_0e7762a63ea7_42 e := conflict_iff check_0e7762a63ea7_42 e
example : tests check_0e7762a63ea7_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第四十三条（节选）　房地产开发企业拒绝维修或者在合理的期限内拖延维修的，买受人可以自行或者委托他人维修。
条件与规范方向核对
-/
def check_7ee3cbba4920_43 : Rule :=
  ⟨"房地产开发企业拒绝维修或者在合理的期限内拖延维修", .condition, "买受人", .option, "自行或者委托他人维修"⟩
theorem rule_7ee3cbba4920_43 (e : Evidence) :
    (review check_7ee3cbba4920_43 e = .missing ∨ review check_7ee3cbba4920_43 e = .prohibited) ↔
    conflict check_7ee3cbba4920_43 e := conflict_iff check_7ee3cbba4920_43 e
example : tests check_7ee3cbba4920_43 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十三条（节选）　报请批准的设区的市的地方性法规，在列入省人民代表大会常务委员会会议议程前，设区的市的人民代表大会常务委员会可以撤回；
事项发生阶段核对
-/
def check_0a3ad8d73c99_63 : Rule :=
  ⟨"报请批准的设区的市的地方性法规，在列入省人民代表大会常务委员会会议议程", .before, "设区的市的人民代表大会常务委员会", .option, "撤回"⟩
theorem rule_0a3ad8d73c99_63 (e : Evidence) :
    (review check_0a3ad8d73c99_63 e = .missing ∨ review check_0a3ad8d73c99_63 e = .prohibited) ↔
    conflict check_0a3ad8d73c99_63 e := conflict_iff check_0a3ad8d73c99_63 e
example : tests check_0a3ad8d73c99_63 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .permitted, .wrongPhase, .wrongPhase] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第四十三条（节选）　可能引发或者已经形成重大金融风险，严重影响金融秩序和金融稳定的，县级以上人民政府地方金融监管机构应当对相关地方金融组织进行重点监控，向利益相关人进行风险提示；
条件与规范方向核对
-/
def check_071ecaa0feff_43 : Rule :=
  ⟨"可能引发或者已经形成重大金融风险，严重影响金融秩序和金融稳定", .condition, "县级以上人民政府地方金融监管机构", .duty, "对相关地方金融组织进行重点监控，向利益相关人进行风险提示"⟩
theorem rule_071ecaa0feff_43 (e : Evidence) :
    (review check_071ecaa0feff_43 e = .missing ∨ review check_071ecaa0feff_43 e = .prohibited) ↔
    conflict check_071ecaa0feff_43 e := conflict_iff check_071ecaa0feff_43 e
example : tests check_071ecaa0feff_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第四十二条（节选）　城市市政公用事业的生产经营单位违反本条例第二十五条第一款规定，擅自停止供水、供气、供热给单位和个人造成损失的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_64e2ab4459f9_42 : Rule :=
  ⟨"城市市政公用事业的生产经营单位违反本条例第二十五条第一款规定，擅自停止供水、供气、供热给单位和个人造成损失", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_64e2ab4459f9_42 (e : Evidence) :
    (review check_64e2ab4459f9_42 e = .missing ∨ review check_64e2ab4459f9_42 e = .prohibited) ↔
    conflict check_64e2ab4459f9_42 e := conflict_iff check_64e2ab4459f9_42 e
example : tests check_64e2ab4459f9_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十一条（节选）　居住区分期建设的，配套幼儿园建设用地应当在首期供地并达到建设条件。
条件与规范方向核对
-/
def check_1aa457435d95_11 : Rule :=
  ⟨"居住区分期建设", .condition, "配套幼儿园建设用地", .duty, "在首期供地并达到建设条件"⟩
theorem rule_1aa457435d95_11 (e : Evidence) :
    (review check_1aa457435d95_11 e = .missing ∨ review check_1aa457435d95_11 e = .prohibited) ↔
    conflict check_1aa457435d95_11 e := conflict_iff check_1aa457435d95_11 e
example : tests check_1aa457435d95_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十条（节选）　单位或者个人为学校提供产品或者服务的，其产品或者服务应当符合国家规定的质量标准、卫生标准和安全要求。
条件与规范方向核对
-/
def check_a9a199b748f7_20 : Rule :=
  ⟨"单位或者个人为学校提供产品或者服务", .condition, "其产品或者服务", .duty, "符合国家规定的质量标准、卫生标准和安全要求"⟩
theorem rule_a9a199b748f7_20 (e : Evidence) :
    (review check_a9a199b748f7_20 e = .missing ∨ review check_a9a199b748f7_20 e = .prohibited) ↔
    conflict check_a9a199b748f7_20 e := conflict_iff check_a9a199b748f7_20 e
example : tests check_a9a199b748f7_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第五十六条（节选）　招用未取得相应工种职业资格证书人员的，应当组织其在上岗前参加专门培训，取得职业资格证书后方可上岗。
条件与规范方向核对
-/
def check_b44000a27e24_56 : Rule :=
  ⟨"招用未取得相应工种职业资格证书人员", .condition, "", .duty, "组织其在上岗前参加专门培训，取得职业资格证书后方可上岗"⟩
theorem rule_b44000a27e24_56 (e : Evidence) :
    (review check_b44000a27e24_56 e = .missing ∨ review check_b44000a27e24_56 e = .prohibited) ↔
    conflict check_b44000a27e24_56 e := conflict_iff check_b44000a27e24_56 e
example : tests check_b44000a27e24_56 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第五十三条（节选）　违反本条例规定，建设单位、建设工程勘察、设计企业和施工图审查机构给他人造成损失的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_a1f0a083c243_53 : Rule :=
  ⟨"违反本条例规定，建设单位、建设工程勘察、设计企业和施工图审查机构给他人造成损失", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_a1f0a083c243_53 (e : Evidence) :
    (review check_a1f0a083c243_53 e = .missing ∨ review check_a1f0a083c243_53 e = .prohibited) ↔
    conflict check_a1f0a083c243_53 e := conflict_iff check_a1f0a083c243_53 e
example : tests check_a1f0a083c243_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十九条（节选）　归侨、侨眷出境处分财产或者接受遗产、遗赠、赠与的，县级以上人民政府负责侨务工作的机构和有关部门可以根据归侨、侨眷的请求提供必要协助。
条件与规范方向核对
-/
def check_91da483a32ec_19 : Rule :=
  ⟨"归侨、侨眷出境处分财产或者接受遗产、遗赠、赠与", .condition, "县级以上人民政府负责侨务工作的机构和有关部门", .option, "根据归侨、侨眷的请求提供必要协助"⟩
theorem rule_91da483a32ec_19 (e : Evidence) :
    (review check_91da483a32ec_19 e = .missing ∨ review check_91da483a32ec_19 e = .prohibited) ↔
    conflict check_91da483a32ec_19 e := conflict_iff check_91da483a32ec_19 e
example : tests check_91da483a32ec_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三十二条（节选）　慈善组织接受捐赠，捐赠人要求签订书面捐赠协议的，慈善组织应当与捐赠人签订书面捐赠协议。
条件与规范方向核对
-/
def check_5f75e283cdf8_32 : Rule :=
  ⟨"慈善组织接受捐赠，捐赠人要求签订书面捐赠协议", .condition, "慈善组织", .duty, "与捐赠人签订书面捐赠协议"⟩
theorem rule_5f75e283cdf8_32 (e : Evidence) :
    (review check_5f75e283cdf8_32 e = .missing ∨ review check_5f75e283cdf8_32 e = .prohibited) ↔
    conflict check_5f75e283cdf8_32 e := conflict_iff check_5f75e283cdf8_32 e
example : tests check_5f75e283cdf8_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第二十四条（节选）　以不正当手段获得不应享有的法律援助的，法律援助机构应当停止对其援助，并责令其支付已实施法律援助过程中的全部费用。
条件与规范方向核对
-/
def check_5df19917c446_24 : Rule :=
  ⟨"以不正当手段获得不应享有的法律援助", .condition, "法律援助机构", .duty, "停止对其援助，并责令其支付已实施法律援助过程中的全部费用"⟩
theorem rule_5df19917c446_24 (e : Evidence) :
    (review check_5df19917c446_24 e = .missing ∨ review check_5df19917c446_24 e = .prohibited) ↔
    conflict check_5df19917c446_24 e := conflict_iff check_5df19917c446_24 e
example : tests check_5df19917c446_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第三十一条（节选）　违反本条例规定给公民、法人或者其他组织造成危害或者经济损失的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_ed99be269c28_31 : Rule :=
  ⟨"违反本条例规定给公民、法人或者其他组织造成危害或者经济损失", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_ed99be269c28_31 (e : Evidence) :
    (review check_ed99be269c28_31 e = .missing ∨ review check_ed99be269c28_31 e = .prohibited) ↔
    conflict check_ed99be269c28_31 e := conflict_iff check_ed99be269c28_31 e
example : tests check_ed99be269c28_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三十四条（节选）　通过互感器窃电的，应当再乘以相应的互感器倍率计算确定。
条件与规范方向核对
-/
def check_eb386d22c9e8_34 : Rule :=
  ⟨"通过互感器窃电", .condition, "", .duty, "再乘以相应的互感器倍率计算确定"⟩
theorem rule_eb386d22c9e8_34 (e : Evidence) :
    (review check_eb386d22c9e8_34 e = .missing ∨ review check_eb386d22c9e8_34 e = .prohibited) ↔
    conflict check_eb386d22c9e8_34 e := conflict_iff check_eb386d22c9e8_34 e
example : tests check_eb386d22c9e8_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第五十八条（节选）　公共信用信息机构、公共信用信息提供单位或者县级以上人民政府其他有关部门在社会信用管理和服务工作中有违反本条例规定行为的，应当及时改正；
条件与规范方向核对
-/
def check_f9a29fdd18d4_58 : Rule :=
  ⟨"公共信用信息机构、公共信用信息提供单位或者县级以上人民政府其他有关部门在社会信用管理和服务工作中有违反本条例规定行为", .condition, "", .duty, "及时改正"⟩
theorem rule_f9a29fdd18d4_58 (e : Evidence) :
    (review check_f9a29fdd18d4_58 e = .missing ∨ review check_f9a29fdd18d4_58 e = .prohibited) ↔
    conflict check_f9a29fdd18d4_58 e := conflict_iff check_f9a29fdd18d4_58 e
example : tests check_f9a29fdd18d4_58 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十七条（节选）　有独立生活能力的成年子女要求老年人经济资助的，老年人可以拒绝。
条件与规范方向核对
-/
def check_e3e16226b9ab_17 : Rule :=
  ⟨"有独立生活能力的成年子女要求老年人经济资助", .condition, "老年人", .option, "拒绝"⟩
theorem rule_e3e16226b9ab_17 (e : Evidence) :
    (review check_e3e16226b9ab_17 e = .missing ∨ review check_e3e16226b9ab_17 e = .prohibited) ↔
    conflict check_e3e16226b9ab_17 e := conflict_iff check_e3e16226b9ab_17 e
example : tests check_e3e16226b9ab_17 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第九条（节选）　捐献人生前自愿捐献遗体的，其近亲属应当尊重捐献人的捐献意愿。
条件与规范方向核对
-/
def check_f5adfa62d31a_9 : Rule :=
  ⟨"捐献人生前自愿捐献遗体", .condition, "其近亲属", .duty, "尊重捐献人的捐献意愿"⟩
theorem rule_f5adfa62d31a_9 (e : Evidence) :
    (review check_f5adfa62d31a_9 e = .missing ∨ review check_f5adfa62d31a_9 e = .prohibited) ↔
    conflict check_f5adfa62d31a_9 e := conflict_iff check_f5adfa62d31a_9 e
example : tests check_f5adfa62d31a_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第三十三条（节选）　非黄河河道主管机关在河道管理范围内投资修建的涵闸以及堤防、险工、控导（护滩）等防洪工程，需要由黄河河道主管机关统一管理的，应当经国家有关部门批准；
条件与规范方向核对
-/
def check_538932b88f87_33 : Rule :=
  ⟨"非黄河河道主管机关在河道管理范围内投资修建的涵闸以及堤防、险工、控导（护滩）等防洪工程，需要由黄河河道主管机关统一管理", .condition, "", .duty, "经国家有关部门批准"⟩
theorem rule_538932b88f87_33 (e : Evidence) :
    (review check_538932b88f87_33 e = .missing ∨ review check_538932b88f87_33 e = .prohibited) ↔
    conflict check_538932b88f87_33 e := conflict_iff check_538932b88f87_33 e
example : tests check_538932b88f87_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
