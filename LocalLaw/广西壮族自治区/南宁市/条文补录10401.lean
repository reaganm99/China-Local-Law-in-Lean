import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第十三条（节选）　支持境内外举办单位、场馆单位和会展服务单位在本市设立机构、举办会展活动、开展项目合作、参与场馆运营，并在通关便利、人才引进、金融服务、人员出入境等方面依法给予支持。
工作措施与目标分列核对
-/
def check_b283db976a91_13 : Rule :=
  ⟨"", ["支持"], "境内外举办单位、场馆单位和会展服务单位在本市设立机构、举办会展活动、开展项目合作、参与场馆运营，并在通关便利、人才引进、金融服务、人员出入境等方面依法给予支持"⟩
theorem rule_b283db976a91_13 (e : Evidence) (f : String → Fact) :
    ((review check_b283db976a91_13 e).1 = .recorded ↔
      check_b283db976a91_13.verbs ≠ [] ∧ e.scope check_b283db976a91_13.context = .yes ∧
      e.sameSubject check_b283db976a91_13.subject = .yes ∧
      ∀ v ∈ check_b283db976a91_13.verbs, e.measure v check_b283db976a91_13.subject = .yes) ∧
    review check_b283db976a91_13 {e with outcome := f} = ((review check_b283db976a91_13 e).1, f check_b283db976a91_13.subject) :=
  ⟨recorded_iff check_b283db976a91_13 e, outcome_independent check_b283db976a91_13 e f⟩
example : tests check_b283db976a91_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第十四条（节选）　鼓励社会资本参与投资会展业，鼓励金融机构拓宽信贷渠道，优化服务方式，为会展业发展提供资金支持。
工作措施与目标分列核对
-/
def check_b283db976a91_14 : Rule :=
  ⟨"", ["鼓励"], "社会资本参与投资会展业，鼓励金融机构拓宽信贷渠道，优化服务方式，为会展业发展提供资金支持"⟩
theorem rule_b283db976a91_14 (e : Evidence) (f : String → Fact) :
    ((review check_b283db976a91_14 e).1 = .recorded ↔
      check_b283db976a91_14.verbs ≠ [] ∧ e.scope check_b283db976a91_14.context = .yes ∧
      e.sameSubject check_b283db976a91_14.subject = .yes ∧
      ∀ v ∈ check_b283db976a91_14.verbs, e.measure v check_b283db976a91_14.subject = .yes) ∧
    review check_b283db976a91_14 {e with outcome := f} = ((review check_b283db976a91_14 e).1, f check_b283db976a91_14.subject) :=
  ⟨recorded_iff check_b283db976a91_14 e, outcome_independent check_b283db976a91_14 e f⟩
example : tests check_b283db976a91_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第十八条（节选）　鼓励绿色会展，推广使用低碳、环保、节能、可循环的材料、产品、设备和技术，支持绿色场馆建设，发展会展业绿色制造、绿色搭建和绿色服务。
工作措施与目标分列核对
-/
def check_b283db976a91_18 : Rule :=
  ⟨"", ["鼓励"], "绿色会展，推广使用低碳、环保、节能、可循环的材料、产品、设备和技术，支持绿色场馆建设，发展会展业绿色制造、绿色搭建和绿色服务"⟩
theorem rule_b283db976a91_18 (e : Evidence) (f : String → Fact) :
    ((review check_b283db976a91_18 e).1 = .recorded ↔
      check_b283db976a91_18.verbs ≠ [] ∧ e.scope check_b283db976a91_18.context = .yes ∧
      e.sameSubject check_b283db976a91_18.subject = .yes ∧
      ∀ v ∈ check_b283db976a91_18.verbs, e.measure v check_b283db976a91_18.subject = .yes) ∧
    review check_b283db976a91_18 {e with outcome := f} = ((review check_b283db976a91_18 e).1, f check_b283db976a91_18.subject) :=
  ⟨recorded_iff check_b283db976a91_18 e, outcome_independent check_b283db976a91_18 e f⟩
example : tests check_b283db976a91_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第九条（节选）　鼓励和支持社会资本投资旅游业，鼓励和支持金融机构开发旅游金融产品，鼓励和支持保险机构开发旅游保险产品，支持符合条件的旅游企业上市融资。
两项措施逐项核对
-/
def check_3a54d505a63c_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会资本投资旅游业，鼓励和支持金融机构开发旅游金融产品，鼓励和支持保险机构开发旅游保险产品，支持符合条件的旅游企业上市融资"⟩
theorem rule_3a54d505a63c_9 (e : Evidence) (f : String → Fact) :
    ((review check_3a54d505a63c_9 e).1 = .recorded ↔
      check_3a54d505a63c_9.verbs ≠ [] ∧ e.scope check_3a54d505a63c_9.context = .yes ∧
      e.sameSubject check_3a54d505a63c_9.subject = .yes ∧
      ∀ v ∈ check_3a54d505a63c_9.verbs, e.measure v check_3a54d505a63c_9.subject = .yes) ∧
    review check_3a54d505a63c_9 {e with outcome := f} = ((review check_3a54d505a63c_9 e).1, f check_3a54d505a63c_9.subject) :=
  ⟨recorded_iff check_3a54d505a63c_9 e, outcome_independent check_3a54d505a63c_9 e f⟩
