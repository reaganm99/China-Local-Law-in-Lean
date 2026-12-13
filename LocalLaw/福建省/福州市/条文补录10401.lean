import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第十七条（节选）　依法成立企业工会，维护企业职工的合法权益。
工作措施与目标分列核对
-/
def check_5c8eb3e0c3f6_17 : Rule :=
  ⟨"依法成立企业工会，", ["维护"], "企业职工的合法权益"⟩
theorem rule_5c8eb3e0c3f6_17 (e : Evidence) (f : String → Fact) :
    ((review check_5c8eb3e0c3f6_17 e).1 = .recorded ↔
      check_5c8eb3e0c3f6_17.verbs ≠ [] ∧ e.scope check_5c8eb3e0c3f6_17.context = .yes ∧
      e.sameSubject check_5c8eb3e0c3f6_17.subject = .yes ∧
      ∀ v ∈ check_5c8eb3e0c3f6_17.verbs, e.measure v check_5c8eb3e0c3f6_17.subject = .yes) ∧
    review check_5c8eb3e0c3f6_17 {e with outcome := f} = ((review check_5c8eb3e0c3f6_17 e).1, f check_5c8eb3e0c3f6_17.subject) :=
  ⟨recorded_iff check_5c8eb3e0c3f6_17 e, outcome_independent check_5c8eb3e0c3f6_17 e f⟩
example : tests check_5c8eb3e0c3f6_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第二十条（节选）　鼓励创办和承办具有国内外影响力的石雕工艺展会，支持寿山石行业协会、企业和从业人员参加国家级工艺美术展会。
工作措施与目标分列核对
-/
def check_23bec4089733_20 : Rule :=
  ⟨"", ["鼓励"], "创办和承办具有国内外影响力的石雕工艺展会，支持寿山石行业协会、企业和从业人员参加国家级工艺美术展会"⟩
theorem rule_23bec4089733_20 (e : Evidence) (f : String → Fact) :
    ((review check_23bec4089733_20 e).1 = .recorded ↔
      check_23bec4089733_20.verbs ≠ [] ∧ e.scope check_23bec4089733_20.context = .yes ∧
      e.sameSubject check_23bec4089733_20.subject = .yes ∧
      ∀ v ∈ check_23bec4089733_20.verbs, e.measure v check_23bec4089733_20.subject = .yes) ∧
    review check_23bec4089733_20 {e with outcome := f} = ((review check_23bec4089733_20 e).1, f check_23bec4089733_20.subject) :=
  ⟨recorded_iff check_23bec4089733_20 e, outcome_independent check_23bec4089733_20 e f⟩
example : tests check_23bec4089733_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三十九条（节选）　鼓励利用闽江河口、帝封江、闽侯塔礁洲等湿地的自然、人文历史资源，开展符合湿地保护要求的科普教育、生态旅游等活动，加强对湿地资源的宣传，提升福州湿地文化影响力，打造具有福州特色的国际湿地品牌。
工作措施与目标分列核对
-/
def check_39f63e2f1184_39 : Rule :=
  ⟨"", ["鼓励"], "利用闽江河口、帝封江、闽侯塔礁洲等湿地的自然、人文历史资源，开展符合湿地保护要求的科普教育、生态旅游等活动，加强对湿地资源的宣传，提升福州湿地文化影响力，打造具有福州特色的国际湿地品牌"⟩
theorem rule_39f63e2f1184_39 (e : Evidence) (f : String → Fact) :
    ((review check_39f63e2f1184_39 e).1 = .recorded ↔
      check_39f63e2f1184_39.verbs ≠ [] ∧ e.scope check_39f63e2f1184_39.context = .yes ∧
      e.sameSubject check_39f63e2f1184_39.subject = .yes ∧
      ∀ v ∈ check_39f63e2f1184_39.verbs, e.measure v check_39f63e2f1184_39.subject = .yes) ∧
    review check_39f63e2f1184_39 {e with outcome := f} = ((review check_39f63e2f1184_39 e).1, f check_39f63e2f1184_39.subject) :=
  ⟨recorded_iff check_39f63e2f1184_39 e, outcome_independent check_39f63e2f1184_39 e f⟩
example : tests check_39f63e2f1184_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第三十七条（节选）　本市实行生活垃圾跨区域处理补偿制度。
工作措施与目标分列核对
-/
def check_f7489d76a3d3_37 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾跨区域处理补偿制度"⟩
theorem rule_f7489d76a3d3_37 (e : Evidence) (f : String → Fact) :
    ((review check_f7489d76a3d3_37 e).1 = .recorded ↔
      check_f7489d76a3d3_37.verbs ≠ [] ∧ e.scope check_f7489d76a3d3_37.context = .yes ∧
      e.sameSubject check_f7489d76a3d3_37.subject = .yes ∧
      ∀ v ∈ check_f7489d76a3d3_37.verbs, e.measure v check_f7489d76a3d3_37.subject = .yes) ∧
    review check_f7489d76a3d3_37 {e with outcome := f} = ((review check_f7489d76a3d3_37 e).1, f check_f7489d76a3d3_37.subject) :=
  ⟨recorded_iff check_f7489d76a3d3_37 e, outcome_independent check_f7489d76a3d3_37 e f⟩
example : tests check_f7489d76a3d3_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
