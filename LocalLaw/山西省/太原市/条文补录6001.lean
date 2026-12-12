import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第十四条（节选）　东西山绿化资金必须专款专用，不得挪作他用。
同案履行及禁止核对
-/
def check_12753e8c963d_14 : Rule :=
  ⟨"东西山绿化资金必须", "专款专用", "不得", "挪作他用", .mustNot⟩
theorem rule_12753e8c963d_14 (e : Evidence) :
    review check_12753e8c963d_14 e = .met ↔ complete check_12753e8c963d_14 e :=
  met_iff check_12753e8c963d_14 e
example : tests check_12753e8c963d_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当对本级人民政府有关部门执行本条例情况进行监督，并将执行情况纳入政府目标管理和绩效考核内容。
同案两步履行核对
-/
def check_664e89766914_34 : Rule :=
  ⟨"市、县（市、区）人民政府应当", "对本级人民政府有关部门执行本条例情况进行监督", "并", "将执行情况纳入政府目标管理和绩效考核内容", .must⟩
theorem rule_664e89766914_34 (e : Evidence) :
    review check_664e89766914_34 e = .met ↔ complete check_664e89766914_34 e :=
  met_iff check_664e89766914_34 e
example : tests check_664e89766914_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第七条（节选）　市、县（市、区）人民政府举办的公共体育设施的建设、维修、管理资金，应当列入本级人民政府基本建设投资计划和财政预算，并随着国民经济的发展逐步增加投入。
同案两步履行核对
-/
def check_4d6bf2d4a39f_7 : Rule :=
  ⟨"市、县（市、区）人民政府举办的公共体育设施的建设、维修、管理资金，应当", "列入本级人民政府基本建设投资计划和财政预算", "并", "随着国民经济的发展逐步增加投入", .must⟩
theorem rule_4d6bf2d4a39f_7 (e : Evidence) :
    review check_4d6bf2d4a39f_7 e = .met ↔ complete check_4d6bf2d4a39f_7 e :=
  met_iff check_4d6bf2d4a39f_7 e
example : tests check_4d6bf2d4a39f_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第二十七条（节选）　学生的父母或者其他监护人应当对学生进行爱国主义、集体主义、社会主义等教育，并以自己的模范行为引导学生。
同案两步履行核对
-/
def check_4a7065597de8_27 : Rule :=
  ⟨"学生的父母或者其他监护人应当", "对学生进行爱国主义、集体主义、社会主义等教育", "并", "以自己的模范行为引导学生", .must⟩
theorem rule_4a7065597de8_27 (e : Evidence) :
    review check_4a7065597de8_27 e = .met ↔ complete check_4a7065597de8_27 e :=
  met_iff check_4a7065597de8_27 e
example : tests check_4a7065597de8_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第六条（节选）　以机关、团体、企事业单位名义组织或者参加的集会、游行、示威，申请书上必须有本单位负责人的签名，并加盖公章。
同案两步履行核对
-/
def check_833d1365f39a_6 : Rule :=
  ⟨"以机关、团体、企事业单位名义组织或者参加的集会、游行、示威，申请书上必须", "有本单位负责人的签名", "并", "加盖公章", .must⟩
theorem rule_833d1365f39a_6 (e : Evidence) :
    review check_833d1365f39a_6 e = .met ↔ complete check_833d1365f39a_6 e :=
  met_iff check_833d1365f39a_6 e
example : tests check_833d1365f39a_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第十六条（节选）　游行队伍应当遵守交通规则，不得逆向行进。
同案履行及禁止核对
-/
def check_833d1365f39a_16 : Rule :=
  ⟨"游行队伍应当", "遵守交通规则", "不得", "逆向行进", .mustNot⟩
theorem rule_833d1365f39a_16 (e : Evidence) :
    review check_833d1365f39a_16 e = .met ↔ complete check_833d1365f39a_16 e :=
  met_iff check_833d1365f39a_16 e
example : tests check_833d1365f39a_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第四十条（节选）　养老机构提供的饮食应当符合食品安全有关要求、有利于入住老年人营养平衡、符合民族风俗习惯，并满足入住老年人因健康原因对饮食的需求。
同案两步履行核对
-/
def check_b05487710c02_40 : Rule :=
  ⟨"养老机构提供的饮食应当", "符合食品安全有关要求、有利于入住老年人营养平衡、符合民族风俗习惯", "并", "满足入住老年人因健康原因对饮食的需求", .must⟩
