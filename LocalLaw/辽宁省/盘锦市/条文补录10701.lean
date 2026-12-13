import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第三十条（节选）　市、县（区）人民政府应当按照国家有关规定及标准配套建设公共厕所、垃圾收集、运输等环境卫生设施，并与其主体工程同时设计、同时施工、同时投入使用，所需经费列入建设项目工程概算。
主语或事项与履行记录
-/
def check_7431e7d7edf4_30 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当按照国家有关规定及标准配套建设公共厕所、垃圾收集、运输等环境卫生设施，并与其主体工程同时设计、同时施工、同时投入使用，所需经费列入建设项目工程概算"⟩
theorem rule_7431e7d7edf4_30 (e : Evidence) :
    review check_7431e7d7edf4_30 e = .supports ↔ e.scope check_7431e7d7edf4_30.lead = .yes ∧
      e.subject check_7431e7d7edf4_30.lead = .yes ∧ frameMatches check_7431e7d7edf4_30 e = .yes ∧ e.excepted = .no ∧
      found check_7431e7d7edf4_30 e true = true ∧ found check_7431e7d7edf4_30 e false = false :=
  support_iff check_7431e7d7edf4_30 e
example : tests check_7431e7d7edf4_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门、新闻媒体应当结合世界湿地日、盘锦湿地周等开展湿地保护宣传教育活动，普及湿地知识，提高全社会湿地保护意识。
主语或事项与履行记录
-/
def check_5cacc39e9402_9 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门、新闻媒体", .subject, "应当结合世界湿地日、盘锦湿地周等开展湿地保护宣传教育活动，普及湿地知识，提高全社会湿地保护意识"⟩
theorem rule_5cacc39e9402_9 (e : Evidence) :
    review check_5cacc39e9402_9 e = .supports ↔ e.scope check_5cacc39e9402_9.lead = .yes ∧
      e.subject check_5cacc39e9402_9.lead = .yes ∧ frameMatches check_5cacc39e9402_9 e = .yes ∧ e.excepted = .no ∧
      found check_5cacc39e9402_9 e true = true ∧ found check_5cacc39e9402_9 e false = false :=
  support_iff check_5cacc39e9402_9 e
example : tests check_5cacc39e9402_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
