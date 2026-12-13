import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第二十六条（节选）　一般管理区内，个人饲养列入禁养名录的烈性犬、大型犬，应当拴养或者圈养。
主语或事项与履行记录
-/
def check_8d0b85326c95_26 : Rule :=
  ⟨"一般管理区内，个人饲养列入禁养名录的烈性犬、大型犬，", .subject, "应当拴养或者圈养"⟩
theorem rule_8d0b85326c95_26 (e : Evidence) :
    review check_8d0b85326c95_26 e = .supports ↔ e.scope check_8d0b85326c95_26.lead = .yes ∧
      e.subject check_8d0b85326c95_26.lead = .yes ∧ frameMatches check_8d0b85326c95_26 e = .yes ∧ e.excepted = .no ∧
      found check_8d0b85326c95_26 e true = true ∧ found check_8d0b85326c95_26 e false = false :=
  support_iff check_8d0b85326c95_26 e
example : tests check_8d0b85326c95_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第二十条（节选）　市、县（市、区）人民政府应当科学布局社区居家养老服务设施，利用城镇住宅区配套的养老服务用房，重点建设小型化、连锁化的社区嵌入式养老服务设施。
主语或事项与履行记录
-/
def check_ea2533851d58_20 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当科学布局社区居家养老服务设施，利用城镇住宅区配套的养老服务用房，重点建设小型化、连锁化的社区嵌入式养老服务设施"⟩
theorem rule_ea2533851d58_20 (e : Evidence) :
    review check_ea2533851d58_20 e = .supports ↔ e.scope check_ea2533851d58_20.lead = .yes ∧
      e.subject check_ea2533851d58_20.lead = .yes ∧ frameMatches check_ea2533851d58_20 e = .yes ∧ e.excepted = .no ∧
      found check_ea2533851d58_20 e true = true ∧ found check_ea2533851d58_20 e false = false :=
  support_iff check_ea2533851d58_20 e
example : tests check_ea2533851d58_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处应当指导、支持村民委员会、集体经济组织依托农村社区、中心村、较大自然村，利用闲置的村集体土地、房屋、农家院等场所，因地制宜建设农村幸福院等互助式养老服务设施，通过邻里互助、亲友相助、志愿服务等方式，开展多种形式的互助养老服务。
主语或事项与履行记录
-/
def check_ea2533851d58_36 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .subject, "应当指导、支持村民委员会、集体经济组织依托农村社区、中心村、较大自然村，利用闲置的村集体土地、房屋、农家院等场所，因地制宜建设农村幸福院等互助式养老服务设施，通过邻里互助、亲友相助、志愿服务等方式，开展多种形式的互助养老服务"⟩
theorem rule_ea2533851d58_36 (e : Evidence) :
    review check_ea2533851d58_36 e = .supports ↔ e.scope check_ea2533851d58_36.lead = .yes ∧
      e.subject check_ea2533851d58_36.lead = .yes ∧ frameMatches check_ea2533851d58_36 e = .yes ∧ e.excepted = .no ∧
      found check_ea2533851d58_36 e true = true ∧ found check_ea2533851d58_36 e false = false :=
  support_iff check_ea2533851d58_36 e
set_option maxRecDepth 4096 in
example : tests check_ea2533851d58_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第十八条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，符合国家和省立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_36473c9b213a_18 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，符合国家和省立法技术规范，提高地方性法规草案质量"⟩
theorem rule_36473c9b213a_18 (e : Evidence) :
    review check_36473c9b213a_18 e = .supports ↔ e.scope check_36473c9b213a_18.lead = .yes ∧
      e.subject check_36473c9b213a_18.lead = .yes ∧ frameMatches check_36473c9b213a_18 e = .yes ∧ e.excepted = .no ∧
      found check_36473c9b213a_18 e true = true ∧ found check_36473c9b213a_18 e false = false :=
  support_iff check_36473c9b213a_18 e
