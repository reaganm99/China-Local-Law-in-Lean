import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三条（节选）　乡村振兴工作应当坚持党委统一领导，市、县（市）区、乡（镇）抓落实的工作机制。
明确要求的主语或事项与履行记录
-/
def check_d99aee4c0f45_3 : Rule :=
  ⟨"乡村振兴工作", .subject, "应当坚持党委统一领导，市、县（市）区、乡（镇）抓落实的工作机制"⟩
theorem rule_d99aee4c0f45_3 (e : Evidence) :
    review check_d99aee4c0f45_3 e = .supports ↔ e.scope check_d99aee4c0f45_3.lead = .yes ∧
      e.subject check_d99aee4c0f45_3.lead = .yes ∧ frameMatches check_d99aee4c0f45_3 e = .yes ∧ e.excepted = .no ∧
      found check_d99aee4c0f45_3 e true = true ∧ found check_d99aee4c0f45_3 e false = false :=
  support_iff check_d99aee4c0f45_3 e
example : tests check_d99aee4c0f45_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十三条（节选）　幼儿园应当建立患病儿童用药的委托交接制度；
明确要求的主语或事项与履行记录
-/
def check_d9106782bc39_23 : Rule :=
  ⟨"幼儿园", .subject, "应当建立患病儿童用药的委托交接制度"⟩
theorem rule_d9106782bc39_23 (e : Evidence) :
    review check_d9106782bc39_23 e = .supports ↔ e.scope check_d9106782bc39_23.lead = .yes ∧
      e.subject check_d9106782bc39_23.lead = .yes ∧ frameMatches check_d9106782bc39_23 e = .yes ∧ e.excepted = .no ∧
      found check_d9106782bc39_23 e true = true ∧ found check_d9106782bc39_23 e false = false :=
  support_iff check_d9106782bc39_23 e
example : tests check_d9106782bc39_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第十五条（节选）　急救中心应当配备专职的调度员每天二十四小时受理院前医疗急救呼叫电话。
明确要求的主语或事项与履行记录
-/
def check_ce4d30c74586_15 : Rule :=
  ⟨"急救中心", .subject, "应当配备专职的调度员每天二十四小时受理院前医疗急救呼叫电话"⟩
theorem rule_ce4d30c74586_15 (e : Evidence) :
    review check_ce4d30c74586_15 e = .supports ↔ e.scope check_ce4d30c74586_15.lead = .yes ∧
      e.subject check_ce4d30c74586_15.lead = .yes ∧ frameMatches check_ce4d30c74586_15 e = .yes ∧ e.excepted = .no ∧
      found check_ce4d30c74586_15 e true = true ∧ found check_ce4d30c74586_15 e false = false :=
  support_iff check_ce4d30c74586_15 e
example : tests check_ce4d30c74586_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第二十三条（节选）　院前医疗急救机构应当按照就近、就急、满足专业需要、兼顾患者意愿的原则，将患者及时送至医疗机构救治。
明确要求的主语或事项与履行记录
-/
def check_ce4d30c74586_23 : Rule :=
  ⟨"院前医疗急救机构", .subject, "应当按照就近、就急、满足专业需要、兼顾患者意愿的原则，将患者及时送至医疗机构救治"⟩
theorem rule_ce4d30c74586_23 (e : Evidence) :
    review check_ce4d30c74586_23 e = .supports ↔ e.scope check_ce4d30c74586_23.lead = .yes ∧
      e.subject check_ce4d30c74586_23.lead = .yes ∧ frameMatches check_ce4d30c74586_23 e = .yes ∧ e.excepted = .no ∧
      found check_ce4d30c74586_23 e true = true ∧ found check_ce4d30c74586_23 e false = false :=
  support_iff check_ce4d30c74586_23 e
example : tests check_ce4d30c74586_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第二十九条（节选）　接受急救医疗服务的患者或者其监护人、近亲属应当按照规定缴纳院前医疗急救费用。
明确要求的主语或事项与履行记录
-/
def check_ce4d30c74586_29 : Rule :=
  ⟨"接受急救医疗服务的患者或者其监护人、近亲属", .subject, "应当按照规定缴纳院前医疗急救费用"⟩
theorem rule_ce4d30c74586_29 (e : Evidence) :
    review check_ce4d30c74586_29 e = .supports ↔ e.scope check_ce4d30c74586_29.lead = .yes ∧
      e.subject check_ce4d30c74586_29.lead = .yes ∧ frameMatches check_ce4d30c74586_29 e = .yes ∧ e.excepted = .no ∧
      found check_ce4d30c74586_29 e true = true ∧ found check_ce4d30c74586_29 e false = false :=
  support_iff check_ce4d30c74586_29 e
