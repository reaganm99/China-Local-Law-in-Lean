import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第十三条（节选）　县级以上地方各级人民政府支持企业发展的其他专项资金应当适当向中小企业倾斜。
应为事项正反记录核对
-/
def check_34ba5e16deec_13 : Rule :=
  ⟨"县级以上地方各级人民政府支持企业发展的其他专项资金", .duty, "适当向中小企业倾斜"⟩
theorem rule_34ba5e16deec_13 (e : Evidence) :
    (review check_34ba5e16deec_13 e = present check_34ba5e16deec_13.mode ↔ eligible check_34ba5e16deec_13 e ∧
      e.confirms check_34ba5e16deec_13.conduct = .yes ∧ e.refutes check_34ba5e16deec_13.conduct = .no) ∧
    (review check_34ba5e16deec_13 e = absent check_34ba5e16deec_13.mode ↔ eligible check_34ba5e16deec_13 e ∧
      e.confirms check_34ba5e16deec_13.conduct = .no ∧ e.refutes check_34ba5e16deec_13.conduct = .yes) ∧
    (review check_34ba5e16deec_13 e = .conflict ↔ eligible check_34ba5e16deec_13 e ∧
      e.confirms check_34ba5e16deec_13.conduct = .yes ∧ e.refutes check_34ba5e16deec_13.conduct = .yes) :=
  outcomes check_34ba5e16deec_13 e
example : tests check_34ba5e16deec_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第十六条（节选）　重新建设应当确保校园规模和设施完整,符合国家规定的学校建设标准。
应为事项正反记录核对
-/
def check_605d6b3b40ef_16 : Rule :=
  ⟨"重新建设", .duty, "确保校园规模和设施完整,符合国家规定的学校建设标准"⟩
theorem rule_605d6b3b40ef_16 (e : Evidence) :
    (review check_605d6b3b40ef_16 e = present check_605d6b3b40ef_16.mode ↔ eligible check_605d6b3b40ef_16 e ∧
      e.confirms check_605d6b3b40ef_16.conduct = .yes ∧ e.refutes check_605d6b3b40ef_16.conduct = .no) ∧
    (review check_605d6b3b40ef_16 e = absent check_605d6b3b40ef_16.mode ↔ eligible check_605d6b3b40ef_16 e ∧
      e.confirms check_605d6b3b40ef_16.conduct = .no ∧ e.refutes check_605d6b3b40ef_16.conduct = .yes) ∧
    (review check_605d6b3b40ef_16 e = .conflict ↔ eligible check_605d6b3b40ef_16 e ∧
      e.confirms check_605d6b3b40ef_16.conduct = .yes ∧ e.refutes check_605d6b3b40ef_16.conduct = .yes) :=
  outcomes check_605d6b3b40ef_16 e
example : tests check_605d6b3b40ef_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第五十三条（节选）　县级以上地方人民政府应当以独立设置的学校为基本预算编制单位,按照义务教育教职工编制标准、工资标准、实际在校学生人数、学生人均预算内公用经费拨款标准和学校建设标准等,编制学校年度财政预算。
应为事项正反记录核对
-/
def check_605d6b3b40ef_53 : Rule :=
  ⟨"县级以上地方人民政府", .duty, "以独立设置的学校为基本预算编制单位,按照义务教育教职工编制标准、工资标准、实际在校学生人数、学生人均预算内公用经费拨款标准和学校建设标准等,编制学校年度财政预算"⟩
theorem rule_605d6b3b40ef_53 (e : Evidence) :
    (review check_605d6b3b40ef_53 e = present check_605d6b3b40ef_53.mode ↔ eligible check_605d6b3b40ef_53 e ∧
      e.confirms check_605d6b3b40ef_53.conduct = .yes ∧ e.refutes check_605d6b3b40ef_53.conduct = .no) ∧
    (review check_605d6b3b40ef_53 e = absent check_605d6b3b40ef_53.mode ↔ eligible check_605d6b3b40ef_53 e ∧
      e.confirms check_605d6b3b40ef_53.conduct = .no ∧ e.refutes check_605d6b3b40ef_53.conduct = .yes) ∧
    (review check_605d6b3b40ef_53 e = .conflict ↔ eligible check_605d6b3b40ef_53 e ∧
      e.confirms check_605d6b3b40ef_53.conduct = .yes ∧ e.refutes check_605d6b3b40ef_53.conduct = .yes) :=
  outcomes check_605d6b3b40ef_53 e
example : tests check_605d6b3b40ef_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第四十八条（节选）　为了便于代表执行代表职务，地方各级人民代表大会可以为本级人民代表大会代表制发代表证。
可选事项正反记录核对
-/
def check_2b47bed82cb9_48 : Rule :=
  ⟨"为了便于代表执行代表职务，地方各级人民代表大会", .choice, "为本级人民代表大会代表制发代表证"⟩
theorem rule_2b47bed82cb9_48 (e : Evidence) :
    (review check_2b47bed82cb9_48 e = present check_2b47bed82cb9_48.mode ↔ eligible check_2b47bed82cb9_48 e ∧
      e.confirms check_2b47bed82cb9_48.conduct = .yes ∧ e.refutes check_2b47bed82cb9_48.conduct = .no) ∧
    (review check_2b47bed82cb9_48 e = absent check_2b47bed82cb9_48.mode ↔ eligible check_2b47bed82cb9_48 e ∧
      e.confirms check_2b47bed82cb9_48.conduct = .no ∧ e.refutes check_2b47bed82cb9_48.conduct = .yes) ∧
    (review check_2b47bed82cb9_48 e = .conflict ↔ eligible check_2b47bed82cb9_48 e ∧
      e.confirms check_2b47bed82cb9_48.conduct = .yes ∧ e.refutes check_2b47bed82cb9_48.conduct = .yes) :=
  outcomes check_2b47bed82cb9_48 e
example : tests check_2b47bed82cb9_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十九条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_9dd5f7b353fc_49 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_9dd5f7b353fc_49 (e : Evidence) :
    (review check_9dd5f7b353fc_49 e = present check_9dd5f7b353fc_49.mode ↔ eligible check_9dd5f7b353fc_49 e ∧
      e.confirms check_9dd5f7b353fc_49.conduct = .yes ∧ e.refutes check_9dd5f7b353fc_49.conduct = .no) ∧
    (review check_9dd5f7b353fc_49 e = absent check_9dd5f7b353fc_49.mode ↔ eligible check_9dd5f7b353fc_49 e ∧
      e.confirms check_9dd5f7b353fc_49.conduct = .no ∧ e.refutes check_9dd5f7b353fc_49.conduct = .yes) ∧
    (review check_9dd5f7b353fc_49 e = .conflict ↔ eligible check_9dd5f7b353fc_49 e ∧
      e.confirms check_9dd5f7b353fc_49.conduct = .yes ∧ e.refutes check_9dd5f7b353fc_49.conduct = .yes) :=
  outcomes check_9dd5f7b353fc_49 e
example : tests check_9dd5f7b353fc_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第九条（节选）　公路建设应当按照国家和省规定的基本建设程序和有关规定进行，实行项目法人负责制度、招投标制度和工程监理制度。
应为事项正反记录核对
-/
def check_2767d51d3de0_9 : Rule :=
  ⟨"公路建设", .duty, "按照国家和省规定的基本建设程序和有关规定进行，实行项目法人负责制度、招投标制度和工程监理制度"⟩
theorem rule_2767d51d3de0_9 (e : Evidence) :
    (review check_2767d51d3de0_9 e = present check_2767d51d3de0_9.mode ↔ eligible check_2767d51d3de0_9 e ∧
      e.confirms check_2767d51d3de0_9.conduct = .yes ∧ e.refutes check_2767d51d3de0_9.conduct = .no) ∧
    (review check_2767d51d3de0_9 e = absent check_2767d51d3de0_9.mode ↔ eligible check_2767d51d3de0_9 e ∧
      e.confirms check_2767d51d3de0_9.conduct = .no ∧ e.refutes check_2767d51d3de0_9.conduct = .yes) ∧
    (review check_2767d51d3de0_9 e = .conflict ↔ eligible check_2767d51d3de0_9 e ∧
      e.confirms check_2767d51d3de0_9.conduct = .yes ∧ e.refutes check_2767d51d3de0_9.conduct = .yes) :=
  outcomes check_2767d51d3de0_9 e
example : tests check_2767d51d3de0_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第十三条（节选）　任何组织或者个人不得以退出农村土地承包经营权作为农户进城落户的条件。
禁止事项正反记录核对
-/
def check_80fe59cdfa5f_13 : Rule :=
  ⟨"任何组织或者个人", .ban, "以退出农村土地承包经营权作为农户进城落户的条件"⟩
theorem rule_80fe59cdfa5f_13 (e : Evidence) :
    (review check_80fe59cdfa5f_13 e = present check_80fe59cdfa5f_13.mode ↔ eligible check_80fe59cdfa5f_13 e ∧
      e.confirms check_80fe59cdfa5f_13.conduct = .yes ∧ e.refutes check_80fe59cdfa5f_13.conduct = .no) ∧
    (review check_80fe59cdfa5f_13 e = absent check_80fe59cdfa5f_13.mode ↔ eligible check_80fe59cdfa5f_13 e ∧
      e.confirms check_80fe59cdfa5f_13.conduct = .no ∧ e.refutes check_80fe59cdfa5f_13.conduct = .yes) ∧
    (review check_80fe59cdfa5f_13 e = .conflict ↔ eligible check_80fe59cdfa5f_13 e ∧
      e.confirms check_80fe59cdfa5f_13.conduct = .yes ∧ e.refutes check_80fe59cdfa5f_13.conduct = .yes) :=
  outcomes check_80fe59cdfa5f_13 e
example : tests check_80fe59cdfa5f_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第六条（节选）　多民族居住地区的居民委员会，应当有人数较少的民族的成员。
应为事项正反记录核对
-/
def check_28a1b24ab163_6 : Rule :=
  ⟨"多民族居住地区的居民委员会，", .duty, "有人数较少的民族的成员"⟩
theorem rule_28a1b24ab163_6 (e : Evidence) :
    (review check_28a1b24ab163_6 e = present check_28a1b24ab163_6.mode ↔ eligible check_28a1b24ab163_6 e ∧
      e.confirms check_28a1b24ab163_6.conduct = .yes ∧ e.refutes check_28a1b24ab163_6.conduct = .no) ∧
    (review check_28a1b24ab163_6 e = absent check_28a1b24ab163_6.mode ↔ eligible check_28a1b24ab163_6 e ∧
      e.confirms check_28a1b24ab163_6.conduct = .no ∧ e.refutes check_28a1b24ab163_6.conduct = .yes) ∧
    (review check_28a1b24ab163_6 e = .conflict ↔ eligible check_28a1b24ab163_6 e ∧
      e.confirms check_28a1b24ab163_6.conduct = .yes ∧ e.refutes check_28a1b24ab163_6.conduct = .yes) :=
  outcomes check_28a1b24ab163_6 e
example : tests check_28a1b24ab163_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第三十条（节选）　居民会议必须有过半数的人出席，才能举行。
应为事项正反记录核对
-/
def check_28a1b24ab163_30 : Rule :=
  ⟨"居民会议", .duty, "有过半数的人出席，才能举行"⟩
theorem rule_28a1b24ab163_30 (e : Evidence) :
    (review check_28a1b24ab163_30 e = present check_28a1b24ab163_30.mode ↔ eligible check_28a1b24ab163_30 e ∧
      e.confirms check_28a1b24ab163_30.conduct = .yes ∧ e.refutes check_28a1b24ab163_30.conduct = .no) ∧
    (review check_28a1b24ab163_30 e = absent check_28a1b24ab163_30.mode ↔ eligible check_28a1b24ab163_30 e ∧
      e.confirms check_28a1b24ab163_30.conduct = .no ∧ e.refutes check_28a1b24ab163_30.conduct = .yes) ∧
    (review check_28a1b24ab163_30 e = .conflict ↔ eligible check_28a1b24ab163_30 e ∧
      e.confirms check_28a1b24ab163_30.conduct = .yes ∧ e.refutes check_28a1b24ab163_30.conduct = .yes) :=
  outcomes check_28a1b24ab163_30 e
example : tests check_28a1b24ab163_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第十七条（节选）　父母或其他监护人必须保证适龄女童入学接受义务教育。
应为事项正反记录核对
-/
def check_b7a8eaecd83d_17 : Rule :=
  ⟨"父母或其他监护人", .duty, "保证适龄女童入学接受义务教育"⟩
theorem rule_b7a8eaecd83d_17 (e : Evidence) :
    (review check_b7a8eaecd83d_17 e = present check_b7a8eaecd83d_17.mode ↔ eligible check_b7a8eaecd83d_17 e ∧
      e.confirms check_b7a8eaecd83d_17.conduct = .yes ∧ e.refutes check_b7a8eaecd83d_17.conduct = .no) ∧
    (review check_b7a8eaecd83d_17 e = absent check_b7a8eaecd83d_17.mode ↔ eligible check_b7a8eaecd83d_17 e ∧
      e.confirms check_b7a8eaecd83d_17.conduct = .no ∧ e.refutes check_b7a8eaecd83d_17.conduct = .yes) ∧
    (review check_b7a8eaecd83d_17 e = .conflict ↔ eligible check_b7a8eaecd83d_17 e ∧
      e.confirms check_b7a8eaecd83d_17.conduct = .yes ∧ e.refutes check_b7a8eaecd83d_17.conduct = .yes) :=
  outcomes check_b7a8eaecd83d_17 e
example : tests check_b7a8eaecd83d_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第二十五条（节选）　女职工在经期、孕期、哺乳期受特殊保护，用人单位应当酌情减少劳动定额，缩短劳动时间，减轻劳动强度。
应为事项正反记录核对
-/
def check_b7a8eaecd83d_25 : Rule :=
  ⟨"女职工在经期、孕期、哺乳期受特殊保护，用人单位", .duty, "酌情减少劳动定额，缩短劳动时间，减轻劳动强度"⟩
theorem rule_b7a8eaecd83d_25 (e : Evidence) :
    (review check_b7a8eaecd83d_25 e = present check_b7a8eaecd83d_25.mode ↔ eligible check_b7a8eaecd83d_25 e ∧
      e.confirms check_b7a8eaecd83d_25.conduct = .yes ∧ e.refutes check_b7a8eaecd83d_25.conduct = .no) ∧
    (review check_b7a8eaecd83d_25 e = absent check_b7a8eaecd83d_25.mode ↔ eligible check_b7a8eaecd83d_25 e ∧
      e.confirms check_b7a8eaecd83d_25.conduct = .no ∧ e.refutes check_b7a8eaecd83d_25.conduct = .yes) ∧
    (review check_b7a8eaecd83d_25 e = .conflict ↔ eligible check_b7a8eaecd83d_25 e ∧
      e.confirms check_b7a8eaecd83d_25.conduct = .yes ∧ e.refutes check_b7a8eaecd83d_25.conduct = .yes) :=
  outcomes check_b7a8eaecd83d_25 e
example : tests check_b7a8eaecd83d_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第十六条（节选）　工会主席、副主席、委员在任期未满时，不得强制其提前退休、解除或者终止其劳动合同。
禁止事项正反记录核对
-/
def check_77dc3832dd4d_16 : Rule :=
  ⟨"工会主席、副主席、委员在任期未满时，", .ban, "强制其提前退休、解除或者终止其劳动合同"⟩
theorem rule_77dc3832dd4d_16 (e : Evidence) :
    (review check_77dc3832dd4d_16 e = present check_77dc3832dd4d_16.mode ↔ eligible check_77dc3832dd4d_16 e ∧
      e.confirms check_77dc3832dd4d_16.conduct = .yes ∧ e.refutes check_77dc3832dd4d_16.conduct = .no) ∧
    (review check_77dc3832dd4d_16 e = absent check_77dc3832dd4d_16.mode ↔ eligible check_77dc3832dd4d_16 e ∧
      e.confirms check_77dc3832dd4d_16.conduct = .no ∧ e.refutes check_77dc3832dd4d_16.conduct = .yes) ∧
    (review check_77dc3832dd4d_16 e = .conflict ↔ eligible check_77dc3832dd4d_16 e ∧
      e.confirms check_77dc3832dd4d_16.conduct = .yes ∧ e.refutes check_77dc3832dd4d_16.conduct = .yes) :=
  outcomes check_77dc3832dd4d_16 e
example : tests check_77dc3832dd4d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十一条（节选）　企业、事业单位、社会组织发生停工、怠工事件，工会应当代表职工同企业、事业单位、社会组织或者有关方面协商，并向上级工会报告，反映职工的意见和要求，提出解决意见。
应为事项正反记录核对
-/
def check_77dc3832dd4d_31 : Rule :=
  ⟨"企业、事业单位、社会组织发生停工、怠工事件，工会", .duty, "代表职工同企业、事业单位、社会组织或者有关方面协商，并向上级工会报告，反映职工的意见和要求，提出解决意见"⟩
