import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第四十三条（节选）　设区的市、旗县级和苏木乡级人民代表大会代表的建议、批评和意见的处理工作可以参照本办法执行。
可选事项正反记录核对
-/
def check_9fc243516b90_43 : Rule :=
  ⟨"设区的市、旗县级和苏木乡级人民代表大会代表的建议、批评和意见的处理工作", .choice, "参照本办法执行"⟩
theorem rule_9fc243516b90_43 (e : Evidence) :
    (review check_9fc243516b90_43 e = present check_9fc243516b90_43.mode ↔ eligible check_9fc243516b90_43 e ∧
      e.confirms check_9fc243516b90_43.conduct = .yes ∧ e.refutes check_9fc243516b90_43.conduct = .no) ∧
    (review check_9fc243516b90_43 e = absent check_9fc243516b90_43.mode ↔ eligible check_9fc243516b90_43 e ∧
      e.confirms check_9fc243516b90_43.conduct = .no ∧ e.refutes check_9fc243516b90_43.conduct = .yes) ∧
    (review check_9fc243516b90_43 e = .conflict ↔ eligible check_9fc243516b90_43 e ∧
      e.confirms check_9fc243516b90_43.conduct = .yes ∧ e.refutes check_9fc243516b90_43.conduct = .yes) :=
  outcomes check_9fc243516b90_43 e
example : tests check_9fc243516b90_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第七十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_da16ed88b4cb_77 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_da16ed88b4cb_77 (e : Evidence) :
    (review check_da16ed88b4cb_77 e = present check_da16ed88b4cb_77.mode ↔ eligible check_da16ed88b4cb_77 e ∧
      e.confirms check_da16ed88b4cb_77.conduct = .yes ∧ e.refutes check_da16ed88b4cb_77.conduct = .no) ∧
    (review check_da16ed88b4cb_77 e = absent check_da16ed88b4cb_77.mode ↔ eligible check_da16ed88b4cb_77 e ∧
      e.confirms check_da16ed88b4cb_77.conduct = .no ∧ e.refutes check_da16ed88b4cb_77.conduct = .yes) ∧
    (review check_da16ed88b4cb_77 e = .conflict ↔ eligible check_da16ed88b4cb_77 e ∧
      e.confirms check_da16ed88b4cb_77.conduct = .yes ∧ e.refutes check_da16ed88b4cb_77.conduct = .yes) :=
  outcomes check_da16ed88b4cb_77 e
example : tests check_da16ed88b4cb_77 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十七条（节选）　自治区监察委员会、自治区高级人民法院、自治区人民检察院提请任命、决定任命、批准任命的人员，应当具备《中华人民共和国监察官法》、《中华人民共和国法官法》、《中华人民共和国检察官法》规定的任职条件。
应为事项正反记录核对
-/
def check_297a9f0ac344_27 : Rule :=
  ⟨"自治区监察委员会、自治区高级人民法院、自治区人民检察院提请任命、决定任命、批准任命的人员，", .duty, "具备《中华人民共和国监察官法》、《中华人民共和国法官法》、《中华人民共和国检察官法》规定的任职条件"⟩
theorem rule_297a9f0ac344_27 (e : Evidence) :
    (review check_297a9f0ac344_27 e = present check_297a9f0ac344_27.mode ↔ eligible check_297a9f0ac344_27 e ∧
      e.confirms check_297a9f0ac344_27.conduct = .yes ∧ e.refutes check_297a9f0ac344_27.conduct = .no) ∧
    (review check_297a9f0ac344_27 e = absent check_297a9f0ac344_27.mode ↔ eligible check_297a9f0ac344_27 e ∧
      e.confirms check_297a9f0ac344_27.conduct = .no ∧ e.refutes check_297a9f0ac344_27.conduct = .yes) ∧
    (review check_297a9f0ac344_27 e = .conflict ↔ eligible check_297a9f0ac344_27 e ∧
      e.confirms check_297a9f0ac344_27.conduct = .yes ∧ e.refutes check_297a9f0ac344_27.conduct = .yes) :=
  outcomes check_297a9f0ac344_27 e
example : tests check_297a9f0ac344_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十八条（节选）　主任会议认为必要时，可以由提请人或者提请机关向主任会议介绍被任免人员的情况。
可选事项正反记录核对
-/
def check_297a9f0ac344_28 : Rule :=
  ⟨"主任会议认为必要时，", .choice, "由提请人或者提请机关向主任会议介绍被任免人员的情况"⟩
theorem rule_297a9f0ac344_28 (e : Evidence) :
    (review check_297a9f0ac344_28 e = present check_297a9f0ac344_28.mode ↔ eligible check_297a9f0ac344_28 e ∧
      e.confirms check_297a9f0ac344_28.conduct = .yes ∧ e.refutes check_297a9f0ac344_28.conduct = .no) ∧
    (review check_297a9f0ac344_28 e = absent check_297a9f0ac344_28.mode ↔ eligible check_297a9f0ac344_28 e ∧
      e.confirms check_297a9f0ac344_28.conduct = .no ∧ e.refutes check_297a9f0ac344_28.conduct = .yes) ∧
    (review check_297a9f0ac344_28 e = .conflict ↔ eligible check_297a9f0ac344_28 e ∧
      e.confirms check_297a9f0ac344_28.conduct = .yes ∧ e.refutes check_297a9f0ac344_28.conduct = .yes) :=
  outcomes check_297a9f0ac344_28 e