example : tests check_3a54d505a63c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十条（节选）　本市推动新时代文明实践中心（所、站）、志愿服务站等基层志愿服务平台建设，完善乡村、社区志愿服务供需对接、组织、服务、保障等工作机制。
工作措施与目标分列核对
-/
def check_7f8e15064049_10 : Rule :=
  ⟨"本市", ["推动"], "新时代文明实践中心（所、站）、志愿服务站等基层志愿服务平台建设，完善乡村、社区志愿服务供需对接、组织、服务、保障等工作机制"⟩
theorem rule_7f8e15064049_10 (e : Evidence) (f : String → Fact) :
    ((review check_7f8e15064049_10 e).1 = .recorded ↔
      check_7f8e15064049_10.verbs ≠ [] ∧ e.scope check_7f8e15064049_10.context = .yes ∧
      e.sameSubject check_7f8e15064049_10.subject = .yes ∧
      ∀ v ∈ check_7f8e15064049_10.verbs, e.measure v check_7f8e15064049_10.subject = .yes) ∧
    review check_7f8e15064049_10 {e with outcome := f} = ((review check_7f8e15064049_10 e).1, f check_7f8e15064049_10.subject) :=
  ⟨recorded_iff check_7f8e15064049_10 e, outcome_independent check_7f8e15064049_10 e f⟩
example : tests check_7f8e15064049_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第十八条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_6a263c1c4962_18 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_6a263c1c4962_18 (e : Evidence) (f : String → Fact) :
    ((review check_6a263c1c4962_18 e).1 = .recorded ↔
      check_6a263c1c4962_18.verbs ≠ [] ∧ e.scope check_6a263c1c4962_18.context = .yes ∧
      e.sameSubject check_6a263c1c4962_18.subject = .yes ∧
      ∀ v ∈ check_6a263c1c4962_18.verbs, e.measure v check_6a263c1c4962_18.subject = .yes) ∧
    review check_6a263c1c4962_18 {e with outcome := f} = ((review check_6a263c1c4962_18 e).1, f check_6a263c1c4962_18.subject) :=
  ⟨recorded_iff check_6a263c1c4962_18 e, outcome_independent check_6a263c1c4962_18 e f⟩
example : tests check_6a263c1c4962_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第二十一条（节选）　市人民政府鼓励和支持本市科技企业上市，建立健全企业上市服务机制，支持科技企业纳入自治区、本市企业上市后备库，对科技型企业股份制改造、境内外上市、新三板挂牌、股权交易所挂牌和并购、重组等给予分类分阶段指导和支持，为科技企业登陆多层次资本市场建立健全良好服务生态。
两项措施逐项核对
-/
def check_2148dbf131d9_21 : Rule :=
  ⟨"市人民政府", ["鼓励", "支持"], "本市科技企业上市，建立健全企业上市服务机制，支持科技企业纳入自治区、本市企业上市后备库，对科技型企业股份制改造、境内外上市、新三板挂牌、股权交易所挂牌和并购、重组等给予分类分阶段指导和支持，为科技企业登陆多层次资本市场建立健全良好服务生态"⟩
theorem rule_2148dbf131d9_21 (e : Evidence) (f : String → Fact) :
    ((review check_2148dbf131d9_21 e).1 = .recorded ↔
      check_2148dbf131d9_21.verbs ≠ [] ∧ e.scope check_2148dbf131d9_21.context = .yes ∧
      e.sameSubject check_2148dbf131d9_21.subject = .yes ∧
      ∀ v ∈ check_2148dbf131d9_21.verbs, e.measure v check_2148dbf131d9_21.subject = .yes) ∧
    review check_2148dbf131d9_21 {e with outcome := f} = ((review check_2148dbf131d9_21 e).1, f check_2148dbf131d9_21.subject) :=
  ⟨recorded_iff check_2148dbf131d9_21 e, outcome_independent check_2148dbf131d9_21 e f⟩
example : tests check_2148dbf131d9_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第二十一条（节选）　管理委员会鼓励各类高级人才进入经济技术开发区创业、从业，对在经济技术开发区内工作的高级人才给予科研经费等方面的扶持，并在户口迁移、子女入学、职称评定等方面提供帮助。
工作措施与目标分列核对
-/
def check_be165f0c0486_21 : Rule :=
  ⟨"管理委员会", ["鼓励"], "各类高级人才进入经济技术开发区创业、从业，对在经济技术开发区内工作的高级人才给予科研经费等方面的扶持，并在户口迁移、子女入学、职称评定等方面提供帮助"⟩
theorem rule_be165f0c0486_21 (e : Evidence) (f : String → Fact) :
    ((review check_be165f0c0486_21 e).1 = .recorded ↔
      check_be165f0c0486_21.verbs ≠ [] ∧ e.scope check_be165f0c0486_21.context = .yes ∧
      e.sameSubject check_be165f0c0486_21.subject = .yes ∧
      ∀ v ∈ check_be165f0c0486_21.verbs, e.measure v check_be165f0c0486_21.subject = .yes) ∧
    review check_be165f0c0486_21 {e with outcome := f} = ((review check_be165f0c0486_21 e).1, f check_be165f0c0486_21.subject) :=
  ⟨recorded_iff check_be165f0c0486_21 e, outcome_independent check_be165f0c0486_21 e f⟩
example : tests check_be165f0c0486_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
