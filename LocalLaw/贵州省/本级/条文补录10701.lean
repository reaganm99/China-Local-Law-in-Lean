import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第四十一条（节选）　高等院校、科研机构和高新技术企业应当建立完善专利管理制度，设立或者明确专利管理工作机构，培养专利管理人才，开展专利信息分析利用工作，鼓励科技人员从事专利产品和技术研究开发，利用专利创业。
主语或事项与履行记录
-/
def check_51601a62dbff_41 : Rule :=
  ⟨"高等院校、科研机构和高新技术企业", .subject, "应当建立完善专利管理制度，设立或者明确专利管理工作机构，培养专利管理人才，开展专利信息分析利用工作，鼓励科技人员从事专利产品和技术研究开发，利用专利创业"⟩
theorem rule_51601a62dbff_41 (e : Evidence) :
    review check_51601a62dbff_41 e = .supports ↔ e.scope check_51601a62dbff_41.lead = .yes ∧
      e.subject check_51601a62dbff_41.lead = .yes ∧ frameMatches check_51601a62dbff_41 e = .yes ∧ e.excepted = .no ∧
      found check_51601a62dbff_41 e true = true ∧ found check_51601a62dbff_41 e false = false :=
  support_iff check_51601a62dbff_41 e
example : tests check_51601a62dbff_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第七条（节选）　村民委员会、农村集体经济组织应当在乡镇党委（街道党工委）和村党组织的领导下，实行村民自治，发展农村集体经济，推动农村集体经济组织成员发展，带动村民增收致富，维护农民合法权益和农民主体地位，并接受村民监督。
主语或事项与履行记录
-/
def check_3d4c7a530326_7 : Rule :=
  ⟨"村民委员会、农村集体经济组织", .subject, "应当在乡镇党委（街道党工委）和村党组织的领导下，实行村民自治，发展农村集体经济，推动农村集体经济组织成员发展，带动村民增收致富，维护农民合法权益和农民主体地位，并接受村民监督"⟩
theorem rule_3d4c7a530326_7 (e : Evidence) :
    review check_3d4c7a530326_7 e = .supports ↔ e.scope check_3d4c7a530326_7.lead = .yes ∧
      e.subject check_3d4c7a530326_7.lead = .yes ∧ frameMatches check_3d4c7a530326_7 e = .yes ∧ e.excepted = .no ∧
      found check_3d4c7a530326_7 e true = true ∧ found check_3d4c7a530326_7 e false = false :=
  support_iff check_3d4c7a530326_7 e
example : tests check_3d4c7a530326_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第二十一条（节选）　常务委员会组成人员在外事活动中，应当模范遵守外事纪律，维护国家尊严和利益。
主语或事项与履行记录
-/
def check_b80d1f16d747_21 : Rule :=
  ⟨"常务委员会组成人员在外事活动中，", .subject, "应当模范遵守外事纪律，维护国家尊严和利益"⟩
theorem rule_b80d1f16d747_21 (e : Evidence) :
    review check_b80d1f16d747_21 e = .supports ↔ e.scope check_b80d1f16d747_21.lead = .yes ∧
      e.subject check_b80d1f16d747_21.lead = .yes ∧ frameMatches check_b80d1f16d747_21 e = .yes ∧ e.excepted = .no ∧
      found check_b80d1f16d747_21 e true = true ∧ found check_b80d1f16d747_21 e false = false :=
  support_iff check_b80d1f16d747_21 e
example : tests check_b80d1f16d747_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第八条（节选）　提请省人大常委会讨论、决定重大事项，应当以议案或者报告形式提出。
主语或事项与履行记录
-/
def check_a4ac14d3c07d_8 : Rule :=
  ⟨"提请省人大常委会讨论、决定重大事项，", .subject, "应当以议案或者报告形式提出"⟩
theorem rule_a4ac14d3c07d_8 (e : Evidence) :
    review check_a4ac14d3c07d_8 e = .supports ↔ e.scope check_a4ac14d3c07d_8.lead = .yes ∧
      e.subject check_a4ac14d3c07d_8.lead = .yes ∧ frameMatches check_a4ac14d3c07d_8 e = .yes ∧ e.excepted = .no ∧
      found check_a4ac14d3c07d_8 e true = true ∧ found check_a4ac14d3c07d_8 e false = false :=
  support_iff check_a4ac14d3c07d_8 e
example : tests check_a4ac14d3c07d_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四十一条（节选）　常务委员会组成人员在全体会议、联组会议和分组会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_8e9648ee3ad4_41 : Rule :=
  ⟨"常务委员会组成人员在全体会议、联组会议和分组会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_8e9648ee3ad4_41 (e : Evidence) :
    review check_8e9648ee3ad4_41 e = .supports ↔ e.scope check_8e9648ee3ad4_41.lead = .yes ∧
      e.subject check_8e9648ee3ad4_41.lead = .yes ∧ frameMatches check_8e9648ee3ad4_41 e = .yes ∧ e.excepted = .no ∧
      found check_8e9648ee3ad4_41 e true = true ∧ found check_8e9648ee3ad4_41 e false = false :=
  support_iff check_8e9648ee3ad4_41 e
example : tests check_8e9648ee3ad4_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七十条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_98c09cfc92aa_70 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_98c09cfc92aa_70 (e : Evidence) :
    review check_98c09cfc92aa_70 e = .supports ↔ e.scope check_98c09cfc92aa_70.lead = .yes ∧
      e.subject check_98c09cfc92aa_70.lead = .yes ∧ frameMatches check_98c09cfc92aa_70 e = .yes ∧ e.excepted = .no ∧
      found check_98c09cfc92aa_70 e true = true ∧ found check_98c09cfc92aa_70 e false = false :=
  support_iff check_98c09cfc92aa_70 e
example : tests check_98c09cfc92aa_70 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第十三条（节选）　执行政府指导价、政府定价单位的物价员，应当持省人民政府价格主管部门统一印制的《物价员证》上岗。
主语或事项与履行记录
-/
def check_8eee5ecba6a4_13 : Rule :=
  ⟨"执行政府指导价、政府定价单位的物价员，", .subject, "应当持省人民政府价格主管部门统一印制的《物价员证》上岗"⟩
theorem rule_8eee5ecba6a4_13 (e : Evidence) :
    review check_8eee5ecba6a4_13 e = .supports ↔ e.scope check_8eee5ecba6a4_13.lead = .yes ∧
      e.subject check_8eee5ecba6a4_13.lead = .yes ∧ frameMatches check_8eee5ecba6a4_13 e = .yes ∧ e.excepted = .no ∧
      found check_8eee5ecba6a4_13 e true = true ∧ found check_8eee5ecba6a4_13 e false = false :=
  support_iff check_8eee5ecba6a4_13 e
example : tests check_8eee5ecba6a4_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第二十二条（节选）　在工资集体协商会议召开5日前，协商双方应当提供与协商内容相关的信息和资料。
主语或事项与履行记录
-/
def check_4b1ba96c0783_22 : Rule :=
  ⟨"在工资集体协商会议召开5日前，协商双方", .subject, "应当提供与协商内容相关的信息和资料"⟩
theorem rule_4b1ba96c0783_22 (e : Evidence) :
    review check_4b1ba96c0783_22 e = .supports ↔ e.scope check_4b1ba96c0783_22.lead = .yes ∧
      e.subject check_4b1ba96c0783_22.lead = .yes ∧ frameMatches check_4b1ba96c0783_22 e = .yes ∧ e.excepted = .no ∧
      found check_4b1ba96c0783_22 e true = true ∧ found check_4b1ba96c0783_22 e false = false :=
  support_iff check_4b1ba96c0783_22 e
example : tests check_4b1ba96c0783_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十条（节选）　在企业民主管理工作中有突出贡献的职工（代表），企业应当给予奖励。
主语或事项与履行记录
-/
def check_4217b32fbe9f_20 : Rule :=
  ⟨"在企业民主管理工作中有突出贡献的职工（代表），企业", .subject, "应当给予奖励"⟩
theorem rule_4217b32fbe9f_20 (e : Evidence) :
    review check_4217b32fbe9f_20 e = .supports ↔ e.scope check_4217b32fbe9f_20.lead = .yes ∧
      e.subject check_4217b32fbe9f_20.lead = .yes ∧ frameMatches check_4217b32fbe9f_20 e = .yes ∧ e.excepted = .no ∧
      found check_4217b32fbe9f_20 e true = true ∧ found check_4217b32fbe9f_20 e false = false :=
  support_iff check_4217b32fbe9f_20 e
example : tests check_4217b32fbe9f_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第三十九条（节选）　编制传统村落保护和发展规划，应当预留允许建设区。
主语或事项与履行记录
-/
def check_bc7c48a1e45f_39 : Rule :=
  ⟨"编制传统村落保护和发展规划，", .subject, "应当预留允许建设区"⟩
theorem rule_bc7c48a1e45f_39 (e : Evidence) :
    review check_bc7c48a1e45f_39 e = .supports ↔ e.scope check_bc7c48a1e45f_39.lead = .yes ∧
      e.subject check_bc7c48a1e45f_39.lead = .yes ∧ frameMatches check_bc7c48a1e45f_39 e = .yes ∧ e.excepted = .no ∧
      found check_bc7c48a1e45f_39 e true = true ∧ found check_bc7c48a1e45f_39 e false = false :=
  support_iff check_bc7c48a1e45f_39 e
