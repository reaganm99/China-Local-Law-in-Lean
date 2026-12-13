import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十八条（节选）　本市支持科技企业利用多层次资本市场直接融资，促进科技企业改制上市、挂牌交易，鼓励符合条件的上市科技企业通过增发股份、定向收购等方式扩大资本规模，支持科技企业利用债务融资工具进行科技成果转化的项目融资。
工作措施与目标分列核对
-/
def check_6fa23c517bf7_38 : Rule :=
  ⟨"本市", ["支持"], "科技企业利用多层次资本市场直接融资，促进科技企业改制上市、挂牌交易，鼓励符合条件的上市科技企业通过增发股份、定向收购等方式扩大资本规模，支持科技企业利用债务融资工具进行科技成果转化的项目融资"⟩
theorem rule_6fa23c517bf7_38 (e : Evidence) (f : String → Fact) :
    ((review check_6fa23c517bf7_38 e).1 = .recorded ↔
      check_6fa23c517bf7_38.verbs ≠ [] ∧ e.scope check_6fa23c517bf7_38.context = .yes ∧
      e.sameSubject check_6fa23c517bf7_38.subject = .yes ∧
      ∀ v ∈ check_6fa23c517bf7_38.verbs, e.measure v check_6fa23c517bf7_38.subject = .yes) ∧
    review check_6fa23c517bf7_38 {e with outcome := f} = ((review check_6fa23c517bf7_38 e).1, f check_6fa23c517bf7_38.subject) :=
  ⟨recorded_iff check_6fa23c517bf7_38 e, outcome_independent check_6fa23c517bf7_38 e f⟩
example : tests check_6fa23c517bf7_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第十七条（节选）　本市发挥农业科研单位、高等院校、农民专业合作社和其他企业事业单位、社会组织、个人等社会力量在农业技术推广中的作用，引导其参与农业技术推广服务。
工作措施与目标分列核对
-/
def check_dbe5e9489fa4_17 : Rule :=
  ⟨"本市", ["发挥"], "农业科研单位、高等院校、农民专业合作社和其他企业事业单位、社会组织、个人等社会力量在农业技术推广中的作用，引导其参与农业技术推广服务"⟩
theorem rule_dbe5e9489fa4_17 (e : Evidence) (f : String → Fact) :
    ((review check_dbe5e9489fa4_17 e).1 = .recorded ↔
      check_dbe5e9489fa4_17.verbs ≠ [] ∧ e.scope check_dbe5e9489fa4_17.context = .yes ∧
      e.sameSubject check_dbe5e9489fa4_17.subject = .yes ∧
      ∀ v ∈ check_dbe5e9489fa4_17.verbs, e.measure v check_dbe5e9489fa4_17.subject = .yes) ∧
    review check_dbe5e9489fa4_17 {e with outcome := f} = ((review check_dbe5e9489fa4_17 e).1, f check_dbe5e9489fa4_17.subject) :=
  ⟨recorded_iff check_dbe5e9489fa4_17 e, outcome_independent check_dbe5e9489fa4_17 e f⟩
example : tests check_dbe5e9489fa4_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十九条（节选）　本市完善综合交通运输体系，构建快速交通网络，加强交通干线与重要旅游景区衔接，提升通行服务保障能力。
工作措施与目标分列核对
-/
def check_5945dc7423fb_29 : Rule :=
  ⟨"本市", ["完善"], "综合交通运输体系，构建快速交通网络，加强交通干线与重要旅游景区衔接，提升通行服务保障能力"⟩
theorem rule_5945dc7423fb_29 (e : Evidence) (f : String → Fact) :
    ((review check_5945dc7423fb_29 e).1 = .recorded ↔
      check_5945dc7423fb_29.verbs ≠ [] ∧ e.scope check_5945dc7423fb_29.context = .yes ∧
      e.sameSubject check_5945dc7423fb_29.subject = .yes ∧
      ∀ v ∈ check_5945dc7423fb_29.verbs, e.measure v check_5945dc7423fb_29.subject = .yes) ∧
    review check_5945dc7423fb_29 {e with outcome := f} = ((review check_5945dc7423fb_29 e).1, f check_5945dc7423fb_29.subject) :=
  ⟨recorded_iff check_5945dc7423fb_29 e, outcome_independent check_5945dc7423fb_29 e f⟩
example : tests check_5945dc7423fb_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第三十三条（节选）　本市实行物业管理联席会议制度。
工作措施与目标分列核对
-/
def check_d020bc3e5b24_33 : Rule :=
  ⟨"本市", ["实行"], "物业管理联席会议制度"⟩
theorem rule_d020bc3e5b24_33 (e : Evidence) (f : String → Fact) :
    ((review check_d020bc3e5b24_33 e).1 = .recorded ↔
      check_d020bc3e5b24_33.verbs ≠ [] ∧ e.scope check_d020bc3e5b24_33.context = .yes ∧
      e.sameSubject check_d020bc3e5b24_33.subject = .yes ∧
      ∀ v ∈ check_d020bc3e5b24_33.verbs, e.measure v check_d020bc3e5b24_33.subject = .yes) ∧
    review check_d020bc3e5b24_33 {e with outcome := f} = ((review check_d020bc3e5b24_33 e).1, f check_d020bc3e5b24_33.subject) :=
  ⟨recorded_iff check_d020bc3e5b24_33 e, outcome_independent check_d020bc3e5b24_33 e f⟩
example : tests check_d020bc3e5b24_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七十五条（节选）　本市实行食品安全重大事项督促落实机制，推动落实食品安全的决策部署和重点任务，协调解决跨部门跨区域重大食品安全问题。
工作措施与目标分列核对
-/
def check_19272fb95564_75 : Rule :=
  ⟨"本市", ["实行"], "食品安全重大事项督促落实机制，推动落实食品安全的决策部署和重点任务，协调解决跨部门跨区域重大食品安全问题"⟩
theorem rule_19272fb95564_75 (e : Evidence) (f : String → Fact) :
    ((review check_19272fb95564_75 e).1 = .recorded ↔
      check_19272fb95564_75.verbs ≠ [] ∧ e.scope check_19272fb95564_75.context = .yes ∧
      e.sameSubject check_19272fb95564_75.subject = .yes ∧
      ∀ v ∈ check_19272fb95564_75.verbs, e.measure v check_19272fb95564_75.subject = .yes) ∧
    review check_19272fb95564_75 {e with outcome := f} = ((review check_19272fb95564_75 e).1, f check_19272fb95564_75.subject) :=
  ⟨recorded_iff check_19272fb95564_75 e, outcome_independent check_19272fb95564_75 e f⟩
example : tests check_19272fb95564_75 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
