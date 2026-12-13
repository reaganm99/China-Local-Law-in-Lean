import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_37b178b023ed_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_37b178b023ed_3 (e : Evidence) (f : String → Fact) :
    ((review check_37b178b023ed_3 e).1 = .recorded ↔
      check_37b178b023ed_3.verbs ≠ [] ∧ e.scope check_37b178b023ed_3.context = .yes ∧
      e.sameSubject check_37b178b023ed_3.subject = .yes ∧
      ∀ v ∈ check_37b178b023ed_3.verbs, e.measure v check_37b178b023ed_3.subject = .yes) ∧
    review check_37b178b023ed_3 {e with outcome := f} = ((review check_37b178b023ed_3 e).1, f check_37b178b023ed_3.subject) :=
  ⟨recorded_iff check_37b178b023ed_3 e, outcome_independent check_37b178b023ed_3 e f⟩
example : tests check_37b178b023ed_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第三条（节选）　城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督的原则，实行科学化、精细化、智能化、市场化管理。
地方治理明确措施的记录
-/
def check_c4f271ab3711_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督的原则，", ["实行"], "科学化、精细化、智能化、市场化管理"⟩
theorem rule_c4f271ab3711_3 (e : Evidence) (f : String → Fact) :
    ((review check_c4f271ab3711_3 e).1 = .recorded ↔
      check_c4f271ab3711_3.verbs ≠ [] ∧ e.scope check_c4f271ab3711_3.context = .yes ∧
      e.sameSubject check_c4f271ab3711_3.subject = .yes ∧
      ∀ v ∈ check_c4f271ab3711_3.verbs, e.measure v check_c4f271ab3711_3.subject = .yes) ∧
    review check_c4f271ab3711_3 {e with outcome := f} = ((review check_c4f271ab3711_3 e).1, f check_c4f271ab3711_3.subject) :=
  ⟨recorded_iff check_c4f271ab3711_3 e, outcome_independent check_c4f271ab3711_3 e f⟩
example : tests check_c4f271ab3711_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第三条（节选）　建筑安全生产坚持安全第一、预防为主的方针，实行企业负责、行业管理、国家监察、群众监督和劳动者遵章守纪的安全生产管理体制，建立健全安全生产责任制度和群防群治制度。
方针原则的适用记录
-/
def check_163982b22200_3 : Rule :=
  ⟨"建筑安全生产", ["坚持"], "安全第一、预防为主的方针"⟩
theorem rule_163982b22200_3 (e : Evidence) (f : String → Fact) :
    ((review check_163982b22200_3 e).1 = .recorded ↔
      check_163982b22200_3.verbs ≠ [] ∧ e.scope check_163982b22200_3.context = .yes ∧
      e.sameSubject check_163982b22200_3.subject = .yes ∧
      ∀ v ∈ check_163982b22200_3.verbs, e.measure v check_163982b22200_3.subject = .yes) ∧
    review check_163982b22200_3 {e with outcome := f} = ((review check_163982b22200_3 e).1, f check_163982b22200_3.subject) :=
  ⟨recorded_iff check_163982b22200_3 e, outcome_independent check_163982b22200_3 e f⟩
example : tests check_163982b22200_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织按照有关规定可以通过报纸、刊物、图书、音像制品、电子出版物、电台、电视台、互联网、新媒体平台等渠道，采取刊印、陈列、展览、宣读、播放、网络传播等方式向社会公布档案。
地方治理明确措施的记录
-/
def check_ce4ce292a7cb_22 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织按照有关规定可以通过报纸、刊物、图书、音像制品、电子出版物、电台、电视台、互联网、新媒体平台等渠道，", ["采取"], "刊印、陈列、展览、宣读、播放、网络传播等方式向社会公布档案"⟩
theorem rule_ce4ce292a7cb_22 (e : Evidence) (f : String → Fact) :
    ((review check_ce4ce292a7cb_22 e).1 = .recorded ↔
      check_ce4ce292a7cb_22.verbs ≠ [] ∧ e.scope check_ce4ce292a7cb_22.context = .yes ∧
      e.sameSubject check_ce4ce292a7cb_22.subject = .yes ∧
      ∀ v ∈ check_ce4ce292a7cb_22.verbs, e.measure v check_ce4ce292a7cb_22.subject = .yes) ∧
    review check_ce4ce292a7cb_22 {e with outcome := f} = ((review check_ce4ce292a7cb_22 e).1, f check_ce4ce292a7cb_22.subject) :=
  ⟨recorded_iff check_ce4ce292a7cb_22 e, outcome_independent check_ce4ce292a7cb_22 e f⟩
example : tests check_ce4ce292a7cb_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