example : tests check_36473c9b213a_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第十三条（节选）　婚丧喜庆的组织者，应当合理选择用餐形式、用餐标准、餐品种类和数量，严格控制酒席规模和标准。
主语或事项与履行记录
-/
def check_7762918f51a3_13 : Rule :=
  ⟨"婚丧喜庆的组织者，", .subject, "应当合理选择用餐形式、用餐标准、餐品种类和数量，严格控制酒席规模和标准"⟩
theorem rule_7762918f51a3_13 (e : Evidence) :
    review check_7762918f51a3_13 e = .supports ↔ e.scope check_7762918f51a3_13.lead = .yes ∧
      e.subject check_7762918f51a3_13.lead = .yes ∧ frameMatches check_7762918f51a3_13 e = .yes ∧ e.excepted = .no ∧
      found check_7762918f51a3_13 e true = true ∧ found check_7762918f51a3_13 e false = false :=
  support_iff check_7762918f51a3_13 e
example : tests check_7762918f51a3_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第十八条（节选）　在大运河沿线可能存在地下文物的区域，市、县（区）人民政府进行土地出让或者划拨前，应当由省人民政府文物行政部门组织从事考古发掘的单位进行考古调查、勘探。
主语或事项与履行记录
-/
def check_c277aa3a10cc_18 : Rule :=
  ⟨"在大运河沿线可能存在地下文物的区域，市、县（区）人民政府进行土地出让或者划拨前，", .subject, "应当由省人民政府文物行政部门组织从事考古发掘的单位进行考古调查、勘探"⟩
theorem rule_c277aa3a10cc_18 (e : Evidence) :
    review check_c277aa3a10cc_18 e = .supports ↔ e.scope check_c277aa3a10cc_18.lead = .yes ∧
      e.subject check_c277aa3a10cc_18.lead = .yes ∧ frameMatches check_c277aa3a10cc_18 e = .yes ∧ e.excepted = .no ∧
      found check_c277aa3a10cc_18 e true = true ∧ found check_c277aa3a10cc_18 e false = false :=
  support_iff check_c277aa3a10cc_18 e
example : tests check_c277aa3a10cc_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内文物保护工作，应当将文物保护事业纳入国民经济和社会发展规划，加强文物管理机构和队伍建设。
主语或事项与履行记录
-/
def check_493a620375db_5 : Rule :=
  ⟨"市、县（市、区）人民政府负责本行政区域内文物保护工作，", .subject, "应当将文物保护事业纳入国民经济和社会发展规划，加强文物管理机构和队伍建设"⟩
theorem rule_493a620375db_5 (e : Evidence) :
    review check_493a620375db_5 e = .supports ↔ e.scope check_493a620375db_5.lead = .yes ∧
      e.subject check_493a620375db_5.lead = .yes ∧ frameMatches check_493a620375db_5 e = .yes ∧ e.excepted = .no ∧
      found check_493a620375db_5 e true = true ∧ found check_493a620375db_5 e false = false :=
  support_iff check_493a620375db_5 e
example : tests check_493a620375db_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第十五条（节选）　县（市、区）文物行政部门应当与保护管理责任人签订文物保护管理责任书。
主语或事项与履行记录
-/
def check_493a620375db_15 : Rule :=
  ⟨"县（市、区）文物行政部门", .subject, "应当与保护管理责任人签订文物保护管理责任书"⟩
theorem rule_493a620375db_15 (e : Evidence) :
    review check_493a620375db_15 e = .supports ↔ e.scope check_493a620375db_15.lead = .yes ∧
      e.subject check_493a620375db_15.lead = .yes ∧ frameMatches check_493a620375db_15 e = .yes ∧ e.excepted = .no ∧
      found check_493a620375db_15 e true = true ∧ found check_493a620375db_15 e false = false :=
  support_iff check_493a620375db_15 e
example : tests check_493a620375db_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
