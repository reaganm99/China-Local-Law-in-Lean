import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第一条（节选）　为了保障和规范省人民代表大会常务委员会(以下简称省人大常委会)依法行使重大事项决定权，保证宪法、法律、法规和全国人民代表大会及其常务委员会决议、决定的遵守和执行，坚持和发展人民代表大会制度
立法目的中相邻的多项目标
-/
def check_5e3c62c7c5ba_1 : Rule :=
  ⟨["保障和规范省人民代表大会常务委员会(以下简称省人大常委会)依法行使重大事项决定权", "保证宪法、法律、法规和全国人民代表大会及其常务委员会决议、决定的遵守和执行", "坚持和发展人民代表大会制度"], none, none⟩
theorem rule_5e3c62c7c5ba_1 (e : Review) :
    linked check_5e3c62c7c5ba_1 e = true ↔ e.sameVersion = true ∧ check_5e3c62c7c5ba_1.goals ≠ [] ∧
      (∀ g ∈ check_5e3c62c7c5ba_1.goals, e.supported g = true) ∧
      (∀ s, check_5e3c62c7c5ba_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5e3c62c7c5ba_1.background = some s → e.identified s = true) :=
  linked_iff check_5e3c62c7c5ba_1 e
set_option maxRecDepth 4096 in
example : tests check_5e3c62c7c5ba_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第一条（节选）　为了加强劳动保护，改善劳动条件，保障劳动者在劳动生产过程中的安全和健康，防止伤亡事故的发生，减少职业危害，维护劳动者的合法权益
立法目的中相邻的多项目标
-/
def check_4c8391f57392_1 : Rule :=
  ⟨["加强劳动保护", "改善劳动条件", "保障劳动者在劳动生产过程中的安全和健康", "防止伤亡事故的发生", "减少职业危害", "维护劳动者的合法权益"], none, none⟩
theorem rule_4c8391f57392_1 (e : Review) :
    linked check_4c8391f57392_1 e = true ↔ e.sameVersion = true ∧ check_4c8391f57392_1.goals ≠ [] ∧
      (∀ g ∈ check_4c8391f57392_1.goals, e.supported g = true) ∧
      (∀ s, check_4c8391f57392_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4c8391f57392_1.background = some s → e.identified s = true) :=
  linked_iff check_4c8391f57392_1 e
set_option maxRecDepth 4096 in
example : tests check_4c8391f57392_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第一条（节选）　防范重大公共卫生风险，保障人民群众生命健康安全，加强生态文明建设
立法目的中相邻的多项目标
-/
def check_ef072dd92fd9_1 : Rule :=
  ⟨["防范重大公共卫生风险", "保障人民群众生命健康安全", "加强生态文明建设"], none, none⟩
theorem rule_ef072dd92fd9_1 (e : Review) :
    linked check_ef072dd92fd9_1 e = true ↔ e.sameVersion = true ∧ check_ef072dd92fd9_1.goals ≠ [] ∧
      (∀ g ∈ check_ef072dd92fd9_1.goals, e.supported g = true) ∧
      (∀ s, check_ef072dd92fd9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ef072dd92fd9_1.background = some s → e.identified s = true) :=
  linked_iff check_ef072dd92fd9_1 e
set_option maxRecDepth 4096 in
example : tests check_ef072dd92fd9_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第一条（节选）　为了加强拥军优属工作，巩固发展军政军民团结
立法目的中相邻的多项目标
-/
def check_95cb8e645411_1 : Rule :=
  ⟨["加强拥军优属工作", "巩固发展军政军民团结"], none, none⟩
theorem rule_95cb8e645411_1 (e : Review) :
    linked check_95cb8e645411_1 e = true ↔ e.sameVersion = true ∧ check_95cb8e645411_1.goals ≠ [] ∧
      (∀ g ∈ check_95cb8e645411_1.goals, e.supported g = true) ∧
      (∀ s, check_95cb8e645411_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_95cb8e645411_1.background = some s → e.identified s = true) :=
  linked_iff check_95cb8e645411_1 e
set_option maxRecDepth 4096 in
example : tests check_95cb8e645411_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第一条（节选）　为了有效防治林业有害生物，保护森林资源，维护生态安全
立法目的中相邻的多项目标
-/
def check_60c97001bf12_1 : Rule :=
  ⟨["有效防治林业有害生物", "保护森林资源", "维护生态安全"], none, none⟩
theorem rule_60c97001bf12_1 (e : Review) :
    linked check_60c97001bf12_1 e = true ↔ e.sameVersion = true ∧ check_60c97001bf12_1.goals ≠ [] ∧
      (∀ g ∈ check_60c97001bf12_1.goals, e.supported g = true) ∧
      (∀ s, check_60c97001bf12_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_60c97001bf12_1.background = some s → e.identified s = true) :=
  linked_iff check_60c97001bf12_1 e
set_option maxRecDepth 4096 in
example : tests check_60c97001bf12_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_5438c35b5889_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_5438c35b5889_1 (e : Review) :
    linked check_5438c35b5889_1 e = true ↔ e.sameVersion = true ∧ check_5438c35b5889_1.goals ≠ [] ∧
      (∀ g ∈ check_5438c35b5889_1.goals, e.supported g = true) ∧
      (∀ s, check_5438c35b5889_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5438c35b5889_1.background = some s → e.identified s = true) :=
  linked_iff check_5438c35b5889_1 e
set_option maxRecDepth 4096 in
example : tests check_5438c35b5889_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第一条（节选）　为了预防、控制和消灭血吸虫病，保护人体健康，促进经济发展和社会进步
立法目的中相邻的多项目标
-/
def check_8719fa7cbd7e_1 : Rule :=
  ⟨["预防、控制和消灭血吸虫病", "保护人体健康", "促进经济发展和社会进步"], none, none⟩
theorem rule_8719fa7cbd7e_1 (e : Review) :
    linked check_8719fa7cbd7e_1 e = true ↔ e.sameVersion = true ∧ check_8719fa7cbd7e_1.goals ≠ [] ∧
      (∀ g ∈ check_8719fa7cbd7e_1.goals, e.supported g = true) ∧
      (∀ s, check_8719fa7cbd7e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8719fa7cbd7e_1.background = some s → e.identified s = true) :=
  linked_iff check_8719fa7cbd7e_1 e
set_option maxRecDepth 4096 in
example : tests check_8719fa7cbd7e_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第一条（节选）　为了加强对预算的审查监督，强化预算约束
立法目的中相邻的多项目标
-/
def check_b59635758246_1 : Rule :=
  ⟨["加强对预算的审查监督", "强化预算约束"], none, none⟩
theorem rule_b59635758246_1 (e : Review) :
    linked check_b59635758246_1 e = true ↔ e.sameVersion = true ∧ check_b59635758246_1.goals ≠ [] ∧
      (∀ g ∈ check_b59635758246_1.goals, e.supported g = true) ∧
      (∀ s, check_b59635758246_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b59635758246_1.background = some s → e.identified s = true) :=
  linked_iff check_b59635758246_1 e
set_option maxRecDepth 4096 in
example : tests check_b59635758246_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
