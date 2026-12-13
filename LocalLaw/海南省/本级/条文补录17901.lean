import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第二条（节选）　加强同省人大代表的联系，是省人大常委会和省人大代表选举单位的重要职责。
制度和政策行动的记录与成效分核
-/
def check_fcd7e591397f_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "同省人大代表的联系，是省人大常委会和省人大代表选举单位的重要职责"⟩
theorem rule_fcd7e591397f_2 (e : Evidence) (f : String → Fact) :
    ((review check_fcd7e591397f_2 e).1 = .recorded ↔
      check_fcd7e591397f_2.verbs ≠ [] ∧ e.scope check_fcd7e591397f_2.context = .yes ∧
      e.sameSubject check_fcd7e591397f_2.subject = .yes ∧
      ∀ v ∈ check_fcd7e591397f_2.verbs, e.measure v check_fcd7e591397f_2.subject = .yes) ∧
    review check_fcd7e591397f_2 {e with outcome := f} = ((review check_fcd7e591397f_2 e).1, f check_fcd7e591397f_2.subject) :=
  ⟨recorded_iff check_fcd7e591397f_2 e, outcome_independent check_fcd7e591397f_2 e f⟩
example : tests check_fcd7e591397f_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第十五条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_03894ebd38e9_15 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员提供便利和服务"⟩
theorem rule_03894ebd38e9_15 (e : Evidence) (f : String → Fact) :
    ((review check_03894ebd38e9_15 e).1 = .recorded ↔
      check_03894ebd38e9_15.verbs ≠ [] ∧ e.scope check_03894ebd38e9_15.context = .yes ∧
      e.sameSubject check_03894ebd38e9_15.subject = .yes ∧
      ∀ v ∈ check_03894ebd38e9_15.verbs, e.measure v check_03894ebd38e9_15.subject = .yes) ∧
    review check_03894ebd38e9_15 {e with outcome := f} = ((review check_03894ebd38e9_15 e).1, f check_03894ebd38e9_15.subject) :=
  ⟨recorded_iff check_03894ebd38e9_15 e, outcome_independent check_03894ebd38e9_15 e f⟩
example : tests check_03894ebd38e9_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第二十九条（节选）　鼓励养老服务机构引进国际高端和行业急需紧缺专业养老服务人才，相关人才按照有关规定享受住房、子女入学、配偶安置、医疗和落户等优惠政策。
制度和政策行动的记录与成效分核
-/
def check_0fd56186d8c8_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "养老服务机构引进国际高端和行业急需紧缺专业养老服务人才，相关人才按照有关规定享受住房、子女入学、配偶安置、医疗和落户等优惠政策"⟩
theorem rule_0fd56186d8c8_29 (e : Evidence) (f : String → Fact) :
    ((review check_0fd56186d8c8_29 e).1 = .recorded ↔
      check_0fd56186d8c8_29.verbs ≠ [] ∧ e.scope check_0fd56186d8c8_29.context = .yes ∧
      e.sameSubject check_0fd56186d8c8_29.subject = .yes ∧
      ∀ v ∈ check_0fd56186d8c8_29.verbs, e.measure v check_0fd56186d8c8_29.subject = .yes) ∧
    review check_0fd56186d8c8_29 {e with outcome := f} = ((review check_0fd56186d8c8_29 e).1, f check_0fd56186d8c8_29.subject) :=
  ⟨recorded_iff check_0fd56186d8c8_29 e, outcome_independent check_0fd56186d8c8_29 e f⟩
example : tests check_0fd56186d8c8_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第八条（节选）　农村供水因地制宜采取城镇管网延伸覆盖、村镇集中或者分散供水等模式，实行政府主导、社会参与，完善农村供水体系。
制度和政策行动的记录与成效分核
-/
def check_f50b929bac03_8 : Rule :=
  ⟨"农村供水因地制宜采取城镇管网延伸覆盖、村镇集中或者分散供水等模式，", ["实行"], "政府主导、社会参与，完善农村供水体系"⟩
theorem rule_f50b929bac03_8 (e : Evidence) (f : String → Fact) :
    ((review check_f50b929bac03_8 e).1 = .recorded ↔
      check_f50b929bac03_8.verbs ≠ [] ∧ e.scope check_f50b929bac03_8.context = .yes ∧
      e.sameSubject check_f50b929bac03_8.subject = .yes ∧
      ∀ v ∈ check_f50b929bac03_8.verbs, e.measure v check_f50b929bac03_8.subject = .yes) ∧
    review check_f50b929bac03_8 {e with outcome := f} = ((review check_f50b929bac03_8 e).1, f check_f50b929bac03_8.subject) :=
  ⟨recorded_iff check_f50b929bac03_8 e, outcome_independent check_f50b929bac03_8 e f⟩
