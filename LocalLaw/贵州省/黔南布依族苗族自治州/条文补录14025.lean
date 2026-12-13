import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十九条（节选）　鼓励林权所有者通过入股、合作等方式保护和利用天然林。
工作措施与目标分列核对
-/
def check_10e42e71b973_19 : Rule :=
  ⟨"", ["鼓励"], "林权所有者通过入股、合作等方式保护和利用天然林"⟩
theorem rule_10e42e71b973_19 (e : Evidence) (f : String → Fact) :
    ((review check_10e42e71b973_19 e).1 = .recorded ↔
      check_10e42e71b973_19.verbs ≠ [] ∧ e.scope check_10e42e71b973_19.context = .yes ∧
      e.sameSubject check_10e42e71b973_19.subject = .yes ∧
      ∀ v ∈ check_10e42e71b973_19.verbs, e.measure v check_10e42e71b973_19.subject = .yes) ∧
    review check_10e42e71b973_19 {e with outcome := f} = ((review check_10e42e71b973_19 e).1, f check_10e42e71b973_19.subject) :=
  ⟨recorded_iff check_10e42e71b973_19 e, outcome_independent check_10e42e71b973_19 e f⟩
example : tests check_10e42e71b973_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十六条（节选）　支持和鼓励社会投资、个人捐资兴建幼儿园，并落实国家、省、州有关优惠政策。
两项措施逐项核对
-/
def check_25a9e8f2d5c8_26 : Rule :=
  ⟨"", ["支持", "鼓励"], "社会投资、个人捐资兴建幼儿园，并落实国家、省、州有关优惠政策"⟩
theorem rule_25a9e8f2d5c8_26 (e : Evidence) (f : String → Fact) :
    ((review check_25a9e8f2d5c8_26 e).1 = .recorded ↔
      check_25a9e8f2d5c8_26.verbs ≠ [] ∧ e.scope check_25a9e8f2d5c8_26.context = .yes ∧
      e.sameSubject check_25a9e8f2d5c8_26.subject = .yes ∧
      ∀ v ∈ check_25a9e8f2d5c8_26.verbs, e.measure v check_25a9e8f2d5c8_26.subject = .yes) ∧
    review check_25a9e8f2d5c8_26 {e with outcome := f} = ((review check_25a9e8f2d5c8_26 e).1, f check_25a9e8f2d5c8_26.subject) :=
  ⟨recorded_iff check_25a9e8f2d5c8_26 e, outcome_independent check_25a9e8f2d5c8_26 e f⟩
example : tests check_25a9e8f2d5c8_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第十四条（节选）　鼓励水书文化代表性项目的代表性传承人、水书先生带徒传授和开展水族传统习俗展示活动。
工作措施与目标分列核对
-/
def check_73beec086c2f_14 : Rule :=
  ⟨"", ["鼓励"], "水书文化代表性项目的代表性传承人、水书先生带徒传授和开展水族传统习俗展示活动"⟩
theorem rule_73beec086c2f_14 (e : Evidence) (f : String → Fact) :
    ((review check_73beec086c2f_14 e).1 = .recorded ↔
      check_73beec086c2f_14.verbs ≠ [] ∧ e.scope check_73beec086c2f_14.context = .yes ∧
      e.sameSubject check_73beec086c2f_14.subject = .yes ∧
      ∀ v ∈ check_73beec086c2f_14.verbs, e.measure v check_73beec086c2f_14.subject = .yes) ∧
    review check_73beec086c2f_14 {e with outcome := f} = ((review check_73beec086c2f_14 e).1, f check_73beec086c2f_14.subject) :=
  ⟨recorded_iff check_73beec086c2f_14 e, outcome_independent check_73beec086c2f_14 e f⟩
example : tests check_73beec086c2f_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第二十一条（节选）　鼓励运用现代科学技术方法，开展水书文化普查、搜集、整理、编纂、翻译、研究、出版等工作，促进水书文化的保护、传承和利用。
工作措施与目标分列核对
-/
def check_73beec086c2f_21 : Rule :=
  ⟨"", ["鼓励"], "运用现代科学技术方法，开展水书文化普查、搜集、整理、编纂、翻译、研究、出版等工作，促进水书文化的保护、传承和利用"⟩
theorem rule_73beec086c2f_21 (e : Evidence) (f : String → Fact) :
    ((review check_73beec086c2f_21 e).1 = .recorded ↔
      check_73beec086c2f_21.verbs ≠ [] ∧ e.scope check_73beec086c2f_21.context = .yes ∧
      e.sameSubject check_73beec086c2f_21.subject = .yes ∧
      ∀ v ∈ check_73beec086c2f_21.verbs, e.measure v check_73beec086c2f_21.subject = .yes) ∧
    review check_73beec086c2f_21 {e with outcome := f} = ((review check_73beec086c2f_21 e).1, f check_73beec086c2f_21.subject) :=
  ⟨recorded_iff check_73beec086c2f_21 e, outcome_independent check_73beec086c2f_21 e f⟩
example : tests check_73beec086c2f_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第二十四条（节选）　鼓励公民、法人和其他组织投资、捐资参与水书文化的合理开发利用。
工作措施与目标分列核对
-/
def check_73beec086c2f_24 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织投资、捐资参与水书文化的合理开发利用"⟩
theorem rule_73beec086c2f_24 (e : Evidence) (f : String → Fact) :
    ((review check_73beec086c2f_24 e).1 = .recorded ↔
      check_73beec086c2f_24.verbs ≠ [] ∧ e.scope check_73beec086c2f_24.context = .yes ∧
      e.sameSubject check_73beec086c2f_24.subject = .yes ∧
      ∀ v ∈ check_73beec086c2f_24.verbs, e.measure v check_73beec086c2f_24.subject = .yes) ∧
    review check_73beec086c2f_24 {e with outcome := f} = ((review check_73beec086c2f_24 e).1, f check_73beec086c2f_24.subject) :=
  ⟨recorded_iff check_73beec086c2f_24 e, outcome_independent check_73beec086c2f_24 e f⟩
example : tests check_73beec086c2f_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