example : tests check_297a9f0ac344_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第十八条（节选）　必要时，常务委员会可以就有关问题作出决定。
可选事项正反记录核对
-/
def check_84ac6b8d23b8_18 : Rule :=
  ⟨"必要时，常务委员会", .choice, "就有关问题作出决定"⟩
theorem rule_84ac6b8d23b8_18 (e : Evidence) :
    (review check_84ac6b8d23b8_18 e = present check_84ac6b8d23b8_18.mode ↔ eligible check_84ac6b8d23b8_18 e ∧
      e.confirms check_84ac6b8d23b8_18.conduct = .yes ∧ e.refutes check_84ac6b8d23b8_18.conduct = .no) ∧
    (review check_84ac6b8d23b8_18 e = absent check_84ac6b8d23b8_18.mode ↔ eligible check_84ac6b8d23b8_18 e ∧
      e.confirms check_84ac6b8d23b8_18.conduct = .no ∧ e.refutes check_84ac6b8d23b8_18.conduct = .yes) ∧
    (review check_84ac6b8d23b8_18 e = .conflict ↔ eligible check_84ac6b8d23b8_18 e ∧
      e.confirms check_84ac6b8d23b8_18.conduct = .yes ∧ e.refutes check_84ac6b8d23b8_18.conduct = .yes) :=
  outcomes check_84ac6b8d23b8_18 e
example : tests check_84ac6b8d23b8_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十五条（节选）　各代表团对议案和有关报告、计划、预算进行审议审查的时候，有关机关应当派负责人员到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_f3c0ede61e6b_55 : Rule :=
  ⟨"各代表团对议案和有关报告、计划、预算进行审议审查的时候，有关机关", .duty, "派负责人员到会，听取意见，回答询问"⟩
theorem rule_f3c0ede61e6b_55 (e : Evidence) :
    (review check_f3c0ede61e6b_55 e = present check_f3c0ede61e6b_55.mode ↔ eligible check_f3c0ede61e6b_55 e ∧
      e.confirms check_f3c0ede61e6b_55.conduct = .yes ∧ e.refutes check_f3c0ede61e6b_55.conduct = .no) ∧
    (review check_f3c0ede61e6b_55 e = absent check_f3c0ede61e6b_55.mode ↔ eligible check_f3c0ede61e6b_55 e ∧
      e.confirms check_f3c0ede61e6b_55.conduct = .no ∧ e.refutes check_f3c0ede61e6b_55.conduct = .yes) ∧
    (review check_f3c0ede61e6b_55 e = .conflict ↔ eligible check_f3c0ede61e6b_55 e ∧
      e.confirms check_f3c0ede61e6b_55.conduct = .yes ∧ e.refutes check_f3c0ede61e6b_55.conduct = .yes) :=
  outcomes check_f3c0ede61e6b_55 e
example : tests check_f3c0ede61e6b_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第四条（节选）　工资集体协商工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循合法、公开、平等、兼顾职工和企业双方利益的原则，保障职工实际工资水平与企业劳动生产率、经济效益以及当地社会经济发展水平相适应。
应为事项正反记录核对
-/
def check_4a1dbb6d9782_4 : Rule :=
  ⟨"工资集体协商工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循合法、公开、平等、兼顾职工和企业双方利益的原则，保障职工实际工资水平与企业劳动生产率、经济效益以及当地社会经济发展水平相适应"⟩
theorem rule_4a1dbb6d9782_4 (e : Evidence) :
    (review check_4a1dbb6d9782_4 e = present check_4a1dbb6d9782_4.mode ↔ eligible check_4a1dbb6d9782_4 e ∧
      e.confirms check_4a1dbb6d9782_4.conduct = .yes ∧ e.refutes check_4a1dbb6d9782_4.conduct = .no) ∧
    (review check_4a1dbb6d9782_4 e = absent check_4a1dbb6d9782_4.mode ↔ eligible check_4a1dbb6d9782_4 e ∧
      e.confirms check_4a1dbb6d9782_4.conduct = .no ∧ e.refutes check_4a1dbb6d9782_4.conduct = .yes) ∧
    (review check_4a1dbb6d9782_4 e = .conflict ↔ eligible check_4a1dbb6d9782_4 e ∧
      e.confirms check_4a1dbb6d9782_4.conduct = .yes ∧ e.refutes check_4a1dbb6d9782_4.conduct = .yes) :=
  outcomes check_4a1dbb6d9782_4 e
example : tests check_4a1dbb6d9782_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第十一条（节选）　首席代表不得由非本单位人员担任。
禁止事项正反记录核对
-/
def check_4a1dbb6d9782_11 : Rule :=
  ⟨"首席代表", .ban, "由非本单位人员担任"⟩
theorem rule_4a1dbb6d9782_11 (e : Evidence) :
    (review check_4a1dbb6d9782_11 e = present check_4a1dbb6d9782_11.mode ↔ eligible check_4a1dbb6d9782_11 e ∧
      e.confirms check_4a1dbb6d9782_11.conduct = .yes ∧ e.refutes check_4a1dbb6d9782_11.conduct = .no) ∧
    (review check_4a1dbb6d9782_11 e = absent check_4a1dbb6d9782_11.mode ↔ eligible check_4a1dbb6d9782_11 e ∧
      e.confirms check_4a1dbb6d9782_11.conduct = .no ∧ e.refutes check_4a1dbb6d9782_11.conduct = .yes) ∧
    (review check_4a1dbb6d9782_11 e = .conflict ↔ eligible check_4a1dbb6d9782_11 e ∧
      e.confirms check_4a1dbb6d9782_11.conduct = .yes ∧ e.refutes check_4a1dbb6d9782_11.conduct = .yes) :=
  outcomes check_4a1dbb6d9782_11 e
