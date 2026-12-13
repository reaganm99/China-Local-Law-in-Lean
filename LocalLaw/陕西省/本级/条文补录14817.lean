import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十四条（节选）　县级以上人民政府批准关于国有企业改革重组、行政事业单位重大资产购置与处置、国有自然资源开发利用与保护等涉及国有资产管理情况的重大事项，应当依法向本级人民代表大会常务委员会报告。
主语或事项与履行记录
-/
def check_b507347d699a_24 : Rule :=
  ⟨"县级以上人民政府批准关于国有企业改革重组、行政事业单位重大资产购置与处置、国有自然资源开发利用与保护等涉及国有资产管理情况的重大事项，", .subject, "应当依法向本级人民代表大会常务委员会报告"⟩
theorem rule_b507347d699a_24 (e : Evidence) :
    review check_b507347d699a_24 e = .supports ↔ e.scope check_b507347d699a_24.lead = .yes ∧
      e.subject check_b507347d699a_24.lead = .yes ∧ frameMatches check_b507347d699a_24 e = .yes ∧ e.excepted = .no ∧
      found check_b507347d699a_24 e true = true ∧ found check_b507347d699a_24 e false = false :=
  support_iff check_b507347d699a_24 e
example : tests check_b507347d699a_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第七条（节选）　县级以上人民政府对在城乡供水建设、管理、保护和科研等工作中做出显著成绩的单位和个人，应当给予表彰奖励。
主语或事项与履行记录
-/
def check_d676c5667999_7 : Rule :=
  ⟨"县级以上人民政府对在城乡供水建设、管理、保护和科研等工作中做出显著成绩的单位和个人，", .subject, "应当给予表彰奖励"⟩
theorem rule_d676c5667999_7 (e : Evidence) :
    review check_d676c5667999_7 e = .supports ↔ e.scope check_d676c5667999_7.lead = .yes ∧
      e.subject check_d676c5667999_7.lead = .yes ∧ frameMatches check_d676c5667999_7 e = .yes ∧ e.excepted = .no ∧
      found check_d676c5667999_7 e true = true ∧ found check_d676c5667999_7 e false = false :=
  support_iff check_d676c5667999_7 e
example : tests check_d676c5667999_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十条（节选）　议案应当一事一案，写明案由、案据和方案。
主语或事项与履行记录
-/
def check_b2b4f1052571_10 : Rule :=
  ⟨"议案", .subject, "应当一事一案，写明案由、案据和方案"⟩
theorem rule_b2b4f1052571_10 (e : Evidence) :
    review check_b2b4f1052571_10 e = .supports ↔ e.scope check_b2b4f1052571_10.lead = .yes ∧
      e.subject check_b2b4f1052571_10.lead = .yes ∧ frameMatches check_b2b4f1052571_10 e = .yes ∧ e.excepted = .no ∧
      found check_b2b4f1052571_10 e true = true ∧ found check_b2b4f1052571_10 e false = false :=
  support_iff check_b2b4f1052571_10 e
example : tests check_b2b4f1052571_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十九条（节选）　县级以上地方各级人民代表大会常务委员会组成人员和乡级人民代表大会主席、副主席，应当同代表保持经常联系，听取意见和要求。
主语或事项与履行记录
-/
def check_b2b4f1052571_39 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会组成人员和乡级人民代表大会主席、副主席，", .subject, "应当同代表保持经常联系，听取意见和要求"⟩
theorem rule_b2b4f1052571_39 (e : Evidence) :
    review check_b2b4f1052571_39 e = .supports ↔ e.scope check_b2b4f1052571_39.lead = .yes ∧
      e.subject check_b2b4f1052571_39.lead = .yes ∧ frameMatches check_b2b4f1052571_39 e = .yes ∧ e.excepted = .no ∧
      found check_b2b4f1052571_39 e true = true ∧ found check_b2b4f1052571_39 e false = false :=
  support_iff check_b2b4f1052571_39 e
example : tests check_b2b4f1052571_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第三十二条（节选）　被撤销监护人资格的加害人，应当继续负担相应的赡养、扶养、抚养费用。
主语或事项与履行记录
-/
def check_9820746e7b81_32 : Rule :=
  ⟨"被撤销监护人资格的加害人，", .subject, "应当继续负担相应的赡养、扶养、抚养费用"⟩
