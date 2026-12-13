import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三十九条（节选）　对直接涉及公共安全和人民群众生命健康等特殊重点领域实施重点监管，事项数量和范围应当严格控制。
主语或事项与履行记录
-/
def check_fa8180bf238a_39 : Rule :=
  ⟨"对直接涉及公共安全和人民群众生命健康等特殊重点领域实施重点监管，事项数量和范围", .subject, "应当严格控制"⟩
theorem rule_fa8180bf238a_39 (e : Evidence) :
    review check_fa8180bf238a_39 e = .supports ↔ e.scope check_fa8180bf238a_39.lead = .yes ∧
      e.subject check_fa8180bf238a_39.lead = .yes ∧ frameMatches check_fa8180bf238a_39 e = .yes ∧ e.excepted = .no ∧
      found check_fa8180bf238a_39 e true = true ∧ found check_fa8180bf238a_39 e false = false :=
  support_iff check_fa8180bf238a_39 e
example : tests check_fa8180bf238a_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_de3dc0281809_7 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_de3dc0281809_7 (e : Evidence) :
    review check_de3dc0281809_7 e = .supports ↔ e.scope check_de3dc0281809_7.lead = .yes ∧
      e.subject check_de3dc0281809_7.lead = .yes ∧ frameMatches check_de3dc0281809_7 e = .yes ∧ e.excepted = .no ∧
      found check_de3dc0281809_7 e true = true ∧ found check_de3dc0281809_7 e false = false :=
  support_iff check_de3dc0281809_7 e
example : tests check_de3dc0281809_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第二十条（节选）　起草地方性法规草案应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，遵守立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_de3dc0281809_20 : Rule :=
  ⟨"起草地方性法规草案", .subject, "应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，遵守立法技术规范，提高地方性法规草案质量"⟩
theorem rule_de3dc0281809_20 (e : Evidence) :
    review check_de3dc0281809_20 e = .supports ↔ e.scope check_de3dc0281809_20.lead = .yes ∧
      e.subject check_de3dc0281809_20.lead = .yes ∧ frameMatches check_de3dc0281809_20 e = .yes ∧ e.excepted = .no ∧
      found check_de3dc0281809_20 e true = true ∧ found check_de3dc0281809_20 e false = false :=
  support_iff check_de3dc0281809_20 e
example : tests check_de3dc0281809_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第二十二条（节选）　市人民代表大会常务委员会主任会议、市人民政府、市人民代表大会各专门委员会提出的地方性法规案，应当分别经常务委员会主任会议、市人民政府常务会议或者全体会议、各专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_de3dc0281809_22 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议、市人民政府、市人民代表大会各专门委员会提出的地方性法规案，", .subject, "应当分别经常务委员会主任会议、市人民政府常务会议或者全体会议、各专门委员会会议讨论通过"⟩
theorem rule_de3dc0281809_22 (e : Evidence) :
    review check_de3dc0281809_22 e = .supports ↔ e.scope check_de3dc0281809_22.lead = .yes ∧
      e.subject check_de3dc0281809_22.lead = .yes ∧ frameMatches check_de3dc0281809_22 e = .yes ∧ e.excepted = .no ∧
      found check_de3dc0281809_22 e true = true ∧ found check_de3dc0281809_22 e false = false :=
  support_iff check_de3dc0281809_22 e
example : tests check_de3dc0281809_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第二十七条（节选）　各类行政事业单位办公场所的停车场应当允许在工作时间内办理事务的车辆免费停放。
主语或事项与履行记录
-/
def check_ab4a4b09ee0a_27 : Rule :=
  ⟨"各类行政事业单位办公场所的停车场", .subject, "应当允许在工作时间内办理事务的车辆免费停放"⟩
theorem rule_ab4a4b09ee0a_27 (e : Evidence) :
    review check_ab4a4b09ee0a_27 e = .supports ↔ e.scope check_ab4a4b09ee0a_27.lead = .yes ∧
      e.subject check_ab4a4b09ee0a_27.lead = .yes ∧ frameMatches check_ab4a4b09ee0a_27 e = .yes ∧ e.excepted = .no ∧
      found check_ab4a4b09ee0a_27 e true = true ∧ found check_ab4a4b09ee0a_27 e false = false :=
  support_iff check_ab4a4b09ee0a_27 e
example : tests check_ab4a4b09ee0a_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十九条（节选）　机动车停车场、非机动车停车点（亭、棚）的设置应当布局合理，场地硬化，符合城镇容貌标准。
主语或事项与履行记录
-/
def check_2db1b8a357d7_29 : Rule :=
  ⟨"机动车停车场、非机动车停车点（亭、棚）的设置", .subject, "应当布局合理，场地硬化，符合城镇容貌标准"⟩
theorem rule_2db1b8a357d7_29 (e : Evidence) :
    review check_2db1b8a357d7_29 e = .supports ↔ e.scope check_2db1b8a357d7_29.lead = .yes ∧
      e.subject check_2db1b8a357d7_29.lead = .yes ∧ frameMatches check_2db1b8a357d7_29 e = .yes ∧ e.excepted = .no ∧
      found check_2db1b8a357d7_29 e true = true ∧ found check_2db1b8a357d7_29 e false = false :=
  support_iff check_2db1b8a357d7_29 e
example : tests check_2db1b8a357d7_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第十四条（节选）　提供商品或者服务，应当合法诚信经营，明码标价，不采取虚假或者其他不正当手段欺骗、误导消费者，不做虚假广告，不以次充好，不出售不合格商品。
主语或事项与履行记录
-/
def check_381d90849260_14 : Rule :=
  ⟨"提供商品或者服务，", .subject, "应当合法诚信经营，明码标价，不采取虚假或者其他不正当手段欺骗、误导消费者，不做虚假广告，不以次充好，不出售不合格商品"⟩
theorem rule_381d90849260_14 (e : Evidence) :
    review check_381d90849260_14 e = .supports ↔ e.scope check_381d90849260_14.lead = .yes ∧
      e.subject check_381d90849260_14.lead = .yes ∧ frameMatches check_381d90849260_14 e = .yes ∧ e.excepted = .no ∧
      found check_381d90849260_14 e true = true ∧ found check_381d90849260_14 e false = false :=
  support_iff check_381d90849260_14 e
example : tests check_381d90849260_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第十四条（节选）　市、县（市、区）负责网格化服务管理工作的机构、乡镇人民政府、街道办事处应当对网格化服务管理事项办理全过程建立电子档案，有条件的村民委员会、居民委员会可建立电子档案。
主语或事项与履行记录
-/
def check_bdce0a67b747_14 : Rule :=
  ⟨"市、县（市、区）负责网格化服务管理工作的机构、乡镇人民政府、街道办事处", .subject, "应当对网格化服务管理事项办理全过程建立电子档案，有条件的村民委员会、居民委员会可建立电子档案"⟩
theorem rule_bdce0a67b747_14 (e : Evidence) :
    review check_bdce0a67b747_14 e = .supports ↔ e.scope check_bdce0a67b747_14.lead = .yes ∧
      e.subject check_bdce0a67b747_14.lead = .yes ∧ frameMatches check_bdce0a67b747_14 e = .yes ∧ e.excepted = .no ∧
      found check_bdce0a67b747_14 e true = true ∧ found check_bdce0a67b747_14 e false = false :=
  support_iff check_bdce0a67b747_14 e
example : tests check_bdce0a67b747_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
