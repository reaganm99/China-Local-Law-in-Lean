import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第九条（节选）　高新区应当与市人民政府合理划分财政事权、支出责任，明确财政收入划分体制，接受市财政部门绩效评价及审计部门审计。
主语或事项与履行记录
-/
def check_06886133f445_9 : Rule :=
  ⟨"高新区", .subject, "应当与市人民政府合理划分财政事权、支出责任，明确财政收入划分体制，接受市财政部门绩效评价及审计部门审计"⟩
theorem rule_06886133f445_9 (e : Evidence) :
    review check_06886133f445_9 e = .supports ↔ e.scope check_06886133f445_9.lead = .yes ∧
      e.subject check_06886133f445_9.lead = .yes ∧ frameMatches check_06886133f445_9 e = .yes ∧ e.excepted = .no ∧
      found check_06886133f445_9 e true = true ∧ found check_06886133f445_9 e false = false :=
  support_iff check_06886133f445_9 e
example : tests check_06886133f445_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十四条（节选）　高新区建设用地应当重点用于高新技术产业、战略性新兴产业、创新创业平台和配套设施建设。
主语或事项与履行记录
-/
def check_06886133f445_14 : Rule :=
  ⟨"高新区建设用地", .subject, "应当重点用于高新技术产业、战略性新兴产业、创新创业平台和配套设施建设"⟩
theorem rule_06886133f445_14 (e : Evidence) :
    review check_06886133f445_14 e = .supports ↔ e.scope check_06886133f445_14.lead = .yes ∧
      e.subject check_06886133f445_14.lead = .yes ∧ frameMatches check_06886133f445_14 e = .yes ∧ e.excepted = .no ∧
      found check_06886133f445_14 e true = true ∧ found check_06886133f445_14 e false = false :=
  support_iff check_06886133f445_14 e
example : tests check_06886133f445_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十六条（节选）　中小学校、幼儿园建设功能分区应当合理，满足教育教学需要。
主语或事项与履行记录
-/
def check_8fee1b776d0f_26 : Rule :=
  ⟨"中小学校、幼儿园建设功能分区", .subject, "应当合理，满足教育教学需要"⟩
theorem rule_8fee1b776d0f_26 (e : Evidence) :
    review check_8fee1b776d0f_26 e = .supports ↔ e.scope check_8fee1b776d0f_26.lead = .yes ∧
      e.subject check_8fee1b776d0f_26.lead = .yes ∧ frameMatches check_8fee1b776d0f_26 e = .yes ∧ e.excepted = .no ∧
      found check_8fee1b776d0f_26 e true = true ∧ found check_8fee1b776d0f_26 e false = false :=
  support_iff check_8fee1b776d0f_26 e
example : tests check_8fee1b776d0f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三十一条（节选）　郊野公园应当以自然景观为主，具有亲近自然、游憩休闲、科普教育等功能，依托城市近郊湿地、山地、水系、荒野等自然地形地貌建设各具特色的区域公园。
主语或事项与履行记录
-/
def check_c0c1300d0bb2_31 : Rule :=
  ⟨"郊野公园", .subject, "应当以自然景观为主，具有亲近自然、游憩休闲、科普教育等功能，依托城市近郊湿地、山地、水系、荒野等自然地形地貌建设各具特色的区域公园"⟩
theorem rule_c0c1300d0bb2_31 (e : Evidence) :
    review check_c0c1300d0bb2_31 e = .supports ↔ e.scope check_c0c1300d0bb2_31.lead = .yes ∧
      e.subject check_c0c1300d0bb2_31.lead = .yes ∧ frameMatches check_c0c1300d0bb2_31 e = .yes ∧ e.excepted = .no ∧
      found check_c0c1300d0bb2_31 e true = true ∧ found check_c0c1300d0bb2_31 e false = false :=
  support_iff check_c0c1300d0bb2_31 e
example : tests check_c0c1300d0bb2_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三十三条（节选）　社区公园应当结合棚户区、老旧小区改造新建或改造功能适用、景色怡人、舒适便捷的社区公园，满足街区内不同人群需求，方便居民使用，并与周围景观相协调。
主语或事项与履行记录
-/
def check_c0c1300d0bb2_33 : Rule :=
  ⟨"社区公园", .subject, "应当结合棚户区、老旧小区改造新建或改造功能适用、景色怡人、舒适便捷的社区公园，满足街区内不同人群需求，方便居民使用，并与周围景观相协调"⟩