theorem rule_77dc3832dd4d_31 (e : Evidence) :
    (review check_77dc3832dd4d_31 e = present check_77dc3832dd4d_31.mode ↔ eligible check_77dc3832dd4d_31 e ∧
      e.confirms check_77dc3832dd4d_31.conduct = .yes ∧ e.refutes check_77dc3832dd4d_31.conduct = .no) ∧
    (review check_77dc3832dd4d_31 e = absent check_77dc3832dd4d_31.mode ↔ eligible check_77dc3832dd4d_31 e ∧
      e.confirms check_77dc3832dd4d_31.conduct = .no ∧ e.refutes check_77dc3832dd4d_31.conduct = .yes) ∧
    (review check_77dc3832dd4d_31 e = .conflict ↔ eligible check_77dc3832dd4d_31 e ∧
      e.confirms check_77dc3832dd4d_31.conduct = .yes ∧ e.refutes check_77dc3832dd4d_31.conduct = .yes) :=
  outcomes check_77dc3832dd4d_31 e
example : tests check_77dc3832dd4d_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五十条（节选）　人民政府和单位行政方面拨给工会使用的不动产，工会享有占有、使用和收益的权利，任何组织和个人不得侵占和随意调拨。
禁止事项正反记录核对
-/
def check_77dc3832dd4d_50 : Rule :=
  ⟨"人民政府和单位行政方面拨给工会使用的不动产，工会享有占有、使用和收益的权利，任何组织和个人", .ban, "侵占和随意调拨"⟩
theorem rule_77dc3832dd4d_50 (e : Evidence) :
    (review check_77dc3832dd4d_50 e = present check_77dc3832dd4d_50.mode ↔ eligible check_77dc3832dd4d_50 e ∧
      e.confirms check_77dc3832dd4d_50.conduct = .yes ∧ e.refutes check_77dc3832dd4d_50.conduct = .no) ∧
    (review check_77dc3832dd4d_50 e = absent check_77dc3832dd4d_50.mode ↔ eligible check_77dc3832dd4d_50 e ∧
      e.confirms check_77dc3832dd4d_50.conduct = .no ∧ e.refutes check_77dc3832dd4d_50.conduct = .yes) ∧
    (review check_77dc3832dd4d_50 e = .conflict ↔ eligible check_77dc3832dd4d_50 e ∧
      e.confirms check_77dc3832dd4d_50.conduct = .yes ∧ e.refutes check_77dc3832dd4d_50.conduct = .yes) :=
  outcomes check_77dc3832dd4d_50 e
example : tests check_77dc3832dd4d_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第七条（节选）　归侨、侨眷投资开发经营荒山、荒地、滩涂，以及在贫穷、边远地区和民族地区进行投资开发或者从事农、林、牧、渔业生产，各级人民政府应当在信贷、资金、土地使用等方面给予支持，在税收方面按国家规定减免。
应为事项正反记录核对
-/
def check_140b3322df49_7 : Rule :=
  ⟨"归侨、侨眷投资开发经营荒山、荒地、滩涂，以及在贫穷、边远地区和民族地区进行投资开发或者从事农、林、牧、渔业生产，各级人民政府", .duty, "在信贷、资金、土地使用等方面给予支持，在税收方面按国家规定减免"⟩
theorem rule_140b3322df49_7 (e : Evidence) :
    (review check_140b3322df49_7 e = present check_140b3322df49_7.mode ↔ eligible check_140b3322df49_7 e ∧
      e.confirms check_140b3322df49_7.conduct = .yes ∧ e.refutes check_140b3322df49_7.conduct = .no) ∧
    (review check_140b3322df49_7 e = absent check_140b3322df49_7.mode ↔ eligible check_140b3322df49_7 e ∧
      e.confirms check_140b3322df49_7.conduct = .no ∧ e.refutes check_140b3322df49_7.conduct = .yes) ∧
    (review check_140b3322df49_7 e = .conflict ↔ eligible check_140b3322df49_7 e ∧
      e.confirms check_140b3322df49_7.conduct = .yes ∧ e.refutes check_140b3322df49_7.conduct = .yes) :=
  outcomes check_140b3322df49_7 e
example : tests check_140b3322df49_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第二十条（节选）　开办扰动地表、损坏地貌植被并进行土石方开挖、填筑、转运、堆存的生产建设项目，生产建设单位应当编制水土保持方案，报县级以上地方人民政府水行政主管部门审批，并按照经批准的水土保持方案，采取水土流失预防和治理措施。
应为事项正反记录核对
-/
def check_6442fbee8fb4_20 : Rule :=
  ⟨"开办扰动地表、损坏地貌植被并进行土石方开挖、填筑、转运、堆存的生产建设项目，生产建设单位", .duty, "编制水土保持方案，报县级以上地方人民政府水行政主管部门审批，并按照经批准的水土保持方案，采取水土流失预防和治理措施"⟩
theorem rule_6442fbee8fb4_20 (e : Evidence) :
    (review check_6442fbee8fb4_20 e = present check_6442fbee8fb4_20.mode ↔ eligible check_6442fbee8fb4_20 e ∧
      e.confirms check_6442fbee8fb4_20.conduct = .yes ∧ e.refutes check_6442fbee8fb4_20.conduct = .no) ∧
    (review check_6442fbee8fb4_20 e = absent check_6442fbee8fb4_20.mode ↔ eligible check_6442fbee8fb4_20 e ∧
      e.confirms check_6442fbee8fb4_20.conduct = .no ∧ e.refutes check_6442fbee8fb4_20.conduct = .yes) ∧
    (review check_6442fbee8fb4_20 e = .conflict ↔ eligible check_6442fbee8fb4_20 e ∧
      e.confirms check_6442fbee8fb4_20.conduct = .yes ∧ e.refutes check_6442fbee8fb4_20.conduct = .yes) :=
  outcomes check_6442fbee8fb4_20 e
example : tests check_6442fbee8fb4_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二十六条（节选）　直接从江河、湖泊、水库或者地下取用水资源的单位和个人，应当按照国家取水许可制度的规定，向当地水行政主管部门申请取水许可证，并按国家和省的有关规定缴纳水资源费。
应为事项正反记录核对
-/
def check_86573cdf3649_26 : Rule :=
  ⟨"直接从江河、湖泊、水库或者地下取用水资源的单位和个人，", .duty, "按照国家取水许可制度的规定，向当地水行政主管部门申请取水许可证，并按国家和省的有关规定缴纳水资源费"⟩
theorem rule_86573cdf3649_26 (e : Evidence) :
    (review check_86573cdf3649_26 e = present check_86573cdf3649_26.mode ↔ eligible check_86573cdf3649_26 e ∧
      e.confirms check_86573cdf3649_26.conduct = .yes ∧ e.refutes check_86573cdf3649_26.conduct = .no) ∧
    (review check_86573cdf3649_26 e = absent check_86573cdf3649_26.mode ↔ eligible check_86573cdf3649_26 e ∧
      e.confirms check_86573cdf3649_26.conduct = .no ∧ e.refutes check_86573cdf3649_26.conduct = .yes) ∧
    (review check_86573cdf3649_26 e = .conflict ↔ eligible check_86573cdf3649_26 e ∧
      e.confirms check_86573cdf3649_26.conduct = .yes ∧ e.refutes check_86573cdf3649_26.conduct = .yes) :=
  outcomes check_86573cdf3649_26 e
example : tests check_86573cdf3649_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第二十五条（节选）　受洪水威胁地区的油气田、管道、铁路、公路、矿山、电力、电信等企业、事业单位应当自筹资金，兴建必要的防洪自保工程，保证工程设施正常运行。
应为事项正反记录核对
-/
def check_45377f78dd0a_25 : Rule :=
  ⟨"受洪水威胁地区的油气田、管道、铁路、公路、矿山、电力、电信等企业、事业单位", .duty, "自筹资金，兴建必要的防洪自保工程，保证工程设施正常运行"⟩
theorem rule_45377f78dd0a_25 (e : Evidence) :
    (review check_45377f78dd0a_25 e = present check_45377f78dd0a_25.mode ↔ eligible check_45377f78dd0a_25 e ∧
      e.confirms check_45377f78dd0a_25.conduct = .yes ∧ e.refutes check_45377f78dd0a_25.conduct = .no) ∧
    (review check_45377f78dd0a_25 e = absent check_45377f78dd0a_25.mode ↔ eligible check_45377f78dd0a_25 e ∧
      e.confirms check_45377f78dd0a_25.conduct = .no ∧ e.refutes check_45377f78dd0a_25.conduct = .yes) ∧
    (review check_45377f78dd0a_25 e = .conflict ↔ eligible check_45377f78dd0a_25 e ∧
      e.confirms check_45377f78dd0a_25.conduct = .yes ∧ e.refutes check_45377f78dd0a_25.conduct = .yes) :=
  outcomes check_45377f78dd0a_25 e
example : tests check_45377f78dd0a_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十三条（节选）　单位规定专业技术人员必须参加的由本单位组织的继续教育培训，所需经费主要由单位负担。
应为事项正反记录核对
-/
def check_0330694142d5_13 : Rule :=
  ⟨"单位规定专业技术人员", .duty, "参加的由本单位组织的继续教育培训，所需经费主要由单位负担"⟩
theorem rule_0330694142d5_13 (e : Evidence) :
    (review check_0330694142d5_13 e = present check_0330694142d5_13.mode ↔ eligible check_0330694142d5_13 e ∧
      e.confirms check_0330694142d5_13.conduct = .yes ∧ e.refutes check_0330694142d5_13.conduct = .no) ∧
    (review check_0330694142d5_13 e = absent check_0330694142d5_13.mode ↔ eligible check_0330694142d5_13 e ∧
      e.confirms check_0330694142d5_13.conduct = .no ∧ e.refutes check_0330694142d5_13.conduct = .yes) ∧
    (review check_0330694142d5_13 e = .conflict ↔ eligible check_0330694142d5_13 e ∧
      e.confirms check_0330694142d5_13.conduct = .yes ∧ e.refutes check_0330694142d5_13.conduct = .yes) :=
  outcomes check_0330694142d5_13 e
example : tests check_0330694142d5_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十六条（节选）　进入世界遗产地的任何单位和个人，应当爱护世界遗产资源和各项设施，遵守有关规定，维护公共秩序和环境卫生，保护生态环境。
应为事项正反记录核对
-/
def check_bd567fc22f64_36 : Rule :=
  ⟨"进入世界遗产地的任何单位和个人，", .duty, "爱护世界遗产资源和各项设施，遵守有关规定，维护公共秩序和环境卫生，保护生态环境"⟩
theorem rule_bd567fc22f64_36 (e : Evidence) :
    (review check_bd567fc22f64_36 e = present check_bd567fc22f64_36.mode ↔ eligible check_bd567fc22f64_36 e ∧
      e.confirms check_bd567fc22f64_36.conduct = .yes ∧ e.refutes check_bd567fc22f64_36.conduct = .no) ∧
    (review check_bd567fc22f64_36 e = absent check_bd567fc22f64_36.mode ↔ eligible check_bd567fc22f64_36 e ∧
      e.confirms check_bd567fc22f64_36.conduct = .no ∧ e.refutes check_bd567fc22f64_36.conduct = .yes) ∧
    (review check_bd567fc22f64_36 e = .conflict ↔ eligible check_bd567fc22f64_36 e ∧
      e.confirms check_bd567fc22f64_36.conduct = .yes ∧ e.refutes check_bd567fc22f64_36.conduct = .yes) :=
  outcomes check_bd567fc22f64_36 e
example : tests check_bd567fc22f64_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第三十六条（节选）　县级以上地方人民政府有关部门应当建立传统农耕文化保护档案和数据库，对传统农耕文化进行真实、全面和系统的记录。
应为事项正反记录核对
-/
def check_4f55605d201f_36 : Rule :=
  ⟨"县级以上地方人民政府有关部门", .duty, "建立传统农耕文化保护档案和数据库，对传统农耕文化进行真实、全面和系统的记录"⟩
theorem rule_4f55605d201f_36 (e : Evidence) :
    (review check_4f55605d201f_36 e = present check_4f55605d201f_36.mode ↔ eligible check_4f55605d201f_36 e ∧
      e.confirms check_4f55605d201f_36.conduct = .yes ∧ e.refutes check_4f55605d201f_36.conduct = .no) ∧
    (review check_4f55605d201f_36 e = absent check_4f55605d201f_36.mode ↔ eligible check_4f55605d201f_36 e ∧
      e.confirms check_4f55605d201f_36.conduct = .no ∧ e.refutes check_4f55605d201f_36.conduct = .yes) ∧
    (review check_4f55605d201f_36 e = .conflict ↔ eligible check_4f55605d201f_36 e ∧
      e.confirms check_4f55605d201f_36.conduct = .yes ∧ e.refutes check_4f55605d201f_36.conduct = .yes) :=
  outcomes check_4f55605d201f_36 e
example : tests check_4f55605d201f_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第四十二条（节选）　有关机关、组织应当探索建立代表建议、批评和意见办理工作评估和激励机制，通过专题调研、听取汇报、经验交流等形式，对代表建议、批评和意见办理工作进行督办。
应为事项正反记录核对
-/
def check_fd90b509d8b8_42 : Rule :=
  ⟨"有关机关、组织", .duty, "探索建立代表建议、批评和意见办理工作评估和激励机制，通过专题调研、听取汇报、经验交流等形式，对代表建议、批评和意见办理工作进行督办"⟩
theorem rule_fd90b509d8b8_42 (e : Evidence) :
    (review check_fd90b509d8b8_42 e = present check_fd90b509d8b8_42.mode ↔ eligible check_fd90b509d8b8_42 e ∧
      e.confirms check_fd90b509d8b8_42.conduct = .yes ∧ e.refutes check_fd90b509d8b8_42.conduct = .no) ∧
    (review check_fd90b509d8b8_42 e = absent check_fd90b509d8b8_42.mode ↔ eligible check_fd90b509d8b8_42 e ∧
      e.confirms check_fd90b509d8b8_42.conduct = .no ∧ e.refutes check_fd90b509d8b8_42.conduct = .yes) ∧
    (review check_fd90b509d8b8_42 e = .conflict ↔ eligible check_fd90b509d8b8_42 e ∧
      e.confirms check_fd90b509d8b8_42.conduct = .yes ∧ e.refutes check_fd90b509d8b8_42.conduct = .yes) :=
  outcomes check_fd90b509d8b8_42 e
example : tests check_fd90b509d8b8_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_1760ab9b4aa8_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_1760ab9b4aa8_6 (e : Evidence) :
    (review check_1760ab9b4aa8_6 e = present check_1760ab9b4aa8_6.mode ↔ eligible check_1760ab9b4aa8_6 e ∧
      e.confirms check_1760ab9b4aa8_6.conduct = .yes ∧ e.refutes check_1760ab9b4aa8_6.conduct = .no) ∧
    (review check_1760ab9b4aa8_6 e = absent check_1760ab9b4aa8_6.mode ↔ eligible check_1760ab9b4aa8_6 e ∧
      e.confirms check_1760ab9b4aa8_6.conduct = .no ∧ e.refutes check_1760ab9b4aa8_6.conduct = .yes) ∧
    (review check_1760ab9b4aa8_6 e = .conflict ↔ eligible check_1760ab9b4aa8_6 e ∧
      e.confirms check_1760ab9b4aa8_6.conduct = .yes ∧ e.refutes check_1760ab9b4aa8_6.conduct = .yes) :=
  outcomes check_1760ab9b4aa8_6 e
example : tests check_1760ab9b4aa8_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二条（节选）　省人民代表大会常务委员会任免国家机关工作人员，应当坚持中国共产党的领导，坚持任人唯贤、德才兼备、群众公认、注重实绩的原则和干部革命化、年轻化、知识化、专业化的要求，充分发扬民主，严格依照宪法、法律规定的程序办理。
应为事项正反记录核对
-/
def check_18882679a19f_2 : Rule :=
  ⟨"省人民代表大会常务委员会任免国家机关工作人员，", .duty, "坚持中国共产党的领导，坚持任人唯贤、德才兼备、群众公认、注重实绩的原则和干部革命化、年轻化、知识化、专业化的要求，充分发扬民主，严格依照宪法、法律规定的程序办理"⟩
theorem rule_18882679a19f_2 (e : Evidence) :
    (review check_18882679a19f_2 e = present check_18882679a19f_2.mode ↔ eligible check_18882679a19f_2 e ∧
      e.confirms check_18882679a19f_2.conduct = .yes ∧ e.refutes check_18882679a19f_2.conduct = .no) ∧
    (review check_18882679a19f_2 e = absent check_18882679a19f_2.mode ↔ eligible check_18882679a19f_2 e ∧
      e.confirms check_18882679a19f_2.conduct = .no ∧ e.refutes check_18882679a19f_2.conduct = .yes) ∧
    (review check_18882679a19f_2 e = .conflict ↔ eligible check_18882679a19f_2 e ∧
      e.confirms check_18882679a19f_2.conduct = .yes ∧ e.refutes check_18882679a19f_2.conduct = .yes) :=
  outcomes check_18882679a19f_2 e
example : tests check_18882679a19f_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第三十三条（节选）　有关机关辞退由省人民代表大会常务委员会任命的国家机关工作人员，应当在省人民代表大会常务委员会免去或者撤销其职务后再办理辞退手续。
应为事项正反记录核对
-/
def check_18882679a19f_33 : Rule :=
  ⟨"有关机关辞退由省人民代表大会常务委员会任命的国家机关工作人员，", .duty, "在省人民代表大会常务委员会免去或者撤销其职务后再办理辞退手续"⟩