example : tests check_bc7c48a1e45f_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十五条（节选）　供销合作社应当调整优化社有资本布局，推进所属企业建立健全现代企业制度，完善法人治理结构，规范企业改制行为，防止社有资产流失。
主语或事项与履行记录
-/
def check_8cb4a4378733_15 : Rule :=
  ⟨"供销合作社", .subject, "应当调整优化社有资本布局，推进所属企业建立健全现代企业制度，完善法人治理结构，规范企业改制行为，防止社有资产流失"⟩
theorem rule_8cb4a4378733_15 (e : Evidence) :
    review check_8cb4a4378733_15 e = .supports ↔ e.scope check_8cb4a4378733_15.lead = .yes ∧
      e.subject check_8cb4a4378733_15.lead = .yes ∧ frameMatches check_8cb4a4378733_15 e = .yes ∧ e.excepted = .no ∧
      found check_8cb4a4378733_15 e true = true ∧ found check_8cb4a4378733_15 e false = false :=
  support_iff check_8cb4a4378733_15 e
example : tests check_8cb4a4378733_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第二十九条（节选）　县级以上人民政府体育、民族宗教事务等部门应当发展民族体育事业，加强体育设施建设，挖掘、整理和推广独创的少数民族传统体育项目，推动少数民族传统体育项目进入城乡社区，在有条件的地方开展少数民族传统体育项目活动，推动少数民族体育产业发展。
主语或事项与履行记录
-/
def check_35fdb7b54d77_29 : Rule :=
  ⟨"县级以上人民政府体育、民族宗教事务等部门", .subject, "应当发展民族体育事业，加强体育设施建设，挖掘、整理和推广独创的少数民族传统体育项目，推动少数民族传统体育项目进入城乡社区，在有条件的地方开展少数民族传统体育项目活动，推动少数民族体育产业发展"⟩
theorem rule_35fdb7b54d77_29 (e : Evidence) :
    review check_35fdb7b54d77_29 e = .supports ↔ e.scope check_35fdb7b54d77_29.lead = .yes ∧
      e.subject check_35fdb7b54d77_29.lead = .yes ∧ frameMatches check_35fdb7b54d77_29 e = .yes ∧ e.excepted = .no ∧
      found check_35fdb7b54d77_29 e true = true ∧ found check_35fdb7b54d77_29 e false = false :=
  support_iff check_35fdb7b54d77_29 e
example : tests check_35fdb7b54d77_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三条（节选）　涉外、涉台港澳公证事务，应当由省人民政府司法行政部门指定的公证机构办理。
主语或事项与履行记录
-/
def check_a9b8c7ab3dbf_3 : Rule :=
  ⟨"涉外、涉台港澳公证事务，", .subject, "应当由省人民政府司法行政部门指定的公证机构办理"⟩
theorem rule_a9b8c7ab3dbf_3 (e : Evidence) :
    review check_a9b8c7ab3dbf_3 e = .supports ↔ e.scope check_a9b8c7ab3dbf_3.lead = .yes ∧
      e.subject check_a9b8c7ab3dbf_3.lead = .yes ∧ frameMatches check_a9b8c7ab3dbf_3 e = .yes ∧ e.excepted = .no ∧
      found check_a9b8c7ab3dbf_3 e true = true ∧ found check_a9b8c7ab3dbf_3 e false = false :=
  support_iff check_a9b8c7ab3dbf_3 e
example : tests check_a9b8c7ab3dbf_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十条（节选）　公证书具有法律上的证明力，应当作为人民法院、人民检察院、仲裁机构、行政机关和其他组织认定事实的根据。
主语或事项与履行记录
-/
def check_a9b8c7ab3dbf_30 : Rule :=
  ⟨"公证书具有法律上的证明力，", .subject, "应当作为人民法院、人民检察院、仲裁机构、行政机关和其他组织认定事实的根据"⟩
theorem rule_a9b8c7ab3dbf_30 (e : Evidence) :
    review check_a9b8c7ab3dbf_30 e = .supports ↔ e.scope check_a9b8c7ab3dbf_30.lead = .yes ∧
      e.subject check_a9b8c7ab3dbf_30.lead = .yes ∧ frameMatches check_a9b8c7ab3dbf_30 e = .yes ∧ e.excepted = .no ∧
      found check_a9b8c7ab3dbf_30 e true = true ∧ found check_a9b8c7ab3dbf_30 e false = false :=
  support_iff check_a9b8c7ab3dbf_30 e
example : tests check_a9b8c7ab3dbf_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五十四条（节选）　公路监督检查人员执行公务，应当佩戴标志，持证上岗、文明执法。
主语或事项与履行记录
-/
def check_fe13ece2359a_54 : Rule :=
  ⟨"公路监督检查人员执行公务，", .subject, "应当佩戴标志，持证上岗、文明执法"⟩
theorem rule_fe13ece2359a_54 (e : Evidence) :
    review check_fe13ece2359a_54 e = .supports ↔ e.scope check_fe13ece2359a_54.lead = .yes ∧
      e.subject check_fe13ece2359a_54.lead = .yes ∧ frameMatches check_fe13ece2359a_54 e = .yes ∧ e.excepted = .no ∧
      found check_fe13ece2359a_54 e true = true ∧ found check_fe13ece2359a_54 e false = false :=
  support_iff check_fe13ece2359a_54 e
example : tests check_fe13ece2359a_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第十二条（节选）　农民技术员、农业科学技术示范户，应当指导和带动农民推广农业技术。
主语或事项与履行记录
-/
def check_84fb2e1917f4_12 : Rule :=
  ⟨"农民技术员、农业科学技术示范户，", .subject, "应当指导和带动农民推广农业技术"⟩
theorem rule_84fb2e1917f4_12 (e : Evidence) :
    review check_84fb2e1917f4_12 e = .supports ↔ e.scope check_84fb2e1917f4_12.lead = .yes ∧
      e.subject check_84fb2e1917f4_12.lead = .yes ∧ frameMatches check_84fb2e1917f4_12 e = .yes ∧ e.excepted = .no ∧
      found check_84fb2e1917f4_12 e true = true ∧ found check_84fb2e1917f4_12 e false = false :=
  support_iff check_84fb2e1917f4_12 e
example : tests check_84fb2e1917f4_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第十八条（节选）　农业技术推广机构和农业技术人员，应当严格坚持科学态度，敢于抵制违背科学规律的行为。
主语或事项与履行记录
-/
def check_84fb2e1917f4_18 : Rule :=
  ⟨"农业技术推广机构和农业技术人员，", .subject, "应当严格坚持科学态度，敢于抵制违背科学规律的行为"⟩
theorem rule_84fb2e1917f4_18 (e : Evidence) :
    review check_84fb2e1917f4_18 e = .supports ↔ e.scope check_84fb2e1917f4_18.lead = .yes ∧
      e.subject check_84fb2e1917f4_18.lead = .yes ∧ frameMatches check_84fb2e1917f4_18 e = .yes ∧ e.excepted = .no ∧
      found check_84fb2e1917f4_18 e true = true ∧ found check_84fb2e1917f4_18 e false = false :=
  support_iff check_84fb2e1917f4_18 e
example : tests check_84fb2e1917f4_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第十九条（节选）　县级以上人民政府在财政预算内应当保障用于农业技术推广的资金。
主语或事项与履行记录
-/
def check_84fb2e1917f4_19 : Rule :=
  ⟨"县级以上人民政府在财政预算内", .subject, "应当保障用于农业技术推广的资金"⟩
theorem rule_84fb2e1917f4_19 (e : Evidence) :
    review check_84fb2e1917f4_19 e = .supports ↔ e.scope check_84fb2e1917f4_19.lead = .yes ∧
      e.subject check_84fb2e1917f4_19.lead = .yes ∧ frameMatches check_84fb2e1917f4_19 e = .yes ∧ e.excepted = .no ∧
      found check_84fb2e1917f4_19 e true = true ∧ found check_84fb2e1917f4_19 e false = false :=
  support_iff check_84fb2e1917f4_19 e
example : tests check_84fb2e1917f4_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十七条（节选）　签订农业机械作业合同，应当有作业质量和作业安全的内容。
主语或事项与履行记录
-/
def check_ab3ae86e2ad9_17 : Rule :=
  ⟨"签订农业机械作业合同，", .subject, "应当有作业质量和作业安全的内容"⟩
theorem rule_ab3ae86e2ad9_17 (e : Evidence) :
    review check_ab3ae86e2ad9_17 e = .supports ↔ e.scope check_ab3ae86e2ad9_17.lead = .yes ∧
      e.subject check_ab3ae86e2ad9_17.lead = .yes ∧ frameMatches check_ab3ae86e2ad9_17 e = .yes ∧ e.excepted = .no ∧
      found check_ab3ae86e2ad9_17 e true = true ∧ found check_ab3ae86e2ad9_17 e false = false :=
  support_iff check_ab3ae86e2ad9_17 e
example : tests check_ab3ae86e2ad9_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第十八条（节选）　农村供水工程取用水源应当因地制宜，优先利用已建水库、引调水工程或者水量充沛、水质良好的地表水。
主语或事项与履行记录
-/
def check_3d1bfafba0a0_18 : Rule :=
  ⟨"农村供水工程取用水源", .subject, "应当因地制宜，优先利用已建水库、引调水工程或者水量充沛、水质良好的地表水"⟩
theorem rule_3d1bfafba0a0_18 (e : Evidence) :
    review check_3d1bfafba0a0_18 e = .supports ↔ e.scope check_3d1bfafba0a0_18.lead = .yes ∧
      e.subject check_3d1bfafba0a0_18.lead = .yes ∧ frameMatches check_3d1bfafba0a0_18 e = .yes ∧ e.excepted = .no ∧
      found check_3d1bfafba0a0_18 e true = true ∧ found check_3d1bfafba0a0_18 e false = false :=
  support_iff check_3d1bfafba0a0_18 e