example : tests check_4a1dbb6d9782_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第二十一条（节选）　平台企业、平台用工合作企业与依托平台就业并形成劳动关系的新就业形态劳动者，可以就计件单价、订单分配、抽成比例、报酬构成以及支付、奖惩制度、科学算法等内容开展工资专项集体协商。
可选事项正反记录核对
-/
def check_4a1dbb6d9782_21 : Rule :=
  ⟨"平台企业、平台用工合作企业与依托平台就业并形成劳动关系的新就业形态劳动者，", .choice, "就计件单价、订单分配、抽成比例、报酬构成以及支付、奖惩制度、科学算法等内容开展工资专项集体协商"⟩
theorem rule_4a1dbb6d9782_21 (e : Evidence) :
    (review check_4a1dbb6d9782_21 e = present check_4a1dbb6d9782_21.mode ↔ eligible check_4a1dbb6d9782_21 e ∧
      e.confirms check_4a1dbb6d9782_21.conduct = .yes ∧ e.refutes check_4a1dbb6d9782_21.conduct = .no) ∧
    (review check_4a1dbb6d9782_21 e = absent check_4a1dbb6d9782_21.mode ↔ eligible check_4a1dbb6d9782_21 e ∧
      e.confirms check_4a1dbb6d9782_21.conduct = .no ∧ e.refutes check_4a1dbb6d9782_21.conduct = .yes) ∧
    (review check_4a1dbb6d9782_21 e = .conflict ↔ eligible check_4a1dbb6d9782_21 e ∧
      e.confirms check_4a1dbb6d9782_21.conduct = .yes ∧ e.refutes check_4a1dbb6d9782_21.conduct = .yes) :=
  outcomes check_4a1dbb6d9782_21 e
example : tests check_4a1dbb6d9782_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第三十条（节选）　单位对科技成果完成人实施科技成果转化活动应当予以支持。
应为事项正反记录核对
-/
def check_f430d07044b0_30 : Rule :=
  ⟨"单位对科技成果完成人实施科技成果转化活动", .duty, "予以支持"⟩
theorem rule_f430d07044b0_30 (e : Evidence) :
    (review check_f430d07044b0_30 e = present check_f430d07044b0_30.mode ↔ eligible check_f430d07044b0_30 e ∧
      e.confirms check_f430d07044b0_30.conduct = .yes ∧ e.refutes check_f430d07044b0_30.conduct = .no) ∧
    (review check_f430d07044b0_30 e = absent check_f430d07044b0_30.mode ↔ eligible check_f430d07044b0_30 e ∧
      e.confirms check_f430d07044b0_30.conduct = .no ∧ e.refutes check_f430d07044b0_30.conduct = .yes) ∧
    (review check_f430d07044b0_30 e = .conflict ↔ eligible check_f430d07044b0_30 e ∧
      e.confirms check_f430d07044b0_30.conduct = .yes ∧ e.refutes check_f430d07044b0_30.conduct = .yes) :=
  outcomes check_f430d07044b0_30 e
example : tests check_f430d07044b0_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第八条（节选）　公路建设应当充分考虑沿线地形、地貌、地质特征以及环境条件，严格执行节约用地、耕地保护和生态环境保护等有关要求。
应为事项正反记录核对
-/
def check_4efbf2d4673e_8 : Rule :=
  ⟨"公路建设", .duty, "充分考虑沿线地形、地貌、地质特征以及环境条件，严格执行节约用地、耕地保护和生态环境保护等有关要求"⟩
theorem rule_4efbf2d4673e_8 (e : Evidence) :
    (review check_4efbf2d4673e_8 e = present check_4efbf2d4673e_8.mode ↔ eligible check_4efbf2d4673e_8 e ∧
      e.confirms check_4efbf2d4673e_8.conduct = .yes ∧ e.refutes check_4efbf2d4673e_8.conduct = .no) ∧
    (review check_4efbf2d4673e_8 e = absent check_4efbf2d4673e_8.mode ↔ eligible check_4efbf2d4673e_8 e ∧
      e.confirms check_4efbf2d4673e_8.conduct = .no ∧ e.refutes check_4efbf2d4673e_8.conduct = .yes) ∧
    (review check_4efbf2d4673e_8 e = .conflict ↔ eligible check_4efbf2d4673e_8 e ∧
      e.confirms check_4efbf2d4673e_8.conduct = .yes ∧ e.refutes check_4efbf2d4673e_8.conduct = .yes) :=
  outcomes check_4efbf2d4673e_8 e
example : tests check_4efbf2d4673e_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第三条（节选）　农作物种子工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线。
应为事项正反记录核对
-/
def check_f5708e579131_3 : Rule :=
  ⟨"农作物种子工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线"⟩
theorem rule_f5708e579131_3 (e : Evidence) :
    (review check_f5708e579131_3 e = present check_f5708e579131_3.mode ↔ eligible check_f5708e579131_3 e ∧
      e.confirms check_f5708e579131_3.conduct = .yes ∧ e.refutes check_f5708e579131_3.conduct = .no) ∧
    (review check_f5708e579131_3 e = absent check_f5708e579131_3.mode ↔ eligible check_f5708e579131_3 e ∧
      e.confirms check_f5708e579131_3.conduct = .no ∧ e.refutes check_f5708e579131_3.conduct = .yes) ∧
    (review check_f5708e579131_3 e = .conflict ↔ eligible check_f5708e579131_3 e ∧
      e.confirms check_f5708e579131_3.conduct = .yes ∧ e.refutes check_f5708e579131_3.conduct = .yes) :=
  outcomes check_f5708e579131_3 e
