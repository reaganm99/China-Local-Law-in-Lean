import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第九条（节选）　凡男性十一岁至六十岁，女性十一岁至五十五岁的公民，除丧失劳动能力者外，均应参加义务植树。
单字义务词与主语或事项与履行记录
-/
def check_79391f39f5c7_9 : Rule :=
  ⟨"凡男性十一岁至六十岁，女性十一岁至五十五岁的公民，除丧失劳动能力者外，均", .subject, "应参加义务植树"⟩
theorem rule_79391f39f5c7_9 (e : Evidence) :
    review check_79391f39f5c7_9 e = .supports ↔ e.scope check_79391f39f5c7_9.lead = .yes ∧
      e.subject check_79391f39f5c7_9.lead = .yes ∧ frameMatches check_79391f39f5c7_9 e = .yes ∧ e.excepted = .no ∧
      found check_79391f39f5c7_9 e true = true ∧ found check_79391f39f5c7_9 e false = false :=
  support_iff check_79391f39f5c7_9 e
example : tests check_79391f39f5c7_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三十七条（节选）　各级人民政府有关主管部门应在各自职责范围内，对用人单位遵守劳动安全卫生法律、法规和标准的情况进行监督。
单字义务词与主语或事项与履行记录
-/
def check_4c8391f57392_37 : Rule :=
  ⟨"各级人民政府有关主管部门", .subject, "应在各自职责范围内，对用人单位遵守劳动安全卫生法律、法规和标准的情况进行监督"⟩
theorem rule_4c8391f57392_37 (e : Evidence) :
    review check_4c8391f57392_37 e = .supports ↔ e.scope check_4c8391f57392_37.lead = .yes ∧
      e.subject check_4c8391f57392_37.lead = .yes ∧ frameMatches check_4c8391f57392_37 e = .yes ∧ e.excepted = .no ∧
      found check_4c8391f57392_37 e true = true ∧ found check_4c8391f57392_37 e false = false :=
  support_iff check_4c8391f57392_37 e
example : tests check_4c8391f57392_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十八条（节选）　企业、实行企业化管理的事业单位拟订劳动合同条款时，应听取工会的意见。
单字义务词与办理场合与履行记录
-/
def check_62a0a78be093_18 : Rule :=
  ⟨"企业、实行企业化管理的事业单位拟订劳动合同条款时，", .event, "应听取工会的意见"⟩
theorem rule_62a0a78be093_18 (e : Evidence) :
    review check_62a0a78be093_18 e = .supports ↔ e.scope check_62a0a78be093_18.lead = .yes ∧
      e.subject check_62a0a78be093_18.lead = .yes ∧ frameMatches check_62a0a78be093_18 e = .yes ∧ e.excepted = .no ∧
      found check_62a0a78be093_18 e true = true ∧ found check_62a0a78be093_18 e false = false :=
  support_iff check_62a0a78be093_18 e
example : tests check_62a0a78be093_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十四条（节选）　归侨、侨眷用侨汇建造和购买住宅的，有关部门和单位应依法在建房用地、产权登记等方面提供便利。
单字义务词与前件与履行记录
-/
def check_e5efa481b26e_14 : Rule :=
  ⟨"归侨、侨眷用侨汇建造和购买住宅的，有关部门和单位", .condition, "应依法在建房用地、产权登记等方面提供便利"⟩
theorem rule_e5efa481b26e_14 (e : Evidence) :
    review check_e5efa481b26e_14 e = .supports ↔ e.scope check_e5efa481b26e_14.lead = .yes ∧
      e.subject check_e5efa481b26e_14.lead = .yes ∧ frameMatches check_e5efa481b26e_14 e = .yes ∧ e.excepted = .no ∧
      found check_e5efa481b26e_14 e true = true ∧ found check_e5efa481b26e_14 e false = false :=
  support_iff check_e5efa481b26e_14 e
example : tests check_e5efa481b26e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二十二条（节选）　对已失去工作岗位的归侨、侨眷职工，当地人民政府及有关部门应积极帮助其再就业。
单字义务词与主语或事项与履行记录
-/
def check_e5efa481b26e_22 : Rule :=
  ⟨"对已失去工作岗位的归侨、侨眷职工，当地人民政府及有关部门", .subject, "应积极帮助其再就业"⟩
theorem rule_e5efa481b26e_22 (e : Evidence) :
    review check_e5efa481b26e_22 e = .supports ↔ e.scope check_e5efa481b26e_22.lead = .yes ∧
      e.subject check_e5efa481b26e_22.lead = .yes ∧ frameMatches check_e5efa481b26e_22 e = .yes ∧ e.excepted = .no ∧
      found check_e5efa481b26e_22 e true = true ∧ found check_e5efa481b26e_22 e false = false :=
  support_iff check_e5efa481b26e_22 e