example : tests check_3d1bfafba0a0_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第二十三条（节选）　古树名木大树应当划定保护范围。
主语或事项与履行记录
-/
def check_e79eae5b1b8a_23 : Rule :=
  ⟨"古树名木大树", .subject, "应当划定保护范围"⟩
theorem rule_e79eae5b1b8a_23 (e : Evidence) :
    review check_e79eae5b1b8a_23 e = .supports ↔ e.scope check_e79eae5b1b8a_23.lead = .yes ∧
      e.subject check_e79eae5b1b8a_23.lead = .yes ∧ frameMatches check_e79eae5b1b8a_23 e = .yes ∧ e.excepted = .no ∧
      found check_e79eae5b1b8a_23 e true = true ∧ found check_e79eae5b1b8a_23 e false = false :=
  support_iff check_e79eae5b1b8a_23 e
example : tests check_e79eae5b1b8a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三条（节选）　各级人民代表大会常务委员会行使监督职权，应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，保障推进中国式现代化的贵州实践。
主语或事项与履行记录
-/
def check_dd21c7ed0347_3 : Rule :=
  ⟨"各级人民代表大会常务委员会行使监督职权，", .subject, "应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，保障推进中国式现代化的贵州实践"⟩
theorem rule_dd21c7ed0347_3 (e : Evidence) :
    review check_dd21c7ed0347_3 e = .supports ↔ e.scope check_dd21c7ed0347_3.lead = .yes ∧
      e.subject check_dd21c7ed0347_3.lead = .yes ∧ frameMatches check_dd21c7ed0347_3 e = .yes ∧ e.excepted = .no ∧
      found check_dd21c7ed0347_3 e true = true ∧ found check_dd21c7ed0347_3 e false = false :=
  support_iff check_dd21c7ed0347_3 e
example : tests check_dd21c7ed0347_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四十四条（节选）　本省机关、团体、企业事业单位的电子废物应当交由有资质的处置单位进行处置。
主语或事项与履行记录
-/
def check_8be41f09ca4b_44 : Rule :=
  ⟨"本省机关、团体、企业事业单位的电子废物", .subject, "应当交由有资质的处置单位进行处置"⟩
theorem rule_8be41f09ca4b_44 (e : Evidence) :
    review check_8be41f09ca4b_44 e = .supports ↔ e.scope check_8be41f09ca4b_44.lead = .yes ∧
      e.subject check_8be41f09ca4b_44.lead = .yes ∧ frameMatches check_8be41f09ca4b_44 e = .yes ∧ e.excepted = .no ∧
      found check_8be41f09ca4b_44 e true = true ∧ found check_8be41f09ca4b_44 e false = false :=
  support_iff check_8be41f09ca4b_44 e
example : tests check_8be41f09ca4b_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十六条（节选）　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，应当依法核发建设用地规划许可证。
主语或事项与履行记录
-/
def check_92bb440979f4_26 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，", .subject, "应当依法核发建设用地规划许可证"⟩
theorem rule_92bb440979f4_26 (e : Evidence) :
    review check_92bb440979f4_26 e = .supports ↔ e.scope check_92bb440979f4_26.lead = .yes ∧
      e.subject check_92bb440979f4_26.lead = .yes ∧ frameMatches check_92bb440979f4_26 e = .yes ∧ e.excepted = .no ∧
      found check_92bb440979f4_26 e true = true ∧ found check_92bb440979f4_26 e false = false :=
  support_iff check_92bb440979f4_26 e
example : tests check_92bb440979f4_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第十七条（节选）　提名推荐候选人，应当从全体居民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的人为候选人。
主语或事项与履行记录
-/
def check_4b702b7d787b_17 : Rule :=
  ⟨"提名推荐候选人，", .subject, "应当从全体居民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的人为候选人"⟩
theorem rule_4b702b7d787b_17 (e : Evidence) :
    review check_4b702b7d787b_17 e = .supports ↔ e.scope check_4b702b7d787b_17.lead = .yes ∧
      e.subject check_4b702b7d787b_17.lead = .yes ∧ frameMatches check_4b702b7d787b_17 e = .yes ∧ e.excepted = .no ∧
      found check_4b702b7d787b_17 e true = true ∧ found check_4b702b7d787b_17 e false = false :=
  support_iff check_4b702b7d787b_17 e
example : tests check_4b702b7d787b_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第三十三条（节选）　商品房应当按照套内建筑面积或者按套（单元）计价结算销售。
主语或事项与履行记录
-/
def check_ccc6e08697fc_33 : Rule :=
  ⟨"商品房", .subject, "应当按照套内建筑面积或者按套（单元）计价结算销售"⟩
theorem rule_ccc6e08697fc_33 (e : Evidence) :
    review check_ccc6e08697fc_33 e = .supports ↔ e.scope check_ccc6e08697fc_33.lead = .yes ∧
      e.subject check_ccc6e08697fc_33.lead = .yes ∧ frameMatches check_ccc6e08697fc_33 e = .yes ∧ e.excepted = .no ∧
      found check_ccc6e08697fc_33 e true = true ∧ found check_ccc6e08697fc_33 e false = false :=
  support_iff check_ccc6e08697fc_33 e
example : tests check_ccc6e08697fc_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第二十一条（节选）　修建铁路、公路，开办矿山、电力和其他工业企业影响基本农田环境保护的，在建设项目环境影响报告书中，必须有基本农田环境保护方案。
前件与履行记录
-/
def check_a5f4787c5811_21 : Rule :=
  ⟨"修建铁路、公路，开办矿山、电力和其他工业企业影响基本农田环境保护的，在建设项目环境影响报告书中，", .condition, "必须有基本农田环境保护方案"⟩
theorem rule_a5f4787c5811_21 (e : Evidence) :
    review check_a5f4787c5811_21 e = .supports ↔ e.scope check_a5f4787c5811_21.lead = .yes ∧
      e.subject check_a5f4787c5811_21.lead = .yes ∧ frameMatches check_a5f4787c5811_21 e = .yes ∧ e.excepted = .no ∧
      found check_a5f4787c5811_21 e true = true ∧ found check_a5f4787c5811_21 e false = false :=
  support_iff check_a5f4787c5811_21 e
example : tests check_a5f4787c5811_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第十五条（节选）　在夜郎湖水资源环境保护范围内应当大力植树造林、封山育林，逐步提高森林覆盖率，涵养水源，防治水土流失。
主语或事项与履行记录
-/
def check_af61c35e1ea6_15 : Rule :=
  ⟨"在夜郎湖水资源环境保护范围内", .subject, "应当大力植树造林、封山育林，逐步提高森林覆盖率，涵养水源，防治水土流失"⟩
theorem rule_af61c35e1ea6_15 (e : Evidence) :
    review check_af61c35e1ea6_15 e = .supports ↔ e.scope check_af61c35e1ea6_15.lead = .yes ∧
      e.subject check_af61c35e1ea6_15.lead = .yes ∧ frameMatches check_af61c35e1ea6_15 e = .yes ∧ e.excepted = .no ∧
      found check_af61c35e1ea6_15 e true = true ∧ found check_af61c35e1ea6_15 e false = false :=
  support_iff check_af61c35e1ea6_15 e
example : tests check_af61c35e1ea6_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第三条（节选）　大数据发展应用促进工作应当坚持中国共产党的领导，坚持统筹规划、创新引领，政府引导、市场主导，应用牵引、数据赋能，公平竞争、安全有序，共享开放、协同高效的原则。
主语或事项与履行记录
-/
def check_825fbb2010b8_3 : Rule :=
  ⟨"大数据发展应用促进工作", .subject, "应当坚持中国共产党的领导，坚持统筹规划、创新引领，政府引导、市场主导，应用牵引、数据赋能，公平竞争、安全有序，共享开放、协同高效的原则"⟩
theorem rule_825fbb2010b8_3 (e : Evidence) :
    review check_825fbb2010b8_3 e = .supports ↔ e.scope check_825fbb2010b8_3.lead = .yes ∧
      e.subject check_825fbb2010b8_3.lead = .yes ∧ frameMatches check_825fbb2010b8_3 e = .yes ∧ e.excepted = .no ∧
      found check_825fbb2010b8_3 e true = true ∧ found check_825fbb2010b8_3 e false = false :=
  support_iff check_825fbb2010b8_3 e
example : tests check_825fbb2010b8_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四条（节选）　本省促进大数据发展应用，应当坚持算力、数据、应用、产业协同联动，以算力为基础、数据为关键要素、应用为赋能途径、产业为发展重点，加快建设数智产业集群，打造算力高地、数据高地，引领支撑社会治理转型、生活服务转型、产业升级转型，赋能经济社会高质量发展。
主语或事项与履行记录
-/
def check_825fbb2010b8_4 : Rule :=
  ⟨"本省促进大数据发展应用，", .subject, "应当坚持算力、数据、应用、产业协同联动，以算力为基础、数据为关键要素、应用为赋能途径、产业为发展重点，加快建设数智产业集群，打造算力高地、数据高地，引领支撑社会治理转型、生活服务转型、产业升级转型，赋能经济社会高质量发展"⟩
theorem rule_825fbb2010b8_4 (e : Evidence) :
    review check_825fbb2010b8_4 e = .supports ↔ e.scope check_825fbb2010b8_4.lead = .yes ∧
      e.subject check_825fbb2010b8_4.lead = .yes ∧ frameMatches check_825fbb2010b8_4 e = .yes ∧ e.excepted = .no ∧
      found check_825fbb2010b8_4 e true = true ∧ found check_825fbb2010b8_4 e false = false :=
  support_iff check_825fbb2010b8_4 e
