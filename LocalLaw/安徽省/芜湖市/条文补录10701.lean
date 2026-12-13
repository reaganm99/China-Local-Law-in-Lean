import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第五条（节选）　芜湖经济技术开发区、芜湖高新技术产业开发区等各类开发区应当在优化营商环境方面发挥示范引领作用。
主语或事项与履行记录
-/
def check_8ab36ce845a7_5 : Rule :=
  ⟨"芜湖经济技术开发区、芜湖高新技术产业开发区等各类开发区", .subject, "应当在优化营商环境方面发挥示范引领作用"⟩
theorem rule_8ab36ce845a7_5 (e : Evidence) :
    review check_8ab36ce845a7_5 e = .supports ↔ e.scope check_8ab36ce845a7_5.lead = .yes ∧
      e.subject check_8ab36ce845a7_5.lead = .yes ∧ frameMatches check_8ab36ce845a7_5 e = .yes ∧ e.excepted = .no ∧
      found check_8ab36ce845a7_5 e true = true ∧ found check_8ab36ce845a7_5 e false = false :=
  support_iff check_8ab36ce845a7_5 e
example : tests check_8ab36ce845a7_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第二十六条（节选）　市、县（市）区人民政府有关部门应当严格按照法律法规和职责，落实监管责任，明确监管对象和范围、厘清监管事权，依法对市场主体进行监管，实现监管全覆盖。
主语或事项与履行记录
-/
def check_8ab36ce845a7_26 : Rule :=
  ⟨"市、县（市）区人民政府有关部门", .subject, "应当严格按照法律法规和职责，落实监管责任，明确监管对象和范围、厘清监管事权，依法对市场主体进行监管，实现监管全覆盖"⟩
theorem rule_8ab36ce845a7_26 (e : Evidence) :
    review check_8ab36ce845a7_26 e = .supports ↔ e.scope check_8ab36ce845a7_26.lead = .yes ∧
      e.subject check_8ab36ce845a7_26.lead = .yes ∧ frameMatches check_8ab36ce845a7_26 e = .yes ∧ e.excepted = .no ∧
      found check_8ab36ce845a7_26 e true = true ∧ found check_8ab36ce845a7_26 e false = false :=
  support_iff check_8ab36ce845a7_26 e
example : tests check_8ab36ce845a7_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十七条（节选）　新闻媒体应当宣传文明行为，报道不文明行为治理工作情况。
主语或事项与履行记录
-/
def check_aa450d498e0e_17 : Rule :=
  ⟨"新闻媒体", .subject, "应当宣传文明行为，报道不文明行为治理工作情况"⟩
theorem rule_aa450d498e0e_17 (e : Evidence) :
    review check_aa450d498e0e_17 e = .supports ↔ e.scope check_aa450d498e0e_17.lead = .yes ∧
      e.subject check_aa450d498e0e_17.lead = .yes ∧ frameMatches check_aa450d498e0e_17 e = .yes ∧ e.excepted = .no ∧
      found check_aa450d498e0e_17 e true = true ∧ found check_aa450d498e0e_17 e false = false :=
  support_iff check_aa450d498e0e_17 e
example : tests check_aa450d498e0e_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第十七条（节选）　居民用户应当凭本人身份证购买瓶装燃气，提供使用地址和联系方式等信息。
主语或事项与履行记录
-/
def check_ad0bf28ba75d_17 : Rule :=
  ⟨"居民用户", .subject, "应当凭本人身份证购买瓶装燃气，提供使用地址和联系方式等信息"⟩
theorem rule_ad0bf28ba75d_17 (e : Evidence) :
    review check_ad0bf28ba75d_17 e = .supports ↔ e.scope check_ad0bf28ba75d_17.lead = .yes ∧
      e.subject check_ad0bf28ba75d_17.lead = .yes ∧ frameMatches check_ad0bf28ba75d_17 e = .yes ∧ e.excepted = .no ∧
      found check_ad0bf28ba75d_17 e true = true ∧ found check_ad0bf28ba75d_17 e false = false :=
  support_iff check_ad0bf28ba75d_17 e
example : tests check_ad0bf28ba75d_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第二十四条（节选）　对芜湖铁画产业园、产业集群和产品集聚地的建设，市和有关县（区）人民政府应当在项目、资金等方面予以扶持。
主语或事项与履行记录
-/
def check_6c5f913967a1_24 : Rule :=
  ⟨"对芜湖铁画产业园、产业集群和产品集聚地的建设，市和有关县（区）人民政府", .subject, "应当在项目、资金等方面予以扶持"⟩
theorem rule_6c5f913967a1_24 (e : Evidence) :
    review check_6c5f913967a1_24 e = .supports ↔ e.scope check_6c5f913967a1_24.lead = .yes ∧
      e.subject check_6c5f913967a1_24.lead = .yes ∧ frameMatches check_6c5f913967a1_24 e = .yes ∧ e.excepted = .no ∧
      found check_6c5f913967a1_24 e true = true ∧ found check_6c5f913967a1_24 e false = false :=
  support_iff check_6c5f913967a1_24 e
example : tests check_6c5f913967a1_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第二十六条（节选）　鼓励芜湖铁画生产企业在继承传统工艺的基础上研发新品种、新工艺，开发芜湖铁画衍生品、宣传品和适应现代生活需求的工艺美术品，市和有关县（区）人民政府应当在资金、技术服务等方面予以扶持。
主语或事项与履行记录
-/
def check_6c5f913967a1_26 : Rule :=
  ⟨"鼓励芜湖铁画生产企业在继承传统工艺的基础上研发新品种、新工艺，开发芜湖铁画衍生品、宣传品和适应现代生活需求的工艺美术品，市和有关县（区）人民政府", .subject, "应当在资金、技术服务等方面予以扶持"⟩
theorem rule_6c5f913967a1_26 (e : Evidence) :
    review check_6c5f913967a1_26 e = .supports ↔ e.scope check_6c5f913967a1_26.lead = .yes ∧
      e.subject check_6c5f913967a1_26.lead = .yes ∧ frameMatches check_6c5f913967a1_26 e = .yes ∧ e.excepted = .no ∧
      found check_6c5f913967a1_26 e true = true ∧ found check_6c5f913967a1_26 e false = false :=
  support_iff check_6c5f913967a1_26 e
example : tests check_6c5f913967a1_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