theorem rule_9820746e7b81_32 (e : Evidence) :
    review check_9820746e7b81_32 e = .supports ↔ e.scope check_9820746e7b81_32.lead = .yes ∧
      e.subject check_9820746e7b81_32.lead = .yes ∧ frameMatches check_9820746e7b81_32 e = .yes ∧ e.excepted = .no ∧
      found check_9820746e7b81_32 e true = true ∧ found check_9820746e7b81_32 e false = false :=
  support_iff check_9820746e7b81_32 e
example : tests check_9820746e7b81_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三十六条（节选）　县级以上人民政府或者有关部门对表现突出的志愿服务组织、志愿者以及其他对志愿服务事业有突出贡献的组织和个人，应当给予表彰和奖励。
主语或事项与履行记录
-/
def check_9a8640773da2_36 : Rule :=
  ⟨"县级以上人民政府或者有关部门对表现突出的志愿服务组织、志愿者以及其他对志愿服务事业有突出贡献的组织和个人，", .subject, "应当给予表彰和奖励"⟩
theorem rule_9a8640773da2_36 (e : Evidence) :
    review check_9a8640773da2_36 e = .supports ↔ e.scope check_9a8640773da2_36.lead = .yes ∧
      e.subject check_9a8640773da2_36.lead = .yes ∧ frameMatches check_9a8640773da2_36 e = .yes ∧ e.excepted = .no ∧
      found check_9a8640773da2_36 e true = true ∧ found check_9a8640773da2_36 e false = false :=
  support_iff check_9a8640773da2_36 e
example : tests check_9a8640773da2_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第五十八条（节选）　乡村居民利用自有住宅和其他条件从事餐饮、住宿等乡村旅游经营活动，应当依法办理市场主体登记，取得食品经营许可证或者小餐饮经营许可证。
主语或事项与履行记录
-/
def check_115f71d614de_58 : Rule :=
  ⟨"乡村居民利用自有住宅和其他条件从事餐饮、住宿等乡村旅游经营活动，", .subject, "应当依法办理市场主体登记，取得食品经营许可证或者小餐饮经营许可证"⟩
theorem rule_115f71d614de_58 (e : Evidence) :
    review check_115f71d614de_58 e = .supports ↔ e.scope check_115f71d614de_58.lead = .yes ∧
      e.subject check_115f71d614de_58.lead = .yes ∧ frameMatches check_115f71d614de_58 e = .yes ∧ e.excepted = .no ∧
      found check_115f71d614de_58 e true = true ∧ found check_115f71d614de_58 e false = false :=
  support_iff check_115f71d614de_58 e
example : tests check_115f71d614de_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第十条（节选）　县级以上人民政府对在森林公园风景资源保护和管理工作中作出突出贡献的单位和个人，应当予以表彰和奖励。
主语或事项与履行记录
-/
def check_47c4715ba7f8_10 : Rule :=
  ⟨"县级以上人民政府对在森林公园风景资源保护和管理工作中作出突出贡献的单位和个人，", .subject, "应当予以表彰和奖励"⟩
theorem rule_47c4715ba7f8_10 (e : Evidence) :
    review check_47c4715ba7f8_10 e = .supports ↔ e.scope check_47c4715ba7f8_10.lead = .yes ∧
      e.subject check_47c4715ba7f8_10.lead = .yes ∧ frameMatches check_47c4715ba7f8_10 e = .yes ∧ e.excepted = .no ∧
      found check_47c4715ba7f8_10 e true = true ∧ found check_47c4715ba7f8_10 e false = false :=
  support_iff check_47c4715ba7f8_10 e
example : tests check_47c4715ba7f8_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第四十五条（节选）　信用服务机构和其他信用信息采集、使用单位，收集、加工、使用信用信息或者提供信用服务产品，应当遵循合法、客观、审慎的原则，符合国家和本省有关规定。
主语或事项与履行记录
-/
def check_4f2315f8572f_45 : Rule :=
  ⟨"信用服务机构和其他信用信息采集、使用单位，收集、加工、使用信用信息或者提供信用服务产品，", .subject, "应当遵循合法、客观、审慎的原则，符合国家和本省有关规定"⟩
theorem rule_4f2315f8572f_45 (e : Evidence) :
    review check_4f2315f8572f_45 e = .supports ↔ e.scope check_4f2315f8572f_45.lead = .yes ∧
      e.subject check_4f2315f8572f_45.lead = .yes ∧ frameMatches check_4f2315f8572f_45 e = .yes ∧ e.excepted = .no ∧
      found check_4f2315f8572f_45 e true = true ∧ found check_4f2315f8572f_45 e false = false :=
  support_iff check_4f2315f8572f_45 e
example : tests check_4f2315f8572f_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