theorem rule_18882679a19f_33 (e : Evidence) :
    (review check_18882679a19f_33 e = present check_18882679a19f_33.mode ↔ eligible check_18882679a19f_33 e ∧
      e.confirms check_18882679a19f_33.conduct = .yes ∧ e.refutes check_18882679a19f_33.conduct = .no) ∧
    (review check_18882679a19f_33 e = absent check_18882679a19f_33.mode ↔ eligible check_18882679a19f_33 e ∧
      e.confirms check_18882679a19f_33.conduct = .no ∧ e.refutes check_18882679a19f_33.conduct = .yes) ∧
    (review check_18882679a19f_33 e = .conflict ↔ eligible check_18882679a19f_33 e ∧
      e.confirms check_18882679a19f_33.conduct = .yes ∧ e.refutes check_18882679a19f_33.conduct = .yes) :=
  outcomes check_18882679a19f_33 e
example : tests check_18882679a19f_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十三条（节选）　调查委员会应当向常务委员会提出调查报告。
应为事项正反记录核对
-/
def check_ccd1be703674_33 : Rule :=
  ⟨"调查委员会", .duty, "向常务委员会提出调查报告"⟩
theorem rule_ccd1be703674_33 (e : Evidence) :
    (review check_ccd1be703674_33 e = present check_ccd1be703674_33.mode ↔ eligible check_ccd1be703674_33 e ∧
      e.confirms check_ccd1be703674_33.conduct = .yes ∧ e.refutes check_ccd1be703674_33.conduct = .no) ∧
    (review check_ccd1be703674_33 e = absent check_ccd1be703674_33.mode ↔ eligible check_ccd1be703674_33 e ∧
      e.confirms check_ccd1be703674_33.conduct = .no ∧ e.refutes check_ccd1be703674_33.conduct = .yes) ∧
    (review check_ccd1be703674_33 e = .conflict ↔ eligible check_ccd1be703674_33 e ∧
      e.confirms check_ccd1be703674_33.conduct = .yes ∧ e.refutes check_ccd1be703674_33.conduct = .yes) :=
  outcomes check_ccd1be703674_33 e
example : tests check_ccd1be703674_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十六条（节选）　主席团认为必要时，可以将受质询机关的答复印发会议。
可选事项正反记录核对
-/
def check_9e9f764b8b56_56 : Rule :=
  ⟨"主席团认为必要时，", .choice, "将受质询机关的答复印发会议"⟩
theorem rule_9e9f764b8b56_56 (e : Evidence) :
    (review check_9e9f764b8b56_56 e = present check_9e9f764b8b56_56.mode ↔ eligible check_9e9f764b8b56_56 e ∧
      e.confirms check_9e9f764b8b56_56.conduct = .yes ∧ e.refutes check_9e9f764b8b56_56.conduct = .no) ∧
    (review check_9e9f764b8b56_56 e = absent check_9e9f764b8b56_56.mode ↔ eligible check_9e9f764b8b56_56 e ∧
      e.confirms check_9e9f764b8b56_56.conduct = .no ∧ e.refutes check_9e9f764b8b56_56.conduct = .yes) ∧
    (review check_9e9f764b8b56_56 e = .conflict ↔ eligible check_9e9f764b8b56_56 e ∧
      e.confirms check_9e9f764b8b56_56.conduct = .yes ∧ e.refutes check_9e9f764b8b56_56.conduct = .yes) :=
  outcomes check_9e9f764b8b56_56 e
example : tests check_9e9f764b8b56_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十一条（节选）　省人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_9e9f764b8b56_61 : Rule :=
  ⟨"省人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_9e9f764b8b56_61 (e : Evidence) :
    (review check_9e9f764b8b56_61 e = present check_9e9f764b8b56_61.mode ↔ eligible check_9e9f764b8b56_61 e ∧
      e.confirms check_9e9f764b8b56_61.conduct = .yes ∧ e.refutes check_9e9f764b8b56_61.conduct = .no) ∧
    (review check_9e9f764b8b56_61 e = absent check_9e9f764b8b56_61.mode ↔ eligible check_9e9f764b8b56_61 e ∧
      e.confirms check_9e9f764b8b56_61.conduct = .no ∧ e.refutes check_9e9f764b8b56_61.conduct = .yes) ∧
    (review check_9e9f764b8b56_61 e = .conflict ↔ eligible check_9e9f764b8b56_61 e ∧
      e.confirms check_9e9f764b8b56_61.conduct = .yes ∧ e.refutes check_9e9f764b8b56_61.conduct = .yes) :=
  outcomes check_9e9f764b8b56_61 e
example : tests check_9e9f764b8b56_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第八条（节选）　人民调解委员会应当有妇女委员。
应为事项正反记录核对
-/
def check_93e482a949c5_8 : Rule :=
  ⟨"人民调解委员会", .duty, "有妇女委员"⟩
theorem rule_93e482a949c5_8 (e : Evidence) :
    (review check_93e482a949c5_8 e = present check_93e482a949c5_8.mode ↔ eligible check_93e482a949c5_8 e ∧
      e.confirms check_93e482a949c5_8.conduct = .yes ∧ e.refutes check_93e482a949c5_8.conduct = .no) ∧
    (review check_93e482a949c5_8 e = absent check_93e482a949c5_8.mode ↔ eligible check_93e482a949c5_8 e ∧
      e.confirms check_93e482a949c5_8.conduct = .no ∧ e.refutes check_93e482a949c5_8.conduct = .yes) ∧
    (review check_93e482a949c5_8 e = .conflict ↔ eligible check_93e482a949c5_8 e ∧
      e.confirms check_93e482a949c5_8.conduct = .yes ∧ e.refutes check_93e482a949c5_8.conduct = .yes) :=
  outcomes check_93e482a949c5_8 e
example : tests check_93e482a949c5_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二十八条（节选）　经人民调解委员会调解达成的有民事权利义务内容的调解协议具有民事合同性质，当事人应当自觉履行。
应为事项正反记录核对
-/
def check_93e482a949c5_28 : Rule :=
  ⟨"经人民调解委员会调解达成的有民事权利义务内容的调解协议具有民事合同性质，当事人", .duty, "自觉履行"⟩
theorem rule_93e482a949c5_28 (e : Evidence) :
    (review check_93e482a949c5_28 e = present check_93e482a949c5_28.mode ↔ eligible check_93e482a949c5_28 e ∧
      e.confirms check_93e482a949c5_28.conduct = .yes ∧ e.refutes check_93e482a949c5_28.conduct = .no) ∧
    (review check_93e482a949c5_28 e = absent check_93e482a949c5_28.mode ↔ eligible check_93e482a949c5_28 e ∧
      e.confirms check_93e482a949c5_28.conduct = .no ∧ e.refutes check_93e482a949c5_28.conduct = .yes) ∧
    (review check_93e482a949c5_28 e = .conflict ↔ eligible check_93e482a949c5_28 e ∧
      e.confirms check_93e482a949c5_28.conduct = .yes ∧ e.refutes check_93e482a949c5_28.conduct = .yes) :=
  outcomes check_93e482a949c5_28 e
example : tests check_93e482a949c5_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十六条（节选）　对少数基本生活必需品和重要的农业生产资料，经营者因执行政府定价造成的政策性亏损，政府应当分别情况，给予适当补贴，或者采取其他政策性补偿措施。
应为事项正反记录核对
-/
def check_b18bf3acba7a_16 : Rule :=
  ⟨"对少数基本生活必需品和重要的农业生产资料，经营者因执行政府定价造成的政策性亏损，政府", .duty, "分别情况，给予适当补贴，或者采取其他政策性补偿措施"⟩
theorem rule_b18bf3acba7a_16 (e : Evidence) :
    (review check_b18bf3acba7a_16 e = present check_b18bf3acba7a_16.mode ↔ eligible check_b18bf3acba7a_16 e ∧
      e.confirms check_b18bf3acba7a_16.conduct = .yes ∧ e.refutes check_b18bf3acba7a_16.conduct = .no) ∧
    (review check_b18bf3acba7a_16 e = absent check_b18bf3acba7a_16.mode ↔ eligible check_b18bf3acba7a_16 e ∧
      e.confirms check_b18bf3acba7a_16.conduct = .no ∧ e.refutes check_b18bf3acba7a_16.conduct = .yes) ∧
    (review check_b18bf3acba7a_16 e = .conflict ↔ eligible check_b18bf3acba7a_16 e ∧
      e.confirms check_b18bf3acba7a_16.conduct = .yes ∧ e.refutes check_b18bf3acba7a_16.conduct = .yes) :=
  outcomes check_b18bf3acba7a_16 e
example : tests check_b18bf3acba7a_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第十一条（节选）　行政机关应当保障企业平等参与市场竞争。
应为事项正反记录核对
-/
def check_858059421c4d_11 : Rule :=
  ⟨"行政机关", .duty, "保障企业平等参与市场竞争"⟩
theorem rule_858059421c4d_11 (e : Evidence) :
    (review check_858059421c4d_11 e = present check_858059421c4d_11.mode ↔ eligible check_858059421c4d_11 e ∧
      e.confirms check_858059421c4d_11.conduct = .yes ∧ e.refutes check_858059421c4d_11.conduct = .no) ∧
    (review check_858059421c4d_11 e = absent check_858059421c4d_11.mode ↔ eligible check_858059421c4d_11 e ∧
      e.confirms check_858059421c4d_11.conduct = .no ∧ e.refutes check_858059421c4d_11.conduct = .yes) ∧
    (review check_858059421c4d_11 e = .conflict ↔ eligible check_858059421c4d_11 e ∧
      e.confirms check_858059421c4d_11.conduct = .yes ∧ e.refutes check_858059421c4d_11.conduct = .yes) :=
  outcomes check_858059421c4d_11 e
example : tests check_858059421c4d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第二十二条（节选）　市场监管部门应当根据企业自主申报的经营范围，明确告知企业需要办理的许可事项，并将市场主体注册登记信息推送相关主管部门。
应为事项正反记录核对
-/
def check_09cb5b8524e2_22 : Rule :=
  ⟨"市场监管部门", .duty, "根据企业自主申报的经营范围，明确告知企业需要办理的许可事项，并将市场主体注册登记信息推送相关主管部门"⟩
theorem rule_09cb5b8524e2_22 (e : Evidence) :
    (review check_09cb5b8524e2_22 e = present check_09cb5b8524e2_22.mode ↔ eligible check_09cb5b8524e2_22 e ∧
      e.confirms check_09cb5b8524e2_22.conduct = .yes ∧ e.refutes check_09cb5b8524e2_22.conduct = .no) ∧
    (review check_09cb5b8524e2_22 e = absent check_09cb5b8524e2_22.mode ↔ eligible check_09cb5b8524e2_22 e ∧
      e.confirms check_09cb5b8524e2_22.conduct = .no ∧ e.refutes check_09cb5b8524e2_22.conduct = .yes) ∧
    (review check_09cb5b8524e2_22 e = .conflict ↔ eligible check_09cb5b8524e2_22 e ∧
      e.confirms check_09cb5b8524e2_22.conduct = .yes ∧ e.refutes check_09cb5b8524e2_22.conduct = .yes) :=
  outcomes check_09cb5b8524e2_22 e
example : tests check_09cb5b8524e2_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第二十五条（节选）　对设立后未开展生产经营活动或者申请注销登记时无债权债务的市场主体，可以按照简易程序快速办理注销。
可选事项正反记录核对
-/
def check_09cb5b8524e2_25 : Rule :=
  ⟨"对设立后未开展生产经营活动或者申请注销登记时无债权债务的市场主体，", .choice, "按照简易程序快速办理注销"⟩
theorem rule_09cb5b8524e2_25 (e : Evidence) :
    (review check_09cb5b8524e2_25 e = present check_09cb5b8524e2_25.mode ↔ eligible check_09cb5b8524e2_25 e ∧
      e.confirms check_09cb5b8524e2_25.conduct = .yes ∧ e.refutes check_09cb5b8524e2_25.conduct = .no) ∧
    (review check_09cb5b8524e2_25 e = absent check_09cb5b8524e2_25.mode ↔ eligible check_09cb5b8524e2_25 e ∧
      e.confirms check_09cb5b8524e2_25.conduct = .no ∧ e.refutes check_09cb5b8524e2_25.conduct = .yes) ∧
    (review check_09cb5b8524e2_25 e = .conflict ↔ eligible check_09cb5b8524e2_25 e ∧
      e.confirms check_09cb5b8524e2_25.conduct = .yes ∧ e.refutes check_09cb5b8524e2_25.conduct = .yes) :=
  outcomes check_09cb5b8524e2_25 e
example : tests check_09cb5b8524e2_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第四十四条（节选）　县级以上地方人民政府及其有关部门应当根据需要在产业园区设立政务服务窗口。
应为事项正反记录核对
-/
def check_09cb5b8524e2_44 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门", .duty, "根据需要在产业园区设立政务服务窗口"⟩
theorem rule_09cb5b8524e2_44 (e : Evidence) :
    (review check_09cb5b8524e2_44 e = present check_09cb5b8524e2_44.mode ↔ eligible check_09cb5b8524e2_44 e ∧
      e.confirms check_09cb5b8524e2_44.conduct = .yes ∧ e.refutes check_09cb5b8524e2_44.conduct = .no) ∧
    (review check_09cb5b8524e2_44 e = absent check_09cb5b8524e2_44.mode ↔ eligible check_09cb5b8524e2_44 e ∧
      e.confirms check_09cb5b8524e2_44.conduct = .no ∧ e.refutes check_09cb5b8524e2_44.conduct = .yes) ∧
    (review check_09cb5b8524e2_44 e = .conflict ↔ eligible check_09cb5b8524e2_44 e ∧
      e.confirms check_09cb5b8524e2_44.conduct = .yes ∧ e.refutes check_09cb5b8524e2_44.conduct = .yes) :=
  outcomes check_09cb5b8524e2_44 e
example : tests check_09cb5b8524e2_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第五十一条（节选）　区域评估的费用不得由市场主体承担。
禁止事项正反记录核对
-/
def check_09cb5b8524e2_51 : Rule :=
  ⟨"区域评估的费用", .ban, "由市场主体承担"⟩
theorem rule_09cb5b8524e2_51 (e : Evidence) :
    (review check_09cb5b8524e2_51 e = present check_09cb5b8524e2_51.mode ↔ eligible check_09cb5b8524e2_51 e ∧
      e.confirms check_09cb5b8524e2_51.conduct = .yes ∧ e.refutes check_09cb5b8524e2_51.conduct = .no) ∧
    (review check_09cb5b8524e2_51 e = absent check_09cb5b8524e2_51.mode ↔ eligible check_09cb5b8524e2_51 e ∧
      e.confirms check_09cb5b8524e2_51.conduct = .no ∧ e.refutes check_09cb5b8524e2_51.conduct = .yes) ∧
    (review check_09cb5b8524e2_51 e = .conflict ↔ eligible check_09cb5b8524e2_51 e ∧
      e.confirms check_09cb5b8524e2_51.conduct = .yes ∧ e.refutes check_09cb5b8524e2_51.conduct = .yes) :=
  outcomes check_09cb5b8524e2_51 e
example : tests check_09cb5b8524e2_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第十三条（节选）　理事会成员应当有农民社员。
应为事项正反记录核对
-/
def check_cb02cc99a150_13 : Rule :=
  ⟨"理事会成员", .duty, "有农民社员"⟩
theorem rule_cb02cc99a150_13 (e : Evidence) :
    (review check_cb02cc99a150_13 e = present check_cb02cc99a150_13.mode ↔ eligible check_cb02cc99a150_13 e ∧
      e.confirms check_cb02cc99a150_13.conduct = .yes ∧ e.refutes check_cb02cc99a150_13.conduct = .no) ∧
    (review check_cb02cc99a150_13 e = absent check_cb02cc99a150_13.mode ↔ eligible check_cb02cc99a150_13 e ∧
      e.confirms check_cb02cc99a150_13.conduct = .no ∧ e.refutes check_cb02cc99a150_13.conduct = .yes) ∧
    (review check_cb02cc99a150_13 e = .conflict ↔ eligible check_cb02cc99a150_13 e ∧
      e.confirms check_cb02cc99a150_13.conduct = .yes ∧ e.refutes check_cb02cc99a150_13.conduct = .yes) :=
  outcomes check_cb02cc99a150_13 e
example : tests check_cb02cc99a150_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二十四条（节选）　需要收费的公共体育设施，其管理单位应当根据设施的功能、特点对未成年人、老年人和残疾人实行免费或者优惠。
应为事项正反记录核对
-/
def check_b9927828a38e_24 : Rule :=
  ⟨"需要收费的公共体育设施，其管理单位", .duty, "根据设施的功能、特点对未成年人、老年人和残疾人实行免费或者优惠"⟩
theorem rule_b9927828a38e_24 (e : Evidence) :
    (review check_b9927828a38e_24 e = present check_b9927828a38e_24.mode ↔ eligible check_b9927828a38e_24 e ∧
      e.confirms check_b9927828a38e_24.conduct = .yes ∧ e.refutes check_b9927828a38e_24.conduct = .no) ∧
    (review check_b9927828a38e_24 e = absent check_b9927828a38e_24.mode ↔ eligible check_b9927828a38e_24 e ∧
      e.confirms check_b9927828a38e_24.conduct = .no ∧ e.refutes check_b9927828a38e_24.conduct = .yes) ∧
    (review check_b9927828a38e_24 e = .conflict ↔ eligible check_b9927828a38e_24 e ∧
      e.confirms check_b9927828a38e_24.conduct = .yes ∧ e.refutes check_b9927828a38e_24.conduct = .yes) :=
  outcomes check_b9927828a38e_24 e