set_option maxRecDepth 4096 in
example : tests check_825fbb2010b8_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第十二条（节选）　宗教团体变更登记或者注销登记，应当向原审查、登记机关办理相关手续。
主语或事项与履行记录
-/
def check_5ca8e990f689_12 : Rule :=
  ⟨"宗教团体变更登记或者注销登记，", .subject, "应当向原审查、登记机关办理相关手续"⟩
theorem rule_5ca8e990f689_12 (e : Evidence) :
    review check_5ca8e990f689_12 e = .supports ↔ e.scope check_5ca8e990f689_12.lead = .yes ∧
      e.subject check_5ca8e990f689_12.lead = .yes ∧ frameMatches check_5ca8e990f689_12 e = .yes ∧ e.excepted = .no ∧
      found check_5ca8e990f689_12 e true = true ∧ found check_5ca8e990f689_12 e false = false :=
  support_iff check_5ca8e990f689_12 e
example : tests check_5ca8e990f689_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十四条（节选）　议案应当有案由、案据和方案。
主语或事项与履行记录
-/
def check_e614d2d8eabb_14 : Rule :=
  ⟨"议案", .subject, "应当有案由、案据和方案"⟩
theorem rule_e614d2d8eabb_14 (e : Evidence) :
    review check_e614d2d8eabb_14 e = .supports ↔ e.scope check_e614d2d8eabb_14.lead = .yes ∧
      e.subject check_e614d2d8eabb_14.lead = .yes ∧ frameMatches check_e614d2d8eabb_14 e = .yes ∧ e.excepted = .no ∧
      found check_e614d2d8eabb_14 e true = true ∧ found check_e614d2d8eabb_14 e false = false :=
  support_iff check_e614d2d8eabb_14 e
example : tests check_e614d2d8eabb_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第二十七条（节选）　村集体经济收入应当适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴。
主语或事项与履行记录
-/
def check_9c33de8baf07_27 : Rule :=
  ⟨"村集体经济收入", .subject, "应当适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴"⟩
theorem rule_9c33de8baf07_27 (e : Evidence) :
    review check_9c33de8baf07_27 e = .supports ↔ e.scope check_9c33de8baf07_27.lead = .yes ∧
      e.subject check_9c33de8baf07_27.lead = .yes ∧ frameMatches check_9c33de8baf07_27 e = .yes ∧ e.excepted = .no ∧
      found check_9c33de8baf07_27 e true = true ∧ found check_9c33de8baf07_27 e false = false :=
  support_iff check_9c33de8baf07_27 e
example : tests check_9c33de8baf07_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第八条（节选）　县级以上地方财政应当设立并安排少数民族发展资金和民族工作经费，资金规模随着经济发展和地方财政收入的增长逐步增加。
主语或事项与履行记录
-/
def check_3c5c2a096c79_8 : Rule :=
  ⟨"县级以上地方财政", .subject, "应当设立并安排少数民族发展资金和民族工作经费，资金规模随着经济发展和地方财政收入的增长逐步增加"⟩
theorem rule_3c5c2a096c79_8 (e : Evidence) :
    review check_3c5c2a096c79_8 e = .supports ↔ e.scope check_3c5c2a096c79_8.lead = .yes ∧
      e.subject check_3c5c2a096c79_8.lead = .yes ∧ frameMatches check_3c5c2a096c79_8 e = .yes ∧ e.excepted = .no ∧
      found check_3c5c2a096c79_8 e true = true ∧ found check_3c5c2a096c79_8 e false = false :=
  support_iff check_3c5c2a096c79_8 e
example : tests check_3c5c2a096c79_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第十二条（节选）　县级烟草专卖行政主管部门办理烟草专卖零售许可申请，应当依法严格审查，在符合法定条件、标准的申请人当中，根据烟草制品零售点合理布局规划确定的许可数量，按照受理申请的先后顺序作出准予许可的决定，并通过公示栏、电子查询系统或者互联网等方式向社会公开。
主语或事项与履行记录
-/
def check_ed63417f03ac_12 : Rule :=
  ⟨"县级烟草专卖行政主管部门办理烟草专卖零售许可申请，", .subject, "应当依法严格审查，在符合法定条件、标准的申请人当中，根据烟草制品零售点合理布局规划确定的许可数量，按照受理申请的先后顺序作出准予许可的决定，并通过公示栏、电子查询系统或者互联网等方式向社会公开"⟩
theorem rule_ed63417f03ac_12 (e : Evidence) :
    review check_ed63417f03ac_12 e = .supports ↔ e.scope check_ed63417f03ac_12.lead = .yes ∧
      e.subject check_ed63417f03ac_12.lead = .yes ∧ frameMatches check_ed63417f03ac_12 e = .yes ∧ e.excepted = .no ∧
      found check_ed63417f03ac_12 e true = true ∧ found check_ed63417f03ac_12 e false = false :=
  support_iff check_ed63417f03ac_12 e
example : tests check_ed63417f03ac_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十条（节选）　县级以上政务服务机构和政务服务中心应当依托全国一体化在线政务服务平台和省政府数据共享平台,实现政务服务跨地区、跨部门、跨层级数据共享互认和业务协同。
主语或事项与履行记录
-/
def check_8c04426c8c57_20 : Rule :=
  ⟨"县级以上政务服务机构和政务服务中心", .subject, "应当依托全国一体化在线政务服务平台和省政府数据共享平台,实现政务服务跨地区、跨部门、跨层级数据共享互认和业务协同"⟩
theorem rule_8c04426c8c57_20 (e : Evidence) :
    review check_8c04426c8c57_20 e = .supports ↔ e.scope check_8c04426c8c57_20.lead = .yes ∧
      e.subject check_8c04426c8c57_20.lead = .yes ∧ frameMatches check_8c04426c8c57_20 e = .yes ∧ e.excepted = .no ∧
      found check_8c04426c8c57_20 e true = true ∧ found check_8c04426c8c57_20 e false = false :=
  support_iff check_8c04426c8c57_20 e
example : tests check_8c04426c8c57_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十九条（节选）　政务服务机构受理的政务服务申请，应当按照办事指南对申请人提交的申请材料进行审查。
主语或事项与履行记录
-/
def check_8c04426c8c57_29 : Rule :=
  ⟨"政务服务机构受理的政务服务申请，", .subject, "应当按照办事指南对申请人提交的申请材料进行审查"⟩
theorem rule_8c04426c8c57_29 (e : Evidence) :
    review check_8c04426c8c57_29 e = .supports ↔ e.scope check_8c04426c8c57_29.lead = .yes ∧
      e.subject check_8c04426c8c57_29.lead = .yes ∧ frameMatches check_8c04426c8c57_29 e = .yes ∧ e.excepted = .no ∧
      found check_8c04426c8c57_29 e true = true ∧ found check_8c04426c8c57_29 e false = false :=
  support_iff check_8c04426c8c57_29 e
example : tests check_8c04426c8c57_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三十七条（节选）　政务服务机构要求申请人提交的有关证明材料应当有法律、法规或者国务院决定依据。
主语或事项与履行记录
-/
def check_8c04426c8c57_37 : Rule :=
  ⟨"政务服务机构要求申请人提交的有关证明材料", .subject, "应当有法律、法规或者国务院决定依据"⟩
theorem rule_8c04426c8c57_37 (e : Evidence) :
    review check_8c04426c8c57_37 e = .supports ↔ e.scope check_8c04426c8c57_37.lead = .yes ∧
      e.subject check_8c04426c8c57_37.lead = .yes ∧ frameMatches check_8c04426c8c57_37 e = .yes ∧ e.excepted = .no ∧
      found check_8c04426c8c57_37 e true = true ∧ found check_8c04426c8c57_37 e false = false :=
  support_iff check_8c04426c8c57_37 e
example : tests check_8c04426c8c57_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第七条（节选）　使用各级财政资金建设和运行维护的政务信息系统，应当按照统一规划、统一建设、统一购买服务、统筹资金保障的方式进行建设和运行维护，促进数据汇聚、数据共享、系统互通、业务协同。
主语或事项与履行记录
-/
def check_edf5d9e01731_7 : Rule :=
  ⟨"使用各级财政资金建设和运行维护的政务信息系统，", .subject, "应当按照统一规划、统一建设、统一购买服务、统筹资金保障的方式进行建设和运行维护，促进数据汇聚、数据共享、系统互通、业务协同"⟩
theorem rule_edf5d9e01731_7 (e : Evidence) :
    review check_edf5d9e01731_7 e = .supports ↔ e.scope check_edf5d9e01731_7.lead = .yes ∧
      e.subject check_edf5d9e01731_7.lead = .yes ∧ frameMatches check_edf5d9e01731_7 e = .yes ∧ e.excepted = .no ∧
      found check_edf5d9e01731_7 e true = true ∧ found check_edf5d9e01731_7 e false = false :=
  support_iff check_edf5d9e01731_7 e
example : tests check_edf5d9e01731_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十九条（节选）　商品经营者和服务提供者应当依法经营，诚实守信，公平竞争，文明服务，自觉履行法定和约定义务，保障消费者合法权益。
主语或事项与履行记录
-/
def check_0b7bbd2bd614_19 : Rule :=
  ⟨"商品经营者和服务提供者", .subject, "应当依法经营，诚实守信，公平竞争，文明服务，自觉履行法定和约定义务，保障消费者合法权益"⟩
