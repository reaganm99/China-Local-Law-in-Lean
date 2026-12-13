import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第二条（节选）　省人大常委会和各选举单位应共同做好联系省人大代表的工作。
单字义务词与主语或事项与履行记录
-/
def check_aab7dead4818_2 : Rule :=
  ⟨"省人大常委会和各选举单位", .subject, "应共同做好联系省人大代表的工作"⟩
theorem rule_aab7dead4818_2 (e : Evidence) :
    review check_aab7dead4818_2 e = .supports ↔ e.scope check_aab7dead4818_2.lead = .yes ∧
      e.subject check_aab7dead4818_2.lead = .yes ∧ frameMatches check_aab7dead4818_2 e = .yes ∧ e.excepted = .no ∧
      found check_aab7dead4818_2 e true = true ∧ found check_aab7dead4818_2 e false = false :=
  support_iff check_aab7dead4818_2 e
example : tests check_aab7dead4818_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十一条（节选）　罢免县级和乡级人民代表大会代表，须经原选区过半数的选民通过。
单字义务词与主语或事项与履行记录
-/
def check_3f133be2ef77_61 : Rule :=
  ⟨"罢免县级和乡级人民代表大会代表，", .subject, "须经原选区过半数的选民通过"⟩
theorem rule_3f133be2ef77_61 (e : Evidence) :
    review check_3f133be2ef77_61 e = .supports ↔ e.scope check_3f133be2ef77_61.lead = .yes ∧
      e.subject check_3f133be2ef77_61.lead = .yes ∧ frameMatches check_3f133be2ef77_61 e = .yes ∧ e.excepted = .no ∧
      found check_3f133be2ef77_61 e true = true ∧ found check_3f133be2ef77_61 e false = false :=
  support_iff check_3f133be2ef77_61 e
example : tests check_3f133be2ef77_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第十一条（节选）　企业事业单位的职工代表大会中，女职工代表比例应与本单位女职工占职工总人数的比例相适应。
单字义务词与主语或事项与履行记录
-/
def check_dfad5a081c20_11 : Rule :=
  ⟨"企业事业单位的职工代表大会中，女职工代表比例", .subject, "应与本单位女职工占职工总人数的比例相适应"⟩
theorem rule_dfad5a081c20_11 (e : Evidence) :
    review check_dfad5a081c20_11 e = .supports ↔ e.scope check_dfad5a081c20_11.lead = .yes ∧
      e.subject check_dfad5a081c20_11.lead = .yes ∧ frameMatches check_dfad5a081c20_11 e = .yes ∧ e.excepted = .no ∧
      found check_dfad5a081c20_11 e true = true ∧ found check_dfad5a081c20_11 e false = false :=
  support_iff check_dfad5a081c20_11 e
example : tests check_dfad5a081c20_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二条（节选）　凡在本省境内从事养殖和捕捞水生动物、水生植物等渔业生产活动的单位和个人，均应遵守本办法。
单字义务词与主语或事项与履行记录
-/
def check_a0f29f0a6fec_2 : Rule :=
  ⟨"凡在本省境内从事养殖和捕捞水生动物、水生植物等渔业生产活动的单位和个人，均", .subject, "应遵守本办法"⟩
theorem rule_a0f29f0a6fec_2 (e : Evidence) :
    review check_a0f29f0a6fec_2 e = .supports ↔ e.scope check_a0f29f0a6fec_2.lead = .yes ∧
      e.subject check_a0f29f0a6fec_2.lead = .yes ∧ frameMatches check_a0f29f0a6fec_2 e = .yes ∧ e.excepted = .no ∧
      found check_a0f29f0a6fec_2 e true = true ∧ found check_a0f29f0a6fec_2 e false = false :=
  support_iff check_a0f29f0a6fec_2 e
example : tests check_a0f29f0a6fec_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十条（节选）　各级公安、司法、工商行政管理、交通、铁路、水利、环境保护等部门应与渔政监督管理部门相互配合，共同保护好渔业资源。
单字义务词与主语或事项与履行记录
-/
def check_a0f29f0a6fec_10 : Rule :=
  ⟨"各级公安、司法、工商行政管理、交通、铁路、水利、环境保护等部门", .subject, "应与渔政监督管理部门相互配合，共同保护好渔业资源"⟩
theorem rule_a0f29f0a6fec_10 (e : Evidence) :
    review check_a0f29f0a6fec_10 e = .supports ↔ e.scope check_a0f29f0a6fec_10.lead = .yes ∧
      e.subject check_a0f29f0a6fec_10.lead = .yes ∧ frameMatches check_a0f29f0a6fec_10 e = .yes ∧ e.excepted = .no ∧
      found check_a0f29f0a6fec_10 e true = true ∧ found check_a0f29f0a6fec_10 e false = false :=
  support_iff check_a0f29f0a6fec_10 e
example : tests check_a0f29f0a6fec_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十四条（节选）　收购、加工、经营非重点保护的野生动物或者其产品的单位和个人，须持有县级以上野生动物行政主管部门核发的经营许可证。
单字义务词与主语或事项与履行记录
-/
def check_af9bf155eacf_24 : Rule :=
  ⟨"收购、加工、经营非重点保护的野生动物或者其产品的单位和个人，", .subject, "须持有县级以上野生动物行政主管部门核发的经营许可证"⟩
theorem rule_af9bf155eacf_24 (e : Evidence) :
    review check_af9bf155eacf_24 e = .supports ↔ e.scope check_af9bf155eacf_24.lead = .yes ∧
      e.subject check_af9bf155eacf_24.lead = .yes ∧ frameMatches check_af9bf155eacf_24 e = .yes ∧ e.excepted = .no ∧
      found check_af9bf155eacf_24 e true = true ∧ found check_af9bf155eacf_24 e false = false :=
  support_iff check_af9bf155eacf_24 e
example : tests check_af9bf155eacf_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