example : tests check_b9927828a38e_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第三条（节选）　公共法律服务应当弘扬社会主义核心价值观，坚持以人民为中心，围绕更好满足人民群众对美好生活的向往和日益增长的法律服务需求，加快建设覆盖城乡、便捷高效、均等普惠的现代公共法律服务体系。
应为事项正反记录核对
-/
def check_711c07427cd1_3 : Rule :=
  ⟨"公共法律服务", .duty, "弘扬社会主义核心价值观，坚持以人民为中心，围绕更好满足人民群众对美好生活的向往和日益增长的法律服务需求，加快建设覆盖城乡、便捷高效、均等普惠的现代公共法律服务体系"⟩
theorem rule_711c07427cd1_3 (e : Evidence) :
    (review check_711c07427cd1_3 e = present check_711c07427cd1_3.mode ↔ eligible check_711c07427cd1_3 e ∧
      e.confirms check_711c07427cd1_3.conduct = .yes ∧ e.refutes check_711c07427cd1_3.conduct = .no) ∧
    (review check_711c07427cd1_3 e = absent check_711c07427cd1_3.mode ↔ eligible check_711c07427cd1_3 e ∧
      e.confirms check_711c07427cd1_3.conduct = .no ∧ e.refutes check_711c07427cd1_3.conduct = .yes) ∧
    (review check_711c07427cd1_3 e = .conflict ↔ eligible check_711c07427cd1_3 e ∧
      e.confirms check_711c07427cd1_3.conduct = .yes ∧ e.refutes check_711c07427cd1_3.conduct = .yes) :=
  outcomes check_711c07427cd1_3 e
example : tests check_711c07427cd1_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十八条（节选）　社会公共墓地管理组织及任何个人，不得炒买炒卖墓位、墓穴。
禁止事项正反记录核对
-/
def check_1c5f20a953df_18 : Rule :=
  ⟨"社会公共墓地管理组织及任何个人，", .ban, "炒买炒卖墓位、墓穴"⟩
theorem rule_1c5f20a953df_18 (e : Evidence) :
    (review check_1c5f20a953df_18 e = present check_1c5f20a953df_18.mode ↔ eligible check_1c5f20a953df_18 e ∧
      e.confirms check_1c5f20a953df_18.conduct = .yes ∧ e.refutes check_1c5f20a953df_18.conduct = .no) ∧
    (review check_1c5f20a953df_18 e = absent check_1c5f20a953df_18.mode ↔ eligible check_1c5f20a953df_18 e ∧
      e.confirms check_1c5f20a953df_18.conduct = .no ∧ e.refutes check_1c5f20a953df_18.conduct = .yes) ∧
    (review check_1c5f20a953df_18 e = .conflict ↔ eligible check_1c5f20a953df_18 e ∧
      e.confirms check_1c5f20a953df_18.conduct = .yes ∧ e.refutes check_1c5f20a953df_18.conduct = .yes) :=
  outcomes check_1c5f20a953df_18 e
example : tests check_1c5f20a953df_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十二条（节选）　农村机电提灌设施建设必须严格按国家有关标准、规程先勘测设计，后施工。
应为事项正反记录核对
-/
def check_b6471b7a2ca4_12 : Rule :=
  ⟨"农村机电提灌设施建设", .duty, "严格按国家有关标准、规程先勘测设计，后施工"⟩
theorem rule_b6471b7a2ca4_12 (e : Evidence) :
    (review check_b6471b7a2ca4_12 e = present check_b6471b7a2ca4_12.mode ↔ eligible check_b6471b7a2ca4_12 e ∧
      e.confirms check_b6471b7a2ca4_12.conduct = .yes ∧ e.refutes check_b6471b7a2ca4_12.conduct = .no) ∧
    (review check_b6471b7a2ca4_12 e = absent check_b6471b7a2ca4_12.mode ↔ eligible check_b6471b7a2ca4_12 e ∧
      e.confirms check_b6471b7a2ca4_12.conduct = .no ∧ e.refutes check_b6471b7a2ca4_12.conduct = .yes) ∧
    (review check_b6471b7a2ca4_12 e = .conflict ↔ eligible check_b6471b7a2ca4_12 e ∧
      e.confirms check_b6471b7a2ca4_12.conduct = .yes ∧ e.refutes check_b6471b7a2ca4_12.conduct = .yes) :=
  outcomes check_b6471b7a2ca4_12 e
example : tests check_b6471b7a2ca4_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第三十条（节选）　因建设需要迁移固定式农村机电提灌设备及其附属设施的，建设单位应当按照第十一条规定的审批权限，征得农业机械主管部门同意，并由建设单位异地还建或按重置价格结合成新率给予补偿。
应为事项正反记录核对
-/
def check_b6471b7a2ca4_30 : Rule :=
  ⟨"因建设需要迁移固定式农村机电提灌设备及其附属设施的，建设单位", .duty, "按照第十一条规定的审批权限，征得农业机械主管部门同意，并由建设单位异地还建或按重置价格结合成新率给予补偿"⟩
theorem rule_b6471b7a2ca4_30 (e : Evidence) :
    (review check_b6471b7a2ca4_30 e = present check_b6471b7a2ca4_30.mode ↔ eligible check_b6471b7a2ca4_30 e ∧
      e.confirms check_b6471b7a2ca4_30.conduct = .yes ∧ e.refutes check_b6471b7a2ca4_30.conduct = .no) ∧
    (review check_b6471b7a2ca4_30 e = absent check_b6471b7a2ca4_30.mode ↔ eligible check_b6471b7a2ca4_30 e ∧
      e.confirms check_b6471b7a2ca4_30.conduct = .no ∧ e.refutes check_b6471b7a2ca4_30.conduct = .yes) ∧
    (review check_b6471b7a2ca4_30 e = .conflict ↔ eligible check_b6471b7a2ca4_30 e ∧
      e.confirms check_b6471b7a2ca4_30.conduct = .yes ∧ e.refutes check_b6471b7a2ca4_30.conduct = .yes) :=
  outcomes check_b6471b7a2ca4_30 e
example : tests check_b6471b7a2ca4_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十五条（节选）　华侨投资企业在本省参加政府采购和政府组织的招投标，享有与其他企业同等待遇，任何组织和个人不得对其实行差别待遇或者歧视待遇。
禁止事项正反记录核对
-/
def check_3b792411e3e0_15 : Rule :=
  ⟨"华侨投资企业在本省参加政府采购和政府组织的招投标，享有与其他企业同等待遇，任何组织和个人", .ban, "对其实行差别待遇或者歧视待遇"⟩
theorem rule_3b792411e3e0_15 (e : Evidence) :
    (review check_3b792411e3e0_15 e = present check_3b792411e3e0_15.mode ↔ eligible check_3b792411e3e0_15 e ∧
      e.confirms check_3b792411e3e0_15.conduct = .yes ∧ e.refutes check_3b792411e3e0_15.conduct = .no) ∧
    (review check_3b792411e3e0_15 e = absent check_3b792411e3e0_15.mode ↔ eligible check_3b792411e3e0_15 e ∧
      e.confirms check_3b792411e3e0_15.conduct = .no ∧ e.refutes check_3b792411e3e0_15.conduct = .yes) ∧
    (review check_3b792411e3e0_15 e = .conflict ↔ eligible check_3b792411e3e0_15 e ∧
      e.confirms check_3b792411e3e0_15.conduct = .yes ∧ e.refutes check_3b792411e3e0_15.conduct = .yes) :=
  outcomes check_3b792411e3e0_15 e
example : tests check_3b792411e3e0_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第十三条（节选）　掌握国家秘密的国家工作人员应当按照规定报告个人持有的属于国家秘密的文件、资料、物品的情况以及其他涉及国家安全的事项。
应为事项正反记录核对
-/
def check_32913db28e93_13 : Rule :=
  ⟨"掌握国家秘密的国家工作人员", .duty, "按照规定报告个人持有的属于国家秘密的文件、资料、物品的情况以及其他涉及国家安全的事项"⟩
theorem rule_32913db28e93_13 (e : Evidence) :
    (review check_32913db28e93_13 e = present check_32913db28e93_13.mode ↔ eligible check_32913db28e93_13 e ∧
      e.confirms check_32913db28e93_13.conduct = .yes ∧ e.refutes check_32913db28e93_13.conduct = .no) ∧
    (review check_32913db28e93_13 e = absent check_32913db28e93_13.mode ↔ eligible check_32913db28e93_13 e ∧
      e.confirms check_32913db28e93_13.conduct = .no ∧ e.refutes check_32913db28e93_13.conduct = .yes) ∧
    (review check_32913db28e93_13 e = .conflict ↔ eligible check_32913db28e93_13 e ∧
      e.confirms check_32913db28e93_13.conduct = .yes ∧ e.refutes check_32913db28e93_13.conduct = .yes) :=
  outcomes check_32913db28e93_13 e
example : tests check_32913db28e93_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第七条（节选）　开展备案审查工作应当充分发扬民主，加强调查研究，听取制定机关说明情况、反馈意见，广泛听取国家机关、社会组织、企业事业单位、利益相关方和公民的意见，注重发挥专家学者在备案审查工作中的作用。
应为事项正反记录核对
-/
def check_7247cfc6f78e_7 : Rule :=
  ⟨"开展备案审查工作", .duty, "充分发扬民主，加强调查研究，听取制定机关说明情况、反馈意见，广泛听取国家机关、社会组织、企业事业单位、利益相关方和公民的意见，注重发挥专家学者在备案审查工作中的作用"⟩
theorem rule_7247cfc6f78e_7 (e : Evidence) :
    (review check_7247cfc6f78e_7 e = present check_7247cfc6f78e_7.mode ↔ eligible check_7247cfc6f78e_7 e ∧
      e.confirms check_7247cfc6f78e_7.conduct = .yes ∧ e.refutes check_7247cfc6f78e_7.conduct = .no) ∧
    (review check_7247cfc6f78e_7 e = absent check_7247cfc6f78e_7.mode ↔ eligible check_7247cfc6f78e_7 e ∧
      e.confirms check_7247cfc6f78e_7.conduct = .no ∧ e.refutes check_7247cfc6f78e_7.conduct = .yes) ∧
    (review check_7247cfc6f78e_7 e = .conflict ↔ eligible check_7247cfc6f78e_7 e ∧
      e.confirms check_7247cfc6f78e_7.conduct = .yes ∧ e.refutes check_7247cfc6f78e_7.conduct = .yes) :=
  outcomes check_7247cfc6f78e_7 e
example : tests check_7247cfc6f78e_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第十一条（节选）　省人民代表大会常务委员会、省人民政府、省监察委员会、省高级人民法院、省人民检察院应当根据本条例规定制定本系统规范性文件的标准和范围。
应为事项正反记录核对
-/
def check_7247cfc6f78e_11 : Rule :=
  ⟨"省人民代表大会常务委员会、省人民政府、省监察委员会、省高级人民法院、省人民检察院", .duty, "根据本条例规定制定本系统规范性文件的标准和范围"⟩
theorem rule_7247cfc6f78e_11 (e : Evidence) :
    (review check_7247cfc6f78e_11 e = present check_7247cfc6f78e_11.mode ↔ eligible check_7247cfc6f78e_11 e ∧
      e.confirms check_7247cfc6f78e_11.conduct = .yes ∧ e.refutes check_7247cfc6f78e_11.conduct = .no) ∧
    (review check_7247cfc6f78e_11 e = absent check_7247cfc6f78e_11.mode ↔ eligible check_7247cfc6f78e_11 e ∧
      e.confirms check_7247cfc6f78e_11.conduct = .no ∧ e.refutes check_7247cfc6f78e_11.conduct = .yes) ∧
    (review check_7247cfc6f78e_11 e = .conflict ↔ eligible check_7247cfc6f78e_11 e ∧
      e.confirms check_7247cfc6f78e_11.conduct = .yes ∧ e.refutes check_7247cfc6f78e_11.conduct = .yes) :=
  outcomes check_7247cfc6f78e_11 e
example : tests check_7247cfc6f78e_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第十九条（节选）　县级以上地方各级人民代表大会常务委员会应当畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查要求、审查建议的办理成效。
应为事项正反记录核对
-/
def check_7247cfc6f78e_19 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会", .duty, "畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查要求、审查建议的办理成效"⟩
theorem rule_7247cfc6f78e_19 (e : Evidence) :
    (review check_7247cfc6f78e_19 e = present check_7247cfc6f78e_19.mode ↔ eligible check_7247cfc6f78e_19 e ∧
      e.confirms check_7247cfc6f78e_19.conduct = .yes ∧ e.refutes check_7247cfc6f78e_19.conduct = .no) ∧
    (review check_7247cfc6f78e_19 e = absent check_7247cfc6f78e_19.mode ↔ eligible check_7247cfc6f78e_19 e ∧
      e.confirms check_7247cfc6f78e_19.conduct = .no ∧ e.refutes check_7247cfc6f78e_19.conduct = .yes) ∧
    (review check_7247cfc6f78e_19 e = .conflict ↔ eligible check_7247cfc6f78e_19 e ∧
      e.confirms check_7247cfc6f78e_19.conduct = .yes ∧ e.refutes check_7247cfc6f78e_19.conduct = .yes) :=
  outcomes check_7247cfc6f78e_19 e
example : tests check_7247cfc6f78e_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十条（节选）　采用邀请招标方式的，招标人应当在有关行政主管部门的监督下，从具备承担招标项目能力、信用良好、符合相应条件的潜在投标人中，通过随机方式选择三家以上的投标人，并向其发出投标邀请书。
应为事项正反记录核对
-/
def check_14484e8f536d_10 : Rule :=
  ⟨"采用邀请招标方式的，招标人", .duty, "在有关行政主管部门的监督下，从具备承担招标项目能力、信用良好、符合相应条件的潜在投标人中，通过随机方式选择三家以上的投标人，并向其发出投标邀请书"⟩
theorem rule_14484e8f536d_10 (e : Evidence) :
    (review check_14484e8f536d_10 e = present check_14484e8f536d_10.mode ↔ eligible check_14484e8f536d_10 e ∧
      e.confirms check_14484e8f536d_10.conduct = .yes ∧ e.refutes check_14484e8f536d_10.conduct = .no) ∧
    (review check_14484e8f536d_10 e = absent check_14484e8f536d_10.mode ↔ eligible check_14484e8f536d_10 e ∧
      e.confirms check_14484e8f536d_10.conduct = .no ∧ e.refutes check_14484e8f536d_10.conduct = .yes) ∧
    (review check_14484e8f536d_10 e = .conflict ↔ eligible check_14484e8f536d_10 e ∧
      e.confirms check_14484e8f536d_10.conduct = .yes ∧ e.refutes check_14484e8f536d_10.conduct = .yes) :=
  outcomes check_14484e8f536d_10 e
example : tests check_14484e8f536d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五十条（节选）　建设用地风险管控、修复完成后，土壤污染责任人应当另行委托其他单位对风险管控效果、治理与修复效果进行评估，编制风险管控、治理与修复效果评估报告并报所在地生态环境主管部门备案。
应为事项正反记录核对
-/
def check_bc2c28dcaf05_50 : Rule :=
  ⟨"建设用地风险管控、修复完成后，土壤污染责任人", .duty, "另行委托其他单位对风险管控效果、治理与修复效果进行评估，编制风险管控、治理与修复效果评估报告并报所在地生态环境主管部门备案"⟩
theorem rule_bc2c28dcaf05_50 (e : Evidence) :
    (review check_bc2c28dcaf05_50 e = present check_bc2c28dcaf05_50.mode ↔ eligible check_bc2c28dcaf05_50 e ∧
      e.confirms check_bc2c28dcaf05_50.conduct = .yes ∧ e.refutes check_bc2c28dcaf05_50.conduct = .no) ∧
    (review check_bc2c28dcaf05_50 e = absent check_bc2c28dcaf05_50.mode ↔ eligible check_bc2c28dcaf05_50 e ∧
      e.confirms check_bc2c28dcaf05_50.conduct = .no ∧ e.refutes check_bc2c28dcaf05_50.conduct = .yes) ∧
    (review check_bc2c28dcaf05_50 e = .conflict ↔ eligible check_bc2c28dcaf05_50 e ∧
      e.confirms check_bc2c28dcaf05_50.conduct = .yes ∧ e.refutes check_bc2c28dcaf05_50.conduct = .yes) :=
  outcomes check_bc2c28dcaf05_50 e
example : tests check_bc2c28dcaf05_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第三条（节选）　地方志编纂工作应当坚持实事求是的原则，全面、客观、系统、科学地反映当地自然与社会的历史及现状。
应为事项正反记录核对
-/
def check_aae3b2e48026_3 : Rule :=
  ⟨"地方志编纂工作", .duty, "坚持实事求是的原则，全面、客观、系统、科学地反映当地自然与社会的历史及现状"⟩
theorem rule_aae3b2e48026_3 (e : Evidence) :
    (review check_aae3b2e48026_3 e = present check_aae3b2e48026_3.mode ↔ eligible check_aae3b2e48026_3 e ∧
      e.confirms check_aae3b2e48026_3.conduct = .yes ∧ e.refutes check_aae3b2e48026_3.conduct = .no) ∧
    (review check_aae3b2e48026_3 e = absent check_aae3b2e48026_3.mode ↔ eligible check_aae3b2e48026_3 e ∧
      e.confirms check_aae3b2e48026_3.conduct = .no ∧ e.refutes check_aae3b2e48026_3.conduct = .yes) ∧
    (review check_aae3b2e48026_3 e = .conflict ↔ eligible check_aae3b2e48026_3 e ∧
      e.confirms check_aae3b2e48026_3.conduct = .yes ∧ e.refutes check_aae3b2e48026_3.conduct = .yes) :=
  outcomes check_aae3b2e48026_3 e