example : tests check_f5708e579131_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二十五条（节选）　通过互联网等信息网络销售农作物种子的，经营者应当依法取得农作物种子生产经营许可证或者依法备案，建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关负责人员等内容的经营档案，保证可追溯。
应为事项正反记录核对
-/
def check_f5708e579131_25 : Rule :=
  ⟨"通过互联网等信息网络销售农作物种子的，经营者", .duty, "依法取得农作物种子生产经营许可证或者依法备案，建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关负责人员等内容的经营档案，保证可追溯"⟩
theorem rule_f5708e579131_25 (e : Evidence) :
    (review check_f5708e579131_25 e = present check_f5708e579131_25.mode ↔ eligible check_f5708e579131_25 e ∧
      e.confirms check_f5708e579131_25.conduct = .yes ∧ e.refutes check_f5708e579131_25.conduct = .no) ∧
    (review check_f5708e579131_25 e = absent check_f5708e579131_25.mode ↔ eligible check_f5708e579131_25 e ∧
      e.confirms check_f5708e579131_25.conduct = .no ∧ e.refutes check_f5708e579131_25.conduct = .yes) ∧
    (review check_f5708e579131_25 e = .conflict ↔ eligible check_f5708e579131_25 e ∧
      e.confirms check_f5708e579131_25.conduct = .yes ∧ e.refutes check_f5708e579131_25.conduct = .yes) :=
  outcomes check_f5708e579131_25 e
example : tests check_f5708e579131_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第四条（节选）　农村牧区公路工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循统筹规划、因地制宜、安全适用、生态环保和建设、管理、养护、运营并重的原则，实行政府主导、分级负责、行业监管、部门协作、社会参与的管理体制。
应为事项正反记录核对
-/
def check_96b796410faf_4 : Rule :=
  ⟨"农村牧区公路工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循统筹规划、因地制宜、安全适用、生态环保和建设、管理、养护、运营并重的原则，实行政府主导、分级负责、行业监管、部门协作、社会参与的管理体制"⟩
theorem rule_96b796410faf_4 (e : Evidence) :
    (review check_96b796410faf_4 e = present check_96b796410faf_4.mode ↔ eligible check_96b796410faf_4 e ∧
      e.confirms check_96b796410faf_4.conduct = .yes ∧ e.refutes check_96b796410faf_4.conduct = .no) ∧
    (review check_96b796410faf_4 e = absent check_96b796410faf_4.mode ↔ eligible check_96b796410faf_4 e ∧
      e.confirms check_96b796410faf_4.conduct = .no ∧ e.refutes check_96b796410faf_4.conduct = .yes) ∧
    (review check_96b796410faf_4 e = .conflict ↔ eligible check_96b796410faf_4 e ∧
      e.confirms check_96b796410faf_4.conduct = .yes ∧ e.refutes check_96b796410faf_4.conduct = .yes) :=
  outcomes check_96b796410faf_4 e
example : tests check_96b796410faf_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二十四条（节选）　农村牧区公路建设项目应当由具备相应资质的监理单位依照法律、法规和有关技术标准、设计文件等实施监理。
应为事项正反记录核对
-/
def check_96b796410faf_24 : Rule :=
  ⟨"农村牧区公路建设项目", .duty, "由具备相应资质的监理单位依照法律、法规和有关技术标准、设计文件等实施监理"⟩
theorem rule_96b796410faf_24 (e : Evidence) :
    (review check_96b796410faf_24 e = present check_96b796410faf_24.mode ↔ eligible check_96b796410faf_24 e ∧
      e.confirms check_96b796410faf_24.conduct = .yes ∧ e.refutes check_96b796410faf_24.conduct = .no) ∧
    (review check_96b796410faf_24 e = absent check_96b796410faf_24.mode ↔ eligible check_96b796410faf_24 e ∧
      e.confirms check_96b796410faf_24.conduct = .no ∧ e.refutes check_96b796410faf_24.conduct = .yes) ∧
    (review check_96b796410faf_24 e = .conflict ↔ eligible check_96b796410faf_24 e ∧
      e.confirms check_96b796410faf_24.conduct = .yes ∧ e.refutes check_96b796410faf_24.conduct = .yes) :=
  outcomes check_96b796410faf_24 e
example : tests check_96b796410faf_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第二十四条（节选）　执法检查活动应当通过新闻媒体及时客观地报道。
应为事项正反记录核对
-/
def check_1c0ce60d7837_24 : Rule :=
  ⟨"执法检查活动", .duty, "通过新闻媒体及时客观地报道"⟩
theorem rule_1c0ce60d7837_24 (e : Evidence) :
    (review check_1c0ce60d7837_24 e = present check_1c0ce60d7837_24.mode ↔ eligible check_1c0ce60d7837_24 e ∧
      e.confirms check_1c0ce60d7837_24.conduct = .yes ∧ e.refutes check_1c0ce60d7837_24.conduct = .no) ∧
    (review check_1c0ce60d7837_24 e = absent check_1c0ce60d7837_24.mode ↔ eligible check_1c0ce60d7837_24 e ∧
      e.confirms check_1c0ce60d7837_24.conduct = .no ∧ e.refutes check_1c0ce60d7837_24.conduct = .yes) ∧
    (review check_1c0ce60d7837_24 e = .conflict ↔ eligible check_1c0ce60d7837_24 e ∧
      e.confirms check_1c0ce60d7837_24.conduct = .yes ∧ e.refutes check_1c0ce60d7837_24.conduct = .yes) :=
  outcomes check_1c0ce60d7837_24 e