theorem rule_0b7bbd2bd614_19 (e : Evidence) :
    review check_0b7bbd2bd614_19 e = .supports ↔ e.scope check_0b7bbd2bd614_19.lead = .yes ∧
      e.subject check_0b7bbd2bd614_19.lead = .yes ∧ frameMatches check_0b7bbd2bd614_19 e = .yes ∧ e.excepted = .no ∧
      found check_0b7bbd2bd614_19 e true = true ∧ found check_0b7bbd2bd614_19 e false = false :=
  support_iff check_0b7bbd2bd614_19 e
example : tests check_0b7bbd2bd614_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第十一条（节选）　纳入旅游发展规划或者旅游线路的不可移动文物，应当按照不可移动文物的保护措施进行有效保护和合理利用。
主语或事项与履行记录
-/
def check_75e862d2e613_11 : Rule :=
  ⟨"纳入旅游发展规划或者旅游线路的不可移动文物，", .subject, "应当按照不可移动文物的保护措施进行有效保护和合理利用"⟩
theorem rule_75e862d2e613_11 (e : Evidence) :
    review check_75e862d2e613_11 e = .supports ↔ e.scope check_75e862d2e613_11.lead = .yes ∧
      e.subject check_75e862d2e613_11.lead = .yes ∧ frameMatches check_75e862d2e613_11 e = .yes ∧ e.excepted = .no ∧
      found check_75e862d2e613_11 e true = true ∧ found check_75e862d2e613_11 e false = false :=
  support_iff check_75e862d2e613_11 e
example : tests check_75e862d2e613_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第二十条（节选）　文物复制品应当有表明复制的标识。
主语或事项与履行记录
-/
def check_75e862d2e613_20 : Rule :=
  ⟨"文物复制品", .subject, "应当有表明复制的标识"⟩
theorem rule_75e862d2e613_20 (e : Evidence) :
    review check_75e862d2e613_20 e = .supports ↔ e.scope check_75e862d2e613_20.lead = .yes ∧
      e.subject check_75e862d2e613_20.lead = .yes ∧ frameMatches check_75e862d2e613_20 e = .yes ∧ e.excepted = .no ∧
      found check_75e862d2e613_20 e true = true ∧ found check_75e862d2e613_20 e false = false :=
  support_iff check_75e862d2e613_20 e
example : tests check_75e862d2e613_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第十三条（节选）　一方履行家庭教育责任时，另一方应当予以配合。
办理场合与履行记录
-/
def check_fa3cc8e38677_13 : Rule :=
  ⟨"一方履行家庭教育责任时，另一方", .event, "应当予以配合"⟩
theorem rule_fa3cc8e38677_13 (e : Evidence) :
    review check_fa3cc8e38677_13 e = .supports ↔ e.scope check_fa3cc8e38677_13.lead = .yes ∧
      e.subject check_fa3cc8e38677_13.lead = .yes ∧ frameMatches check_fa3cc8e38677_13 e = .yes ∧ e.excepted = .no ∧
      found check_fa3cc8e38677_13 e true = true ∧ found check_fa3cc8e38677_13 e false = false :=
  support_iff check_fa3cc8e38677_13 e
example : tests check_fa3cc8e38677_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第十六条（节选）　提名推荐候选人，应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人。
主语或事项与履行记录
-/
def check_62ffca8ef43f_16 : Rule :=
  ⟨"提名推荐候选人，", .subject, "应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人"⟩
theorem rule_62ffca8ef43f_16 (e : Evidence) :
    review check_62ffca8ef43f_16 e = .supports ↔ e.scope check_62ffca8ef43f_16.lead = .yes ∧
      e.subject check_62ffca8ef43f_16.lead = .yes ∧ frameMatches check_62ffca8ef43f_16 e = .yes ∧ e.excepted = .no ∧
      found check_62ffca8ef43f_16 e true = true ∧ found check_62ffca8ef43f_16 e false = false :=
  support_iff check_62ffca8ef43f_16 e
example : tests check_62ffca8ef43f_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第三十三条（节选）　每年4月为自治州乡村清洁活动月，各级人民政府及其有关部门、村（居）民委员会应当广泛开展爱国卫生运动、乡村清洁公益活动，动员、引导单位和个人积极参与义务大扫除、清洁志愿者等活动，提高清洁卫生意识和环境卫生公德意识。
主语或事项与履行记录
-/
def check_11dd5901e280_33 : Rule :=
  ⟨"每年4月为自治州乡村清洁活动月，各级人民政府及其有关部门、村（居）民委员会", .subject, "应当广泛开展爱国卫生运动、乡村清洁公益活动，动员、引导单位和个人积极参与义务大扫除、清洁志愿者等活动，提高清洁卫生意识和环境卫生公德意识"⟩
theorem rule_11dd5901e280_33 (e : Evidence) :
    review check_11dd5901e280_33 e = .supports ↔ e.scope check_11dd5901e280_33.lead = .yes ∧
      e.subject check_11dd5901e280_33.lead = .yes ∧ frameMatches check_11dd5901e280_33 e = .yes ∧ e.excepted = .no ∧
      found check_11dd5901e280_33 e true = true ∧ found check_11dd5901e280_33 e false = false :=
  support_iff check_11dd5901e280_33 e
example : tests check_11dd5901e280_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第二条（节选）　在本省行政区域内从事林木种质资源普查、保护、利用，林木品种选育、审定和推广，以及林木种苗生产经营、使用和管理等活动，应当遵守本条例。
主语或事项与履行记录
-/
def check_bf9b91065aed_2 : Rule :=
  ⟨"在本省行政区域内从事林木种质资源普查、保护、利用，林木品种选育、审定和推广，以及林木种苗生产经营、使用和管理等活动，", .subject, "应当遵守本条例"⟩
theorem rule_bf9b91065aed_2 (e : Evidence) :
    review check_bf9b91065aed_2 e = .supports ↔ e.scope check_bf9b91065aed_2.lead = .yes ∧
      e.subject check_bf9b91065aed_2.lead = .yes ∧ frameMatches check_bf9b91065aed_2 e = .yes ∧ e.excepted = .no ∧
      found check_bf9b91065aed_2 e true = true ∧ found check_bf9b91065aed_2 e false = false :=
  support_iff check_bf9b91065aed_2 e
example : tests check_bf9b91065aed_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第三十七条（节选）　在森林公园内从事导游工作，应当经森林公园管理组织培训考核合格，持证上岗。
主语或事项与履行记录
-/
def check_3449659e2555_37 : Rule :=
  ⟨"在森林公园内从事导游工作，", .subject, "应当经森林公园管理组织培训考核合格，持证上岗"⟩
theorem rule_3449659e2555_37 (e : Evidence) :
    review check_3449659e2555_37 e = .supports ↔ e.scope check_3449659e2555_37.lead = .yes ∧
      e.subject check_3449659e2555_37.lead = .yes ∧ frameMatches check_3449659e2555_37 e = .yes ∧ e.excepted = .no ∧
      found check_3449659e2555_37 e true = true ∧ found check_3449659e2555_37 e false = false :=
  support_iff check_3449659e2555_37 e
example : tests check_3449659e2555_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第十七条（节选）　集体经济组织或者村民委员会统一经营管理的森林、林木、林地的流转，应当将森林、林木、林地的基本情况、流转方式、受让条件等在本集体经济组织内予以公示，公示期为十五日。
主语或事项与履行记录
-/
def check_99079c04de67_17 : Rule :=
  ⟨"集体经济组织或者村民委员会统一经营管理的森林、林木、林地的流转，", .subject, "应当将森林、林木、林地的基本情况、流转方式、受让条件等在本集体经济组织内予以公示，公示期为十五日"⟩
theorem rule_99079c04de67_17 (e : Evidence) :
    review check_99079c04de67_17 e = .supports ↔ e.scope check_99079c04de67_17.lead = .yes ∧
      e.subject check_99079c04de67_17.lead = .yes ∧ frameMatches check_99079c04de67_17 e = .yes ∧ e.excepted = .no ∧
      found check_99079c04de67_17 e true = true ∧ found check_99079c04de67_17 e false = false :=
  support_iff check_99079c04de67_17 e
example : tests check_99079c04de67_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第二条（节选）　全社会应当理解、尊重、关心、帮助残疾人，支持残疾人事业的发展。
主语或事项与履行记录
-/
def check_0cb752a9e8f6_2 : Rule :=
  ⟨"全社会", .subject, "应当理解、尊重、关心、帮助残疾人，支持残疾人事业的发展"⟩
theorem rule_0cb752a9e8f6_2 (e : Evidence) :
    review check_0cb752a9e8f6_2 e = .supports ↔ e.scope check_0cb752a9e8f6_2.lead = .yes ∧
      e.subject check_0cb752a9e8f6_2.lead = .yes ∧ frameMatches check_0cb752a9e8f6_2 e = .yes ∧ e.excepted = .no ∧
      found check_0cb752a9e8f6_2 e true = true ∧ found check_0cb752a9e8f6_2 e false = false :=
  support_iff check_0cb752a9e8f6_2 e
example : tests check_0cb752a9e8f6_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第二十四条（节选）　对从事残疾人教育工作的教师，在职称评定、晋级等方面应当给予优先。
主语或事项与履行记录
-/
def check_0cb752a9e8f6_24 : Rule :=
  ⟨"对从事残疾人教育工作的教师，在职称评定、晋级等方面", .subject, "应当给予优先"⟩
theorem rule_0cb752a9e8f6_24 (e : Evidence) :
    review check_0cb752a9e8f6_24 e = .supports ↔ e.scope check_0cb752a9e8f6_24.lead = .yes ∧
      e.subject check_0cb752a9e8f6_24.lead = .yes ∧ frameMatches check_0cb752a9e8f6_24 e = .yes ∧ e.excepted = .no ∧
      found check_0cb752a9e8f6_24 e true = true ∧ found check_0cb752a9e8f6_24 e false = false :=
  support_iff check_0cb752a9e8f6_24 e
