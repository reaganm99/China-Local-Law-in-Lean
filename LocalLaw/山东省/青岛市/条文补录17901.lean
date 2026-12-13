import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第五条（节选）　积极推进胶东经济圈一体化发展，与相关市协同推进优化营商环境工作，推动建立统一的市场准入和监管规则，构建要素自由流动的统一开放市场。
制度和政策行动的记录与成效分核
-/
def check_b9ee649dd88f_5 : Rule :=
  ⟨"积极", ["推进"], "胶东经济圈一体化发展，与相关市协同推进优化营商环境工作，推动建立统一的市场准入和监管规则，构建要素自由流动的统一开放市场"⟩
theorem rule_b9ee649dd88f_5 (e : Evidence) (f : String → Fact) :
    ((review check_b9ee649dd88f_5 e).1 = .recorded ↔
      check_b9ee649dd88f_5.verbs ≠ [] ∧ e.scope check_b9ee649dd88f_5.context = .yes ∧
      e.sameSubject check_b9ee649dd88f_5.subject = .yes ∧
      ∀ v ∈ check_b9ee649dd88f_5.verbs, e.measure v check_b9ee649dd88f_5.subject = .yes) ∧
    review check_b9ee649dd88f_5 {e with outcome := f} = ((review check_b9ee649dd88f_5 e).1, f check_b9ee649dd88f_5.subject) :=
  ⟨recorded_iff check_b9ee649dd88f_5 e, outcome_independent check_b9ee649dd88f_5 e f⟩
example : tests check_b9ee649dd88f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十七条（节选）　公有房产出租，实行租金制，住宅房屋按使用面积计租，非住宅房屋按建筑面积计租。
制度和政策行动的记录与成效分核
-/
def check_4b8f453a6c21_17 : Rule :=
  ⟨"公有房产出租，", ["实行"], "租金制，住宅房屋按使用面积计租，非住宅房屋按建筑面积计租"⟩
theorem rule_4b8f453a6c21_17 (e : Evidence) (f : String → Fact) :
    ((review check_4b8f453a6c21_17 e).1 = .recorded ↔
      check_4b8f453a6c21_17.verbs ≠ [] ∧ e.scope check_4b8f453a6c21_17.context = .yes ∧
      e.sameSubject check_4b8f453a6c21_17.subject = .yes ∧
      ∀ v ∈ check_4b8f453a6c21_17.verbs, e.measure v check_4b8f453a6c21_17.subject = .yes) ∧
    review check_4b8f453a6c21_17 {e with outcome := f} = ((review check_4b8f453a6c21_17 e).1, f check_4b8f453a6c21_17.subject) :=
  ⟨recorded_iff check_4b8f453a6c21_17 e, outcome_independent check_4b8f453a6c21_17 e f⟩
example : tests check_4b8f453a6c21_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第五条（节选）　推行家禽家畜的舍饲圈养或者定点放养，鼓励、扶持规模化、标准化饲养动物。
制度和政策行动的记录与成效分核
-/
def check_628777519e11_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "家禽家畜的舍饲圈养或者定点放养，鼓励、扶持规模化、标准化饲养动物"⟩
theorem rule_628777519e11_5 (e : Evidence) (f : String → Fact) :
    ((review check_628777519e11_5 e).1 = .recorded ↔
      check_628777519e11_5.verbs ≠ [] ∧ e.scope check_628777519e11_5.context = .yes ∧
      e.sameSubject check_628777519e11_5.subject = .yes ∧
      ∀ v ∈ check_628777519e11_5.verbs, e.measure v check_628777519e11_5.subject = .yes) ∧
    review check_628777519e11_5 {e with outcome := f} = ((review check_628777519e11_5 e).1, f check_628777519e11_5.subject) :=
  ⟨recorded_iff check_628777519e11_5 e, outcome_independent check_628777519e11_5 e f⟩
example : tests check_628777519e11_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十八条（节选）　浮山森林公园实行林长制，设立市、区、街道、社区四级林长，落实森林资源保护发展责任。
制度和政策行动的记录与成效分核
-/
def check_a10912f5ae98_18 : Rule :=
  ⟨"浮山森林公园", ["实行"], "林长制，设立市、区、街道、社区四级林长，落实森林资源保护发展责任"⟩
theorem rule_a10912f5ae98_18 (e : Evidence) (f : String → Fact) :
    ((review check_a10912f5ae98_18 e).1 = .recorded ↔
      check_a10912f5ae98_18.verbs ≠ [] ∧ e.scope check_a10912f5ae98_18.context = .yes ∧
      e.sameSubject check_a10912f5ae98_18.subject = .yes ∧
      ∀ v ∈ check_a10912f5ae98_18.verbs, e.measure v check_a10912f5ae98_18.subject = .yes) ∧
    review check_a10912f5ae98_18 {e with outcome := f} = ((review check_a10912f5ae98_18 e).1, f check_a10912f5ae98_18.subject) :=
  ⟨recorded_iff check_a10912f5ae98_18 e, outcome_independent check_a10912f5ae98_18 e f⟩
example : tests check_a10912f5ae98_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第七条（节选）　本市会同胶东经济圈其他设区的市，加强海洋牧场及相关产业基础研究、技术创新，引进和培养高层次科研团队和人才，合力打造高能级海洋牧场科创平台，联合推动海洋牧场科技成果转化，提升海洋牧场及相关产业创新能力。
制度和政策行动的记录与成效分核
-/
def check_639bd327ba7c_7 : Rule :=
  ⟨"本市会同胶东经济圈其他设区的市，", ["加强"], "海洋牧场及相关产业基础研究、技术创新，引进和培养高层次科研团队和人才，合力打造高能级海洋牧场科创平台，联合推动海洋牧场科技成果转化，提升海洋牧场及相关产业创新能力"⟩
theorem rule_639bd327ba7c_7 (e : Evidence) (f : String → Fact) :
    ((review check_639bd327ba7c_7 e).1 = .recorded ↔
      check_639bd327ba7c_7.verbs ≠ [] ∧ e.scope check_639bd327ba7c_7.context = .yes ∧
      e.sameSubject check_639bd327ba7c_7.subject = .yes ∧
      ∀ v ∈ check_639bd327ba7c_7.verbs, e.measure v check_639bd327ba7c_7.subject = .yes) ∧
    review check_639bd327ba7c_7 {e with outcome := f} = ((review check_639bd327ba7c_7 e).1, f check_639bd327ba7c_7.subject) :=
  ⟨recorded_iff check_639bd327ba7c_7 e, outcome_independent check_639bd327ba7c_7 e f⟩
example : tests check_639bd327ba7c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