example : tests check_1c0ce60d7837_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第十九条（节选）　旗县级以上人民代表大会常务委员会应当畅通审查要求和审查建议的提出渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效。
应为事项正反记录核对
-/
def check_db7642a8880c_19 : Rule :=
  ⟨"旗县级以上人民代表大会常务委员会", .duty, "畅通审查要求和审查建议的提出渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效"⟩
theorem rule_db7642a8880c_19 (e : Evidence) :
    (review check_db7642a8880c_19 e = present check_db7642a8880c_19.mode ↔ eligible check_db7642a8880c_19 e ∧
      e.confirms check_db7642a8880c_19.conduct = .yes ∧ e.refutes check_db7642a8880c_19.conduct = .no) ∧
    (review check_db7642a8880c_19 e = absent check_db7642a8880c_19.mode ↔ eligible check_db7642a8880c_19 e ∧
      e.confirms check_db7642a8880c_19.conduct = .no ∧ e.refutes check_db7642a8880c_19.conduct = .yes) ∧
    (review check_db7642a8880c_19 e = .conflict ↔ eligible check_db7642a8880c_19 e ∧
      e.confirms check_db7642a8880c_19.conduct = .yes ∧ e.refutes check_db7642a8880c_19.conduct = .yes) :=
  outcomes check_db7642a8880c_19 e
example : tests check_db7642a8880c_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第三十四条（节选）　各政党、各人民团体、选民或者代表依法推荐的代表候选人，都应列入代表候选人名单，选举委员会和主席团不得调换或者增减。
禁止事项正反记录核对
-/
def check_7af522fa468a_34 : Rule :=
  ⟨"各政党、各人民团体、选民或者代表依法推荐的代表候选人，都应列入代表候选人名单，选举委员会和主席团", .ban, "调换或者增减"⟩
theorem rule_7af522fa468a_34 (e : Evidence) :
    (review check_7af522fa468a_34 e = present check_7af522fa468a_34.mode ↔ eligible check_7af522fa468a_34 e ∧
      e.confirms check_7af522fa468a_34.conduct = .yes ∧ e.refutes check_7af522fa468a_34.conduct = .no) ∧
    (review check_7af522fa468a_34 e = absent check_7af522fa468a_34.mode ↔ eligible check_7af522fa468a_34 e ∧
      e.confirms check_7af522fa468a_34.conduct = .no ∧ e.refutes check_7af522fa468a_34.conduct = .yes) ∧
    (review check_7af522fa468a_34 e = .conflict ↔ eligible check_7af522fa468a_34 e ∧
      e.confirms check_7af522fa468a_34.conduct = .yes ∧ e.refutes check_7af522fa468a_34.conduct = .yes) :=
  outcomes check_7af522fa468a_34 e
example : tests check_7af522fa468a_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第三十五条（节选）　选举委员会或者人民代表大会主席团应当向选民或者代表介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_7af522fa468a_35 : Rule :=
  ⟨"选举委员会或者人民代表大会主席团", .duty, "向选民或者代表介绍代表候选人的情况"⟩
theorem rule_7af522fa468a_35 (e : Evidence) :
    (review check_7af522fa468a_35 e = present check_7af522fa468a_35.mode ↔ eligible check_7af522fa468a_35 e ∧
      e.confirms check_7af522fa468a_35.conduct = .yes ∧ e.refutes check_7af522fa468a_35.conduct = .no) ∧
    (review check_7af522fa468a_35 e = absent check_7af522fa468a_35.mode ↔ eligible check_7af522fa468a_35 e ∧
      e.confirms check_7af522fa468a_35.conduct = .no ∧ e.refutes check_7af522fa468a_35.conduct = .yes) ∧
    (review check_7af522fa468a_35 e = .conflict ↔ eligible check_7af522fa468a_35 e ∧
      e.confirms check_7af522fa468a_35.conduct = .yes ∧ e.refutes check_7af522fa468a_35.conduct = .yes) :=
  outcomes check_7af522fa468a_35 e
example : tests check_7af522fa468a_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第四十七条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_7af522fa468a_47 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_7af522fa468a_47 (e : Evidence) :
    (review check_7af522fa468a_47 e = present check_7af522fa468a_47.mode ↔ eligible check_7af522fa468a_47 e ∧
      e.confirms check_7af522fa468a_47.conduct = .yes ∧ e.refutes check_7af522fa468a_47.conduct = .no) ∧
    (review check_7af522fa468a_47 e = absent check_7af522fa468a_47.mode ↔ eligible check_7af522fa468a_47 e ∧
      e.confirms check_7af522fa468a_47.conduct = .no ∧ e.refutes check_7af522fa468a_47.conduct = .yes) ∧
    (review check_7af522fa468a_47 e = .conflict ↔ eligible check_7af522fa468a_47 e ∧
      e.confirms check_7af522fa468a_47.conduct = .yes ∧ e.refutes check_7af522fa468a_47.conduct = .yes) :=
  outcomes check_7af522fa468a_47 e
