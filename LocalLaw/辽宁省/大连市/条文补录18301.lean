import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第五条（节选）　市及县（市）、区人民政府和开发区、保税区、度假区、高新园区管委会，应加强对劳动和社会保险监察工作的领导，监督、协调劳动保障行政部门和有关部门，按照劳动和社会保险法律、法规和本条例的规定，认真做好劳动和社会保险监察工作。
单字义务词与主语或事项与履行记录
-/
def check_2b221d147d5a_5 : Rule :=
  ⟨"市及县（市）、区人民政府和开发区、保税区、度假区、高新园区管委会，", .subject, "应加强对劳动和社会保险监察工作的领导，监督、协调劳动保障行政部门和有关部门，按照劳动和社会保险法律、法规和本条例的规定，认真做好劳动和社会保险监察工作"⟩
theorem rule_2b221d147d5a_5 (e : Evidence) :
    review check_2b221d147d5a_5 e = .supports ↔ e.scope check_2b221d147d5a_5.lead = .yes ∧
      e.subject check_2b221d147d5a_5.lead = .yes ∧ frameMatches check_2b221d147d5a_5 e = .yes ∧ e.excepted = .no ∧
      found check_2b221d147d5a_5 e true = true ∧ found check_2b221d147d5a_5 e false = false :=
  support_iff check_2b221d147d5a_5 e
example : tests check_2b221d147d5a_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第十五条（节选）　以技术信息为供需双方居间服务的经纪人，应参照第十四条规定办理有关手续。
单字义务词与主语或事项与履行记录
-/
def check_24e467591258_15 : Rule :=
  ⟨"以技术信息为供需双方居间服务的经纪人，", .subject, "应参照第十四条规定办理有关手续"⟩
theorem rule_24e467591258_15 (e : Evidence) :
    review check_24e467591258_15 e = .supports ↔ e.scope check_24e467591258_15.lead = .yes ∧
      e.subject check_24e467591258_15.lead = .yes ∧ frameMatches check_24e467591258_15 e = .yes ∧ e.excepted = .no ∧
      found check_24e467591258_15 e true = true ∧ found check_24e467591258_15 e false = false :=
  support_iff check_24e467591258_15 e
example : tests check_24e467591258_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第十九条（节选）　技术出口合同须经市对外贸易经济合作行政部门根据技术出口的类别进行审批或登记。
单字义务词与主语或事项与履行记录
-/
def check_24e467591258_19 : Rule :=
  ⟨"技术出口合同", .subject, "须经市对外贸易经济合作行政部门根据技术出口的类别进行审批或登记"⟩
theorem rule_24e467591258_19 (e : Evidence) :
    review check_24e467591258_19 e = .supports ↔ e.scope check_24e467591258_19.lead = .yes ∧
      e.subject check_24e467591258_19.lead = .yes ∧ frameMatches check_24e467591258_19 e = .yes ∧ e.excepted = .no ∧
      found check_24e467591258_19 e true = true ∧ found check_24e467591258_19 e false = false :=
  support_iff check_24e467591258_19 e
example : tests check_24e467591258_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第三条（节选）　在大连市行政区域内从事种子选育、生产、经营、使用、管理等活动的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_11720c215635_3 : Rule :=
  ⟨"在大连市行政区域内从事种子选育、生产、经营、使用、管理等活动的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_11720c215635_3 (e : Evidence) :
    review check_11720c215635_3 e = .supports ↔ e.scope check_11720c215635_3.lead = .yes ∧
      e.subject check_11720c215635_3.lead = .yes ∧ frameMatches check_11720c215635_3 e = .yes ∧ e.excepted = .no ∧
      found check_11720c215635_3 e true = true ∧ found check_11720c215635_3 e false = false :=
  support_iff check_11720c215635_3 e
example : tests check_11720c215635_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第四条（节选）　市及县（市）、区人民政府应将种子发展规划纳入国民经济和社会发展计划，保证种子资金投入，鼓励种子科学研究，推广先进技术，提高种子的科技贡献率，促进种子事业发展。
单字义务词与主语或事项与履行记录
-/
def check_11720c215635_4 : Rule :=
  ⟨"市及县（市）、区人民政府", .subject, "应将种子发展规划纳入国民经济和社会发展计划，保证种子资金投入，鼓励种子科学研究，推广先进技术，提高种子的科技贡献率，促进种子事业发展"⟩
theorem rule_11720c215635_4 (e : Evidence) :
    review check_11720c215635_4 e = .supports ↔ e.scope check_11720c215635_4.lead = .yes ∧
      e.subject check_11720c215635_4.lead = .yes ∧ frameMatches check_11720c215635_4 e = .yes ∧ e.excepted = .no ∧
      found check_11720c215635_4 e true = true ∧ found check_11720c215635_4 e false = false :=
  support_iff check_11720c215635_4 e
example : tests check_11720c215635_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第八条（节选）　市及县（市）、区人民政府应建立种子救灾备荒贮备制度。
单字义务词与主语或事项与履行记录
-/
def check_11720c215635_8 : Rule :=
  ⟨"市及县（市）、区人民政府", .subject, "应建立种子救灾备荒贮备制度"⟩
theorem rule_11720c215635_8 (e : Evidence) :
    review check_11720c215635_8 e = .supports ↔ e.scope check_11720c215635_8.lead = .yes ∧
      e.subject check_11720c215635_8.lead = .yes ∧ frameMatches check_11720c215635_8 e = .yes ∧ e.excepted = .no ∧
      found check_11720c215635_8 e true = true ∧ found check_11720c215635_8 e false = false :=
  support_iff check_11720c215635_8 e
example : tests check_11720c215635_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第九条（节选）　生产主要农作物和林木商品种子的单位和个人，应具备国家规定的条件，并向当地种子行政主管部门申请办理《种子生产许可证》。
单字义务词与主语或事项与履行记录
-/
def check_11720c215635_9 : Rule :=
  ⟨"生产主要农作物和林木商品种子的单位和个人，", .subject, "应具备国家规定的条件，并向当地种子行政主管部门申请办理《种子生产许可证》"⟩
theorem rule_11720c215635_9 (e : Evidence) :
    review check_11720c215635_9 e = .supports ↔ e.scope check_11720c215635_9.lead = .yes ∧
      e.subject check_11720c215635_9.lead = .yes ∧ frameMatches check_11720c215635_9 e = .yes ∧ e.excepted = .no ∧
      found check_11720c215635_9 e true = true ∧ found check_11720c215635_9 e false = false :=
  support_iff check_11720c215635_9 e
example : tests check_11720c215635_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第二十条（节选）　种子生产和经营双方买卖种子时，应共同签证封存样品。
单字义务词与办理场合与履行记录
-/
def check_11720c215635_20 : Rule :=
  ⟨"种子生产和经营双方买卖种子时，", .event, "应共同签证封存样品"⟩
theorem rule_11720c215635_20 (e : Evidence) :
    review check_11720c215635_20 e = .supports ↔ e.scope check_11720c215635_20.lead = .yes ∧
      e.subject check_11720c215635_20.lead = .yes ∧ frameMatches check_11720c215635_20 e = .yes ∧ e.excepted = .no ∧
      found check_11720c215635_20 e true = true ∧ found check_11720c215635_20 e false = false :=
  support_iff check_11720c215635_20 e
example : tests check_11720c215635_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
