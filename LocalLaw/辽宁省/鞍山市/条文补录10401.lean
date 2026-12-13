import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第二十五条（节选）　本市实行生活垃圾分类管理责任人制度。
工作措施与目标分列核对
-/
def check_6b4fdfd03549_25 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类管理责任人制度"⟩
theorem rule_6b4fdfd03549_25 (e : Evidence) (f : String → Fact) :
    ((review check_6b4fdfd03549_25 e).1 = .recorded ↔
      check_6b4fdfd03549_25.verbs ≠ [] ∧ e.scope check_6b4fdfd03549_25.context = .yes ∧
      e.sameSubject check_6b4fdfd03549_25.subject = .yes ∧
      ∀ v ∈ check_6b4fdfd03549_25.verbs, e.measure v check_6b4fdfd03549_25.subject = .yes) ∧
    review check_6b4fdfd03549_25 {e with outcome := f} = ((review check_6b4fdfd03549_25 e).1, f check_6b4fdfd03549_25.subject) :=
  ⟨recorded_iff check_6b4fdfd03549_25 e, outcome_independent check_6b4fdfd03549_25 e f⟩
example : tests check_6b4fdfd03549_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第七条（节选）　鼓励和提倡闭坑、废弃矿山的综合利用，保护地质遗迹，弘扬矿业文化，因地制宜建设国家矿山公园、地质博物馆、植物园、湿地公园、休闲农业、观光绿道、体育场所等多元化主题项目，推动矿业与文化、旅游、体育、健康等产业融合发展。
两项措施逐项核对
-/
def check_cab53316512f_7 : Rule :=
  ⟨"", ["鼓励", "提倡"], "闭坑、废弃矿山的综合利用，保护地质遗迹，弘扬矿业文化，因地制宜建设国家矿山公园、地质博物馆、植物园、湿地公园、休闲农业、观光绿道、体育场所等多元化主题项目，推动矿业与文化、旅游、体育、健康等产业融合发展"⟩
theorem rule_cab53316512f_7 (e : Evidence) (f : String → Fact) :
    ((review check_cab53316512f_7 e).1 = .recorded ↔
      check_cab53316512f_7.verbs ≠ [] ∧ e.scope check_cab53316512f_7.context = .yes ∧
      e.sameSubject check_cab53316512f_7.subject = .yes ∧
      ∀ v ∈ check_cab53316512f_7.verbs, e.measure v check_cab53316512f_7.subject = .yes) ∧
    review check_cab53316512f_7 {e with outcome := f} = ((review check_cab53316512f_7 e).1, f check_cab53316512f_7.subject) :=
  ⟨recorded_iff check_cab53316512f_7 e, outcome_independent check_cab53316512f_7 e f⟩
example : tests check_cab53316512f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十八条（节选）　市、县（市）区人民政府建立自主创新产品和服务认定制度，定期公布自主创新产品目录，提高政府采购中自主创新产品和服务的比重。
工作措施与目标分列核对
-/
def check_fa3276c16b72_18 : Rule :=
  ⟨"市、县（市）区人民政府", ["建立"], "自主创新产品和服务认定制度，定期公布自主创新产品目录，提高政府采购中自主创新产品和服务的比重"⟩
theorem rule_fa3276c16b72_18 (e : Evidence) (f : String → Fact) :
    ((review check_fa3276c16b72_18 e).1 = .recorded ↔
      check_fa3276c16b72_18.verbs ≠ [] ∧ e.scope check_fa3276c16b72_18.context = .yes ∧
      e.sameSubject check_fa3276c16b72_18.subject = .yes ∧
      ∀ v ∈ check_fa3276c16b72_18.verbs, e.measure v check_fa3276c16b72_18.subject = .yes) ∧
    review check_fa3276c16b72_18 {e with outcome := f} = ((review check_fa3276c16b72_18 e).1, f check_fa3276c16b72_18.subject) :=
  ⟨recorded_iff check_fa3276c16b72_18 e, outcome_independent check_fa3276c16b72_18 e f⟩
example : tests check_fa3276c16b72_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十七条（节选）　政府鼓励安装使用国家推广的节约用水器具。
工作措施与目标分列核对
-/
def check_28f13bc2917b_27 : Rule :=
  ⟨"政府", ["鼓励"], "安装使用国家推广的节约用水器具"⟩
theorem rule_28f13bc2917b_27 (e : Evidence) (f : String → Fact) :
    ((review check_28f13bc2917b_27 e).1 = .recorded ↔
      check_28f13bc2917b_27.verbs ≠ [] ∧ e.scope check_28f13bc2917b_27.context = .yes ∧
      e.sameSubject check_28f13bc2917b_27.subject = .yes ∧
      ∀ v ∈ check_28f13bc2917b_27.verbs, e.measure v check_28f13bc2917b_27.subject = .yes) ∧
    review check_28f13bc2917b_27 {e with outcome := f} = ((review check_28f13bc2917b_27 e).1, f check_28f13bc2917b_27.subject) :=
  ⟨recorded_iff check_28f13bc2917b_27 e, outcome_independent check_28f13bc2917b_27 e f⟩
example : tests check_28f13bc2917b_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