example : tests check_0cb752a9e8f6_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第三十八条（节选）　县级以上人民政府对符合保障性住房条件的低收入残疾人家庭，应当从保障性住房中优先解决，在住房分配上对生活不便的残疾人在地段、楼层等方面给予照顾。
主语或事项与履行记录
-/
def check_0cb752a9e8f6_38 : Rule :=
  ⟨"县级以上人民政府对符合保障性住房条件的低收入残疾人家庭，", .subject, "应当从保障性住房中优先解决，在住房分配上对生活不便的残疾人在地段、楼层等方面给予照顾"⟩
theorem rule_0cb752a9e8f6_38 (e : Evidence) :
    review check_0cb752a9e8f6_38 e = .supports ↔ e.scope check_0cb752a9e8f6_38.lead = .yes ∧
      e.subject check_0cb752a9e8f6_38.lead = .yes ∧ frameMatches check_0cb752a9e8f6_38 e = .yes ∧ e.excepted = .no ∧
      found check_0cb752a9e8f6_38 e true = true ∧ found check_0cb752a9e8f6_38 e false = false :=
  support_iff check_0cb752a9e8f6_38 e
example : tests check_0cb752a9e8f6_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第四十三条（节选）　对经济困难或者其他原因需要法律援助或者司法救助的残疾人，应当依法提供法律援助或者司法救助。
主语或事项与履行记录
-/
def check_0cb752a9e8f6_43 : Rule :=
  ⟨"对经济困难或者其他原因需要法律援助或者司法救助的残疾人，", .subject, "应当依法提供法律援助或者司法救助"⟩
theorem rule_0cb752a9e8f6_43 (e : Evidence) :
    review check_0cb752a9e8f6_43 e = .supports ↔ e.scope check_0cb752a9e8f6_43.lead = .yes ∧
      e.subject check_0cb752a9e8f6_43.lead = .yes ∧ frameMatches check_0cb752a9e8f6_43 e = .yes ∧ e.excepted = .no ∧
      found check_0cb752a9e8f6_43 e true = true ∧ found check_0cb752a9e8f6_43 e false = false :=
  support_iff check_0cb752a9e8f6_43 e
example : tests check_0cb752a9e8f6_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第九条（节选）　民族乡应当因地制宜发展经济、教育、科技、文化、卫生和体育等各项事业，促进经济社会全面、协调、可持续发展。
主语或事项与履行记录
-/
def check_ed8ac5f24ffd_9 : Rule :=
  ⟨"民族乡", .subject, "应当因地制宜发展经济、教育、科技、文化、卫生和体育等各项事业，促进经济社会全面、协调、可持续发展"⟩
theorem rule_ed8ac5f24ffd_9 (e : Evidence) :
    review check_ed8ac5f24ffd_9 e = .supports ↔ e.scope check_ed8ac5f24ffd_9.lead = .yes ∧
      e.subject check_ed8ac5f24ffd_9.lead = .yes ∧ frameMatches check_ed8ac5f24ffd_9 e = .yes ∧ e.excepted = .no ∧
      found check_ed8ac5f24ffd_9 e true = true ∧ found check_ed8ac5f24ffd_9 e false = false :=
  support_iff check_ed8ac5f24ffd_9 e
example : tests check_ed8ac5f24ffd_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第七条（节选）　民营经济组织及其经营者从事生产经营活动，应当遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督。
主语或事项与履行记录
-/
def check_8717252db81a_7 : Rule :=
  ⟨"民营经济组织及其经营者从事生产经营活动，", .subject, "应当遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督"⟩
theorem rule_8717252db81a_7 (e : Evidence) :
    review check_8717252db81a_7 e = .supports ↔ e.scope check_8717252db81a_7.lead = .yes ∧
      e.subject check_8717252db81a_7.lead = .yes ∧ frameMatches check_8717252db81a_7 e = .yes ∧ e.excepted = .no ∧
      found check_8717252db81a_7 e true = true ∧ found check_8717252db81a_7 e false = false :=
  support_iff check_8717252db81a_7 e
example : tests check_8717252db81a_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十四条（节选）　国家机关及其工作人员依法开展调查或者要求协助调查，应当避免或者尽量减少对正常生产经营活动产生影响。
主语或事项与履行记录
-/
def check_8717252db81a_54 : Rule :=
  ⟨"国家机关及其工作人员依法开展调查或者要求协助调查，", .subject, "应当避免或者尽量减少对正常生产经营活动产生影响"⟩
theorem rule_8717252db81a_54 (e : Evidence) :
    review check_8717252db81a_54 e = .supports ↔ e.scope check_8717252db81a_54.lead = .yes ∧
      e.subject check_8717252db81a_54.lead = .yes ∧ frameMatches check_8717252db81a_54 e = .yes ∧ e.excepted = .no ∧
      found check_8717252db81a_54 e true = true ∧ found check_8717252db81a_54 e false = false :=
  support_iff check_8717252db81a_54 e
example : tests check_8717252db81a_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第十五条（节选）　风能、太阳能等气候资源开发利用建设项目，应当根据气候资源开发利用和保护规划及气候资源评估与区划报告，进行可行性研究。
主语或事项与履行记录
-/
def check_d084b077a4f8_15 : Rule :=
  ⟨"风能、太阳能等气候资源开发利用建设项目，", .subject, "应当根据气候资源开发利用和保护规划及气候资源评估与区划报告，进行可行性研究"⟩
theorem rule_d084b077a4f8_15 (e : Evidence) :
    review check_d084b077a4f8_15 e = .supports ↔ e.scope check_d084b077a4f8_15.lead = .yes ∧
      e.subject check_d084b077a4f8_15.lead = .yes ∧ frameMatches check_d084b077a4f8_15 e = .yes ∧ e.excepted = .no ∧
      found check_d084b077a4f8_15 e true = true ∧ found check_d084b077a4f8_15 e false = false :=
  support_iff check_d084b077a4f8_15 e
example : tests check_d084b077a4f8_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第十一条（节选）　水库、水电站所有者应当按照有关技术标准和规范对水库、水电站开展注册登记、水库大坝安全鉴定、降等与报废工作。
主语或事项与履行记录
-/
def check_7a1225cc6167_11 : Rule :=
  ⟨"水库、水电站所有者", .subject, "应当按照有关技术标准和规范对水库、水电站开展注册登记、水库大坝安全鉴定、降等与报废工作"⟩
theorem rule_7a1225cc6167_11 (e : Evidence) :
    review check_7a1225cc6167_11 e = .supports ↔ e.scope check_7a1225cc6167_11.lead = .yes ∧
      e.subject check_7a1225cc6167_11.lead = .yes ∧ frameMatches check_7a1225cc6167_11 e = .yes ∧ e.excepted = .no ∧
      found check_7a1225cc6167_11 e true = true ∧ found check_7a1225cc6167_11 e false = false :=
  support_iff check_7a1225cc6167_11 e
example : tests check_7a1225cc6167_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第二十三条（节选）　治理水土流失，应当以小流域为单元，植物措施、工程措施、保土耕作措施合理配置，山、水、林、田、路、村综合治理，统筹兼顾，构建水土流失综合防治体系。
主语或事项与履行记录
-/
def check_3fbbf88a4ed3_23 : Rule :=
  ⟨"治理水土流失，", .subject, "应当以小流域为单元，植物措施、工程措施、保土耕作措施合理配置，山、水、林、田、路、村综合治理，统筹兼顾，构建水土流失综合防治体系"⟩
theorem rule_3fbbf88a4ed3_23 (e : Evidence) :
    review check_3fbbf88a4ed3_23 e = .supports ↔ e.scope check_3fbbf88a4ed3_23.lead = .yes ∧
      e.subject check_3fbbf88a4ed3_23.lead = .yes ∧ frameMatches check_3fbbf88a4ed3_23 e = .yes ∧ e.excepted = .no ∧
      found check_3fbbf88a4ed3_23 e true = true ∧ found check_3fbbf88a4ed3_23 e false = false :=
  support_iff check_3fbbf88a4ed3_23 e
example : tests check_3fbbf88a4ed3_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第十七条（节选）　有关单位和个人开展水资源开发利用、废水和污水排放、航运、旅游以及河道管理范围内项目建设等可能对水功能区有影响的涉水活动，应当对水功能区水量、水质、水生态的影响进行环境影响评价。
主语或事项与履行记录
-/
def check_1f2bc661ef49_17 : Rule :=
  ⟨"有关单位和个人开展水资源开发利用、废水和污水排放、航运、旅游以及河道管理范围内项目建设等可能对水功能区有影响的涉水活动，", .subject, "应当对水功能区水量、水质、水生态的影响进行环境影响评价"⟩
theorem rule_1f2bc661ef49_17 (e : Evidence) :
    review check_1f2bc661ef49_17 e = .supports ↔ e.scope check_1f2bc661ef49_17.lead = .yes ∧
      e.subject check_1f2bc661ef49_17.lead = .yes ∧ frameMatches check_1f2bc661ef49_17 e = .yes ∧ e.excepted = .no ∧
      found check_1f2bc661ef49_17 e true = true ∧ found check_1f2bc661ef49_17 e false = false :=
  support_iff check_1f2bc661ef49_17 e
example : tests check_1f2bc661ef49_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第四十四条（节选）　建立相对独立的平面坐标系统，应当与国家坐标系统相联系。
主语或事项与履行记录
-/
def check_67148e06e594_44 : Rule :=
  ⟨"建立相对独立的平面坐标系统，", .subject, "应当与国家坐标系统相联系"⟩