example : tests check_e5efa481b26e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第二十四条（节选）　从事母婴保健技术服务的人员应严格遵守职业道德，为当事人保守秘密。
单字义务词与主语或事项与履行记录
-/
def check_69b69d4a2061_24 : Rule :=
  ⟨"从事母婴保健技术服务的人员", .subject, "应严格遵守职业道德，为当事人保守秘密"⟩
theorem rule_69b69d4a2061_24 (e : Evidence) :
    review check_69b69d4a2061_24 e = .supports ↔ e.scope check_69b69d4a2061_24.lead = .yes ∧
      e.subject check_69b69d4a2061_24.lead = .yes ∧ frameMatches check_69b69d4a2061_24 e = .yes ∧ e.excepted = .no ∧
      found check_69b69d4a2061_24 e true = true ∧ found check_69b69d4a2061_24 e false = false :=
  support_iff check_69b69d4a2061_24 e
example : tests check_69b69d4a2061_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第二十五条（节选）　县级以上人民政府和卫生健康主管部门对在母婴保健工作中取得显著成绩或在研究推广母婴保健先进技术方面作出突出贡献的组织和个人，应给予表彰、奖励。
单字义务词与主语或事项与履行记录
-/
def check_69b69d4a2061_25 : Rule :=
  ⟨"县级以上人民政府和卫生健康主管部门对在母婴保健工作中取得显著成绩或在研究推广母婴保健先进技术方面作出突出贡献的组织和个人，", .subject, "应给予表彰、奖励"⟩
theorem rule_69b69d4a2061_25 (e : Evidence) :
    review check_69b69d4a2061_25 e = .supports ↔ e.scope check_69b69d4a2061_25.lead = .yes ∧
      e.subject check_69b69d4a2061_25.lead = .yes ∧ frameMatches check_69b69d4a2061_25 e = .yes ∧ e.excepted = .no ∧
      found check_69b69d4a2061_25 e true = true ∧ found check_69b69d4a2061_25 e false = false :=
  support_iff check_69b69d4a2061_25 e
example : tests check_69b69d4a2061_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第二十一条（节选）　矿山企业应设置安全管理机构或者配备专职安全管理人员。
单字义务词与主语或事项与履行记录
-/
def check_f641ea2e23fc_21 : Rule :=
  ⟨"矿山企业", .subject, "应设置安全管理机构或者配备专职安全管理人员"⟩
theorem rule_f641ea2e23fc_21 (e : Evidence) :
    review check_f641ea2e23fc_21 e = .supports ↔ e.scope check_f641ea2e23fc_21.lead = .yes ∧
      e.subject check_f641ea2e23fc_21.lead = .yes ∧ frameMatches check_f641ea2e23fc_21 e = .yes ∧ e.excepted = .no ∧
      found check_f641ea2e23fc_21 e true = true ∧ found check_f641ea2e23fc_21 e false = false :=
  support_iff check_f641ea2e23fc_21 e
example : tests check_f641ea2e23fc_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十八条（节选）　组织事故调查的单位，应根据调查报告及时提出处理意见，并按有关规定报请劳动行政主管部门批复。
单字义务词与主语或事项与履行记录
-/
def check_f641ea2e23fc_38 : Rule :=
  ⟨"组织事故调查的单位，", .subject, "应根据调查报告及时提出处理意见，并按有关规定报请劳动行政主管部门批复"⟩
theorem rule_f641ea2e23fc_38 (e : Evidence) :
    review check_f641ea2e23fc_38 e = .supports ↔ e.scope check_f641ea2e23fc_38.lead = .yes ∧
      e.subject check_f641ea2e23fc_38.lead = .yes ∧ frameMatches check_f641ea2e23fc_38 e = .yes ∧ e.excepted = .no ∧
      found check_f641ea2e23fc_38 e true = true ∧ found check_f641ea2e23fc_38 e false = false :=
  support_iff check_f641ea2e23fc_38 e
example : tests check_f641ea2e23fc_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二条（节选）　凡在本省行政区域内建立计量标准器具，进行计量检定和认证，制造、修理、销售、使用计量器具，以及从事商业贸易计量活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_e8ba5ef856ed_2 : Rule :=
  ⟨"凡在本省行政区域内建立计量标准器具，进行计量检定和认证，制造、修理、销售、使用计量器具，以及从事商业贸易计量活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_e8ba5ef856ed_2 (e : Evidence) :
    review check_e8ba5ef856ed_2 e = .supports ↔ e.scope check_e8ba5ef856ed_2.lead = .yes ∧
      e.subject check_e8ba5ef856ed_2.lead = .yes ∧ frameMatches check_e8ba5ef856ed_2 e = .yes ∧ e.excepted = .no ∧
      found check_e8ba5ef856ed_2 e true = true ∧ found check_e8ba5ef856ed_2 e false = false :=
  support_iff check_e8ba5ef856ed_2 e
example : tests check_e8ba5ef856ed_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
