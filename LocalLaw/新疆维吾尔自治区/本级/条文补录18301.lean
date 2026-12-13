import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十八条（节选）　农业机械安全监督管理机构在开展拖拉机、联合收割机年度检验，办理拖拉机、联合收割机牌证时，应结合农时采取上门服务、现场办公等形式为农民群众提供方便、快捷的服务。
单字义务词与办理场合与履行记录
-/
def check_b1ab13f06661_18 : Rule :=
  ⟨"农业机械安全监督管理机构在开展拖拉机、联合收割机年度检验，办理拖拉机、联合收割机牌证时，", .event, "应结合农时采取上门服务、现场办公等形式为农民群众提供方便、快捷的服务"⟩
theorem rule_b1ab13f06661_18 (e : Evidence) :
    review check_b1ab13f06661_18 e = .supports ↔ e.scope check_b1ab13f06661_18.lead = .yes ∧
      e.subject check_b1ab13f06661_18.lead = .yes ∧ frameMatches check_b1ab13f06661_18 e = .yes ∧ e.excepted = .no ∧
      found check_b1ab13f06661_18 e true = true ∧ found check_b1ab13f06661_18 e false = false :=
  support_iff check_b1ab13f06661_18 e
example : tests check_b1ab13f06661_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十六条（节选）　兵团所属企事业单位每一代表所代表的人口数，应与当地县级人民代表大会每一代表所代表的人口数相同。
单字义务词与主语或事项与履行记录
-/
def check_2661f2031802_16 : Rule :=
  ⟨"兵团所属企事业单位每一代表所代表的人口数，", .subject, "应与当地县级人民代表大会每一代表所代表的人口数相同"⟩
theorem rule_2661f2031802_16 (e : Evidence) :
    review check_2661f2031802_16 e = .supports ↔ e.scope check_2661f2031802_16.lead = .yes ∧
      e.subject check_2661f2031802_16.lead = .yes ∧ frameMatches check_2661f2031802_16 e = .yes ∧ e.excepted = .no ∧
      found check_2661f2031802_16 e true = true ∧ found check_2661f2031802_16 e false = false :=
  support_iff check_2661f2031802_16 e
example : tests check_2661f2031802_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十一条（节选）　由政党、人民团体推荐的县、自治县、不设区的市、市辖区、乡、民族乡、镇人民代表大会的代表候选人，应经选举委员会介绍到选区，列入选区选民名单，参加选区的选举活动。
单字义务词与主语或事项与履行记录
-/
def check_2661f2031802_31 : Rule :=
  ⟨"由政党、人民团体推荐的县、自治县、不设区的市、市辖区、乡、民族乡、镇人民代表大会的代表候选人，", .subject, "应经选举委员会介绍到选区，列入选区选民名单，参加选区的选举活动"⟩
theorem rule_2661f2031802_31 (e : Evidence) :
    review check_2661f2031802_31 e = .supports ↔ e.scope check_2661f2031802_31.lead = .yes ∧
      e.subject check_2661f2031802_31.lead = .yes ∧ frameMatches check_2661f2031802_31 e = .yes ∧ e.excepted = .no ∧
      found check_2661f2031802_31 e true = true ∧ found check_2661f2031802_31 e false = false :=
  support_iff check_2661f2031802_31 e
example : tests check_2661f2031802_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十一条（节选）　企业破产欠缴的工会经费应纳入企业破产清偿序列。
单字义务词与主语或事项与履行记录
-/
def check_f78c1d920c4d_31 : Rule :=
  ⟨"企业破产欠缴的工会经费", .subject, "应纳入企业破产清偿序列"⟩
theorem rule_f78c1d920c4d_31 (e : Evidence) :
    review check_f78c1d920c4d_31 e = .supports ↔ e.scope check_f78c1d920c4d_31.lead = .yes ∧
      e.subject check_f78c1d920c4d_31.lead = .yes ∧ frameMatches check_f78c1d920c4d_31 e = .yes ∧ e.excepted = .no ∧
      found check_f78c1d920c4d_31 e true = true ∧ found check_f78c1d920c4d_31 e false = false :=
  support_iff check_f78c1d920c4d_31 e
example : tests check_f78c1d920c4d_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十四条（节选）　职工代表调离本单位、退休或被解除劳动关系的，其代表资格自行终止，缺额应由原选举单位按规定补选。
单字义务词与前件与履行记录
-/
def check_f5bd4de48afe_24 : Rule :=
  ⟨"职工代表调离本单位、退休或被解除劳动关系的，其代表资格自行终止，缺额", .condition, "应由原选举单位按规定补选"⟩
theorem rule_f5bd4de48afe_24 (e : Evidence) :
    review check_f5bd4de48afe_24 e = .supports ↔ e.scope check_f5bd4de48afe_24.lead = .yes ∧
      e.subject check_f5bd4de48afe_24.lead = .yes ∧ frameMatches check_f5bd4de48afe_24 e = .yes ∧ e.excepted = .no ∧
      found check_f5bd4de48afe_24 e true = true ∧ found check_f5bd4de48afe_24 e false = false :=
  support_iff check_f5bd4de48afe_24 e
example : tests check_f5bd4de48afe_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十一条（节选）　开发区内的用人单位，应依法参加社会保险统筹，执行国家有关劳动、工资、福利的规定，实行安全生产和劳动保护，保障劳动者的合法权益。
单字义务词与主语或事项与履行记录
-/
def check_a07bc7351f03_21 : Rule :=
  ⟨"开发区内的用人单位，", .subject, "应依法参加社会保险统筹，执行国家有关劳动、工资、福利的规定，实行安全生产和劳动保护，保障劳动者的合法权益"⟩
theorem rule_a07bc7351f03_21 (e : Evidence) :
    review check_a07bc7351f03_21 e = .supports ↔ e.scope check_a07bc7351f03_21.lead = .yes ∧
      e.subject check_a07bc7351f03_21.lead = .yes ∧ frameMatches check_a07bc7351f03_21 e = .yes ∧ e.excepted = .no ∧
      found check_a07bc7351f03_21 e true = true ∧ found check_a07bc7351f03_21 e false = false :=
  support_iff check_a07bc7351f03_21 e
example : tests check_a07bc7351f03_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