example : tests check_ce4d30c74586_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三十条（节选）　院前医疗急救呼叫电话录音、派车记录等资料应当至少保存三年。
明确要求的主语或事项与履行记录
-/
def check_ce4d30c74586_30 : Rule :=
  ⟨"院前医疗急救呼叫电话录音、派车记录等资料", .subject, "应当至少保存三年"⟩
theorem rule_ce4d30c74586_30 (e : Evidence) :
    review check_ce4d30c74586_30 e = .supports ↔ e.scope check_ce4d30c74586_30.lead = .yes ∧
      e.subject check_ce4d30c74586_30.lead = .yes ∧ frameMatches check_ce4d30c74586_30 e = .yes ∧ e.excepted = .no ∧
      found check_ce4d30c74586_30 e true = true ∧ found check_ce4d30c74586_30 e false = false :=
  support_iff check_ce4d30c74586_30 e
example : tests check_ce4d30c74586_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三十五条（节选）　学校、机场、火车站、长途汽车站、城市轨道交通站点、公交站场、体育场馆、会展场馆、大型购物和文化娱乐场所、旅游景区、矿山、危险品生产经营企业及其他容易发生灾害事故的单位和场所，应当设置急救地点和标识，按照规定配备必要的急救设备、设施。
明确要求的主语或事项与履行记录
-/
def check_ce4d30c74586_35 : Rule :=
  ⟨"学校、机场、火车站、长途汽车站、城市轨道交通站点、公交站场、体育场馆、会展场馆、大型购物和文化娱乐场所、旅游景区、矿山、危险品生产经营企业及其他容易发生灾害事故的单位和场所，", .subject, "应当设置急救地点和标识，按照规定配备必要的急救设备、设施"⟩
theorem rule_ce4d30c74586_35 (e : Evidence) :
    review check_ce4d30c74586_35 e = .supports ↔ e.scope check_ce4d30c74586_35.lead = .yes ∧
      e.subject check_ce4d30c74586_35.lead = .yes ∧ frameMatches check_ce4d30c74586_35 e = .yes ∧ e.excepted = .no ∧
      found check_ce4d30c74586_35 e true = true ∧ found check_ce4d30c74586_35 e false = false :=
  support_iff check_ce4d30c74586_35 e
example : tests check_ce4d30c74586_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三十七条（节选）　社会急救医疗工作经费应当纳入部门年度预算，专款专用。
明确要求的主语或事项与履行记录
-/
def check_ce4d30c74586_37 : Rule :=
  ⟨"社会急救医疗工作经费", .subject, "应当纳入部门年度预算，专款专用"⟩
theorem rule_ce4d30c74586_37 (e : Evidence) :
    review check_ce4d30c74586_37 e = .supports ↔ e.scope check_ce4d30c74586_37.lead = .yes ∧
      e.subject check_ce4d30c74586_37.lead = .yes ∧ frameMatches check_ce4d30c74586_37 e = .yes ∧ e.excepted = .no ∧
      found check_ce4d30c74586_37 e true = true ∧ found check_ce4d30c74586_37 e false = false :=
  support_iff check_ce4d30c74586_37 e
example : tests check_ce4d30c74586_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第二十四条（节选）　从事精神障碍诊断、治疗的医疗机构，应当具备《中华人民共和国精神卫生法》规定的条件，并依照医疗机构的管理规定办理有关手续。
明确要求的主语或事项与履行记录
-/
def check_8107e6000256_24 : Rule :=
  ⟨"从事精神障碍诊断、治疗的医疗机构，", .subject, "应当具备《中华人民共和国精神卫生法》规定的条件，并依照医疗机构的管理规定办理有关手续"⟩
theorem rule_8107e6000256_24 (e : Evidence) :
    review check_8107e6000256_24 e = .supports ↔ e.scope check_8107e6000256_24.lead = .yes ∧
      e.subject check_8107e6000256_24.lead = .yes ∧ frameMatches check_8107e6000256_24 e = .yes ∧ e.excepted = .no ∧
      found check_8107e6000256_24 e true = true ∧ found check_8107e6000256_24 e false = false :=
  support_iff check_8107e6000256_24 e
example : tests check_8107e6000256_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第二十六条（节选）　从事精神障碍诊断、治疗的人员应当具有医师执业证书；
明确要求的主语或事项与履行记录
-/
def check_8107e6000256_26 : Rule :=
  ⟨"从事精神障碍诊断、治疗的人员", .subject, "应当具有医师执业证书"⟩
theorem rule_8107e6000256_26 (e : Evidence) :
    review check_8107e6000256_26 e = .supports ↔ e.scope check_8107e6000256_26.lead = .yes ∧
      e.subject check_8107e6000256_26.lead = .yes ∧ frameMatches check_8107e6000256_26 e = .yes ∧ e.excepted = .no ∧
      found check_8107e6000256_26 e true = true ∧ found check_8107e6000256_26 e false = false :=
  support_iff check_8107e6000256_26 e
example : tests check_8107e6000256_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