example : tests check_7af522fa468a_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第十三条（节选）　排放工业噪声的企业事业单位和其他生产经营者，应当合理布局生产设施、改进生产工艺，采取消声、隔声、减振等措施，消除或者减轻噪声对周围生活环境的影响，依法申请取得排污许可证。
应为事项正反记录核对
-/
def check_66d365ca3cf3_13 : Rule :=
  ⟨"排放工业噪声的企业事业单位和其他生产经营者，", .duty, "合理布局生产设施、改进生产工艺，采取消声、隔声、减振等措施，消除或者减轻噪声对周围生活环境的影响，依法申请取得排污许可证"⟩
theorem rule_66d365ca3cf3_13 (e : Evidence) :
    (review check_66d365ca3cf3_13 e = present check_66d365ca3cf3_13.mode ↔ eligible check_66d365ca3cf3_13 e ∧
      e.confirms check_66d365ca3cf3_13.conduct = .yes ∧ e.refutes check_66d365ca3cf3_13.conduct = .no) ∧
    (review check_66d365ca3cf3_13 e = absent check_66d365ca3cf3_13.mode ↔ eligible check_66d365ca3cf3_13 e ∧
      e.confirms check_66d365ca3cf3_13.conduct = .no ∧ e.refutes check_66d365ca3cf3_13.conduct = .yes) ∧
    (review check_66d365ca3cf3_13 e = .conflict ↔ eligible check_66d365ca3cf3_13 e ∧
      e.confirms check_66d365ca3cf3_13.conduct = .yes ∧ e.refutes check_66d365ca3cf3_13.conduct = .yes) :=
  outcomes check_66d365ca3cf3_13 e
example : tests check_66d365ca3cf3_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二十二条（节选）　城镇绿地建设应当因地制宜规划建设绿地公共空间，加强适老化改造，增加符合儿童身心发展规律的活动场地，完善配套服务设施，实现景观绿化和运动休闲功能相统一。
应为事项正反记录核对
-/
def check_06852a159302_22 : Rule :=
  ⟨"城镇绿地建设", .duty, "因地制宜规划建设绿地公共空间，加强适老化改造，增加符合儿童身心发展规律的活动场地，完善配套服务设施，实现景观绿化和运动休闲功能相统一"⟩
theorem rule_06852a159302_22 (e : Evidence) :
    (review check_06852a159302_22 e = present check_06852a159302_22.mode ↔ eligible check_06852a159302_22 e ∧
      e.confirms check_06852a159302_22.conduct = .yes ∧ e.refutes check_06852a159302_22.conduct = .no) ∧
    (review check_06852a159302_22 e = absent check_06852a159302_22.mode ↔ eligible check_06852a159302_22 e ∧
      e.confirms check_06852a159302_22.conduct = .no ∧ e.refutes check_06852a159302_22.conduct = .yes) ∧
    (review check_06852a159302_22 e = .conflict ↔ eligible check_06852a159302_22 e ∧
      e.confirms check_06852a159302_22.conduct = .yes ∧ e.refutes check_06852a159302_22.conduct = .yes) :=
  outcomes check_06852a159302_22 e
example : tests check_06852a159302_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第二条（节选）　在自治区行政区域内从事道路运输经营、道路运输相关业务活动的，应当遵守本条例。
应为事项正反记录核对
-/
def check_71cb0ec0684f_2 : Rule :=
  ⟨"在自治区行政区域内从事道路运输经营、道路运输相关业务活动的，", .duty, "遵守本条例"⟩
theorem rule_71cb0ec0684f_2 (e : Evidence) :
    (review check_71cb0ec0684f_2 e = present check_71cb0ec0684f_2.mode ↔ eligible check_71cb0ec0684f_2 e ∧
      e.confirms check_71cb0ec0684f_2.conduct = .yes ∧ e.refutes check_71cb0ec0684f_2.conduct = .no) ∧
    (review check_71cb0ec0684f_2 e = absent check_71cb0ec0684f_2.mode ↔ eligible check_71cb0ec0684f_2 e ∧
      e.confirms check_71cb0ec0684f_2.conduct = .no ∧ e.refutes check_71cb0ec0684f_2.conduct = .yes) ∧
    (review check_71cb0ec0684f_2 e = .conflict ↔ eligible check_71cb0ec0684f_2 e ∧
      e.confirms check_71cb0ec0684f_2.conduct = .yes ∧ e.refutes check_71cb0ec0684f_2.conduct = .yes) :=
  outcomes check_71cb0ec0684f_2 e
example : tests check_71cb0ec0684f_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第四条（节选）　道路运输经营者应当公布服务内容、费目费率，执行国家、自治区规定的道路运输价格和收费标准，使用由财政、税务部门印制或者监制的发票、车票。
应为事项正反记录核对
-/
def check_71cb0ec0684f_4 : Rule :=
  ⟨"道路运输经营者", .duty, "公布服务内容、费目费率，执行国家、自治区规定的道路运输价格和收费标准，使用由财政、税务部门印制或者监制的发票、车票"⟩
theorem rule_71cb0ec0684f_4 (e : Evidence) :
    (review check_71cb0ec0684f_4 e = present check_71cb0ec0684f_4.mode ↔ eligible check_71cb0ec0684f_4 e ∧
      e.confirms check_71cb0ec0684f_4.conduct = .yes ∧ e.refutes check_71cb0ec0684f_4.conduct = .no) ∧
    (review check_71cb0ec0684f_4 e = absent check_71cb0ec0684f_4.mode ↔ eligible check_71cb0ec0684f_4 e ∧
      e.confirms check_71cb0ec0684f_4.conduct = .no ∧ e.refutes check_71cb0ec0684f_4.conduct = .yes) ∧
    (review check_71cb0ec0684f_4 e = .conflict ↔ eligible check_71cb0ec0684f_4 e ∧
      e.confirms check_71cb0ec0684f_4.conduct = .yes ∧ e.refutes check_71cb0ec0684f_4.conduct = .yes) :=
  outcomes check_71cb0ec0684f_4 e
