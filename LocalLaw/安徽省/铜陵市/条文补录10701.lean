import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十七条（节选）　市人民政府应当按照国家有关规定，根据工程建设项目类型、投资类别、规模大小等，分级分类优化审批流程，推行联合勘验、联合测绘、并联审批、多图联审、联合竣工验收等方式，简化审批手续，限时办结，提高效能。
主语或事项与履行记录
-/
def check_6de6d2071930_17 : Rule :=
  ⟨"市人民政府", .subject, "应当按照国家有关规定，根据工程建设项目类型、投资类别、规模大小等，分级分类优化审批流程，推行联合勘验、联合测绘、并联审批、多图联审、联合竣工验收等方式，简化审批手续，限时办结，提高效能"⟩
theorem rule_6de6d2071930_17 (e : Evidence) :
    review check_6de6d2071930_17 e = .supports ↔ e.scope check_6de6d2071930_17.lead = .yes ∧
      e.subject check_6de6d2071930_17.lead = .yes ∧ frameMatches check_6de6d2071930_17 e = .yes ∧ e.excepted = .no ∧
      found check_6de6d2071930_17 e true = true ∧ found check_6de6d2071930_17 e false = false :=
  support_iff check_6de6d2071930_17 e
example : tests check_6de6d2071930_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第八条（节选）　住宅电梯选型配置应当与建筑结构、使用需求相适应，符合安全技术规范及相关标准。
主语或事项与履行记录
-/
def check_4863eca0bb04_8 : Rule :=
  ⟨"住宅电梯选型配置", .subject, "应当与建筑结构、使用需求相适应，符合安全技术规范及相关标准"⟩
theorem rule_4863eca0bb04_8 (e : Evidence) :
    review check_4863eca0bb04_8 e = .supports ↔ e.scope check_4863eca0bb04_8.lead = .yes ∧
      e.subject check_4863eca0bb04_8.lead = .yes ∧ frameMatches check_4863eca0bb04_8 e = .yes ∧ e.excepted = .no ∧
      found check_4863eca0bb04_8 e true = true ∧ found check_4863eca0bb04_8 e false = false :=
  support_iff check_4863eca0bb04_8 e
example : tests check_4863eca0bb04_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第十二条（节选）　餐饮、车辆清洗等产生油脂、泥沙等洗涤用水的排水户，应当配建油水分离装置、沉淀池等预处理设施。
主语或事项与履行记录
-/
def check_0ab94f3eed60_12 : Rule :=
  ⟨"餐饮、车辆清洗等产生油脂、泥沙等洗涤用水的排水户，", .subject, "应当配建油水分离装置、沉淀池等预处理设施"⟩
theorem rule_0ab94f3eed60_12 (e : Evidence) :
    review check_0ab94f3eed60_12 e = .supports ↔ e.scope check_0ab94f3eed60_12.lead = .yes ∧
      e.subject check_0ab94f3eed60_12.lead = .yes ∧ frameMatches check_0ab94f3eed60_12 e = .yes ∧ e.excepted = .no ∧
      found check_0ab94f3eed60_12 e true = true ∧ found check_0ab94f3eed60_12 e false = false :=
  support_iff check_0ab94f3eed60_12 e
example : tests check_0ab94f3eed60_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第九条（节选）　加装电梯应当征询所在单元全体业主意见。
主语或事项与履行记录
-/
def check_39a349172ede_9 : Rule :=
  ⟨"加装电梯", .subject, "应当征询所在单元全体业主意见"⟩
theorem rule_39a349172ede_9 (e : Evidence) :
    review check_39a349172ede_9 e = .supports ↔ e.scope check_39a349172ede_9.lead = .yes ∧
      e.subject check_39a349172ede_9.lead = .yes ∧ frameMatches check_39a349172ede_9 e = .yes ∧ e.excepted = .no ∧
      found check_39a349172ede_9 e true = true ∧ found check_39a349172ede_9 e false = false :=
  support_iff check_39a349172ede_9 e
example : tests check_39a349172ede_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第五条（节选）　食品、餐饮、烹饪等相关行业协会、商会应当发挥行业自律作用，依法将餐厨垃圾管理纳入自律规范，提倡源头减量，推广减少餐厨垃圾产生的技术和方法。
主语或事项与履行记录
-/
def check_0a50ec50996c_5 : Rule :=
  ⟨"食品、餐饮、烹饪等相关行业协会、商会", .subject, "应当发挥行业自律作用，依法将餐厨垃圾管理纳入自律规范，提倡源头减量，推广减少餐厨垃圾产生的技术和方法"⟩
theorem rule_0a50ec50996c_5 (e : Evidence) :
    review check_0a50ec50996c_5 e = .supports ↔ e.scope check_0a50ec50996c_5.lead = .yes ∧
      e.subject check_0a50ec50996c_5.lead = .yes ∧ frameMatches check_0a50ec50996c_5 e = .yes ∧ e.excepted = .no ∧
      found check_0a50ec50996c_5 e true = true ∧ found check_0a50ec50996c_5 e false = false :=
  support_iff check_0a50ec50996c_5 e
example : tests check_0a50ec50996c_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
