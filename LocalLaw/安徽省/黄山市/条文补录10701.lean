import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第二十一条（节选）　徽州古城保护范围内应当设置与历史风貌相协调的封闭式生活垃圾容器，合理布局收集点，实行生活垃圾袋装化。
主语或事项与履行记录
-/
def check_e00c3f7fa86a_21 : Rule :=
  ⟨"徽州古城保护范围内", .subject, "应当设置与历史风貌相协调的封闭式生活垃圾容器，合理布局收集点，实行生活垃圾袋装化"⟩
theorem rule_e00c3f7fa86a_21 (e : Evidence) :
    review check_e00c3f7fa86a_21 e = .supports ↔ e.scope check_e00c3f7fa86a_21.lead = .yes ∧
      e.subject check_e00c3f7fa86a_21.lead = .yes ∧ frameMatches check_e00c3f7fa86a_21 e = .yes ∧ e.excepted = .no ∧
      found check_e00c3f7fa86a_21 e true = true ∧ found check_e00c3f7fa86a_21 e false = false :=
  support_iff check_e00c3f7fa86a_21 e
example : tests check_e00c3f7fa86a_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第二十六条（节选）　市、县（区）人民政府和有关部门应当根据不同领域特点和风险等级采取差异化分类监管措施，对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，依法实施全覆盖、全过程重点监管。
主语或事项与履行记录
-/
def check_8c9207a71c16_26 : Rule :=
  ⟨"市、县（区）人民政府和有关部门", .subject, "应当根据不同领域特点和风险等级采取差异化分类监管措施，对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，依法实施全覆盖、全过程重点监管"⟩
theorem rule_8c9207a71c16_26 (e : Evidence) :
    review check_8c9207a71c16_26 e = .supports ↔ e.scope check_8c9207a71c16_26.lead = .yes ∧
      e.subject check_8c9207a71c16_26.lead = .yes ∧ frameMatches check_8c9207a71c16_26 e = .yes ∧ e.excepted = .no ∧
      found check_8c9207a71c16_26 e true = true ∧ found check_8c9207a71c16_26 e false = false :=
  support_iff check_8c9207a71c16_26 e
example : tests check_8c9207a71c16_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第二十九条（节选）　市、县（区）人民政府和有关部门应当整合律师、公证、司法鉴定、仲裁、调解、法律援助等法律服务资源，在劳动争议、知识产权、生态环境保护、金融、商事等领域创新法律服务内容、形式和供给模式，为市场主体提供便捷高效的法律服务。
主语或事项与履行记录
-/
def check_8c9207a71c16_29 : Rule :=
  ⟨"市、县（区）人民政府和有关部门", .subject, "应当整合律师、公证、司法鉴定、仲裁、调解、法律援助等法律服务资源，在劳动争议、知识产权、生态环境保护、金融、商事等领域创新法律服务内容、形式和供给模式，为市场主体提供便捷高效的法律服务"⟩
theorem rule_8c9207a71c16_29 (e : Evidence) :
    review check_8c9207a71c16_29 e = .supports ↔ e.scope check_8c9207a71c16_29.lead = .yes ∧
      e.subject check_8c9207a71c16_29.lead = .yes ∧ frameMatches check_8c9207a71c16_29 e = .yes ∧ e.excepted = .no ∧
      found check_8c9207a71c16_29 e true = true ∧ found check_8c9207a71c16_29 e false = false :=
  support_iff check_8c9207a71c16_29 e
example : tests check_8c9207a71c16_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第四条（节选）　太平湖风景区的地形地貌、山体、水体、湿地、湖岸线、岩石、土壤、河溪、林木植被、野生动植物、特殊地质环境等自然景物和历史文化村落、文物古迹、石雕石刻、水下历史遗迹等人文景物均属风景名胜资源，应当严格加以保护。
主语或事项与履行记录
-/
def check_11481a4da9fc_4 : Rule :=
  ⟨"太平湖风景区的地形地貌、山体、水体、湿地、湖岸线、岩石、土壤、河溪、林木植被、野生动植物、特殊地质环境等自然景物和历史文化村落、文物古迹、石雕石刻、水下历史遗迹等人文景物均属风景名胜资源，", .subject, "应当严格加以保护"⟩
theorem rule_11481a4da9fc_4 (e : Evidence) :
    review check_11481a4da9fc_4 e = .supports ↔ e.scope check_11481a4da9fc_4.lead = .yes ∧
      e.subject check_11481a4da9fc_4.lead = .yes ∧ frameMatches check_11481a4da9fc_4 e = .yes ∧ e.excepted = .no ∧
      found check_11481a4da9fc_4 e true = true ∧ found check_11481a4da9fc_4 e false = false :=
  support_iff check_11481a4da9fc_4 e
example : tests check_11481a4da9fc_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十七条（节选）　太平湖风景区内的标识标牌、电子显示屏等，应当按国家规范、有关规划和管委会规定的式样、规格制作，在指定地点安置。
主语或事项与履行记录
-/
def check_11481a4da9fc_17 : Rule :=
  ⟨"太平湖风景区内的标识标牌、电子显示屏等，", .subject, "应当按国家规范、有关规划和管委会规定的式样、规格制作，在指定地点安置"⟩
theorem rule_11481a4da9fc_17 (e : Evidence) :
    review check_11481a4da9fc_17 e = .supports ↔ e.scope check_11481a4da9fc_17.lead = .yes ∧
      e.subject check_11481a4da9fc_17.lead = .yes ∧ frameMatches check_11481a4da9fc_17 e = .yes ∧ e.excepted = .no ∧
      found check_11481a4da9fc_17 e true = true ∧ found check_11481a4da9fc_17 e false = false :=
  support_iff check_11481a4da9fc_17 e
example : tests check_11481a4da9fc_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