example : tests check_f50b929bac03_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三条（节选）　基本医疗保险基金按照“以收定支、收支基本平衡”的基本原则，实行全省统筹。
制度和政策行动的记录与成效分核
-/
def check_42f4603e0bfc_3 : Rule :=
  ⟨"基本医疗保险基金按照“以收定支、收支基本平衡”的基本原则，", ["实行"], "全省统筹"⟩
theorem rule_42f4603e0bfc_3 (e : Evidence) (f : String → Fact) :
    ((review check_42f4603e0bfc_3 e).1 = .recorded ↔
      check_42f4603e0bfc_3.verbs ≠ [] ∧ e.scope check_42f4603e0bfc_3.context = .yes ∧
      e.sameSubject check_42f4603e0bfc_3.subject = .yes ∧
      ∀ v ∈ check_42f4603e0bfc_3.verbs, e.measure v check_42f4603e0bfc_3.subject = .yes) ∧
    review check_42f4603e0bfc_3 {e with outcome := f} = ((review check_42f4603e0bfc_3 e).1, f check_42f4603e0bfc_3.subject) :=
  ⟨recorded_iff check_42f4603e0bfc_3 e, outcome_independent check_42f4603e0bfc_3 e f⟩
example : tests check_42f4603e0bfc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第十一条（节选）　失业保险实行全省统筹。
制度和政策行动的记录与成效分核
-/
def check_5be887f8ce9a_11 : Rule :=
  ⟨"失业保险", ["实行"], "全省统筹"⟩
theorem rule_5be887f8ce9a_11 (e : Evidence) (f : String → Fact) :
    ((review check_5be887f8ce9a_11 e).1 = .recorded ↔
      check_5be887f8ce9a_11.verbs ≠ [] ∧ e.scope check_5be887f8ce9a_11.context = .yes ∧
      e.sameSubject check_5be887f8ce9a_11.subject = .yes ∧
      ∀ v ∈ check_5be887f8ce9a_11.verbs, e.measure v check_5be887f8ce9a_11.subject = .yes) ∧
    review check_5be887f8ce9a_11 {e with outcome := f} = ((review check_5be887f8ce9a_11 e).1, f check_5be887f8ce9a_11.subject) :=
  ⟨recorded_iff check_5be887f8ce9a_11 e, outcome_independent check_5be887f8ce9a_11 e f⟩
example : tests check_5be887f8ce9a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第三条（节选）　生育保险基金按照“以支定收、收支基本平衡”的原则筹集，实行省级统筹。
制度和政策行动的记录与成效分核
-/
def check_fb8c9920aa3f_3 : Rule :=
  ⟨"生育保险基金按照“以支定收、收支基本平衡”的原则筹集，", ["实行"], "省级统筹"⟩
theorem rule_fb8c9920aa3f_3 (e : Evidence) (f : String → Fact) :
    ((review check_fb8c9920aa3f_3 e).1 = .recorded ↔
      check_fb8c9920aa3f_3.verbs ≠ [] ∧ e.scope check_fb8c9920aa3f_3.context = .yes ∧
      e.sameSubject check_fb8c9920aa3f_3.subject = .yes ∧
      ∀ v ∈ check_fb8c9920aa3f_3.verbs, e.measure v check_fb8c9920aa3f_3.subject = .yes) ∧
    review check_fb8c9920aa3f_3 {e with outcome := f} = ((review check_fb8c9920aa3f_3 e).1, f check_fb8c9920aa3f_3.subject) :=
  ⟨recorded_iff check_fb8c9920aa3f_3 e, outcome_independent check_fb8c9920aa3f_3 e f⟩
example : tests check_fb8c9920aa3f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第二十四条（节选）　生育保险实行医疗机构和零售药店定点管理，依照国家和本省有关规定执行。
制度和政策行动的记录与成效分核
-/
def check_fb8c9920aa3f_24 : Rule :=
  ⟨"生育保险", ["实行"], "医疗机构和零售药店定点管理，依照国家和本省有关规定执行"⟩
