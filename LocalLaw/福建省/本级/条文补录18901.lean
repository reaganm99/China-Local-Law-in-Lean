import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十二条（节选）　县、乡两级人民代表大会代表实行差额选举，代表候选人的人数应多于应选代表名额三分之一至一倍。
专门事项的工作原则与地方行动
-/
def check_27c48bbf3fdd_32 : Rule :=
  ⟨"县、乡两级人民代表大会代表", ["实行"], "差额选举，代表候选人的人数应多于应选代表名额三分之一至一倍"⟩
theorem rule_27c48bbf3fdd_32 (e : Evidence) (f : String → Fact) :
    ((review check_27c48bbf3fdd_32 e).1 = .recorded ↔
      check_27c48bbf3fdd_32.verbs ≠ [] ∧ e.scope check_27c48bbf3fdd_32.context = .yes ∧
      e.sameSubject check_27c48bbf3fdd_32.subject = .yes ∧
      ∀ v ∈ check_27c48bbf3fdd_32.verbs, e.measure v check_27c48bbf3fdd_32.subject = .yes) ∧
    review check_27c48bbf3fdd_32 {e with outcome := f} = ((review check_27c48bbf3fdd_32 e).1, f check_27c48bbf3fdd_32.subject) :=
  ⟨recorded_iff check_27c48bbf3fdd_32 e, outcome_independent check_27c48bbf3fdd_32 e f⟩
example : tests check_27c48bbf3fdd_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第九条（节选）　工会依法监督企业对国家和本省关于劳动管理、劳动安全卫生、社会保险、女职工和未成年工特殊权益保护等法律、法规的执行；
专门事项的工作原则与地方行动
-/
def check_397580c0f0a6_9 : Rule :=
  ⟨"工会依法", ["监督"], "企业对国家和本省关于劳动管理、劳动安全卫生、社会保险、女职工和未成年工特殊权益保护等法律、法规的执行"⟩
theorem rule_397580c0f0a6_9 (e : Evidence) (f : String → Fact) :
    ((review check_397580c0f0a6_9 e).1 = .recorded ↔
      check_397580c0f0a6_9.verbs ≠ [] ∧ e.scope check_397580c0f0a6_9.context = .yes ∧
      e.sameSubject check_397580c0f0a6_9.subject = .yes ∧
      ∀ v ∈ check_397580c0f0a6_9.verbs, e.measure v check_397580c0f0a6_9.subject = .yes) ∧
    review check_397580c0f0a6_9 {e with outcome := f} = ((review check_397580c0f0a6_9 e).1, f check_397580c0f0a6_9.subject) :=
  ⟨recorded_iff check_397580c0f0a6_9 e, outcome_independent check_397580c0f0a6_9 e f⟩
example : tests check_397580c0f0a6_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第九条（节选）　基金会资金、财产的使用和管理接受有关部门的检查、监督，向社会公开年度收支情况。
专门事项的工作原则与地方行动
-/
def check_1b7ae0a399a8_9 : Rule :=
  ⟨"基金会资金、财产的使用和管理", ["接受"], "有关部门的检查、监督，向社会公开年度收支情况"⟩
theorem rule_1b7ae0a399a8_9 (e : Evidence) (f : String → Fact) :
    ((review check_1b7ae0a399a8_9 e).1 = .recorded ↔
      check_1b7ae0a399a8_9.verbs ≠ [] ∧ e.scope check_1b7ae0a399a8_9.context = .yes ∧
      e.sameSubject check_1b7ae0a399a8_9.subject = .yes ∧
      ∀ v ∈ check_1b7ae0a399a8_9.verbs, e.measure v check_1b7ae0a399a8_9.subject = .yes) ∧
    review check_1b7ae0a399a8_9 {e with outcome := f} = ((review check_1b7ae0a399a8_9 e).1, f check_1b7ae0a399a8_9.subject) :=
  ⟨recorded_iff check_1b7ae0a399a8_9 e, outcome_independent check_1b7ae0a399a8_9 e f⟩
example : tests check_1b7ae0a399a8_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第二十四条（节选）　选举采取无记名投票的方式。
专门事项的工作原则与地方行动
-/
def check_ef70b5ebcc81_24 : Rule :=
  ⟨"选举", ["采取"], "无记名投票的方式"⟩
theorem rule_ef70b5ebcc81_24 (e : Evidence) (f : String → Fact) :
    ((review check_ef70b5ebcc81_24 e).1 = .recorded ↔
      check_ef70b5ebcc81_24.verbs ≠ [] ∧ e.scope check_ef70b5ebcc81_24.context = .yes ∧
      e.sameSubject check_ef70b5ebcc81_24.subject = .yes ∧
      ∀ v ∈ check_ef70b5ebcc81_24.verbs, e.measure v check_ef70b5ebcc81_24.subject = .yes) ∧
    review check_ef70b5ebcc81_24 {e with outcome := f} = ((review check_ef70b5ebcc81_24 e).1, f check_ef70b5ebcc81_24.subject) :=
  ⟨recorded_iff check_ef70b5ebcc81_24 e, outcome_independent check_ef70b5ebcc81_24 e f⟩
example : tests check_ef70b5ebcc81_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十四条（节选）　定期进入单位、学校、社区提供献血服务，为献血者提供便利；
专门事项的工作原则与地方行动
-/
def check_87af5dab2e76_14 : Rule :=
  ⟨"定期进入单位、学校、社区", ["提供"], "献血服务，为献血者提供便利"⟩
theorem rule_87af5dab2e76_14 (e : Evidence) (f : String → Fact) :
    ((review check_87af5dab2e76_14 e).1 = .recorded ↔
      check_87af5dab2e76_14.verbs ≠ [] ∧ e.scope check_87af5dab2e76_14.context = .yes ∧
      e.sameSubject check_87af5dab2e76_14.subject = .yes ∧
      ∀ v ∈ check_87af5dab2e76_14.verbs, e.measure v check_87af5dab2e76_14.subject = .yes) ∧
    review check_87af5dab2e76_14 {e with outcome := f} = ((review check_87af5dab2e76_14 e).1, f check_87af5dab2e76_14.subject) :=
  ⟨recorded_iff check_87af5dab2e76_14 e, outcome_independent check_87af5dab2e76_14 e f⟩
example : tests check_87af5dab2e76_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第十五条（节选）　县级人民政府民政部门负责设置除烈士纪念设施以外未列入革命文物的不可移动红色文化遗存的保护标志。
专门事项的工作原则与地方行动
-/
def check_3e274fecfd86_15 : Rule :=
  ⟨"县级人民政府民政部门", ["负责"], "设置除烈士纪念设施以外未列入革命文物的不可移动红色文化遗存的保护标志"⟩
theorem rule_3e274fecfd86_15 (e : Evidence) (f : String → Fact) :
    ((review check_3e274fecfd86_15 e).1 = .recorded ↔
      check_3e274fecfd86_15.verbs ≠ [] ∧ e.scope check_3e274fecfd86_15.context = .yes ∧
      e.sameSubject check_3e274fecfd86_15.subject = .yes ∧
      ∀ v ∈ check_3e274fecfd86_15.verbs, e.measure v check_3e274fecfd86_15.subject = .yes) ∧
    review check_3e274fecfd86_15 {e with outcome := f} = ((review check_3e274fecfd86_15 e).1, f check_3e274fecfd86_15.subject) :=
  ⟨recorded_iff check_3e274fecfd86_15 e, outcome_independent check_3e274fecfd86_15 e f⟩
example : tests check_3e274fecfd86_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
