import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第二十三条（节选）　建立常务委员会基层立法联系点制度。
地方行动与政策成效分开记录
-/
def check_e41234da860d_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "常务委员会基层立法联系点制度"⟩
theorem rule_e41234da860d_23 (e : Evidence) (f : String → Fact) :
    ((review check_e41234da860d_23 e).1 = .recorded ↔
      check_e41234da860d_23.verbs ≠ [] ∧ e.scope check_e41234da860d_23.context = .yes ∧
      e.sameSubject check_e41234da860d_23.subject = .yes ∧
      ∀ v ∈ check_e41234da860d_23.verbs, e.measure v check_e41234da860d_23.subject = .yes) ∧
    review check_e41234da860d_23 {e with outcome := f} = ((review check_e41234da860d_23 e).1, f check_e41234da860d_23.subject) :=
  ⟨recorded_iff check_e41234da860d_23 e, outcome_independent check_e41234da860d_23 e f⟩
example : tests check_e41234da860d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十九条（节选）　推行净菜上市、洁净农副产品进城。
地方行动与政策成效分开记录
-/
def check_3e9bab3be2d2_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "净菜上市、洁净农副产品进城"⟩
theorem rule_3e9bab3be2d2_19 (e : Evidence) (f : String → Fact) :
    ((review check_3e9bab3be2d2_19 e).1 = .recorded ↔
      check_3e9bab3be2d2_19.verbs ≠ [] ∧ e.scope check_3e9bab3be2d2_19.context = .yes ∧
      e.sameSubject check_3e9bab3be2d2_19.subject = .yes ∧
      ∀ v ∈ check_3e9bab3be2d2_19.verbs, e.measure v check_3e9bab3be2d2_19.subject = .yes) ∧
    review check_3e9bab3be2d2_19 {e with outcome := f} = ((review check_3e9bab3be2d2_19 e).1, f check_3e9bab3be2d2_19.subject) :=
  ⟨recorded_iff check_3e9bab3be2d2_19 e, outcome_independent check_3e9bab3be2d2_19 e f⟩
example : tests check_3e9bab3be2d2_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第十一条（节选）　实行饮用水水源保护区制度。
地方行动与政策成效分开记录
-/
def check_52420e97313a_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "饮用水水源保护区制度"⟩
theorem rule_52420e97313a_11 (e : Evidence) (f : String → Fact) :
    ((review check_52420e97313a_11 e).1 = .recorded ↔
      check_52420e97313a_11.verbs ≠ [] ∧ e.scope check_52420e97313a_11.context = .yes ∧
      e.sameSubject check_52420e97313a_11.subject = .yes ∧
      ∀ v ∈ check_52420e97313a_11.verbs, e.measure v check_52420e97313a_11.subject = .yes) ∧
    review check_52420e97313a_11 {e with outcome := f} = ((review check_52420e97313a_11 e).1, f check_52420e97313a_11.subject) :=
  ⟨recorded_iff check_52420e97313a_11 e, outcome_independent check_52420e97313a_11 e f⟩
example : tests check_52420e97313a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