example : tests check_aae3b2e48026_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第十一条（节选）　民族自治地方的地方志编纂工作应当有当地少数民族人员参加。
应为事项正反记录核对
-/
def check_aae3b2e48026_11 : Rule :=
  ⟨"民族自治地方的地方志编纂工作", .duty, "有当地少数民族人员参加"⟩
theorem rule_aae3b2e48026_11 (e : Evidence) :
    (review check_aae3b2e48026_11 e = present check_aae3b2e48026_11.mode ↔ eligible check_aae3b2e48026_11 e ∧
      e.confirms check_aae3b2e48026_11.conduct = .yes ∧ e.refutes check_aae3b2e48026_11.conduct = .no) ∧
    (review check_aae3b2e48026_11 e = absent check_aae3b2e48026_11.mode ↔ eligible check_aae3b2e48026_11 e ∧
      e.confirms check_aae3b2e48026_11.conduct = .no ∧ e.refutes check_aae3b2e48026_11.conduct = .yes) ∧
    (review check_aae3b2e48026_11 e = .conflict ↔ eligible check_aae3b2e48026_11 e ∧
      e.confirms check_aae3b2e48026_11.conduct = .yes ∧ e.refutes check_aae3b2e48026_11.conduct = .yes) :=
  outcomes check_aae3b2e48026_11 e
example : tests check_aae3b2e48026_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第四十八条（节选）　城乡环境卫生基础设施建设应当满足城乡环境综合治理功能。
应为事项正反记录核对
-/
def check_3b3cf57934b0_48 : Rule :=
  ⟨"城乡环境卫生基础设施建设", .duty, "满足城乡环境综合治理功能"⟩
theorem rule_3b3cf57934b0_48 (e : Evidence) :
    (review check_3b3cf57934b0_48 e = present check_3b3cf57934b0_48.mode ↔ eligible check_3b3cf57934b0_48 e ∧
      e.confirms check_3b3cf57934b0_48.conduct = .yes ∧ e.refutes check_3b3cf57934b0_48.conduct = .no) ∧
    (review check_3b3cf57934b0_48 e = absent check_3b3cf57934b0_48.mode ↔ eligible check_3b3cf57934b0_48 e ∧
      e.confirms check_3b3cf57934b0_48.conduct = .no ∧ e.refutes check_3b3cf57934b0_48.conduct = .yes) ∧
    (review check_3b3cf57934b0_48 e = .conflict ↔ eligible check_3b3cf57934b0_48 e ∧
      e.confirms check_3b3cf57934b0_48.conduct = .yes ∧ e.refutes check_3b3cf57934b0_48.conduct = .yes) :=
  outcomes check_3b3cf57934b0_48 e
example : tests check_3b3cf57934b0_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第五条（节选）　城市总体规划、镇总体规划以及乡规划和村规划应当依据国民经济和社会发展规划，按照下一层次规划服从上一层次规划、专业或专项规划服从总体规划，规划之间协调一致的原则进行编制，体现主体功能区规划的要求，并与土地利用总体规划相衔接。
应为事项正反记录核对
-/
def check_8797dac80494_5 : Rule :=
  ⟨"城市总体规划、镇总体规划以及乡规划和村规划", .duty, "依据国民经济和社会发展规划，按照下一层次规划服从上一层次规划、专业或专项规划服从总体规划，规划之间协调一致的原则进行编制，体现主体功能区规划的要求，并与土地利用总体规划相衔接"⟩
theorem rule_8797dac80494_5 (e : Evidence) :
    (review check_8797dac80494_5 e = present check_8797dac80494_5.mode ↔ eligible check_8797dac80494_5 e ∧
      e.confirms check_8797dac80494_5.conduct = .yes ∧ e.refutes check_8797dac80494_5.conduct = .no) ∧
    (review check_8797dac80494_5 e = absent check_8797dac80494_5.mode ↔ eligible check_8797dac80494_5 e ∧
      e.confirms check_8797dac80494_5.conduct = .no ∧ e.refutes check_8797dac80494_5.conduct = .yes) ∧
    (review check_8797dac80494_5 e = .conflict ↔ eligible check_8797dac80494_5 e ∧
      e.confirms check_8797dac80494_5.conduct = .yes ∧ e.refutes check_8797dac80494_5.conduct = .yes) :=
  outcomes check_8797dac80494_5 e
example : tests check_8797dac80494_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第十六条（节选）　城市园林绿化工程设计应当继承优秀的传统造园艺术，借鉴国内外先进经验，体现时代精神和地方特色，保证设计质量，提高设计水平。
应为事项正反记录核对
-/
def check_69c6da57150c_16 : Rule :=
  ⟨"城市园林绿化工程设计", .duty, "继承优秀的传统造园艺术，借鉴国内外先进经验，体现时代精神和地方特色，保证设计质量，提高设计水平"⟩
theorem rule_69c6da57150c_16 (e : Evidence) :
    (review check_69c6da57150c_16 e = present check_69c6da57150c_16.mode ↔ eligible check_69c6da57150c_16 e ∧
      e.confirms check_69c6da57150c_16.conduct = .yes ∧ e.refutes check_69c6da57150c_16.conduct = .no) ∧
    (review check_69c6da57150c_16 e = absent check_69c6da57150c_16.mode ↔ eligible check_69c6da57150c_16 e ∧
      e.confirms check_69c6da57150c_16.conduct = .no ∧ e.refutes check_69c6da57150c_16.conduct = .yes) ∧
    (review check_69c6da57150c_16 e = .conflict ↔ eligible check_69c6da57150c_16 e ∧
      e.confirms check_69c6da57150c_16.conduct = .yes ∧ e.refutes check_69c6da57150c_16.conduct = .yes) :=
  outcomes check_69c6da57150c_16 e
example : tests check_69c6da57150c_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十三条（节选）　城市园林绿地建设应当兼顾管线安全使用和树木正常生长，与地上地下各种管线及其他城市设施保持规定的安全间距。
应为事项正反记录核对
-/
def check_69c6da57150c_23 : Rule :=
  ⟨"城市园林绿地建设", .duty, "兼顾管线安全使用和树木正常生长，与地上地下各种管线及其他城市设施保持规定的安全间距"⟩
theorem rule_69c6da57150c_23 (e : Evidence) :
    (review check_69c6da57150c_23 e = present check_69c6da57150c_23.mode ↔ eligible check_69c6da57150c_23 e ∧
      e.confirms check_69c6da57150c_23.conduct = .yes ∧ e.refutes check_69c6da57150c_23.conduct = .no) ∧
    (review check_69c6da57150c_23 e = absent check_69c6da57150c_23.mode ↔ eligible check_69c6da57150c_23 e ∧
      e.confirms check_69c6da57150c_23.conduct = .no ∧ e.refutes check_69c6da57150c_23.conduct = .yes) ∧
    (review check_69c6da57150c_23 e = .conflict ↔ eligible check_69c6da57150c_23 e ∧
      e.confirms check_69c6da57150c_23.conduct = .yes ∧ e.refutes check_69c6da57150c_23.conduct = .yes) :=
  outcomes check_69c6da57150c_23 e
example : tests check_69c6da57150c_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第四条（节选）　居民委员会成员和社区党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_460ad363fe79_4 : Rule :=
  ⟨"居民委员会成员和社区党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_460ad363fe79_4 (e : Evidence) :
    (review check_460ad363fe79_4 e = present check_460ad363fe79_4.mode ↔ eligible check_460ad363fe79_4 e ∧
      e.confirms check_460ad363fe79_4.conduct = .yes ∧ e.refutes check_460ad363fe79_4.conduct = .no) ∧
    (review check_460ad363fe79_4 e = absent check_460ad363fe79_4.mode ↔ eligible check_460ad363fe79_4 e ∧
      e.confirms check_460ad363fe79_4.conduct = .no ∧ e.refutes check_460ad363fe79_4.conduct = .yes) ∧
    (review check_460ad363fe79_4 e = .conflict ↔ eligible check_460ad363fe79_4 e ∧
      e.confirms check_460ad363fe79_4.conduct = .yes ∧ e.refutes check_460ad363fe79_4.conduct = .yes) :=
  outcomes check_460ad363fe79_4 e
example : tests check_460ad363fe79_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十六条（节选）　采取居民代表选举方式的，应当召开选举大会进行投票选举。
应为事项正反记录核对
-/
def check_460ad363fe79_26 : Rule :=
  ⟨"采取居民代表选举方式的，", .duty, "召开选举大会进行投票选举"⟩
theorem rule_460ad363fe79_26 (e : Evidence) :
    (review check_460ad363fe79_26 e = present check_460ad363fe79_26.mode ↔ eligible check_460ad363fe79_26 e ∧
      e.confirms check_460ad363fe79_26.conduct = .yes ∧ e.refutes check_460ad363fe79_26.conduct = .no) ∧
    (review check_460ad363fe79_26 e = absent check_460ad363fe79_26.mode ↔ eligible check_460ad363fe79_26 e ∧
      e.confirms check_460ad363fe79_26.conduct = .no ∧ e.refutes check_460ad363fe79_26.conduct = .yes) ∧
    (review check_460ad363fe79_26 e = .conflict ↔ eligible check_460ad363fe79_26 e ∧
      e.confirms check_460ad363fe79_26.conduct = .yes ∧ e.refutes check_460ad363fe79_26.conduct = .yes) :=
  outcomes check_460ad363fe79_26 e
example : tests check_460ad363fe79_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第三十三条（节选）　执法部门应当认真对待建议和批评，积极处理申诉、检举。
应为事项正反记录核对
-/
def check_4e3d0b87b23a_33 : Rule :=
  ⟨"执法部门", .duty, "认真对待建议和批评，积极处理申诉、检举"⟩
theorem rule_4e3d0b87b23a_33 (e : Evidence) :
    (review check_4e3d0b87b23a_33 e = present check_4e3d0b87b23a_33.mode ↔ eligible check_4e3d0b87b23a_33 e ∧
      e.confirms check_4e3d0b87b23a_33.conduct = .yes ∧ e.refutes check_4e3d0b87b23a_33.conduct = .no) ∧
    (review check_4e3d0b87b23a_33 e = absent check_4e3d0b87b23a_33.mode ↔ eligible check_4e3d0b87b23a_33 e ∧
      e.confirms check_4e3d0b87b23a_33.conduct = .no ∧ e.refutes check_4e3d0b87b23a_33.conduct = .yes) ∧
    (review check_4e3d0b87b23a_33 e = .conflict ↔ eligible check_4e3d0b87b23a_33 e ∧
      e.confirms check_4e3d0b87b23a_33.conduct = .yes ∧ e.refutes check_4e3d0b87b23a_33.conduct = .yes) :=
  outcomes check_4e3d0b87b23a_33 e
example : tests check_4e3d0b87b23a_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十条（节选）　编制移民安置规划大纲和移民安置规划应当以移民实际困难和问题为导向，与城乡建设总体规划相衔接，为移民增收致富和地方经济社会可持续发展创造条件。
应为事项正反记录核对
-/
def check_eec87d4dc73c_20 : Rule :=
  ⟨"编制移民安置规划大纲和移民安置规划", .duty, "以移民实际困难和问题为导向，与城乡建设总体规划相衔接，为移民增收致富和地方经济社会可持续发展创造条件"⟩
theorem rule_eec87d4dc73c_20 (e : Evidence) :
    (review check_eec87d4dc73c_20 e = present check_eec87d4dc73c_20.mode ↔ eligible check_eec87d4dc73c_20 e ∧
      e.confirms check_eec87d4dc73c_20.conduct = .yes ∧ e.refutes check_eec87d4dc73c_20.conduct = .no) ∧
    (review check_eec87d4dc73c_20 e = absent check_eec87d4dc73c_20.mode ↔ eligible check_eec87d4dc73c_20 e ∧
      e.confirms check_eec87d4dc73c_20.conduct = .no ∧ e.refutes check_eec87d4dc73c_20.conduct = .yes) ∧
    (review check_eec87d4dc73c_20 e = .conflict ↔ eligible check_eec87d4dc73c_20 e ∧
      e.confirms check_eec87d4dc73c_20.conduct = .yes ∧ e.refutes check_eec87d4dc73c_20.conduct = .yes) :=
  outcomes check_eec87d4dc73c_20 e
example : tests check_eec87d4dc73c_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第八条（节选）　共同生活的具有完全民事行为能力的其他家庭成员应当协助和配合未成年人的父母或者其他监护人实施家庭教育。
应为事项正反记录核对
-/
def check_d190300b76ac_8 : Rule :=
  ⟨"共同生活的具有完全民事行为能力的其他家庭成员", .duty, "协助和配合未成年人的父母或者其他监护人实施家庭教育"⟩
theorem rule_d190300b76ac_8 (e : Evidence) :
    (review check_d190300b76ac_8 e = present check_d190300b76ac_8.mode ↔ eligible check_d190300b76ac_8 e ∧
      e.confirms check_d190300b76ac_8.conduct = .yes ∧ e.refutes check_d190300b76ac_8.conduct = .no) ∧
    (review check_d190300b76ac_8 e = absent check_d190300b76ac_8.mode ↔ eligible check_d190300b76ac_8 e ∧
      e.confirms check_d190300b76ac_8.conduct = .no ∧ e.refutes check_d190300b76ac_8.conduct = .yes) ∧
    (review check_d190300b76ac_8 e = .conflict ↔ eligible check_d190300b76ac_8 e ∧
      e.confirms check_d190300b76ac_8.conduct = .yes ∧ e.refutes check_d190300b76ac_8.conduct = .yes) :=
  outcomes check_d190300b76ac_8 e
example : tests check_d190300b76ac_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第二十三条（节选）　县级以上地方人民政府鼓励和支持劳动者自主创业，有关部门应当简化立项、审批、办证等程序，为劳动者自主创业提供便利。
应为事项正反记录核对
-/
def check_d6911ad3f3a7_23 : Rule :=
  ⟨"县级以上地方人民政府鼓励和支持劳动者自主创业，有关部门", .duty, "简化立项、审批、办证等程序，为劳动者自主创业提供便利"⟩
theorem rule_d6911ad3f3a7_23 (e : Evidence) :
    (review check_d6911ad3f3a7_23 e = present check_d6911ad3f3a7_23.mode ↔ eligible check_d6911ad3f3a7_23 e ∧
      e.confirms check_d6911ad3f3a7_23.conduct = .yes ∧ e.refutes check_d6911ad3f3a7_23.conduct = .no) ∧
    (review check_d6911ad3f3a7_23 e = absent check_d6911ad3f3a7_23.mode ↔ eligible check_d6911ad3f3a7_23 e ∧
      e.confirms check_d6911ad3f3a7_23.conduct = .no ∧ e.refutes check_d6911ad3f3a7_23.conduct = .yes) ∧
    (review check_d6911ad3f3a7_23 e = .conflict ↔ eligible check_d6911ad3f3a7_23 e ∧
      e.confirms check_d6911ad3f3a7_23.conduct = .yes ∧ e.refutes check_d6911ad3f3a7_23.conduct = .yes) :=
  outcomes check_d6911ad3f3a7_23 e
example : tests check_d6911ad3f3a7_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十条（节选）　申请事项不属于本部门职权范围的，收到申请的部门应当当场告知申请人向有关政务服务部门申请。
应为事项正反记录核对
-/
def check_30b9508c6962_20 : Rule :=
  ⟨"申请事项不属于本部门职权范围的，收到申请的部门", .duty, "当场告知申请人向有关政务服务部门申请"⟩
theorem rule_30b9508c6962_20 (e : Evidence) :
    (review check_30b9508c6962_20 e = present check_30b9508c6962_20.mode ↔ eligible check_30b9508c6962_20 e ∧
      e.confirms check_30b9508c6962_20.conduct = .yes ∧ e.refutes check_30b9508c6962_20.conduct = .no) ∧
    (review check_30b9508c6962_20 e = absent check_30b9508c6962_20.mode ↔ eligible check_30b9508c6962_20 e ∧
      e.confirms check_30b9508c6962_20.conduct = .no ∧ e.refutes check_30b9508c6962_20.conduct = .yes) ∧
    (review check_30b9508c6962_20 e = .conflict ↔ eligible check_30b9508c6962_20 e ∧
      e.confirms check_30b9508c6962_20.conduct = .yes ∧ e.refutes check_30b9508c6962_20.conduct = .yes) :=
  outcomes check_30b9508c6962_20 e
example : tests check_30b9508c6962_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第四条（节选）　村民委员会成员和村党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_68b2532774be_4 : Rule :=
  ⟨"村民委员会成员和村党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_68b2532774be_4 (e : Evidence) :
    (review check_68b2532774be_4 e = present check_68b2532774be_4.mode ↔ eligible check_68b2532774be_4 e ∧
      e.confirms check_68b2532774be_4.conduct = .yes ∧ e.refutes check_68b2532774be_4.conduct = .no) ∧
    (review check_68b2532774be_4 e = absent check_68b2532774be_4.mode ↔ eligible check_68b2532774be_4 e ∧
      e.confirms check_68b2532774be_4.conduct = .no ∧ e.refutes check_68b2532774be_4.conduct = .yes) ∧
    (review check_68b2532774be_4 e = .conflict ↔ eligible check_68b2532774be_4 e ∧
      e.confirms check_68b2532774be_4.conduct = .yes ∧ e.refutes check_68b2532774be_4.conduct = .yes) :=
  outcomes check_68b2532774be_4 e