example : tests check_71cb0ec0684f_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第五条（节选）　革命文物工作应当坚持中国共产党的领导，坚持马克思主义的指导地位，以社会主义核心价值观为引领，弘扬革命传统和革命文化，巩固全党全国各族人民团结奋斗的共同思想基础。
应为事项正反记录核对
-/
def check_2076cf565ee9_5 : Rule :=
  ⟨"革命文物工作", .duty, "坚持中国共产党的领导，坚持马克思主义的指导地位，以社会主义核心价值观为引领，弘扬革命传统和革命文化，巩固全党全国各族人民团结奋斗的共同思想基础"⟩
theorem rule_2076cf565ee9_5 (e : Evidence) :
    (review check_2076cf565ee9_5 e = present check_2076cf565ee9_5.mode ↔ eligible check_2076cf565ee9_5 e ∧
      e.confirms check_2076cf565ee9_5.conduct = .yes ∧ e.refutes check_2076cf565ee9_5.conduct = .no) ∧
    (review check_2076cf565ee9_5 e = absent check_2076cf565ee9_5.mode ↔ eligible check_2076cf565ee9_5 e ∧
      e.confirms check_2076cf565ee9_5.conduct = .no ∧ e.refutes check_2076cf565ee9_5.conduct = .yes) ∧
    (review check_2076cf565ee9_5 e = .conflict ↔ eligible check_2076cf565ee9_5 e ∧
      e.confirms check_2076cf565ee9_5.conduct = .yes ∧ e.refutes check_2076cf565ee9_5.conduct = .yes) :=
  outcomes check_2076cf565ee9_5 e
example : tests check_2076cf565ee9_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第六条（节选）　革命文物工作应当坚持政治属性和历史属性相统一,贯彻保护第一、加强管理、挖掘价值、有效利用、让文物活起来的新时代文物工作方针，实行党委领导、政府负责、部门协同、社会参与的工作机制。
应为事项正反记录核对
-/
def check_2076cf565ee9_6 : Rule :=
  ⟨"革命文物工作", .duty, "坚持政治属性和历史属性相统一,贯彻保护第一、加强管理、挖掘价值、有效利用、让文物活起来的新时代文物工作方针，实行党委领导、政府负责、部门协同、社会参与的工作机制"⟩
theorem rule_2076cf565ee9_6 (e : Evidence) :
    (review check_2076cf565ee9_6 e = present check_2076cf565ee9_6.mode ↔ eligible check_2076cf565ee9_6 e ∧
      e.confirms check_2076cf565ee9_6.conduct = .yes ∧ e.refutes check_2076cf565ee9_6.conduct = .no) ∧
    (review check_2076cf565ee9_6 e = absent check_2076cf565ee9_6.mode ↔ eligible check_2076cf565ee9_6 e ∧
      e.confirms check_2076cf565ee9_6.conduct = .no ∧ e.refutes check_2076cf565ee9_6.conduct = .yes) ∧
    (review check_2076cf565ee9_6 e = .conflict ↔ eligible check_2076cf565ee9_6 e ∧
      e.confirms check_2076cf565ee9_6.conduct = .yes ∧ e.refutes check_2076cf565ee9_6.conduct = .yes) :=
  outcomes check_2076cf565ee9_6 e
example : tests check_2076cf565ee9_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第七条（节选）　革命文物工作应当树立正确党史观、大历史观，弘扬伟大建党精神，引导人民知史爱党、知史爱国，不断坚定中国特色社会主义共同理想，为培养担当民族复兴大任的时代新人发挥积极作用。
应为事项正反记录核对
-/
def check_2076cf565ee9_7 : Rule :=
  ⟨"革命文物工作", .duty, "树立正确党史观、大历史观，弘扬伟大建党精神，引导人民知史爱党、知史爱国，不断坚定中国特色社会主义共同理想，为培养担当民族复兴大任的时代新人发挥积极作用"⟩
theorem rule_2076cf565ee9_7 (e : Evidence) :
    (review check_2076cf565ee9_7 e = present check_2076cf565ee9_7.mode ↔ eligible check_2076cf565ee9_7 e ∧
      e.confirms check_2076cf565ee9_7.conduct = .yes ∧ e.refutes check_2076cf565ee9_7.conduct = .no) ∧
    (review check_2076cf565ee9_7 e = absent check_2076cf565ee9_7.mode ↔ eligible check_2076cf565ee9_7 e ∧
      e.confirms check_2076cf565ee9_7.conduct = .no ∧ e.refutes check_2076cf565ee9_7.conduct = .yes) ∧
    (review check_2076cf565ee9_7 e = .conflict ↔ eligible check_2076cf565ee9_7 e ∧
      e.confirms check_2076cf565ee9_7.conduct = .yes ∧ e.refutes check_2076cf565ee9_7.conduct = .yes) :=
  outcomes check_2076cf565ee9_7 e
example : tests check_2076cf565ee9_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第八条（节选）　革命文物工作应当以铸牢中华民族共同体意识为主线，引导各族人民牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，推动各民族坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的高度认同。
应为事项正反记录核对
-/
def check_2076cf565ee9_8 : Rule :=
  ⟨"革命文物工作", .duty, "以铸牢中华民族共同体意识为主线，引导各族人民牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，推动各民族坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的高度认同"⟩
