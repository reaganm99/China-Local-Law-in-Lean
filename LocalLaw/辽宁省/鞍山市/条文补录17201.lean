import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十一条（节选）　学校、医院、机场、车站、体育场馆、旅游景区、高速公路等公众聚集场所的经营管理单位应当指定专人接收灾害性天气警报和气象灾害预警信号，并利用电子显示装置、广播、信息专栏等方式和途径，及时向公众传播，并及时更新。
明确要求的主语或事项与履行记录
-/
def check_7edc535ebdf6_21 : Rule :=
  ⟨"学校、医院、机场、车站、体育场馆、旅游景区、高速公路等公众聚集场所的经营管理单位", .subject, "应当指定专人接收灾害性天气警报和气象灾害预警信号，并利用电子显示装置、广播、信息专栏等方式和途径，及时向公众传播，并及时更新"⟩
theorem rule_7edc535ebdf6_21 (e : Evidence) :
    review check_7edc535ebdf6_21 e = .supports ↔ e.scope check_7edc535ebdf6_21.lead = .yes ∧
      e.subject check_7edc535ebdf6_21.lead = .yes ∧ frameMatches check_7edc535ebdf6_21 e = .yes ∧ e.excepted = .no ∧
      found check_7edc535ebdf6_21 e true = true ∧ found check_7edc535ebdf6_21 e false = false :=
  support_iff check_7edc535ebdf6_21 e
example : tests check_7edc535ebdf6_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