theorem rule_c0c1300d0bb2_33 (e : Evidence) :
    review check_c0c1300d0bb2_33 e = .supports ↔ e.scope check_c0c1300d0bb2_33.lead = .yes ∧
      e.subject check_c0c1300d0bb2_33.lead = .yes ∧ frameMatches check_c0c1300d0bb2_33 e = .yes ∧ e.excepted = .no ∧
      found check_c0c1300d0bb2_33 e true = true ∧ found check_c0c1300d0bb2_33 e false = false :=
  support_iff check_c0c1300d0bb2_33 e
example : tests check_c0c1300d0bb2_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三十六条（节选）　滨水公园应当依托现有山水脉络、城市水系，深入挖掘环境特色，做好滨水景观建设，增加城市景观亲水性，优化亲水、亲绿的空间格局，塑造自然生态特色的现代化城市形象。
主语或事项与履行记录
-/
def check_c0c1300d0bb2_36 : Rule :=
  ⟨"滨水公园", .subject, "应当依托现有山水脉络、城市水系，深入挖掘环境特色，做好滨水景观建设，增加城市景观亲水性，优化亲水、亲绿的空间格局，塑造自然生态特色的现代化城市形象"⟩
theorem rule_c0c1300d0bb2_36 (e : Evidence) :
    review check_c0c1300d0bb2_36 e = .supports ↔ e.scope check_c0c1300d0bb2_36.lead = .yes ∧
      e.subject check_c0c1300d0bb2_36.lead = .yes ∧ frameMatches check_c0c1300d0bb2_36 e = .yes ∧ e.excepted = .no ∧
      found check_c0c1300d0bb2_36 e true = true ∧ found check_c0c1300d0bb2_36 e false = false :=
  support_iff check_c0c1300d0bb2_36 e
example : tests check_c0c1300d0bb2_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十七条（节选）　既有建筑更新，应当因地制宜选择改造方式，分类施策实施更新改造。
主语或事项与履行记录
-/
def check_37a0abc9ece6_27 : Rule :=
  ⟨"既有建筑更新，", .subject, "应当因地制宜选择改造方式，分类施策实施更新改造"⟩
theorem rule_37a0abc9ece6_27 (e : Evidence) :
    review check_37a0abc9ece6_27 e = .supports ↔ e.scope check_37a0abc9ece6_27.lead = .yes ∧
      e.subject check_37a0abc9ece6_27.lead = .yes ∧ frameMatches check_37a0abc9ece6_27 e = .yes ∧ e.excepted = .no ∧
      found check_37a0abc9ece6_27 e true = true ∧ found check_37a0abc9ece6_27 e false = false :=
  support_iff check_37a0abc9ece6_27 e
example : tests check_37a0abc9ece6_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
主语或事项与履行记录
-/
def check_a1c784951de7_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_a1c784951de7_3 (e : Evidence) :
    review check_a1c784951de7_3 e = .supports ↔ e.scope check_a1c784951de7_3.lead = .yes ∧
      e.subject check_a1c784951de7_3.lead = .yes ∧ frameMatches check_a1c784951de7_3 e = .yes ∧ e.excepted = .no ∧
      found check_a1c784951de7_3 e true = true ∧ found check_a1c784951de7_3 e false = false :=
  support_iff check_a1c784951de7_3 e
example : tests check_a1c784951de7_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第十四条（节选）　市教育行政部门应当会同人力资源和社会保障、工业和信息化、数据等部门和工会，统筹推进职业教育产教融合数字化建设，完善数据汇集共享机制，依托市政企通等数字化服务平台，建立职业教育产教融合信息服务平台，推动职业教育产教融合数据跨部门、跨区域、跨层级有序流动，促进职业教育产教融合业务协同。
主语或事项与履行记录
-/
def check_47a37fefe171_14 : Rule :=
  ⟨"市教育行政部门", .subject, "应当会同人力资源和社会保障、工业和信息化、数据等部门和工会，统筹推进职业教育产教融合数字化建设，完善数据汇集共享机制，依托市政企通等数字化服务平台，建立职业教育产教融合信息服务平台，推动职业教育产教融合数据跨部门、跨区域、跨层级有序流动，促进职业教育产教融合业务协同"⟩
theorem rule_47a37fefe171_14 (e : Evidence) :
    review check_47a37fefe171_14 e = .supports ↔ e.scope check_47a37fefe171_14.lead = .yes ∧
      e.subject check_47a37fefe171_14.lead = .yes ∧ frameMatches check_47a37fefe171_14 e = .yes ∧ e.excepted = .no ∧
      found check_47a37fefe171_14 e true = true ∧ found check_47a37fefe171_14 e false = false :=
  support_iff check_47a37fefe171_14 e
set_option maxRecDepth 4096 in
example : tests check_47a37fefe171_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