theorem rule_2076cf565ee9_8 (e : Evidence) :
    (review check_2076cf565ee9_8 e = present check_2076cf565ee9_8.mode ↔ eligible check_2076cf565ee9_8 e ∧
      e.confirms check_2076cf565ee9_8.conduct = .yes ∧ e.refutes check_2076cf565ee9_8.conduct = .no) ∧
    (review check_2076cf565ee9_8 e = absent check_2076cf565ee9_8.mode ↔ eligible check_2076cf565ee9_8 e ∧
      e.confirms check_2076cf565ee9_8.conduct = .no ∧ e.refutes check_2076cf565ee9_8.conduct = .yes) ∧
    (review check_2076cf565ee9_8 e = .conflict ↔ eligible check_2076cf565ee9_8 e ∧
      e.confirms check_2076cf565ee9_8.conduct = .yes ∧ e.refutes check_2076cf565ee9_8.conduct = .yes) :=
  outcomes check_2076cf565ee9_8 e
example : tests check_2076cf565ee9_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第十六条（节选）　旗县级以上人民政府财政部门及各预算单位在编制重点专项资金预算时，应当根据相应的标准体系，全面实行绩效管理，明确绩效目标，增强预算编制的科学性、准确性、完整性。
应为事项正反记录核对
-/
def check_2d1d29bf5950_16 : Rule :=
  ⟨"旗县级以上人民政府财政部门及各预算单位在编制重点专项资金预算时，", .duty, "根据相应的标准体系，全面实行绩效管理，明确绩效目标，增强预算编制的科学性、准确性、完整性"⟩
theorem rule_2d1d29bf5950_16 (e : Evidence) :
    (review check_2d1d29bf5950_16 e = present check_2d1d29bf5950_16.mode ↔ eligible check_2d1d29bf5950_16 e ∧
      e.confirms check_2d1d29bf5950_16.conduct = .yes ∧ e.refutes check_2d1d29bf5950_16.conduct = .no) ∧
    (review check_2d1d29bf5950_16 e = absent check_2d1d29bf5950_16.mode ↔ eligible check_2d1d29bf5950_16 e ∧
      e.confirms check_2d1d29bf5950_16.conduct = .no ∧ e.refutes check_2d1d29bf5950_16.conduct = .yes) ∧
    (review check_2d1d29bf5950_16 e = .conflict ↔ eligible check_2d1d29bf5950_16 e ∧
      e.confirms check_2d1d29bf5950_16.conduct = .yes ∧ e.refutes check_2d1d29bf5950_16.conduct = .yes) :=
  outcomes check_2d1d29bf5950_16 e
example : tests check_2d1d29bf5950_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第十三条（节选）　胡杨林保护规划应当根据保护对象、保护范围、资源状况和生态功能等编制，明确胡杨林保护目标任务、保障措施以及保护、修复、利用方式等内容。
应为事项正反记录核对
-/
def check_8a02c131fe2b_13 : Rule :=
  ⟨"胡杨林保护规划", .duty, "根据保护对象、保护范围、资源状况和生态功能等编制，明确胡杨林保护目标任务、保障措施以及保护、修复、利用方式等内容"⟩
theorem rule_8a02c131fe2b_13 (e : Evidence) :
    (review check_8a02c131fe2b_13 e = present check_8a02c131fe2b_13.mode ↔ eligible check_8a02c131fe2b_13 e ∧
      e.confirms check_8a02c131fe2b_13.conduct = .yes ∧ e.refutes check_8a02c131fe2b_13.conduct = .no) ∧
    (review check_8a02c131fe2b_13 e = absent check_8a02c131fe2b_13.mode ↔ eligible check_8a02c131fe2b_13 e ∧
      e.confirms check_8a02c131fe2b_13.conduct = .no ∧ e.refutes check_8a02c131fe2b_13.conduct = .yes) ∧
    (review check_8a02c131fe2b_13 e = .conflict ↔ eligible check_8a02c131fe2b_13 e ∧
      e.confirms check_8a02c131fe2b_13.conduct = .yes ∧ e.refutes check_8a02c131fe2b_13.conduct = .yes) :=
  outcomes check_8a02c131fe2b_13 e
example : tests check_8a02c131fe2b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三条（节选）　高速公路工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循科学规划、安全畅通、高效便民、保护环境、建设改造与养护并重的原则。
应为事项正反记录核对
-/
def check_3e52f676acb8_3 : Rule :=
  ⟨"高速公路工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循科学规划、安全畅通、高效便民、保护环境、建设改造与养护并重的原则"⟩
theorem rule_3e52f676acb8_3 (e : Evidence) :
    (review check_3e52f676acb8_3 e = present check_3e52f676acb8_3.mode ↔ eligible check_3e52f676acb8_3 e ∧
      e.confirms check_3e52f676acb8_3.conduct = .yes ∧ e.refutes check_3e52f676acb8_3.conduct = .no) ∧
    (review check_3e52f676acb8_3 e = absent check_3e52f676acb8_3.mode ↔ eligible check_3e52f676acb8_3 e ∧
      e.confirms check_3e52f676acb8_3.conduct = .no ∧ e.refutes check_3e52f676acb8_3.conduct = .yes) ∧
    (review check_3e52f676acb8_3 e = .conflict ↔ eligible check_3e52f676acb8_3 e ∧
      e.confirms check_3e52f676acb8_3.conduct = .yes ∧ e.refutes check_3e52f676acb8_3.conduct = .yes) :=
  outcomes check_3e52f676acb8_3 e
example : tests check_3e52f676acb8_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