theorem rule_fb8c9920aa3f_24 (e : Evidence) (f : String → Fact) :
    ((review check_fb8c9920aa3f_24 e).1 = .recorded ↔
      check_fb8c9920aa3f_24.verbs ≠ [] ∧ e.scope check_fb8c9920aa3f_24.context = .yes ∧
      e.sameSubject check_fb8c9920aa3f_24.subject = .yes ∧
      ∀ v ∈ check_fb8c9920aa3f_24.verbs, e.measure v check_fb8c9920aa3f_24.subject = .yes) ∧
    review check_fb8c9920aa3f_24 {e with outcome := f} = ((review check_fb8c9920aa3f_24 e).1, f check_fb8c9920aa3f_24.subject) :=
  ⟨recorded_iff check_fb8c9920aa3f_24 e, outcome_independent check_fb8c9920aa3f_24 e f⟩
example : tests check_fb8c9920aa3f_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第四条（节选）　人民法院、人民检察院发挥职能作用，配合同级人民政府及其有关部门建立家庭教育工作联动机制，建立健全以案释法工作制度，加强青少年法治宣传教育和法治宣传教育基地建设，研究解决涉及未成年人案件中的家庭教育指导问题，共同做好家庭教育工作。
制度和政策行动的记录与成效分核
-/
def check_99cf8c9b3150_4 : Rule :=
  ⟨"人民法院、人民检察院发挥职能作用，配合同级人民政府及其有关部门", ["建立"], "家庭教育工作联动机制，建立健全以案释法工作制度，加强青少年法治宣传教育和法治宣传教育基地建设，研究解决涉及未成年人案件中的家庭教育指导问题，共同做好家庭教育工作"⟩
theorem rule_99cf8c9b3150_4 (e : Evidence) (f : String → Fact) :
    ((review check_99cf8c9b3150_4 e).1 = .recorded ↔
      check_99cf8c9b3150_4.verbs ≠ [] ∧ e.scope check_99cf8c9b3150_4.context = .yes ∧
      e.sameSubject check_99cf8c9b3150_4.subject = .yes ∧
      ∀ v ∈ check_99cf8c9b3150_4.verbs, e.measure v check_99cf8c9b3150_4.subject = .yes) ∧
    review check_99cf8c9b3150_4 {e with outcome := f} = ((review check_99cf8c9b3150_4 e).1, f check_99cf8c9b3150_4.subject) :=
  ⟨recorded_iff check_99cf8c9b3150_4 e, outcome_independent check_99cf8c9b3150_4 e f⟩
example : tests check_99cf8c9b3150_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第三条（节选）　边防治安管理工作坚持积极预防、依法管理、依靠群众、高效便民、教育与处罚相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_6ac0902661c9_3 : Rule :=
  ⟨"边防治安管理工作", ["坚持"], "积极预防、依法管理、依靠群众、高效便民、教育与处罚相结合的原则"⟩
theorem rule_6ac0902661c9_3 (e : Evidence) (f : String → Fact) :
    ((review check_6ac0902661c9_3 e).1 = .recorded ↔
      check_6ac0902661c9_3.verbs ≠ [] ∧ e.scope check_6ac0902661c9_3.context = .yes ∧
      e.sameSubject check_6ac0902661c9_3.subject = .yes ∧
      ∀ v ∈ check_6ac0902661c9_3.verbs, e.measure v check_6ac0902661c9_3.subject = .yes) ∧
    review check_6ac0902661c9_3 {e with outcome := f} = ((review check_6ac0902661c9_3 e).1, f check_6ac0902661c9_3.subject) :=
  ⟨recorded_iff check_6ac0902661c9_3 e, outcome_independent check_6ac0902661c9_3 e f⟩
example : tests check_6ac0902661c9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十一条（节选）　科协依法开展同国内外民间学术交流和科技合作，扩大同境外科学技术组织、学术团体和科技界人士的友好交往。
制度和政策行动的记录与成效分核
-/
def check_6ad3129aa173_11 : Rule :=
  ⟨"科协依法", ["开展"], "同国内外民间学术交流和科技合作，扩大同境外科学技术组织、学术团体和科技界人士的友好交往"⟩
theorem rule_6ad3129aa173_11 (e : Evidence) (f : String → Fact) :
    ((review check_6ad3129aa173_11 e).1 = .recorded ↔
      check_6ad3129aa173_11.verbs ≠ [] ∧ e.scope check_6ad3129aa173_11.context = .yes ∧
      e.sameSubject check_6ad3129aa173_11.subject = .yes ∧
      ∀ v ∈ check_6ad3129aa173_11.verbs, e.measure v check_6ad3129aa173_11.subject = .yes) ∧
    review check_6ad3129aa173_11 {e with outcome := f} = ((review check_6ad3129aa173_11 e).1, f check_6ad3129aa173_11.subject) :=
  ⟨recorded_iff check_6ad3129aa173_11 e, outcome_independent check_6ad3129aa173_11 e f⟩
example : tests check_6ad3129aa173_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