theorem rule_67148e06e594_44 (e : Evidence) :
    review check_67148e06e594_44 e = .supports ↔ e.scope check_67148e06e594_44.lead = .yes ∧
      e.subject check_67148e06e594_44.lead = .yes ∧ frameMatches check_67148e06e594_44 e = .yes ∧ e.excepted = .no ∧
      found check_67148e06e594_44 e true = true ∧ found check_67148e06e594_44 e false = false :=
  support_iff check_67148e06e594_44 e
example : tests check_67148e06e594_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十四条（节选）　经营者通过网络、广播、电视、电话、报刊、邮购等方式销售商品或者提供服务的，所作的宣传说明应当与其销售的商品或者提供的服务相一致。
前件与履行记录
-/
def check_e89378e5bdcf_14 : Rule :=
  ⟨"经营者通过网络、广播、电视、电话、报刊、邮购等方式销售商品或者提供服务的，所作的宣传说明", .condition, "应当与其销售的商品或者提供的服务相一致"⟩
theorem rule_e89378e5bdcf_14 (e : Evidence) :
    review check_e89378e5bdcf_14 e = .supports ↔ e.scope check_e89378e5bdcf_14.lead = .yes ∧
      e.subject check_e89378e5bdcf_14.lead = .yes ∧ frameMatches check_e89378e5bdcf_14 e = .yes ∧ e.excepted = .no ∧
      found check_e89378e5bdcf_14 e true = true ∧ found check_e89378e5bdcf_14 e false = false :=
  support_iff check_e89378e5bdcf_14 e
example : tests check_e89378e5bdcf_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门对列入重点投资领域的生态文明建设项目，应当按照国家产业政策要求在项目布点、土地利用等方面给予重点支持。
主语或事项与履行记录
-/
def check_7dcdcdea39ef_45 : Rule :=
  ⟨"县级以上人民政府及其有关部门对列入重点投资领域的生态文明建设项目，", .subject, "应当按照国家产业政策要求在项目布点、土地利用等方面给予重点支持"⟩
theorem rule_7dcdcdea39ef_45 (e : Evidence) :
    review check_7dcdcdea39ef_45 e = .supports ↔ e.scope check_7dcdcdea39ef_45.lead = .yes ∧
      e.subject check_7dcdcdea39ef_45.lead = .yes ∧ frameMatches check_7dcdcdea39ef_45 e = .yes ∧ e.excepted = .no ∧
      found check_7dcdcdea39ef_45 e true = true ∧ found check_7dcdcdea39ef_45 e false = false :=
  support_iff check_7dcdcdea39ef_45 e
example : tests check_7dcdcdea39ef_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第十三条（节选）　市、州以上人民政府及其有关部门，对其组织编制的土地利用的有关规划，区域与流域的建设、开发利用规划，应当在规划编制过程中组织进行生态环境影响评价，编写生态环境影响的篇章或者说明。
主语或事项与履行记录
-/
def check_99ecb89ee271_13 : Rule :=
  ⟨"市、州以上人民政府及其有关部门，对其组织编制的土地利用的有关规划，区域与流域的建设、开发利用规划，", .subject, "应当在规划编制过程中组织进行生态环境影响评价，编写生态环境影响的篇章或者说明"⟩
theorem rule_99ecb89ee271_13 (e : Evidence) :
    review check_99ecb89ee271_13 e = .supports ↔ e.scope check_99ecb89ee271_13.lead = .yes ∧
      e.subject check_99ecb89ee271_13.lead = .yes ∧ frameMatches check_99ecb89ee271_13 e = .yes ∧ e.excepted = .no ∧
      found check_99ecb89ee271_13 e true = true ∧ found check_99ecb89ee271_13 e false = false :=
  support_iff check_99ecb89ee271_13 e
example : tests check_99ecb89ee271_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第二十八条（节选）　检测记录应当存入电梯安全技术档案。
主语或事项与履行记录
-/
def check_66b9ba44518c_28 : Rule :=
  ⟨"检测记录", .subject, "应当存入电梯安全技术档案"⟩
theorem rule_66b9ba44518c_28 (e : Evidence) :
    review check_66b9ba44518c_28 e = .supports ↔ e.scope check_66b9ba44518c_28.lead = .yes ∧
      e.subject check_66b9ba44518c_28.lead = .yes ∧ frameMatches check_66b9ba44518c_28 e = .yes ∧ e.excepted = .no ∧
      found check_66b9ba44518c_28 e true = true ∧ found check_66b9ba44518c_28 e false = false :=
  support_iff check_66b9ba44518c_28 e
example : tests check_66b9ba44518c_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第五十二条（节选）　新建四层以上商品房、保障房等住宅应当安装电梯。
主语或事项与履行记录
-/
def check_66b9ba44518c_52 : Rule :=
  ⟨"新建四层以上商品房、保障房等住宅", .subject, "应当安装电梯"⟩
theorem rule_66b9ba44518c_52 (e : Evidence) :
    review check_66b9ba44518c_52 e = .supports ↔ e.scope check_66b9ba44518c_52.lead = .yes ∧
      e.subject check_66b9ba44518c_52.lead = .yes ∧ frameMatches check_66b9ba44518c_52 e = .yes ∧ e.excepted = .no ∧
      found check_66b9ba44518c_52 e true = true ∧ found check_66b9ba44518c_52 e false = false :=
  support_iff check_66b9ba44518c_52 e
example : tests check_66b9ba44518c_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第二十一条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织在实施行政管理和提供公共服务时应当查询信用主体社会信用信息或者使用信用报告、评级报告。
办理场合与履行记录
-/
def check_12718b360098_21 : Rule :=
  ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织在实施行政管理和提供公共服务时", .event, "应当查询信用主体社会信用信息或者使用信用报告、评级报告"⟩
theorem rule_12718b360098_21 (e : Evidence) :
    review check_12718b360098_21 e = .supports ↔ e.scope check_12718b360098_21.lead = .yes ∧
      e.subject check_12718b360098_21.lead = .yes ∧ frameMatches check_12718b360098_21 e = .yes ∧ e.excepted = .no ∧
      found check_12718b360098_21 e true = true ∧ found check_12718b360098_21 e false = false :=
  support_iff check_12718b360098_21 e
example : tests check_12718b360098_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第二十一条（节选）　科技资金投入应当注重产业导向。
主语或事项与履行记录
-/
def check_4f9d5559754f_21 : Rule :=
  ⟨"科技资金投入", .subject, "应当注重产业导向"⟩
theorem rule_4f9d5559754f_21 (e : Evidence) :
    review check_4f9d5559754f_21 e = .supports ↔ e.scope check_4f9d5559754f_21.lead = .yes ∧
      e.subject check_4f9d5559754f_21.lead = .yes ∧ frameMatches check_4f9d5559754f_21 e = .yes ∧ e.excepted = .no ∧
      found check_4f9d5559754f_21 e true = true ∧ found check_4f9d5559754f_21 e false = false :=
  support_iff check_4f9d5559754f_21 e
example : tests check_4f9d5559754f_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第十九条（节选）　省、市州应当依托政务服务平台设立二十四小时心理援助热线，推动社会心理服务信息平台建设，为社会公众提供心理咨询、心理援助等服务。
主语或事项与履行记录
-/
def check_5022c4c628c6_19 : Rule :=
  ⟨"省、市州", .subject, "应当依托政务服务平台设立二十四小时心理援助热线，推动社会心理服务信息平台建设，为社会公众提供心理咨询、心理援助等服务"⟩
theorem rule_5022c4c628c6_19 (e : Evidence) :
    review check_5022c4c628c6_19 e = .supports ↔ e.scope check_5022c4c628c6_19.lead = .yes ∧
      e.subject check_5022c4c628c6_19.lead = .yes ∧ frameMatches check_5022c4c628c6_19 e = .yes ∧ e.excepted = .no ∧
      found check_5022c4c628c6_19 e true = true ∧ found check_5022c4c628c6_19 e false = false :=
  support_iff check_5022c4c628c6_19 e
example : tests check_5022c4c628c6_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第十条（节选）　老年人应当遵纪守法,遵守社会公德、家庭美德，依法行使权利。
主语或事项与履行记录
-/
def check_cf0eaed83d48_10 : Rule :=
  ⟨"老年人", .subject, "应当遵纪守法,遵守社会公德、家庭美德，依法行使权利"⟩
theorem rule_cf0eaed83d48_10 (e : Evidence) :
    review check_cf0eaed83d48_10 e = .supports ↔ e.scope check_cf0eaed83d48_10.lead = .yes ∧
      e.subject check_cf0eaed83d48_10.lead = .yes ∧ frameMatches check_cf0eaed83d48_10 e = .yes ∧ e.excepted = .no ∧
      found check_cf0eaed83d48_10 e true = true ∧ found check_cf0eaed83d48_10 e false = false :=
  support_iff check_cf0eaed83d48_10 e
example : tests check_cf0eaed83d48_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第十二条（节选）　街道人大工委应当创新工作机制，运用信息化技术，加强人大代表履职平台建设。
主语或事项与履行记录
-/
def check_50b3d0a9dc2a_12 : Rule :=
  ⟨"街道人大工委", .subject, "应当创新工作机制，运用信息化技术，加强人大代表履职平台建设"⟩
