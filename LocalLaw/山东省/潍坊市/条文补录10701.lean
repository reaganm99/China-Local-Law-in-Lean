import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三十六条（节选）　测量供热温度，应当正常关闭门窗二小时以上，将测温器具置于被测房间中央距离地面之上一米处，测温器具的稳定读数为实际供热温度。
主语或事项与履行记录
-/
def check_b895a1a5951d_36 : Rule :=
  ⟨"测量供热温度，", .subject, "应当正常关闭门窗二小时以上，将测温器具置于被测房间中央距离地面之上一米处，测温器具的稳定读数为实际供热温度"⟩
theorem rule_b895a1a5951d_36 (e : Evidence) :
    review check_b895a1a5951d_36 e = .supports ↔ e.scope check_b895a1a5951d_36.lead = .yes ∧
      e.subject check_b895a1a5951d_36.lead = .yes ∧ frameMatches check_b895a1a5951d_36 e = .yes ∧ e.excepted = .no ∧
      found check_b895a1a5951d_36 e true = true ∧ found check_b895a1a5951d_36 e false = false :=
  support_iff check_b895a1a5951d_36 e
example : tests check_b895a1a5951d_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第三十条（节选）　绿道建设应当与运动健身、旅游观光相结合，方便居民亲近绿色、享受自然。
主语或事项与履行记录
-/
def check_4dd4e4997210_30 : Rule :=
  ⟨"绿道建设", .subject, "应当与运动健身、旅游观光相结合，方便居民亲近绿色、享受自然"⟩
theorem rule_4dd4e4997210_30 (e : Evidence) :
    review check_4dd4e4997210_30 e = .supports ↔ e.scope check_4dd4e4997210_30.lead = .yes ∧
      e.subject check_4dd4e4997210_30.lead = .yes ∧ frameMatches check_4dd4e4997210_30 e = .yes ∧ e.excepted = .no ∧
      found check_4dd4e4997210_30 e true = true ∧ found check_4dd4e4997210_30 e false = false :=
  support_iff check_4dd4e4997210_30 e
example : tests check_4dd4e4997210_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第十五条（节选）　县（市、区）文化和旅游部门应当与不可移动文物保护管理责任人签订文物保护责任书。
主语或事项与履行记录
-/
def check_5ff8c5397f83_15 : Rule :=
  ⟨"县（市、区）文化和旅游部门", .subject, "应当与不可移动文物保护管理责任人签订文物保护责任书"⟩
theorem rule_5ff8c5397f83_15 (e : Evidence) :
    review check_5ff8c5397f83_15 e = .supports ↔ e.scope check_5ff8c5397f83_15.lead = .yes ∧
      e.subject check_5ff8c5397f83_15.lead = .yes ∧ frameMatches check_5ff8c5397f83_15 e = .yes ∧ e.excepted = .no ∧
      found check_5ff8c5397f83_15 e true = true ∧ found check_5ff8c5397f83_15 e false = false :=
  support_iff check_5ff8c5397f83_15 e
example : tests check_5ff8c5397f83_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第二十七条（节选）　国有文物收藏单位被撤销或者变更为非国有的，收藏的文物和文物档案应当由其主管部门及时移交同级文化和旅游部门。
前件与履行记录
-/
def check_5ff8c5397f83_27 : Rule :=
  ⟨"国有文物收藏单位被撤销或者变更为非国有的，收藏的文物和文物档案", .condition, "应当由其主管部门及时移交同级文化和旅游部门"⟩
theorem rule_5ff8c5397f83_27 (e : Evidence) :
    review check_5ff8c5397f83_27 e = .supports ↔ e.scope check_5ff8c5397f83_27.lead = .yes ∧
      e.subject check_5ff8c5397f83_27.lead = .yes ∧ frameMatches check_5ff8c5397f83_27 e = .yes ∧ e.excepted = .no ∧
      found check_5ff8c5397f83_27 e true = true ∧ found check_5ff8c5397f83_27 e false = false :=
  support_iff check_5ff8c5397f83_27 e
example : tests check_5ff8c5397f83_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十四条（节选）　依照法律、法规及有关规定，已经经过海域使用论证和建设项目生态环境影响评价并获得批准实施的围填海等建设项目，其配套的环境保护设施应当与主体工程同时设计、同时施工、同时投产使用。
主语或事项与履行记录
-/
def check_52b38420a9d9_24 : Rule :=
  ⟨"依照法律、法规及有关规定，已经经过海域使用论证和建设项目生态环境影响评价并获得批准实施的围填海等建设项目，其配套的环境保护设施", .subject, "应当与主体工程同时设计、同时施工、同时投产使用"⟩
theorem rule_52b38420a9d9_24 (e : Evidence) :
    review check_52b38420a9d9_24 e = .supports ↔ e.scope check_52b38420a9d9_24.lead = .yes ∧
      e.subject check_52b38420a9d9_24.lead = .yes ∧ frameMatches check_52b38420a9d9_24 e = .yes ∧ e.excepted = .no ∧
      found check_52b38420a9d9_24 e true = true ∧ found check_52b38420a9d9_24 e false = false :=
  support_iff check_52b38420a9d9_24 e
example : tests check_52b38420a9d9_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第十四条（节选）　瓶装燃气配送应当使用符合安全技术条件的车辆，具体办法由市人民政府城市管理部门会同有关部门制定。
主语或事项与履行记录
-/
def check_bfa8c2f07ff7_14 : Rule :=
  ⟨"瓶装燃气配送", .subject, "应当使用符合安全技术条件的车辆，具体办法由市人民政府城市管理部门会同有关部门制定"⟩
theorem rule_bfa8c2f07ff7_14 (e : Evidence) :
    review check_bfa8c2f07ff7_14 e = .supports ↔ e.scope check_bfa8c2f07ff7_14.lead = .yes ∧
      e.subject check_bfa8c2f07ff7_14.lead = .yes ∧ frameMatches check_bfa8c2f07ff7_14 e = .yes ∧ e.excepted = .no ∧
      found check_bfa8c2f07ff7_14 e true = true ∧ found check_bfa8c2f07ff7_14 e false = false :=
  support_iff check_bfa8c2f07ff7_14 e
example : tests check_bfa8c2f07ff7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第四十条（节选）　乘客应当从出租汽车的右侧车门上下。
主语或事项与履行记录
-/
def check_3b38080ff161_40 : Rule :=
  ⟨"乘客", .subject, "应当从出租汽车的右侧车门上下"⟩
theorem rule_3b38080ff161_40 (e : Evidence) :
    review check_3b38080ff161_40 e = .supports ↔ e.scope check_3b38080ff161_40.lead = .yes ∧
      e.subject check_3b38080ff161_40.lead = .yes ∧ frameMatches check_3b38080ff161_40 e = .yes ∧ e.excepted = .no ∧
      found check_3b38080ff161_40 e true = true ∧ found check_3b38080ff161_40 e false = false :=
  support_iff check_3b38080ff161_40 e
example : tests check_3b38080ff161_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
