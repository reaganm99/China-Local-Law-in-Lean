import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十七条（节选）　鼓励采取政府购买服务的方式，通过聘请清洁服务机构、村（居）民个体承包等，推进乡村生产生活垃圾清扫、收集、转运、处理的专业化、社会化服务。
工作措施与目标分列核对
-/
def check_1b92b0c33d88_27 : Rule :=
  ⟨"", ["鼓励"], "采取政府购买服务的方式，通过聘请清洁服务机构、村（居）民个体承包等，推进乡村生产生活垃圾清扫、收集、转运、处理的专业化、社会化服务"⟩
theorem rule_1b92b0c33d88_27 (e : Evidence) (f : String → Fact) :
    ((review check_1b92b0c33d88_27 e).1 = .recorded ↔
      check_1b92b0c33d88_27.verbs ≠ [] ∧ e.scope check_1b92b0c33d88_27.context = .yes ∧
      e.sameSubject check_1b92b0c33d88_27.subject = .yes ∧
      ∀ v ∈ check_1b92b0c33d88_27.verbs, e.measure v check_1b92b0c33d88_27.subject = .yes) ∧
    review check_1b92b0c33d88_27 {e with outcome := f} = ((review check_1b92b0c33d88_27 e).1, f check_1b92b0c33d88_27.subject) :=
  ⟨recorded_iff check_1b92b0c33d88_27 e, outcome_independent check_1b92b0c33d88_27 e f⟩
example : tests check_1b92b0c33d88_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十一条（节选）　自治州人民政府组织从江县、榕江县人民政府编制月亮山梯田保护与发展总体规划，报经批准后公布实施。
工作措施与目标分列核对
-/
def check_97375c274624_11 : Rule :=
  ⟨"自治州人民政府", ["组织"], "从江县、榕江县人民政府编制月亮山梯田保护与发展总体规划，报经批准后公布实施"⟩
theorem rule_97375c274624_11 (e : Evidence) (f : String → Fact) :
    ((review check_97375c274624_11 e).1 = .recorded ↔
      check_97375c274624_11.verbs ≠ [] ∧ e.scope check_97375c274624_11.context = .yes ∧
      e.sameSubject check_97375c274624_11.subject = .yes ∧
      ∀ v ∈ check_97375c274624_11.verbs, e.measure v check_97375c274624_11.subject = .yes) ∧
    review check_97375c274624_11 {e with outcome := f} = ((review check_97375c274624_11 e).1, f check_97375c274624_11.subject) :=
  ⟨recorded_iff check_97375c274624_11 e, outcome_independent check_97375c274624_11 e f⟩
example : tests check_97375c274624_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二十一条（节选）　鼓励梯田承包人保持稻鱼鸭共生等传统生产方式。
工作措施与目标分列核对
-/
def check_97375c274624_21 : Rule :=
  ⟨"", ["鼓励"], "梯田承包人保持稻鱼鸭共生等传统生产方式"⟩
theorem rule_97375c274624_21 (e : Evidence) (f : String → Fact) :
    ((review check_97375c274624_21 e).1 = .recorded ↔
      check_97375c274624_21.verbs ≠ [] ∧ e.scope check_97375c274624_21.context = .yes ∧
      e.sameSubject check_97375c274624_21.subject = .yes ∧
      ∀ v ∈ check_97375c274624_21.verbs, e.measure v check_97375c274624_21.subject = .yes) ∧
    review check_97375c274624_21 {e with outcome := f} = ((review check_97375c274624_21 e).1, f check_97375c274624_21.subject) :=
  ⟨recorded_iff check_97375c274624_21 e, outcome_independent check_97375c274624_21 e f⟩
example : tests check_97375c274624_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二十八条（节选）　鼓励梯田保护区范围内的村集体组织、村民依法从事民俗文化表演、休闲娱乐、农事体验、特色餐饮住宿、乡村旅游等经营活动。
工作措施与目标分列核对
-/
def check_97375c274624_28 : Rule :=
  ⟨"", ["鼓励"], "梯田保护区范围内的村集体组织、村民依法从事民俗文化表演、休闲娱乐、农事体验、特色餐饮住宿、乡村旅游等经营活动"⟩