example : tests check_68b2532774be_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第十七条（节选）　确需使用自备水源取水的，应当依法办理取水许可。
应为事项正反记录核对
-/
def check_1bf635de57c3_17 : Rule :=
  ⟨"确需使用自备水源取水的，", .duty, "依法办理取水许可"⟩
theorem rule_1bf635de57c3_17 (e : Evidence) :
    (review check_1bf635de57c3_17 e = present check_1bf635de57c3_17.mode ↔ eligible check_1bf635de57c3_17 e ∧
      e.confirms check_1bf635de57c3_17.conduct = .yes ∧ e.refutes check_1bf635de57c3_17.conduct = .no) ∧
    (review check_1bf635de57c3_17 e = absent check_1bf635de57c3_17.mode ↔ eligible check_1bf635de57c3_17 e ∧
      e.confirms check_1bf635de57c3_17.conduct = .no ∧ e.refutes check_1bf635de57c3_17.conduct = .yes) ∧
    (review check_1bf635de57c3_17 e = .conflict ↔ eligible check_1bf635de57c3_17 e ∧
      e.confirms check_1bf635de57c3_17.conduct = .yes ∧ e.refutes check_1bf635de57c3_17.conduct = .yes) :=
  outcomes check_1bf635de57c3_17 e
example : tests check_1bf635de57c3_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十三条（节选）　村镇的建设项目应当进行设计。
应为事项正反记录核对
-/
def check_2ae89507143a_23 : Rule :=
  ⟨"村镇的建设项目", .duty, "进行设计"⟩
theorem rule_2ae89507143a_23 (e : Evidence) :
    (review check_2ae89507143a_23 e = present check_2ae89507143a_23.mode ↔ eligible check_2ae89507143a_23 e ∧
      e.confirms check_2ae89507143a_23.conduct = .yes ∧ e.refutes check_2ae89507143a_23.conduct = .no) ∧
    (review check_2ae89507143a_23 e = absent check_2ae89507143a_23.mode ↔ eligible check_2ae89507143a_23 e ∧
      e.confirms check_2ae89507143a_23.conduct = .no ∧ e.refutes check_2ae89507143a_23.conduct = .yes) ∧
    (review check_2ae89507143a_23 e = .conflict ↔ eligible check_2ae89507143a_23 e ∧
      e.confirms check_2ae89507143a_23.conduct = .yes ∧ e.refutes check_2ae89507143a_23.conduct = .yes) :=
  outcomes check_2ae89507143a_23 e
example : tests check_2ae89507143a_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十六条（节选）　县级以上地方各级气象主管机构应当依法组织对国土空间规划、国家和省重点建设工程、重大区域性经济开发项目以及大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。
应为事项正反记录核对
-/
def check_4be96bf117c6_26 : Rule :=
  ⟨"县级以上地方各级气象主管机构", .duty, "依法组织对国土空间规划、国家和省重点建设工程、重大区域性经济开发项目以及大型太阳能、风能等气候资源开发利用项目进行气候可行性论证"⟩
theorem rule_4be96bf117c6_26 (e : Evidence) :
    (review check_4be96bf117c6_26 e = present check_4be96bf117c6_26.mode ↔ eligible check_4be96bf117c6_26 e ∧
      e.confirms check_4be96bf117c6_26.conduct = .yes ∧ e.refutes check_4be96bf117c6_26.conduct = .no) ∧
    (review check_4be96bf117c6_26 e = absent check_4be96bf117c6_26.mode ↔ eligible check_4be96bf117c6_26 e ∧
      e.confirms check_4be96bf117c6_26.conduct = .no ∧ e.refutes check_4be96bf117c6_26.conduct = .yes) ∧
    (review check_4be96bf117c6_26 e = .conflict ↔ eligible check_4be96bf117c6_26 e ∧
      e.confirms check_4be96bf117c6_26.conduct = .yes ∧ e.refutes check_4be96bf117c6_26.conduct = .yes) :=
  outcomes check_4be96bf117c6_26 e
example : tests check_4be96bf117c6_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三条（节选）　水资源配置、集约节约利用和保护应当坚持科学规划、保护优先、量水而行、节水为重、统筹配置、高效利用，协调生活、生产经营和生态环境用水需求，构筑长江、黄河上游生态屏障。
应为事项正反记录核对
-/
def check_f870708159c4_3 : Rule :=
  ⟨"水资源配置、集约节约利用和保护", .duty, "坚持科学规划、保护优先、量水而行、节水为重、统筹配置、高效利用，协调生活、生产经营和生态环境用水需求，构筑长江、黄河上游生态屏障"⟩
theorem rule_f870708159c4_3 (e : Evidence) :
    (review check_f870708159c4_3 e = present check_f870708159c4_3.mode ↔ eligible check_f870708159c4_3 e ∧
      e.confirms check_f870708159c4_3.conduct = .yes ∧ e.refutes check_f870708159c4_3.conduct = .no) ∧
    (review check_f870708159c4_3 e = absent check_f870708159c4_3.mode ↔ eligible check_f870708159c4_3 e ∧
      e.confirms check_f870708159c4_3.conduct = .no ∧ e.refutes check_f870708159c4_3.conduct = .yes) ∧
    (review check_f870708159c4_3 e = .conflict ↔ eligible check_f870708159c4_3 e ∧
      e.confirms check_f870708159c4_3.conduct = .yes ∧ e.refutes check_f870708159c4_3.conduct = .yes) :=
  outcomes check_f870708159c4_3 e
example : tests check_f870708159c4_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第十条（节选）　从事水路运输服务业的单位或个人，应当在核准的经营范围内从事水路运输服务。
应为事项正反记录核对
-/
def check_5395ba9b949f_10 : Rule :=
  ⟨"从事水路运输服务业的单位或个人，", .duty, "在核准的经营范围内从事水路运输服务"⟩
theorem rule_5395ba9b949f_10 (e : Evidence) :
    (review check_5395ba9b949f_10 e = present check_5395ba9b949f_10.mode ↔ eligible check_5395ba9b949f_10 e ∧
      e.confirms check_5395ba9b949f_10.conduct = .yes ∧ e.refutes check_5395ba9b949f_10.conduct = .no) ∧
    (review check_5395ba9b949f_10 e = absent check_5395ba9b949f_10.mode ↔ eligible check_5395ba9b949f_10 e ∧
      e.confirms check_5395ba9b949f_10.conduct = .no ∧ e.refutes check_5395ba9b949f_10.conduct = .yes) ∧
    (review check_5395ba9b949f_10 e = .conflict ↔ eligible check_5395ba9b949f_10 e ∧
      e.confirms check_5395ba9b949f_10.conduct = .yes ∧ e.refutes check_5395ba9b949f_10.conduct = .yes) :=
  outcomes check_5395ba9b949f_10 e
example : tests check_5395ba9b949f_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第三十二条（节选）　现有排水设施未实行雨水、污水分流的，应当按照要求进行分流改造。
应为事项正反记录核对
-/
def check_faf4e3e98b56_32 : Rule :=
  ⟨"现有排水设施未实行雨水、污水分流的，", .duty, "按照要求进行分流改造"⟩
theorem rule_faf4e3e98b56_32 (e : Evidence) :
    (review check_faf4e3e98b56_32 e = present check_faf4e3e98b56_32.mode ↔ eligible check_faf4e3e98b56_32 e ∧
      e.confirms check_faf4e3e98b56_32.conduct = .yes ∧ e.refutes check_faf4e3e98b56_32.conduct = .no) ∧
    (review check_faf4e3e98b56_32 e = absent check_faf4e3e98b56_32.mode ↔ eligible check_faf4e3e98b56_32 e ∧
      e.confirms check_faf4e3e98b56_32.conduct = .no ∧ e.refutes check_faf4e3e98b56_32.conduct = .yes) ∧
    (review check_faf4e3e98b56_32 e = .conflict ↔ eligible check_faf4e3e98b56_32 e ∧
      e.confirms check_faf4e3e98b56_32.conduct = .yes ∧ e.refutes check_faf4e3e98b56_32.conduct = .yes) :=
  outcomes check_faf4e3e98b56_32 e
example : tests check_faf4e3e98b56_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四十一条（节选）　县级以上地方人民政府及其有关部门在制定本行政区域内乡村旅游规划时，应当科学合理开发利用沱江流域的旅游资源，加强对乡村旅游的监督管理，定期组织开展水生态环境综合整治，防止污染水生态环境。
应为事项正反记录核对
-/
def check_faf4e3e98b56_41 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门在制定本行政区域内乡村旅游规划时，", .duty, "科学合理开发利用沱江流域的旅游资源，加强对乡村旅游的监督管理，定期组织开展水生态环境综合整治，防止污染水生态环境"⟩
theorem rule_faf4e3e98b56_41 (e : Evidence) :
    (review check_faf4e3e98b56_41 e = present check_faf4e3e98b56_41.mode ↔ eligible check_faf4e3e98b56_41 e ∧
      e.confirms check_faf4e3e98b56_41.conduct = .yes ∧ e.refutes check_faf4e3e98b56_41.conduct = .no) ∧
    (review check_faf4e3e98b56_41 e = absent check_faf4e3e98b56_41.mode ↔ eligible check_faf4e3e98b56_41 e ∧
      e.confirms check_faf4e3e98b56_41.conduct = .no ∧ e.refutes check_faf4e3e98b56_41.conduct = .yes) ∧
    (review check_faf4e3e98b56_41 e = .conflict ↔ eligible check_faf4e3e98b56_41 e ∧
      e.confirms check_faf4e3e98b56_41.conduct = .yes ∧ e.refutes check_faf4e3e98b56_41.conduct = .yes) :=
  outcomes check_faf4e3e98b56_41 e
example : tests check_faf4e3e98b56_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第三条（节选）　河道砂石资源属于国家所有，任何单位或者个人不得非法开采。
禁止事项正反记录核对
-/
def check_eed328498255_3 : Rule :=
  ⟨"河道砂石资源属于国家所有，任何单位或者个人", .ban, "非法开采"⟩
theorem rule_eed328498255_3 (e : Evidence) :
    (review check_eed328498255_3 e = present check_eed328498255_3.mode ↔ eligible check_eed328498255_3 e ∧
      e.confirms check_eed328498255_3.conduct = .yes ∧ e.refutes check_eed328498255_3.conduct = .no) ∧
    (review check_eed328498255_3 e = absent check_eed328498255_3.mode ↔ eligible check_eed328498255_3 e ∧
      e.confirms check_eed328498255_3.conduct = .no ∧ e.refutes check_eed328498255_3.conduct = .yes) ∧
    (review check_eed328498255_3 e = .conflict ↔ eligible check_eed328498255_3 e ∧
      e.confirms check_eed328498255_3.conduct = .yes ∧ e.refutes check_eed328498255_3.conduct = .yes) :=
  outcomes check_eed328498255_3 e
example : tests check_eed328498255_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第二十二条（节选）　自治州、县人民政府及生态环境、水行政等主管部门应当以水环境质量改善为核心，采取有效措施，加大对泸沽湖及入湖河道水污染防治、监管力度，预防、控制和减少水环境污染，并负责本行政区域内泸沽湖及入湖河道水质达标。
应为事项正反记录核对
-/
def check_1c156a77d699_22 : Rule :=
  ⟨"自治州、县人民政府及生态环境、水行政等主管部门", .duty, "以水环境质量改善为核心，采取有效措施，加大对泸沽湖及入湖河道水污染防治、监管力度，预防、控制和减少水环境污染，并负责本行政区域内泸沽湖及入湖河道水质达标"⟩
theorem rule_1c156a77d699_22 (e : Evidence) :
    (review check_1c156a77d699_22 e = present check_1c156a77d699_22.mode ↔ eligible check_1c156a77d699_22 e ∧
      e.confirms check_1c156a77d699_22.conduct = .yes ∧ e.refutes check_1c156a77d699_22.conduct = .no) ∧
    (review check_1c156a77d699_22 e = absent check_1c156a77d699_22.mode ↔ eligible check_1c156a77d699_22 e ∧
      e.confirms check_1c156a77d699_22.conduct = .no ∧ e.refutes check_1c156a77d699_22.conduct = .yes) ∧
    (review check_1c156a77d699_22 e = .conflict ↔ eligible check_1c156a77d699_22 e ∧
      e.confirms check_1c156a77d699_22.conduct = .yes ∧ e.refutes check_1c156a77d699_22.conduct = .yes) :=
  outcomes check_1c156a77d699_22 e
example : tests check_1c156a77d699_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三十七条（节选）　县、镇人民政府及泸沽湖管理机构应当根据流域生态环境综合治理的要求，组织实施河渠、湖泊、湿地等水污染综合治理和生态环境保护工程，优先选择乡土物种，修复湿地和湖泊生态，提升环境资源承载能力。
应为事项正反记录核对
-/
def check_1c156a77d699_37 : Rule :=
  ⟨"县、镇人民政府及泸沽湖管理机构", .duty, "根据流域生态环境综合治理的要求，组织实施河渠、湖泊、湿地等水污染综合治理和生态环境保护工程，优先选择乡土物种，修复湿地和湖泊生态，提升环境资源承载能力"⟩
theorem rule_1c156a77d699_37 (e : Evidence) :
    (review check_1c156a77d699_37 e = present check_1c156a77d699_37.mode ↔ eligible check_1c156a77d699_37 e ∧
      e.confirms check_1c156a77d699_37.conduct = .yes ∧ e.refutes check_1c156a77d699_37.conduct = .no) ∧
    (review check_1c156a77d699_37 e = absent check_1c156a77d699_37.mode ↔ eligible check_1c156a77d699_37 e ∧
      e.confirms check_1c156a77d699_37.conduct = .no ∧ e.refutes check_1c156a77d699_37.conduct = .yes) ∧
    (review check_1c156a77d699_37 e = .conflict ↔ eligible check_1c156a77d699_37 e ∧
      e.confirms check_1c156a77d699_37.conduct = .yes ∧ e.refutes check_1c156a77d699_37.conduct = .yes) :=
  outcomes check_1c156a77d699_37 e
example : tests check_1c156a77d699_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第八条（节选）　消费者有权拒绝经营者制定的违法交易条件，在平等交易条件下无歧视地进行交易。
权利行使正反记录核对
-/
def check_4ba3cd5029e6_8 : Rule :=
  ⟨"消费者", .right, "拒绝经营者制定的违法交易条件，在平等交易条件下无歧视地进行交易"⟩
theorem rule_4ba3cd5029e6_8 (e : Evidence) :
    (review check_4ba3cd5029e6_8 e = present check_4ba3cd5029e6_8.mode ↔ eligible check_4ba3cd5029e6_8 e ∧
      e.confirms check_4ba3cd5029e6_8.conduct = .yes ∧ e.refutes check_4ba3cd5029e6_8.conduct = .no) ∧
    (review check_4ba3cd5029e6_8 e = absent check_4ba3cd5029e6_8.mode ↔ eligible check_4ba3cd5029e6_8 e ∧
      e.confirms check_4ba3cd5029e6_8.conduct = .no ∧ e.refutes check_4ba3cd5029e6_8.conduct = .yes) ∧
    (review check_4ba3cd5029e6_8 e = .conflict ↔ eligible check_4ba3cd5029e6_8 e ∧
      e.confirms check_4ba3cd5029e6_8.conduct = .yes ∧ e.refutes check_4ba3cd5029e6_8.conduct = .yes) :=
  outcomes check_4ba3cd5029e6_8 e
example : tests check_4ba3cd5029e6_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第十五条（节选）　港口岸线使用人取得港口岸线使用许可后，应当及时开工建设或者使用。
应为事项正反记录核对
-/
def check_23adc7135764_15 : Rule :=
  ⟨"港口岸线使用人取得港口岸线使用许可后，", .duty, "及时开工建设或者使用"⟩
theorem rule_23adc7135764_15 (e : Evidence) :
    (review check_23adc7135764_15 e = present check_23adc7135764_15.mode ↔ eligible check_23adc7135764_15 e ∧
      e.confirms check_23adc7135764_15.conduct = .yes ∧ e.refutes check_23adc7135764_15.conduct = .no) ∧
    (review check_23adc7135764_15 e = absent check_23adc7135764_15.mode ↔ eligible check_23adc7135764_15 e ∧
      e.confirms check_23adc7135764_15.conduct = .no ∧ e.refutes check_23adc7135764_15.conduct = .yes) ∧
    (review check_23adc7135764_15 e = .conflict ↔ eligible check_23adc7135764_15 e ∧
      e.confirms check_23adc7135764_15.conduct = .yes ∧ e.refutes check_23adc7135764_15.conduct = .yes) :=
  outcomes check_23adc7135764_15 e
example : tests check_23adc7135764_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第十六条（节选）　电信业务经营者进入住宅内进行电信设施维护或者改造的，应当征得该住宅业主同意。
应为事项正反记录核对
-/
def check_6a83c535926b_16 : Rule :=
  ⟨"电信业务经营者进入住宅内进行电信设施维护或者改造的，", .duty, "征得该住宅业主同意"⟩
