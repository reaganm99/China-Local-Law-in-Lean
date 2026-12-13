import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十六条（节选）　政府有关部门和残疾人联合会鼓励支持社会各界建立为残疾人服务的慈善机构、志愿者组织，发展残疾人慈善事业。
专门事项的工作原则与地方行动
-/
def check_bed25dc007e5_46 : Rule :=
  ⟨"政府有关部门和残疾人联合会", ["鼓励"], "支持社会各界建立为残疾人服务的慈善机构、志愿者组织，发展残疾人慈善事业"⟩
theorem rule_bed25dc007e5_46 (e : Evidence) (f : String → Fact) :
    ((review check_bed25dc007e5_46 e).1 = .recorded ↔
      check_bed25dc007e5_46.verbs ≠ [] ∧ e.scope check_bed25dc007e5_46.context = .yes ∧
      e.sameSubject check_bed25dc007e5_46.subject = .yes ∧
      ∀ v ∈ check_bed25dc007e5_46.verbs, e.measure v check_bed25dc007e5_46.subject = .yes) ∧
    review check_bed25dc007e5_46 {e with outcome := f} = ((review check_bed25dc007e5_46 e).1, f check_bed25dc007e5_46.subject) :=
  ⟨recorded_iff check_bed25dc007e5_46 e, outcome_independent check_bed25dc007e5_46 e f⟩
example : tests check_bed25dc007e5_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第四条（节选）　社会治安综合治理贯彻打击和防范并举，重在防范，治标与治本兼顾，重在治本的方针；
专门事项的工作原则与地方行动
-/
def check_ef23a25d815c_4 : Rule :=
  ⟨"社会治安综合治理", ["贯彻"], "打击和防范并举，重在防范，治标与治本兼顾，重在治本的方针"⟩
theorem rule_ef23a25d815c_4 (e : Evidence) (f : String → Fact) :
    ((review check_ef23a25d815c_4 e).1 = .recorded ↔
      check_ef23a25d815c_4.verbs ≠ [] ∧ e.scope check_ef23a25d815c_4.context = .yes ∧
      e.sameSubject check_ef23a25d815c_4.subject = .yes ∧
      ∀ v ∈ check_ef23a25d815c_4.verbs, e.measure v check_ef23a25d815c_4.subject = .yes) ∧
    review check_ef23a25d815c_4 {e with outcome := f} = ((review check_ef23a25d815c_4 e).1, f check_ef23a25d815c_4.subject) :=
  ⟨recorded_iff check_ef23a25d815c_4 e, outcome_independent check_ef23a25d815c_4 e f⟩
example : tests check_ef23a25d815c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