theorem rule_97375c274624_28 (e : Evidence) (f : String → Fact) :
    ((review check_97375c274624_28 e).1 = .recorded ↔
      check_97375c274624_28.verbs ≠ [] ∧ e.scope check_97375c274624_28.context = .yes ∧
      e.sameSubject check_97375c274624_28.subject = .yes ∧
      ∀ v ∈ check_97375c274624_28.verbs, e.measure v check_97375c274624_28.subject = .yes) ∧
    review check_97375c274624_28 {e with outcome := f} = ((review check_97375c274624_28 e).1, f check_97375c274624_28.subject) :=
  ⟨recorded_iff check_97375c274624_28 e, outcome_independent check_97375c274624_28 e f⟩
example : tests check_97375c274624_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二十六条（节选）　鼓励和支持居民利用传统民居开设民宿、商铺、传统工艺作坊、客栈、茶室等经营服务场所。
两项措施逐项核对
-/
def check_7f70057ee054_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "居民利用传统民居开设民宿、商铺、传统工艺作坊、客栈、茶室等经营服务场所"⟩
theorem rule_7f70057ee054_26 (e : Evidence) (f : String → Fact) :
    ((review check_7f70057ee054_26 e).1 = .recorded ↔
      check_7f70057ee054_26.verbs ≠ [] ∧ e.scope check_7f70057ee054_26.context = .yes ∧
      e.sameSubject check_7f70057ee054_26.subject = .yes ∧
      ∀ v ∈ check_7f70057ee054_26.verbs, e.measure v check_7f70057ee054_26.subject = .yes) ∧
    review check_7f70057ee054_26 {e with outcome := f} = ((review check_7f70057ee054_26 e).1, f check_7f70057ee054_26.subject) :=
  ⟨recorded_iff check_7f70057ee054_26 e, outcome_independent check_7f70057ee054_26 e f⟩
example : tests check_7f70057ee054_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二十九条（节选）　鼓励和支持具有传统技艺的工匠传承传统建造技艺，参与隆里古城传统建筑、传统民居修缮和日常维护。
两项措施逐项核对
-/
def check_7f70057ee054_29 : Rule :=
  ⟨"", ["鼓励", "支持"], "具有传统技艺的工匠传承传统建造技艺，参与隆里古城传统建筑、传统民居修缮和日常维护"⟩
theorem rule_7f70057ee054_29 (e : Evidence) (f : String → Fact) :
    ((review check_7f70057ee054_29 e).1 = .recorded ↔
      check_7f70057ee054_29.verbs ≠ [] ∧ e.scope check_7f70057ee054_29.context = .yes ∧
      e.sameSubject check_7f70057ee054_29.subject = .yes ∧
      ∀ v ∈ check_7f70057ee054_29.verbs, e.measure v check_7f70057ee054_29.subject = .yes) ∧
    review check_7f70057ee054_29 {e with outcome := f} = ((review check_7f70057ee054_29 e).1, f check_7f70057ee054_29.subject) :=
  ⟨recorded_iff check_7f70057ee054_29 e, outcome_independent check_7f70057ee054_29 e f⟩
example : tests check_7f70057ee054_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第三十条（节选）　鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅，允许进城落户的农村村民依法自愿有偿退出宅基地。
工作措施与目标分列核对
-/
def check_7f70057ee054_30 : Rule :=
  ⟨"", ["鼓励"], "农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅，允许进城落户的农村村民依法自愿有偿退出宅基地"⟩
theorem rule_7f70057ee054_30 (e : Evidence) (f : String → Fact) :
    ((review check_7f70057ee054_30 e).1 = .recorded ↔
      check_7f70057ee054_30.verbs ≠ [] ∧ e.scope check_7f70057ee054_30.context = .yes ∧
      e.sameSubject check_7f70057ee054_30.subject = .yes ∧
      ∀ v ∈ check_7f70057ee054_30.verbs, e.measure v check_7f70057ee054_30.subject = .yes) ∧
    review check_7f70057ee054_30 {e with outcome := f} = ((review check_7f70057ee054_30 e).1, f check_7f70057ee054_30.subject) :=
  ⟨recorded_iff check_7f70057ee054_30 e, outcome_independent check_7f70057ee054_30 e f⟩
example : tests check_7f70057ee054_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