theorem rule_6a83c535926b_16 (e : Evidence) :
    (review check_6a83c535926b_16 e = present check_6a83c535926b_16.mode ↔ eligible check_6a83c535926b_16 e ∧
      e.confirms check_6a83c535926b_16.conduct = .yes ∧ e.refutes check_6a83c535926b_16.conduct = .no) ∧
    (review check_6a83c535926b_16 e = absent check_6a83c535926b_16.mode ↔ eligible check_6a83c535926b_16 e ∧
      e.confirms check_6a83c535926b_16.conduct = .no ∧ e.refutes check_6a83c535926b_16.conduct = .yes) ∧
    (review check_6a83c535926b_16 e = .conflict ↔ eligible check_6a83c535926b_16 e ∧
      e.confirms check_6a83c535926b_16.conduct = .yes ∧ e.refutes check_6a83c535926b_16.conduct = .yes) :=
  outcomes check_6a83c535926b_16 e
example : tests check_6a83c535926b_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二十六条（节选）　改动、迁移电信设施的，应当坚持先建设后拆除的原则，保持或者提高原有电信设施建设标准和水平，保证电信服务畅通。
应为事项正反记录核对
-/
def check_6a83c535926b_26 : Rule :=
  ⟨"改动、迁移电信设施的，", .duty, "坚持先建设后拆除的原则，保持或者提高原有电信设施建设标准和水平，保证电信服务畅通"⟩
theorem rule_6a83c535926b_26 (e : Evidence) :
    (review check_6a83c535926b_26 e = present check_6a83c535926b_26.mode ↔ eligible check_6a83c535926b_26 e ∧
      e.confirms check_6a83c535926b_26.conduct = .yes ∧ e.refutes check_6a83c535926b_26.conduct = .no) ∧
    (review check_6a83c535926b_26 e = absent check_6a83c535926b_26.mode ↔ eligible check_6a83c535926b_26 e ∧
      e.confirms check_6a83c535926b_26.conduct = .no ∧ e.refutes check_6a83c535926b_26.conduct = .yes) ∧
    (review check_6a83c535926b_26 e = .conflict ↔ eligible check_6a83c535926b_26 e ∧
      e.confirms check_6a83c535926b_26.conduct = .yes ∧ e.refutes check_6a83c535926b_26.conduct = .yes) :=
  outcomes check_6a83c535926b_26 e
example : tests check_6a83c535926b_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第二十二条（节选）　施工单位应当明确增设电梯的机房、井道、底坑、通道等设施的保修范围、保修期限和保修责任等。
应为事项正反记录核对
-/
def check_435a94e3f23a_22 : Rule :=
  ⟨"施工单位", .duty, "明确增设电梯的机房、井道、底坑、通道等设施的保修范围、保修期限和保修责任等"⟩
theorem rule_435a94e3f23a_22 (e : Evidence) :
    (review check_435a94e3f23a_22 e = present check_435a94e3f23a_22.mode ↔ eligible check_435a94e3f23a_22 e ∧
      e.confirms check_435a94e3f23a_22.conduct = .yes ∧ e.refutes check_435a94e3f23a_22.conduct = .no) ∧
    (review check_435a94e3f23a_22 e = absent check_435a94e3f23a_22.mode ↔ eligible check_435a94e3f23a_22 e ∧
      e.confirms check_435a94e3f23a_22.conduct = .no ∧ e.refutes check_435a94e3f23a_22.conduct = .yes) ∧
    (review check_435a94e3f23a_22 e = .conflict ↔ eligible check_435a94e3f23a_22 e ∧
      e.confirms check_435a94e3f23a_22.conduct = .yes ∧ e.refutes check_435a94e3f23a_22.conduct = .yes) :=
  outcomes check_435a94e3f23a_22 e
example : tests check_435a94e3f23a_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第二十六条（节选）　受委托的物业服务企业或者其他管理人应当依法或者依约定，接受委托方对电梯安全管理记录的查询和监督。
应为事项正反记录核对
-/
def check_435a94e3f23a_26 : Rule :=
  ⟨"受委托的物业服务企业或者其他管理人", .duty, "依法或者依约定，接受委托方对电梯安全管理记录的查询和监督"⟩
theorem rule_435a94e3f23a_26 (e : Evidence) :
    (review check_435a94e3f23a_26 e = present check_435a94e3f23a_26.mode ↔ eligible check_435a94e3f23a_26 e ∧
      e.confirms check_435a94e3f23a_26.conduct = .yes ∧ e.refutes check_435a94e3f23a_26.conduct = .no) ∧
    (review check_435a94e3f23a_26 e = absent check_435a94e3f23a_26.mode ↔ eligible check_435a94e3f23a_26 e ∧
      e.confirms check_435a94e3f23a_26.conduct = .no ∧ e.refutes check_435a94e3f23a_26.conduct = .yes) ∧
    (review check_435a94e3f23a_26 e = .conflict ↔ eligible check_435a94e3f23a_26 e ∧
      e.confirms check_435a94e3f23a_26.conduct = .yes ∧ e.refutes check_435a94e3f23a_26.conduct = .yes) :=
  outcomes check_435a94e3f23a_26 e
example : tests check_435a94e3f23a_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第四十四条（节选）　各类调解组织应当实行调解员回避制度。
应为事项正反记录核对
-/
def check_626c251a338b_44 : Rule :=
  ⟨"各类调解组织", .duty, "实行调解员回避制度"⟩
theorem rule_626c251a338b_44 (e : Evidence) :
    (review check_626c251a338b_44 e = present check_626c251a338b_44.mode ↔ eligible check_626c251a338b_44 e ∧
      e.confirms check_626c251a338b_44.conduct = .yes ∧ e.refutes check_626c251a338b_44.conduct = .no) ∧
    (review check_626c251a338b_44 e = absent check_626c251a338b_44.mode ↔ eligible check_626c251a338b_44 e ∧
      e.confirms check_626c251a338b_44.conduct = .no ∧ e.refutes check_626c251a338b_44.conduct = .yes) ∧
    (review check_626c251a338b_44 e = .conflict ↔ eligible check_626c251a338b_44 e ∧
      e.confirms check_626c251a338b_44.conduct = .yes ∧ e.refutes check_626c251a338b_44.conduct = .yes) :=
  outcomes check_626c251a338b_44 e
example : tests check_626c251a338b_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第四条（节选）　承认中国红十字会章程并缴纳会费的公民，可以自愿加入红十字会成为个人会员。
可选事项正反记录核对
-/
def check_1228c84fcc44_4 : Rule :=
  ⟨"承认中国红十字会章程并缴纳会费的公民，", .choice, "自愿加入红十字会成为个人会员"⟩
theorem rule_1228c84fcc44_4 (e : Evidence) :
    (review check_1228c84fcc44_4 e = present check_1228c84fcc44_4.mode ↔ eligible check_1228c84fcc44_4 e ∧
      e.confirms check_1228c84fcc44_4.conduct = .yes ∧ e.refutes check_1228c84fcc44_4.conduct = .no) ∧
    (review check_1228c84fcc44_4 e = absent check_1228c84fcc44_4.mode ↔ eligible check_1228c84fcc44_4 e ∧
      e.confirms check_1228c84fcc44_4.conduct = .no ∧ e.refutes check_1228c84fcc44_4.conduct = .yes) ∧
    (review check_1228c84fcc44_4 e = .conflict ↔ eligible check_1228c84fcc44_4 e ∧
      e.confirms check_1228c84fcc44_4.conduct = .yes ∧ e.refutes check_1228c84fcc44_4.conduct = .yes) :=
  outcomes check_1228c84fcc44_4 e
example : tests check_1228c84fcc44_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第四十六条（节选）　民政、人力资源社会保障等部门和保险经办单位应当为遗体捐献者家属办理抚恤、补助、身故保险等事项提供便利，省红十字会颁发的遗体捐献证书在办理上述事项中具有与火化证明同等效力。
应为事项正反记录核对
-/
def check_1228c84fcc44_46 : Rule :=
  ⟨"民政、人力资源社会保障等部门和保险经办单位", .duty, "为遗体捐献者家属办理抚恤、补助、身故保险等事项提供便利，省红十字会颁发的遗体捐献证书在办理上述事项中具有与火化证明同等效力"⟩
theorem rule_1228c84fcc44_46 (e : Evidence) :
    (review check_1228c84fcc44_46 e = present check_1228c84fcc44_46.mode ↔ eligible check_1228c84fcc44_46 e ∧
      e.confirms check_1228c84fcc44_46.conduct = .yes ∧ e.refutes check_1228c84fcc44_46.conduct = .no) ∧
    (review check_1228c84fcc44_46 e = absent check_1228c84fcc44_46.mode ↔ eligible check_1228c84fcc44_46 e ∧
      e.confirms check_1228c84fcc44_46.conduct = .no ∧ e.refutes check_1228c84fcc44_46.conduct = .yes) ∧
    (review check_1228c84fcc44_46 e = .conflict ↔ eligible check_1228c84fcc44_46 e ∧
      e.confirms check_1228c84fcc44_46.conduct = .yes ∧ e.refutes check_1228c84fcc44_46.conduct = .yes) :=
  outcomes check_1228c84fcc44_46 e
example : tests check_1228c84fcc44_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第五十一条（节选）　博物馆、美术馆、科技馆、纪念馆、公共图书馆、文化馆、体育场馆、公园等公共文化、体育设施应当根据其功能、特点，按照国家有关规定，向老年人免费或者优惠开放。
应为事项正反记录核对
-/
def check_8a406e4094cf_51 : Rule :=
  ⟨"博物馆、美术馆、科技馆、纪念馆、公共图书馆、文化馆、体育场馆、公园等公共文化、体育设施", .duty, "根据其功能、特点，按照国家有关规定，向老年人免费或者优惠开放"⟩
theorem rule_8a406e4094cf_51 (e : Evidence) :
    (review check_8a406e4094cf_51 e = present check_8a406e4094cf_51.mode ↔ eligible check_8a406e4094cf_51 e ∧
      e.confirms check_8a406e4094cf_51.conduct = .yes ∧ e.refutes check_8a406e4094cf_51.conduct = .no) ∧
    (review check_8a406e4094cf_51 e = absent check_8a406e4094cf_51.mode ↔ eligible check_8a406e4094cf_51 e ∧
      e.confirms check_8a406e4094cf_51.conduct = .no ∧ e.refutes check_8a406e4094cf_51.conduct = .yes) ∧
    (review check_8a406e4094cf_51 e = .conflict ↔ eligible check_8a406e4094cf_51 e ∧
      e.confirms check_8a406e4094cf_51.conduct = .yes ∧ e.refutes check_8a406e4094cf_51.conduct = .yes) :=
  outcomes check_8a406e4094cf_51 e
example : tests check_8a406e4094cf_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第十五条（节选）　职业培训可以由相应的职业培训机构、职业学校实施。
可选事项正反记录核对
-/
def check_3198c03cb11b_15 : Rule :=
  ⟨"职业培训", .choice, "由相应的职业培训机构、职业学校实施"⟩
theorem rule_3198c03cb11b_15 (e : Evidence) :
    (review check_3198c03cb11b_15 e = present check_3198c03cb11b_15.mode ↔ eligible check_3198c03cb11b_15 e ∧
      e.confirms check_3198c03cb11b_15.conduct = .yes ∧ e.refutes check_3198c03cb11b_15.conduct = .no) ∧
    (review check_3198c03cb11b_15 e = absent check_3198c03cb11b_15.mode ↔ eligible check_3198c03cb11b_15 e ∧
      e.confirms check_3198c03cb11b_15.conduct = .no ∧ e.refutes check_3198c03cb11b_15.conduct = .yes) ∧
    (review check_3198c03cb11b_15 e = .conflict ↔ eligible check_3198c03cb11b_15 e ∧
      e.confirms check_3198c03cb11b_15.conduct = .yes ∧ e.refutes check_3198c03cb11b_15.conduct = .yes) :=
  outcomes check_3198c03cb11b_15 e
example : tests check_3198c03cb11b_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第三十三条（节选）　在通航河流上建设永久性拦河闸坝，建设单位应当按照航道发展规划技术等级建设通航建筑物。
应为事项正反记录核对
-/
def check_ffaa3a4b6ce0_33 : Rule :=
  ⟨"在通航河流上建设永久性拦河闸坝，建设单位", .duty, "按照航道发展规划技术等级建设通航建筑物"⟩
theorem rule_ffaa3a4b6ce0_33 (e : Evidence) :
    (review check_ffaa3a4b6ce0_33 e = present check_ffaa3a4b6ce0_33.mode ↔ eligible check_ffaa3a4b6ce0_33 e ∧
      e.confirms check_ffaa3a4b6ce0_33.conduct = .yes ∧ e.refutes check_ffaa3a4b6ce0_33.conduct = .no) ∧
    (review check_ffaa3a4b6ce0_33 e = absent check_ffaa3a4b6ce0_33.mode ↔ eligible check_ffaa3a4b6ce0_33 e ∧
      e.confirms check_ffaa3a4b6ce0_33.conduct = .no ∧ e.refutes check_ffaa3a4b6ce0_33.conduct = .yes) ∧
    (review check_ffaa3a4b6ce0_33 e = .conflict ↔ eligible check_ffaa3a4b6ce0_33 e ∧
      e.confirms check_ffaa3a4b6ce0_33.conduct = .yes ∧ e.refutes check_ffaa3a4b6ce0_33.conduct = .yes) :=
  outcomes check_ffaa3a4b6ce0_33 e
example : tests check_ffaa3a4b6ce0_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二条（节选）　凡在四川省行政区域内从事蚕种选育、生产、经营、使用和管理活动的单位和个人，应当遵守本条例。
应为事项正反记录核对
-/
def check_d25c6b33b03c_2 : Rule :=
  ⟨"凡在四川省行政区域内从事蚕种选育、生产、经营、使用和管理活动的单位和个人，", .duty, "遵守本条例"⟩
theorem rule_d25c6b33b03c_2 (e : Evidence) :
    (review check_d25c6b33b03c_2 e = present check_d25c6b33b03c_2.mode ↔ eligible check_d25c6b33b03c_2 e ∧
      e.confirms check_d25c6b33b03c_2.conduct = .yes ∧ e.refutes check_d25c6b33b03c_2.conduct = .no) ∧
    (review check_d25c6b33b03c_2 e = absent check_d25c6b33b03c_2.mode ↔ eligible check_d25c6b33b03c_2 e ∧
      e.confirms check_d25c6b33b03c_2.conduct = .no ∧ e.refutes check_d25c6b33b03c_2.conduct = .yes) ∧
    (review check_d25c6b33b03c_2 e = .conflict ↔ eligible check_d25c6b33b03c_2 e ∧
      e.confirms check_d25c6b33b03c_2.conduct = .yes ∧ e.refutes check_d25c6b33b03c_2.conduct = .yes) :=
  outcomes check_d25c6b33b03c_2 e
example : tests check_d25c6b33b03c_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十三条（节选）　经营者或提供服务者应当按用户使用的用能计量器具显示的量值作为用能计量结算的依据。
应为事项正反记录核对
-/
def check_1cb93e0d50bb_23 : Rule :=
  ⟨"经营者或提供服务者", .duty, "按用户使用的用能计量器具显示的量值作为用能计量结算的依据"⟩
theorem rule_1cb93e0d50bb_23 (e : Evidence) :
    (review check_1cb93e0d50bb_23 e = present check_1cb93e0d50bb_23.mode ↔ eligible check_1cb93e0d50bb_23 e ∧
      e.confirms check_1cb93e0d50bb_23.conduct = .yes ∧ e.refutes check_1cb93e0d50bb_23.conduct = .no) ∧
    (review check_1cb93e0d50bb_23 e = absent check_1cb93e0d50bb_23.mode ↔ eligible check_1cb93e0d50bb_23 e ∧
      e.confirms check_1cb93e0d50bb_23.conduct = .no ∧ e.refutes check_1cb93e0d50bb_23.conduct = .yes) ∧
    (review check_1cb93e0d50bb_23 e = .conflict ↔ eligible check_1cb93e0d50bb_23 e ∧
      e.confirms check_1cb93e0d50bb_23.conduct = .yes ∧ e.refutes check_1cb93e0d50bb_23.conduct = .yes) :=
  outcomes check_1cb93e0d50bb_23 e
example : tests check_1cb93e0d50bb_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第九条（节选）　履行资金、项目、政策管理职责的部门应当对本行业、本领域资金安排使用、项目申报实施、政策制定执行等实施全过程财会监督，实现监督和管理有机统一。
应为事项正反记录核对
-/
def check_5fe52c96f18d_9 : Rule :=
  ⟨"履行资金、项目、政策管理职责的部门", .duty, "对本行业、本领域资金安排使用、项目申报实施、政策制定执行等实施全过程财会监督，实现监督和管理有机统一"⟩
theorem rule_5fe52c96f18d_9 (e : Evidence) :
    (review check_5fe52c96f18d_9 e = present check_5fe52c96f18d_9.mode ↔ eligible check_5fe52c96f18d_9 e ∧
      e.confirms check_5fe52c96f18d_9.conduct = .yes ∧ e.refutes check_5fe52c96f18d_9.conduct = .no) ∧
    (review check_5fe52c96f18d_9 e = absent check_5fe52c96f18d_9.mode ↔ eligible check_5fe52c96f18d_9 e ∧
      e.confirms check_5fe52c96f18d_9.conduct = .no ∧ e.refutes check_5fe52c96f18d_9.conduct = .yes) ∧
    (review check_5fe52c96f18d_9 e = .conflict ↔ eligible check_5fe52c96f18d_9 e ∧
      e.confirms check_5fe52c96f18d_9.conduct = .yes ∧ e.refutes check_5fe52c96f18d_9.conduct = .yes) :=
  outcomes check_5fe52c96f18d_9 e
