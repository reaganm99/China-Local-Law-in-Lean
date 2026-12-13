import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十六条（节选）　鼓励创作、出版、发行、制作、展出、演出、播放适合未成年人特点，有利于未成年人身心健康的图书、报刊、音像制品、电子出版物、动漫、电影、广播电视节目、舞台艺术作品等精神文化产品。
工作措施与目标分列核对
-/
def check_fdb00678f43a_26 : Rule :=
  ⟨"", ["鼓励"], "创作、出版、发行、制作、展出、演出、播放适合未成年人特点，有利于未成年人身心健康的图书、报刊、音像制品、电子出版物、动漫、电影、广播电视节目、舞台艺术作品等精神文化产品"⟩
theorem rule_fdb00678f43a_26 (e : Evidence) (f : String → Fact) :
    ((review check_fdb00678f43a_26 e).1 = .recorded ↔
      check_fdb00678f43a_26.verbs ≠ [] ∧ e.scope check_fdb00678f43a_26.context = .yes ∧
      e.sameSubject check_fdb00678f43a_26.subject = .yes ∧
      ∀ v ∈ check_fdb00678f43a_26.verbs, e.measure v check_fdb00678f43a_26.subject = .yes) ∧
    review check_fdb00678f43a_26 {e with outcome := f} = ((review check_fdb00678f43a_26 e).1, f check_fdb00678f43a_26.subject) :=
  ⟨recorded_iff check_fdb00678f43a_26 e, outcome_independent check_fdb00678f43a_26 e f⟩
example : tests check_fdb00678f43a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第四十九条（节选）　鼓励依法建立矛盾纠纷预防化解相关基金会。
工作措施与目标分列核对
-/
def check_2b4ffb3c0643_49 : Rule :=
  ⟨"", ["鼓励"], "依法建立矛盾纠纷预防化解相关基金会"⟩
theorem rule_2b4ffb3c0643_49 (e : Evidence) (f : String → Fact) :
    ((review check_2b4ffb3c0643_49 e).1 = .recorded ↔
      check_2b4ffb3c0643_49.verbs ≠ [] ∧ e.scope check_2b4ffb3c0643_49.context = .yes ∧
      e.sameSubject check_2b4ffb3c0643_49.subject = .yes ∧
      ∀ v ∈ check_2b4ffb3c0643_49.verbs, e.measure v check_2b4ffb3c0643_49.subject = .yes) ∧
    review check_2b4ffb3c0643_49 {e with outcome := f} = ((review check_2b4ffb3c0643_49 e).1, f check_2b4ffb3c0643_49.subject) :=
  ⟨recorded_iff check_2b4ffb3c0643_49 e, outcome_independent check_2b4ffb3c0643_49 e f⟩
example : tests check_2b4ffb3c0643_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第四十七条（节选）　提倡为老年人义诊。
工作措施与目标分列核对
-/
def check_74d5716a033c_47 : Rule :=
  ⟨"", ["提倡"], "为老年人义诊"⟩
theorem rule_74d5716a033c_47 (e : Evidence) (f : String → Fact) :
    ((review check_74d5716a033c_47 e).1 = .recorded ↔
      check_74d5716a033c_47.verbs ≠ [] ∧ e.scope check_74d5716a033c_47.context = .yes ∧
      e.sameSubject check_74d5716a033c_47.subject = .yes ∧
      ∀ v ∈ check_74d5716a033c_47.verbs, e.measure v check_74d5716a033c_47.subject = .yes) ∧
    review check_74d5716a033c_47 {e with outcome := f} = ((review check_74d5716a033c_47 e).1, f check_74d5716a033c_47.subject) :=
  ⟨recorded_iff check_74d5716a033c_47 e, outcome_independent check_74d5716a033c_47 e f⟩
example : tests check_74d5716a033c_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第七条（节选）　鼓励劳动者参加各种形式的职业培训。
工作措施与目标分列核对
-/
def check_04015588d653_7 : Rule :=
  ⟨"", ["鼓励"], "劳动者参加各种形式的职业培训"⟩
theorem rule_04015588d653_7 (e : Evidence) (f : String → Fact) :
    ((review check_04015588d653_7 e).1 = .recorded ↔
      check_04015588d653_7.verbs ≠ [] ∧ e.scope check_04015588d653_7.context = .yes ∧
      e.sameSubject check_04015588d653_7.subject = .yes ∧
      ∀ v ∈ check_04015588d653_7.verbs, e.measure v check_04015588d653_7.subject = .yes) ∧
    review check_04015588d653_7 {e with outcome := f} = ((review check_04015588d653_7 e).1, f check_04015588d653_7.subject) :=
  ⟨recorded_iff check_04015588d653_7 e, outcome_independent check_04015588d653_7 e f⟩
example : tests check_04015588d653_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