theorem rule_50b3d0a9dc2a_12 (e : Evidence) :
    review check_50b3d0a9dc2a_12 e = .supports ↔ e.scope check_50b3d0a9dc2a_12.lead = .yes ∧
      e.subject check_50b3d0a9dc2a_12.lead = .yes ∧ frameMatches check_50b3d0a9dc2a_12 e = .yes ∧ e.excepted = .no ∧
      found check_50b3d0a9dc2a_12 e true = true ∧ found check_50b3d0a9dc2a_12 e false = false :=
  support_iff check_50b3d0a9dc2a_12 e
example : tests check_50b3d0a9dc2a_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十四条（节选）　受益人应当救助见义勇为人员，保全证据、提供真实情况、配合确认见义勇为行为。
主语或事项与履行记录
-/
def check_fd11b7e61055_34 : Rule :=
  ⟨"受益人", .subject, "应当救助见义勇为人员，保全证据、提供真实情况、配合确认见义勇为行为"⟩
theorem rule_fd11b7e61055_34 (e : Evidence) :
    review check_fd11b7e61055_34 e = .supports ↔ e.scope check_fd11b7e61055_34.lead = .yes ∧
      e.subject check_fd11b7e61055_34.lead = .yes ∧ frameMatches check_fd11b7e61055_34 e = .yes ∧ e.excepted = .no ∧
      found check_fd11b7e61055_34 e true = true ∧ found check_fd11b7e61055_34 e false = false :=
  support_iff check_fd11b7e61055_34 e
example : tests check_fd11b7e61055_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十三条（节选）　编制赤水河流域保护综合规划、产业发展规划，应当以国民经济和社会发展规划为统领，以国土空间规划为基础，严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单管控要求，并与水资源综合规划、环境保护规划等相协调。
主语或事项与履行记录
-/
def check_346715be7abf_13 : Rule :=
  ⟨"编制赤水河流域保护综合规划、产业发展规划，", .subject, "应当以国民经济和社会发展规划为统领，以国土空间规划为基础，严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单管控要求，并与水资源综合规划、环境保护规划等相协调"⟩
theorem rule_346715be7abf_13 (e : Evidence) :
    review check_346715be7abf_13 e = .supports ↔ e.scope check_346715be7abf_13.lead = .yes ∧
      e.subject check_346715be7abf_13.lead = .yes ∧ frameMatches check_346715be7abf_13 e = .yes ∧ e.excepted = .no ∧
      found check_346715be7abf_13 e true = true ∧ found check_346715be7abf_13 e false = false :=
  support_iff check_346715be7abf_13 e
example : tests check_346715be7abf_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第二十七条（节选）　从事货运信息服务的经营者向服务对象提供的信息应当真实、准确。
主语或事项与履行记录
-/
def check_af7c70afe5e8_27 : Rule :=
  ⟨"从事货运信息服务的经营者向服务对象提供的信息", .subject, "应当真实、准确"⟩
theorem rule_af7c70afe5e8_27 (e : Evidence) :
    review check_af7c70afe5e8_27 e = .supports ↔ e.scope check_af7c70afe5e8_27.lead = .yes ∧
      e.subject check_af7c70afe5e8_27.lead = .yes ∧ frameMatches check_af7c70afe5e8_27 e = .yes ∧ e.excepted = .no ∧
      found check_af7c70afe5e8_27 e true = true ∧ found check_af7c70afe5e8_27 e false = false :=
  support_iff check_af7c70afe5e8_27 e
example : tests check_af7c70afe5e8_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第十三条（节选）　因建设需要拆除邮政服务网点或者其他邮政设施，应当事先与当地邮政企业协商，在保证邮政通信正常进行的情况下，将邮政设施原址新建或者迁至方便群众用邮的地方另建，所需费用由拆除人承担。
主语或事项与履行记录
-/
def check_9f258ebe6e1e_13 : Rule :=
  ⟨"因建设需要拆除邮政服务网点或者其他邮政设施，", .subject, "应当事先与当地邮政企业协商，在保证邮政通信正常进行的情况下，将邮政设施原址新建或者迁至方便群众用邮的地方另建，所需费用由拆除人承担"⟩
theorem rule_9f258ebe6e1e_13 (e : Evidence) :
    review check_9f258ebe6e1e_13 e = .supports ↔ e.scope check_9f258ebe6e1e_13.lead = .yes ∧
      e.subject check_9f258ebe6e1e_13.lead = .yes ∧ frameMatches check_9f258ebe6e1e_13 e = .yes ∧ e.excepted = .no ∧
      found check_9f258ebe6e1e_13 e true = true ∧ found check_9f258ebe6e1e_13 e false = false :=
  support_iff check_9f258ebe6e1e_13 e
example : tests check_9f258ebe6e1e_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第四十四条（节选）　长征国家文化公园应当依托大数据、互联网等现代信息技术，推进长征遗址遗存和长征文化资源、长征文化研究成果、长征英雄烈士事迹名录、旅游数据等信息管理，并依照相关法律、法规实现长征国家文化公园相关数据共享开放。
主语或事项与履行记录
-/
def check_19b0f537fac5_44 : Rule :=
  ⟨"长征国家文化公园", .subject, "应当依托大数据、互联网等现代信息技术，推进长征遗址遗存和长征文化资源、长征文化研究成果、长征英雄烈士事迹名录、旅游数据等信息管理，并依照相关法律、法规实现长征国家文化公园相关数据共享开放"⟩
theorem rule_19b0f537fac5_44 (e : Evidence) :
    review check_19b0f537fac5_44 e = .supports ↔ e.scope check_19b0f537fac5_44.lead = .yes ∧
      e.subject check_19b0f537fac5_44.lead = .yes ∧ frameMatches check_19b0f537fac5_44 e = .yes ∧ e.excepted = .no ∧
      found check_19b0f537fac5_44 e true = true ∧ found check_19b0f537fac5_44 e false = false :=
  support_iff check_19b0f537fac5_44 e
example : tests check_19b0f537fac5_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第四十条（节选）　对合理利用非物质文化遗产代表性项目发展民族文化产业的单位和个人，文化产业发展专项资金应当予以扶持。
主语或事项与履行记录
-/
def check_7fb59c48724e_40 : Rule :=
  ⟨"对合理利用非物质文化遗产代表性项目发展民族文化产业的单位和个人，文化产业发展专项资金", .subject, "应当予以扶持"⟩
theorem rule_7fb59c48724e_40 (e : Evidence) :
    review check_7fb59c48724e_40 e = .supports ↔ e.scope check_7fb59c48724e_40.lead = .yes ∧
      e.subject check_7fb59c48724e_40.lead = .yes ∧ frameMatches check_7fb59c48724e_40 e = .yes ∧ e.excepted = .no ∧
      found check_7fb59c48724e_40 e true = true ∧ found check_7fb59c48724e_40 e false = false :=
  support_iff check_7fb59c48724e_40 e
example : tests check_7fb59c48724e_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十二条（节选）　风景名胜区已有的污染环境、破坏景物景观、影响风景名胜资源保护、妨碍游览活动的建筑物、构筑物、设施，应当按照风景名胜区规划逐步拆除或者迁出。
主语或事项与履行记录
-/
def check_5398ec2875e1_22 : Rule :=
  ⟨"风景名胜区已有的污染环境、破坏景物景观、影响风景名胜资源保护、妨碍游览活动的建筑物、构筑物、设施，", .subject, "应当按照风景名胜区规划逐步拆除或者迁出"⟩
theorem rule_5398ec2875e1_22 (e : Evidence) :
    review check_5398ec2875e1_22 e = .supports ↔ e.scope check_5398ec2875e1_22.lead = .yes ∧
      e.subject check_5398ec2875e1_22.lead = .yes ∧ frameMatches check_5398ec2875e1_22 e = .yes ∧ e.excepted = .no ∧
      found check_5398ec2875e1_22 e true = true ∧ found check_5398ec2875e1_22 e false = false :=
  support_iff check_5398ec2875e1_22 e
example : tests check_5398ec2875e1_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第三条（节选）　食品安全工作坚持人民至上、生命至上，应当把人民群众的生命安全和身体健康放在首位，实行预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度。
主语或事项与履行记录
-/
def check_fe71c29d6ed8_3 : Rule :=
  ⟨"食品安全工作坚持人民至上、生命至上，", .subject, "应当把人民群众的生命安全和身体健康放在首位，实行预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度"⟩
theorem rule_fe71c29d6ed8_3 (e : Evidence) :
    review check_fe71c29d6ed8_3 e = .supports ↔ e.scope check_fe71c29d6ed8_3.lead = .yes ∧
      e.subject check_fe71c29d6ed8_3.lead = .yes ∧ frameMatches check_fe71c29d6ed8_3 e = .yes ∧ e.excepted = .no ∧
      found check_fe71c29d6ed8_3 e true = true ∧ found check_fe71c29d6ed8_3 e false = false :=
  support_iff check_fe71c29d6ed8_3 e
example : tests check_fe71c29d6ed8_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第二十一条（节选）　收费人员需要识别车辆收费类别时，车辆驾驶人应当出示相应的有效证件。
办理场合与履行记录
-/
def check_286b61528f3a_21 : Rule :=
  ⟨"收费人员需要识别车辆收费类别时，车辆驾驶人", .event, "应当出示相应的有效证件"⟩
theorem rule_286b61528f3a_21 (e : Evidence) :
    review check_286b61528f3a_21 e = .supports ↔ e.scope check_286b61528f3a_21.lead = .yes ∧
      e.subject check_286b61528f3a_21.lead = .yes ∧ frameMatches check_286b61528f3a_21 e = .yes ∧ e.excepted = .no ∧
      found check_286b61528f3a_21 e true = true ∧ found check_286b61528f3a_21 e false = false :=
  support_iff check_286b61528f3a_21 e
example : tests check_286b61528f3a_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