example : tests check_5fe52c96f18d_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第十二条（节选）　注册会计师协会、资产评估协会、注册税务师协会、银行业协会、保险行业协会、证券期货业协会等行业协会应当发挥督促引导作用，依法依规对会员单位开展行业自律监督，健全行业诚信档案，推动提升财会业务规范化水平。
应为事项正反记录核对
-/
def check_5fe52c96f18d_12 : Rule :=
  ⟨"注册会计师协会、资产评估协会、注册税务师协会、银行业协会、保险行业协会、证券期货业协会等行业协会", .duty, "发挥督促引导作用，依法依规对会员单位开展行业自律监督，健全行业诚信档案，推动提升财会业务规范化水平"⟩
theorem rule_5fe52c96f18d_12 (e : Evidence) :
    (review check_5fe52c96f18d_12 e = present check_5fe52c96f18d_12.mode ↔ eligible check_5fe52c96f18d_12 e ∧
      e.confirms check_5fe52c96f18d_12.conduct = .yes ∧ e.refutes check_5fe52c96f18d_12.conduct = .no) ∧
    (review check_5fe52c96f18d_12 e = absent check_5fe52c96f18d_12.mode ↔ eligible check_5fe52c96f18d_12 e ∧
      e.confirms check_5fe52c96f18d_12.conduct = .no ∧ e.refutes check_5fe52c96f18d_12.conduct = .yes) ∧
    (review check_5fe52c96f18d_12 e = .conflict ↔ eligible check_5fe52c96f18d_12 e ∧
      e.confirms check_5fe52c96f18d_12.conduct = .yes ∧ e.refutes check_5fe52c96f18d_12.conduct = .yes) :=
  outcomes check_5fe52c96f18d_12 e
example : tests check_5fe52c96f18d_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第七条（节选）　审计机关和审计人员在实施财政收支审计过程中，应当恪守审计职业道德，遵守审计纪律，履行法定职责，依法接受监督。
应为事项正反记录核对
-/
def check_1efee7485f97_7 : Rule :=
  ⟨"审计机关和审计人员在实施财政收支审计过程中，", .duty, "恪守审计职业道德，遵守审计纪律，履行法定职责，依法接受监督"⟩
theorem rule_1efee7485f97_7 (e : Evidence) :
    (review check_1efee7485f97_7 e = present check_1efee7485f97_7.mode ↔ eligible check_1efee7485f97_7 e ∧
      e.confirms check_1efee7485f97_7.conduct = .yes ∧ e.refutes check_1efee7485f97_7.conduct = .no) ∧
    (review check_1efee7485f97_7 e = absent check_1efee7485f97_7.mode ↔ eligible check_1efee7485f97_7 e ∧
      e.confirms check_1efee7485f97_7.conduct = .no ∧ e.refutes check_1efee7485f97_7.conduct = .yes) ∧
    (review check_1efee7485f97_7 e = .conflict ↔ eligible check_1efee7485f97_7 e ∧
      e.confirms check_1efee7485f97_7.conduct = .yes ∧ e.refutes check_1efee7485f97_7.conduct = .yes) :=
  outcomes check_1efee7485f97_7 e
example : tests check_1efee7485f97_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三条（节选）　通用航空业发展应当坚持市场主导、政府引导，安全第一、创新驱动，统筹规划、重点突破、全面推进的原则，努力建成布局合理、便利快捷、制造先进、安全规范、应用广泛的通用航空体系。
应为事项正反记录核对
-/
def check_1cce285f864f_3 : Rule :=
  ⟨"通用航空业发展", .duty, "坚持市场主导、政府引导，安全第一、创新驱动，统筹规划、重点突破、全面推进的原则，努力建成布局合理、便利快捷、制造先进、安全规范、应用广泛的通用航空体系"⟩
theorem rule_1cce285f864f_3 (e : Evidence) :
    (review check_1cce285f864f_3 e = present check_1cce285f864f_3.mode ↔ eligible check_1cce285f864f_3 e ∧
      e.confirms check_1cce285f864f_3.conduct = .yes ∧ e.refutes check_1cce285f864f_3.conduct = .no) ∧
    (review check_1cce285f864f_3 e = absent check_1cce285f864f_3.mode ↔ eligible check_1cce285f864f_3 e ∧
      e.confirms check_1cce285f864f_3.conduct = .no ∧ e.refutes check_1cce285f864f_3.conduct = .yes) ∧
    (review check_1cce285f864f_3 e = .conflict ↔ eligible check_1cce285f864f_3 e ∧
      e.confirms check_1cce285f864f_3.conduct = .yes ∧ e.refutes check_1cce285f864f_3.conduct = .yes) :=
  outcomes check_1cce285f864f_3 e
example : tests check_1cce285f864f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第二十二条（节选）　通用机场净空保护区域内的建设项目、各类活动应当符合净空保护要求。
应为事项正反记录核对
-/
def check_1cce285f864f_22 : Rule :=
  ⟨"通用机场净空保护区域内的建设项目、各类活动", .duty, "符合净空保护要求"⟩
theorem rule_1cce285f864f_22 (e : Evidence) :
    (review check_1cce285f864f_22 e = present check_1cce285f864f_22.mode ↔ eligible check_1cce285f864f_22 e ∧
      e.confirms check_1cce285f864f_22.conduct = .yes ∧ e.refutes check_1cce285f864f_22.conduct = .no) ∧
    (review check_1cce285f864f_22 e = absent check_1cce285f864f_22.mode ↔ eligible check_1cce285f864f_22 e ∧
      e.confirms check_1cce285f864f_22.conduct = .no ∧ e.refutes check_1cce285f864f_22.conduct = .yes) ∧
    (review check_1cce285f864f_22 e = .conflict ↔ eligible check_1cce285f864f_22 e ∧
      e.confirms check_1cce285f864f_22.conduct = .yes ∧ e.refutes check_1cce285f864f_22.conduct = .yes) :=
  outcomes check_1cce285f864f_22 e
example : tests check_1cce285f864f_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十八条（节选）　对带有快递专用标志的车辆，有关部门应当在其通行、停靠及进社区揽收、投递等方面提供便利。
应为事项正反记录核对
-/
def check_128215ca4c03_38 : Rule :=
  ⟨"对带有快递专用标志的车辆，有关部门", .duty, "在其通行、停靠及进社区揽收、投递等方面提供便利"⟩
theorem rule_128215ca4c03_38 (e : Evidence) :
    (review check_128215ca4c03_38 e = present check_128215ca4c03_38.mode ↔ eligible check_128215ca4c03_38 e ∧
      e.confirms check_128215ca4c03_38.conduct = .yes ∧ e.refutes check_128215ca4c03_38.conduct = .no) ∧
    (review check_128215ca4c03_38 e = absent check_128215ca4c03_38.mode ↔ eligible check_128215ca4c03_38 e ∧
      e.confirms check_128215ca4c03_38.conduct = .no ∧ e.refutes check_128215ca4c03_38.conduct = .yes) ∧
    (review check_128215ca4c03_38 e = .conflict ↔ eligible check_128215ca4c03_38 e ∧
      e.confirms check_128215ca4c03_38.conduct = .yes ∧ e.refutes check_128215ca4c03_38.conduct = .yes) :=
  outcomes check_128215ca4c03_38 e
example : tests check_128215ca4c03_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第三条（节选）　防灾避险人员安全转移工作应当坚持人民至上、生命至上，落实主动避让、提前避让、预防避让的原则，科学研判、依法应对。
应为事项正反记录核对
-/
def check_56826fc4c561_3 : Rule :=
  ⟨"防灾避险人员安全转移工作", .duty, "坚持人民至上、生命至上，落实主动避让、提前避让、预防避让的原则，科学研判、依法应对"⟩
theorem rule_56826fc4c561_3 (e : Evidence) :
    (review check_56826fc4c561_3 e = present check_56826fc4c561_3.mode ↔ eligible check_56826fc4c561_3 e ∧
      e.confirms check_56826fc4c561_3.conduct = .yes ∧ e.refutes check_56826fc4c561_3.conduct = .no) ∧
    (review check_56826fc4c561_3 e = absent check_56826fc4c561_3.mode ↔ eligible check_56826fc4c561_3 e ∧
      e.confirms check_56826fc4c561_3.conduct = .no ∧ e.refutes check_56826fc4c561_3.conduct = .yes) ∧
    (review check_56826fc4c561_3 e = .conflict ↔ eligible check_56826fc4c561_3 e ∧
      e.confirms check_56826fc4c561_3.conduct = .yes ∧ e.refutes check_56826fc4c561_3.conduct = .yes) :=
  outcomes check_56826fc4c561_3 e
example : tests check_56826fc4c561_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第六十二条（节选）　预算、决算和审计公开应当以政府或部门、单位门户网站为主要平台，保持长期公开状态。
应为事项正反记录核对
-/
def check_d224da2c6165_62 : Rule :=
  ⟨"预算、决算和审计公开", .duty, "以政府或部门、单位门户网站为主要平台，保持长期公开状态"⟩
theorem rule_d224da2c6165_62 (e : Evidence) :
    (review check_d224da2c6165_62 e = present check_d224da2c6165_62.mode ↔ eligible check_d224da2c6165_62 e ∧
      e.confirms check_d224da2c6165_62.conduct = .yes ∧ e.refutes check_d224da2c6165_62.conduct = .no) ∧
    (review check_d224da2c6165_62 e = absent check_d224da2c6165_62.mode ↔ eligible check_d224da2c6165_62 e ∧
      e.confirms check_d224da2c6165_62.conduct = .no ∧ e.refutes check_d224da2c6165_62.conduct = .yes) ∧
    (review check_d224da2c6165_62 e = .conflict ↔ eligible check_d224da2c6165_62 e ∧
      e.confirms check_d224da2c6165_62.conduct = .yes ∧ e.refutes check_d224da2c6165_62.conduct = .yes) :=
  outcomes check_d224da2c6165_62 e
example : tests check_d224da2c6165_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第十四条（节选）　食品生产经营者应当按照许可范围从事食品生产经营活动，并按照规定在生产经营场所的显著位置公示其营业执照、许可或者备案证明、健康证明、食品安全承诺、监督检查结果、风险分级结果、食品安全管理人员等食品安全相关信息。
应为事项正反记录核对
-/
def check_d040942681ff_14 : Rule :=
  ⟨"食品生产经营者", .duty, "按照许可范围从事食品生产经营活动，并按照规定在生产经营场所的显著位置公示其营业执照、许可或者备案证明、健康证明、食品安全承诺、监督检查结果、风险分级结果、食品安全管理人员等食品安全相关信息"⟩
theorem rule_d040942681ff_14 (e : Evidence) :
    (review check_d040942681ff_14 e = present check_d040942681ff_14.mode ↔ eligible check_d040942681ff_14 e ∧
      e.confirms check_d040942681ff_14.conduct = .yes ∧ e.refutes check_d040942681ff_14.conduct = .no) ∧
    (review check_d040942681ff_14 e = absent check_d040942681ff_14.mode ↔ eligible check_d040942681ff_14 e ∧
      e.confirms check_d040942681ff_14.conduct = .no ∧ e.refutes check_d040942681ff_14.conduct = .yes) ∧
    (review check_d040942681ff_14 e = .conflict ↔ eligible check_d040942681ff_14 e ∧
      e.confirms check_d040942681ff_14.conduct = .yes ∧ e.refutes check_d040942681ff_14.conduct = .yes) :=
  outcomes check_d040942681ff_14 e
example : tests check_d040942681ff_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第三十二条（节选）　进入集中交易市场销售食用农产品的，销售者应当提供社会信用代码或者身份证复印件，食用农产品承诺达标合格证或者其他合格证明。
应为事项正反记录核对
-/
def check_d040942681ff_32 : Rule :=
  ⟨"进入集中交易市场销售食用农产品的，销售者", .duty, "提供社会信用代码或者身份证复印件，食用农产品承诺达标合格证或者其他合格证明"⟩
theorem rule_d040942681ff_32 (e : Evidence) :
    (review check_d040942681ff_32 e = present check_d040942681ff_32.mode ↔ eligible check_d040942681ff_32 e ∧
      e.confirms check_d040942681ff_32.conduct = .yes ∧ e.refutes check_d040942681ff_32.conduct = .no) ∧
    (review check_d040942681ff_32 e = absent check_d040942681ff_32.mode ↔ eligible check_d040942681ff_32 e ∧
      e.confirms check_d040942681ff_32.conduct = .no ∧ e.refutes check_d040942681ff_32.conduct = .yes) ∧
    (review check_d040942681ff_32 e = .conflict ↔ eligible check_d040942681ff_32 e ∧
      e.confirms check_d040942681ff_32.conduct = .yes ∧ e.refutes check_d040942681ff_32.conduct = .yes) :=
  outcomes check_d040942681ff_32 e
example : tests check_d040942681ff_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第三条（节选）　高标准农田建设管理应当坚持科学规划、因地制宜、量质并举、绿色生态、多元参与、建管并重的原则，建立健全省负总责、市县抓落实，政府主导、社会参与的工作机制。
应为事项正反记录核对
-/
def check_fb28649ae4bb_3 : Rule :=
  ⟨"高标准农田建设管理", .duty, "坚持科学规划、因地制宜、量质并举、绿色生态、多元参与、建管并重的原则，建立健全省负总责、市县抓落实，政府主导、社会参与的工作机制"⟩
theorem rule_fb28649ae4bb_3 (e : Evidence) :
    (review check_fb28649ae4bb_3 e = present check_fb28649ae4bb_3.mode ↔ eligible check_fb28649ae4bb_3 e ∧
      e.confirms check_fb28649ae4bb_3.conduct = .yes ∧ e.refutes check_fb28649ae4bb_3.conduct = .no) ∧
    (review check_fb28649ae4bb_3 e = absent check_fb28649ae4bb_3.mode ↔ eligible check_fb28649ae4bb_3 e ∧
      e.confirms check_fb28649ae4bb_3.conduct = .no ∧ e.refutes check_fb28649ae4bb_3.conduct = .yes) ∧
    (review check_fb28649ae4bb_3 e = .conflict ↔ eligible check_fb28649ae4bb_3 e ∧
      e.confirms check_fb28649ae4bb_3.conduct = .yes ∧ e.refutes check_fb28649ae4bb_3.conduct = .yes) :=
  outcomes check_fb28649ae4bb_3 e
example : tests check_fb28649ae4bb_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第六条（节选）　高速公路经营者从事高速公路养护、收费和其他经营服务等活动应当依法进行。
应为事项正反记录核对
-/
def check_e5669cdbddaf_6 : Rule :=
  ⟨"高速公路经营者从事高速公路养护、收费和其他经营服务等活动", .duty, "依法进行"⟩
theorem rule_e5669cdbddaf_6 (e : Evidence) :
    (review check_e5669cdbddaf_6 e = present check_e5669cdbddaf_6.mode ↔ eligible check_e5669cdbddaf_6 e ∧
      e.confirms check_e5669cdbddaf_6.conduct = .yes ∧ e.refutes check_e5669cdbddaf_6.conduct = .no) ∧
    (review check_e5669cdbddaf_6 e = absent check_e5669cdbddaf_6.mode ↔ eligible check_e5669cdbddaf_6 e ∧
      e.confirms check_e5669cdbddaf_6.conduct = .no ∧ e.refutes check_e5669cdbddaf_6.conduct = .yes) ∧
    (review check_e5669cdbddaf_6 e = .conflict ↔ eligible check_e5669cdbddaf_6 e ∧
      e.confirms check_e5669cdbddaf_6.conduct = .yes ∧ e.refutes check_e5669cdbddaf_6.conduct = .yes) :=
  outcomes check_e5669cdbddaf_6 e
example : tests check_e5669cdbddaf_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三十二条（节选）　高速公路经营者应当设置和开启足够数量的收费车道。
应为事项正反记录核对
-/
def check_e5669cdbddaf_32 : Rule :=
  ⟨"高速公路经营者", .duty, "设置和开启足够数量的收费车道"⟩
theorem rule_e5669cdbddaf_32 (e : Evidence) :
    (review check_e5669cdbddaf_32 e = present check_e5669cdbddaf_32.mode ↔ eligible check_e5669cdbddaf_32 e ∧
      e.confirms check_e5669cdbddaf_32.conduct = .yes ∧ e.refutes check_e5669cdbddaf_32.conduct = .no) ∧
    (review check_e5669cdbddaf_32 e = absent check_e5669cdbddaf_32.mode ↔ eligible check_e5669cdbddaf_32 e ∧
      e.confirms check_e5669cdbddaf_32.conduct = .no ∧ e.refutes check_e5669cdbddaf_32.conduct = .yes) ∧
    (review check_e5669cdbddaf_32 e = .conflict ↔ eligible check_e5669cdbddaf_32 e ∧
      e.confirms check_e5669cdbddaf_32.conduct = .yes ∧ e.refutes check_e5669cdbddaf_32.conduct = .yes) :=
  outcomes check_e5669cdbddaf_32 e
example : tests check_e5669cdbddaf_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