theorem rule_b05487710c02_40 (e : Evidence) :
    review check_b05487710c02_40 e = .met ↔ complete check_b05487710c02_40 e :=
  met_iff check_b05487710c02_40 e
example : tests check_b05487710c02_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十一条（节选）　农村自建低层房屋建房人应当与施工方、监理方签订书面合同，并于开工前一个月报乡（镇）人民政府规划建设办公室登记。
同案两步履行核对
-/
def check_76cfd516c917_31 : Rule :=
  ⟨"农村自建低层房屋建房人应当", "与施工方、监理方签订书面合同", "并", "于开工前一个月报乡（镇）人民政府规划建设办公室登记", .must⟩
theorem rule_76cfd516c917_31 (e : Evidence) :
    review check_76cfd516c917_31 e = .met ↔ complete check_76cfd516c917_31 e :=
  met_iff check_76cfd516c917_31 e
example : tests check_76cfd516c917_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第三十条（节选）　市、县（市）新型墙体材料行政主管部门或者新型墙体材料管理机构应当建立新型墙体材料企业诚信档案，定期公布企业诚信信息。
并列行动分别核对
-/
def check_fa05841297a5_30 : Rule :=
  ⟨"市、县（市）新型墙体材料行政主管部门或者新型墙体材料管理机构应当", "建立新型墙体材料企业诚信档案", "", "定期公布企业诚信信息", .must⟩
theorem rule_fa05841297a5_30 (e : Evidence) :
    review check_fa05841297a5_30 e = .met ↔ complete check_fa05841297a5_30 e :=
  met_iff check_fa05841297a5_30 e
example : tests check_fa05841297a5_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第三十四条（节选）　市政、园林绿化、环境卫生用水应当向城市供水企业办理申请手续，并交纳水费。
同案两步履行核对
-/
def check_ab59f7882512_34 : Rule :=
  ⟨"市政、园林绿化、环境卫生用水应当", "向城市供水企业办理申请手续", "并", "交纳水费", .must⟩
theorem rule_ab59f7882512_34 (e : Evidence) :
    review check_ab59f7882512_34 e = .met ↔ complete check_ab59f7882512_34 e :=
  met_iff check_ab59f7882512_34 e
example : tests check_ab59f7882512_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第十条（节选）　地下管网综合规划应当与地下空间、道路交通、人防设施、轨道交通等专业规划相衔接和协调，并作为控制性详细规划和地下管网建设的基本依据。
同案两步履行核对
-/
def check_95e8e9156565_10 : Rule :=
  ⟨"地下管网综合规划应当", "与地下空间、道路交通、人防设施、轨道交通等专业规划相衔接和协调", "并", "作为控制性详细规划和地下管网建设的基本依据", .must⟩
theorem rule_95e8e9156565_10 (e : Evidence) :
    review check_95e8e9156565_10 e = .met ↔ complete check_95e8e9156565_10 e :=
  met_iff check_95e8e9156565_10 e
example : tests check_95e8e9156565_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第四十五条（节选）　房地产中介机构在房地产交易活动中应当接受房产管理部门的业务指导和监督检查，同时接受行业组织的行业自律管理和监督检查。
同案两步履行核对
-/
def check_e25811167d23_45 : Rule :=
  ⟨"房地产中介机构在房地产交易活动中应当", "接受房产管理部门的业务指导和监督检查", "同时", "接受行业组织的行业自律管理和监督检查", .must⟩
theorem rule_e25811167d23_45 (e : Evidence) :
    review check_e25811167d23_45 e = .met ↔ complete check_e25811167d23_45 e :=
  met_iff check_e25811167d23_45 e
example : tests check_e25811167d23_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第二十二条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定的时间、路线行驶。
同案两步履行核对
-/
def check_a835eea91058_22 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定的时间、路线行驶", .must⟩
theorem rule_a835eea91058_22 (e : Evidence) :
    review check_a835eea91058_22 e = .met ↔ complete check_a835eea91058_22 e :=
  met_iff check_a835eea91058_22 e
example : tests check_a835eea91058_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第五条（节选）　政府应当支持、鼓励单位和个人投资经营市容和环境卫生服务业，逐步实行环境卫生有偿服务。
并列行动分别核对
-/
def check_978e1ca95937_5 : Rule :=
  ⟨"政府应当", "支持、鼓励单位和个人投资经营市容和环境卫生服务业", "", "逐步实行环境卫生有偿服务", .must⟩
theorem rule_978e1ca95937_5 (e : Evidence) :
    review check_978e1ca95937_5 e = .met ↔ complete check_978e1ca95937_5 e :=
  met_iff check_978e1ca95937_5 e
example : tests check_978e1ca95937_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第八条（节选）　一切单位和个人都应当尊重环境卫生工作人员的劳动，自觉维护市容和环境卫生。
并列行动分别核对
-/
def check_978e1ca95937_8 : Rule :=
  ⟨"一切单位和个人都应当", "尊重环境卫生工作人员的劳动", "", "自觉维护市容和环境卫生", .must⟩
theorem rule_978e1ca95937_8 (e : Evidence) :
    review check_978e1ca95937_8 e = .met ↔ complete check_978e1ca95937_8 e :=
  met_iff check_978e1ca95937_8 e
example : tests check_978e1ca95937_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第十七条（节选）　晋阳古城遗址保护范围内新建建筑物、构筑物，应当进行考古调查、勘探发掘，并进行遗产影响评估。
同案两步履行核对
-/
def check_ce1786100d58_17 : Rule :=
  ⟨"晋阳古城遗址保护范围内新建建筑物、构筑物，应当", "进行考古调查、勘探发掘", "并", "进行遗产影响评估", .must⟩
theorem rule_ce1786100d58_17 (e : Evidence) :
    review check_ce1786100d58_17 e = .met ↔ complete check_ce1786100d58_17 e :=
  met_iff check_ce1786100d58_17 e
example : tests check_ce1786100d58_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第三十五条（节选）　市、县（市、区）人民政府有关部门对流动人口的投诉，应当及时处理，不得拖延、推诿。
同案履行及禁止核对
-/
def check_66864027d765_35 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门对流动人口的投诉，应当", "及时处理", "不得", "拖延、推诿", .mustNot⟩
theorem rule_66864027d765_35 (e : Evidence) :
    review check_66864027d765_35 e = .met ↔ complete check_66864027d765_35 e :=
  met_iff check_66864027d765_35 e
example : tests check_66864027d765_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推进社会主义精神文明建设。
并列行动分别核对
-/
def check_ed9f88aacf0d_7 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推进社会主义精神文明建设", .must⟩
theorem rule_ed9f88aacf0d_7 (e : Evidence) :
    review check_ed9f88aacf0d_7 e = .met ↔ complete check_ed9f88aacf0d_7 e :=
  met_iff check_ed9f88aacf0d_7 e
example : tests check_ed9f88aacf0d_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第三十二条（节选）　企业职工教育经费应当专项用于本企业的职工培训，不得挪作他用。
同案履行及禁止核对
-/
def check_13ee6d05dd8e_32 : Rule :=
  ⟨"企业职工教育经费应当", "专项用于本企业的职工培训", "不得", "挪作他用", .mustNot⟩
theorem rule_13ee6d05dd8e_32 (e : Evidence) :
    review check_13ee6d05dd8e_32 e = .met ↔ complete check_13ee6d05dd8e_32 e :=
  met_iff check_13ee6d05dd8e_32 e
example : tests check_13ee6d05dd8e_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第十九条（节选）　农村应当逐步推行社会养老保险制度，保障与改善农村老年人的基本生活。
并列行动分别核对
-/
def check_8a3ff8ccc4bd_19 : Rule :=
  ⟨"农村应当", "逐步推行社会养老保险制度", "", "保障与改善农村老年人的基本生活", .must⟩
theorem rule_8a3ff8ccc4bd_19 (e : Evidence) :
    review check_8a3ff8ccc4bd_19 e = .met ↔ complete check_8a3ff8ccc4bd_19 e :=
  met_iff check_8a3ff8ccc4bd_19 e
example : tests check_8a3ff8ccc4bd_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
