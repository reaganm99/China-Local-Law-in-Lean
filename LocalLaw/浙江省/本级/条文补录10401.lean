import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第八条（节选）　自贸试验区推进简政放权、放管结合、优化服务改革，建立精简高效、权责明晰的行政管理体制。
工作措施与目标分列核对
-/
def check_908c937e56f6_8 : Rule :=
  ⟨"自贸试验区", ["推进"], "简政放权、放管结合、优化服务改革，建立精简高效、权责明晰的行政管理体制"⟩
theorem rule_908c937e56f6_8 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_8 e).1 = .recorded ↔
      check_908c937e56f6_8.verbs ≠ [] ∧ e.scope check_908c937e56f6_8.context = .yes ∧
      e.sameSubject check_908c937e56f6_8.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_8.verbs, e.measure v check_908c937e56f6_8.subject = .yes) ∧
    review check_908c937e56f6_8 {e with outcome := f} = ((review check_908c937e56f6_8 e).1, f check_908c937e56f6_8.subject) :=
  ⟨recorded_iff check_908c937e56f6_8 e, outcome_independent check_908c937e56f6_8 e f⟩
example : tests check_908c937e56f6_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第十四条（节选）　自贸试验区建立行政咨询机制，发挥智库作用，为其在制定发展规划、重大项目引进、重要改革措施实施等方面提供决策咨询。
工作措施与目标分列核对
-/
def check_908c937e56f6_14 : Rule :=
  ⟨"自贸试验区", ["建立"], "行政咨询机制，发挥智库作用，为其在制定发展规划、重大项目引进、重要改革措施实施等方面提供决策咨询"⟩
theorem rule_908c937e56f6_14 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_14 e).1 = .recorded ↔
      check_908c937e56f6_14.verbs ≠ [] ∧ e.scope check_908c937e56f6_14.context = .yes ∧
      e.sameSubject check_908c937e56f6_14.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_14.verbs, e.measure v check_908c937e56f6_14.subject = .yes) ∧
    review check_908c937e56f6_14 {e with outcome := f} = ((review check_908c937e56f6_14 e).1, f check_908c937e56f6_14.subject) :=
  ⟨recorded_iff check_908c937e56f6_14 e, outcome_independent check_908c937e56f6_14 e f⟩
example : tests check_908c937e56f6_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第十七条（节选）　自贸试验区实行市场主体便利化退出制度，对符合条件的市场主体实行简易注销程序。
工作措施与目标分列核对
-/
def check_908c937e56f6_17 : Rule :=
  ⟨"自贸试验区", ["实行"], "市场主体便利化退出制度，对符合条件的市场主体实行简易注销程序"⟩
theorem rule_908c937e56f6_17 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_17 e).1 = .recorded ↔
      check_908c937e56f6_17.verbs ≠ [] ∧ e.scope check_908c937e56f6_17.context = .yes ∧
      e.sameSubject check_908c937e56f6_17.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_17.verbs, e.measure v check_908c937e56f6_17.subject = .yes) ∧
    review check_908c937e56f6_17 {e with outcome := f} = ((review check_908c937e56f6_17 e).1, f check_908c937e56f6_17.subject) :=
  ⟨recorded_iff check_908c937e56f6_17 e, outcome_independent check_908c937e56f6_17 e f⟩
example : tests check_908c937e56f6_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十三条（节选）　自贸试验区应当加快推进集装箱智能化作业建设，拓展船舶代理、货物代理、船舶交易等航运服务功能，提升现代航运服务能力。
工作措施与目标分列核对
-/
def check_908c937e56f6_43 : Rule :=
  ⟨"自贸试验区应当", ["加快"], "推进集装箱智能化作业建设，拓展船舶代理、货物代理、船舶交易等航运服务功能，提升现代航运服务能力"⟩
theorem rule_908c937e56f6_43 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_43 e).1 = .recorded ↔
      check_908c937e56f6_43.verbs ≠ [] ∧ e.scope check_908c937e56f6_43.context = .yes ∧
      e.sameSubject check_908c937e56f6_43.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_43.verbs, e.measure v check_908c937e56f6_43.subject = .yes) ∧
    review check_908c937e56f6_43 {e with outcome := f} = ((review check_908c937e56f6_43 e).1, f check_908c937e56f6_43.subject) :=
  ⟨recorded_iff check_908c937e56f6_43 e, outcome_independent check_908c937e56f6_43 e f⟩
example : tests check_908c937e56f6_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十七条（节选）　自贸试验区推进数字经济创新发展，全面拓展数字产业化、产业数字化、数字生活新服务，打造全要素、全产业链、全价值链连接的数字经济发展示范区。
工作措施与目标分列核对
-/
def check_908c937e56f6_47 : Rule :=
  ⟨"自贸试验区", ["推进"], "数字经济创新发展，全面拓展数字产业化、产业数字化、数字生活新服务，打造全要素、全产业链、全价值链连接的数字经济发展示范区"⟩
theorem rule_908c937e56f6_47 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_47 e).1 = .recorded ↔
      check_908c937e56f6_47.verbs ≠ [] ∧ e.scope check_908c937e56f6_47.context = .yes ∧
      e.sameSubject check_908c937e56f6_47.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_47.verbs, e.measure v check_908c937e56f6_47.subject = .yes) ∧
    review check_908c937e56f6_47 {e with outcome := f} = ((review check_908c937e56f6_47 e).1, f check_908c937e56f6_47.subject) :=
  ⟨recorded_iff check_908c937e56f6_47 e, outcome_independent check_908c937e56f6_47 e f⟩
example : tests check_908c937e56f6_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第三十一条（节选）　鼓励知识产权维权援助机构、行业协会等开展专利纠纷的调解工作。
工作措施与目标分列核对
-/
def check_22d3c53fcb99_31 : Rule :=
  ⟨"", ["鼓励"], "知识产权维权援助机构、行业协会等开展专利纠纷的调解工作"⟩
theorem rule_22d3c53fcb99_31 (e : Evidence) (f : String → Fact) :
    ((review check_22d3c53fcb99_31 e).1 = .recorded ↔
      check_22d3c53fcb99_31.verbs ≠ [] ∧ e.scope check_22d3c53fcb99_31.context = .yes ∧
      e.sameSubject check_22d3c53fcb99_31.subject = .yes ∧
      ∀ v ∈ check_22d3c53fcb99_31.verbs, e.measure v check_22d3c53fcb99_31.subject = .yes) ∧
    review check_22d3c53fcb99_31 {e with outcome := f} = ((review check_22d3c53fcb99_31 e).1, f check_22d3c53fcb99_31.subject) :=
  ⟨recorded_iff check_22d3c53fcb99_31 e, outcome_independent check_22d3c53fcb99_31 e f⟩
example : tests check_22d3c53fcb99_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第四十一条（节选）　鼓励专利中介服务组织积极开展国际专利中介服务，支持单位和个人申请国外专利，支持企业通过购买专利或者获得专利许可等方式积极引进国外专利技术。
工作措施与目标分列核对
-/
def check_22d3c53fcb99_41 : Rule :=
  ⟨"", ["鼓励"], "专利中介服务组织积极开展国际专利中介服务，支持单位和个人申请国外专利，支持企业通过购买专利或者获得专利许可等方式积极引进国外专利技术"⟩
theorem rule_22d3c53fcb99_41 (e : Evidence) (f : String → Fact) :
    ((review check_22d3c53fcb99_41 e).1 = .recorded ↔
      check_22d3c53fcb99_41.verbs ≠ [] ∧ e.scope check_22d3c53fcb99_41.context = .yes ∧
      e.sameSubject check_22d3c53fcb99_41.subject = .yes ∧
      ∀ v ∈ check_22d3c53fcb99_41.verbs, e.measure v check_22d3c53fcb99_41.subject = .yes) ∧
    review check_22d3c53fcb99_41 {e with outcome := f} = ((review check_22d3c53fcb99_41 e).1, f check_22d3c53fcb99_41.subject) :=
  ⟨recorded_iff check_22d3c53fcb99_41 e, outcome_independent check_22d3c53fcb99_41 e f⟩
example : tests check_22d3c53fcb99_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第六十条（节选）　鼓励全社会参与创新，宣传促进创新的政策措施和先进典型，支持举办创新大赛、技能竞赛、创新成果和创业项目展示活动。
工作措施与目标分列核对
-/
def check_fd3f4ddfd8a6_60 : Rule :=
  ⟨"", ["鼓励"], "全社会参与创新，宣传促进创新的政策措施和先进典型，支持举办创新大赛、技能竞赛、创新成果和创业项目展示活动"⟩
theorem rule_fd3f4ddfd8a6_60 (e : Evidence) (f : String → Fact) :
    ((review check_fd3f4ddfd8a6_60 e).1 = .recorded ↔
      check_fd3f4ddfd8a6_60.verbs ≠ [] ∧ e.scope check_fd3f4ddfd8a6_60.context = .yes ∧
      e.sameSubject check_fd3f4ddfd8a6_60.subject = .yes ∧
      ∀ v ∈ check_fd3f4ddfd8a6_60.verbs, e.measure v check_fd3f4ddfd8a6_60.subject = .yes) ∧
    review check_fd3f4ddfd8a6_60 {e with outcome := f} = ((review check_fd3f4ddfd8a6_60 e).1, f check_fd3f4ddfd8a6_60.subject) :=
  ⟨recorded_iff check_fd3f4ddfd8a6_60 e, outcome_independent check_fd3f4ddfd8a6_60 e f⟩
example : tests check_fd3f4ddfd8a6_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第十条（节选）　本省推动长三角区域、省际边界区域公共法律服务协同，协调解决区域公共法律服务重大问题，加强区域公共法律服务资源共享，促进公共法律服务区域一体化发展。
工作措施与目标分列核对
-/
def check_27f7e175cdb4_10 : Rule :=
  ⟨"本省", ["推动"], "长三角区域、省际边界区域公共法律服务协同，协调解决区域公共法律服务重大问题，加强区域公共法律服务资源共享，促进公共法律服务区域一体化发展"⟩
theorem rule_27f7e175cdb4_10 (e : Evidence) (f : String → Fact) :
    ((review check_27f7e175cdb4_10 e).1 = .recorded ↔
      check_27f7e175cdb4_10.verbs ≠ [] ∧ e.scope check_27f7e175cdb4_10.context = .yes ∧
      e.sameSubject check_27f7e175cdb4_10.subject = .yes ∧
      ∀ v ∈ check_27f7e175cdb4_10.verbs, e.measure v check_27f7e175cdb4_10.subject = .yes) ∧
    review check_27f7e175cdb4_10 {e with outcome := f} = ((review check_27f7e175cdb4_10 e).1, f check_27f7e175cdb4_10.subject) :=
  ⟨recorded_iff check_27f7e175cdb4_10 e, outcome_independent check_27f7e175cdb4_10 e f⟩
example : tests check_27f7e175cdb4_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第十四条（节选）　鼓励金融机构创新金融产品和服务方式，开展小额信用贷款、联保贷款、农业机械抵押贷款和农业机械融资租赁业务，简化办理手续，支持农民和农业生产经营组织购买先进适用的农业机械。
工作措施与目标分列核对
-/
def check_a49a5e793ab8_14 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新金融产品和服务方式，开展小额信用贷款、联保贷款、农业机械抵押贷款和农业机械融资租赁业务，简化办理手续，支持农民和农业生产经营组织购买先进适用的农业机械"⟩
theorem rule_a49a5e793ab8_14 (e : Evidence) (f : String → Fact) :
    ((review check_a49a5e793ab8_14 e).1 = .recorded ↔
      check_a49a5e793ab8_14.verbs ≠ [] ∧ e.scope check_a49a5e793ab8_14.context = .yes ∧
      e.sameSubject check_a49a5e793ab8_14.subject = .yes ∧
      ∀ v ∈ check_a49a5e793ab8_14.verbs, e.measure v check_a49a5e793ab8_14.subject = .yes) ∧
    review check_a49a5e793ab8_14 {e with outcome := f} = ((review check_a49a5e793ab8_14 e).1, f check_a49a5e793ab8_14.subject) :=
  ⟨recorded_iff check_a49a5e793ab8_14 e, outcome_independent check_a49a5e793ab8_14 e f⟩
example : tests check_a49a5e793ab8_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第六条（节选）　常务委员会推动人大监督与其他主体监督贯通协调，加强监督结果运用，增强监督合力。
工作措施与目标分列核对
-/
def check_7dd7269b174e_6 : Rule :=
  ⟨"常务委员会", ["推动"], "人大监督与其他主体监督贯通协调，加强监督结果运用，增强监督合力"⟩
theorem rule_7dd7269b174e_6 (e : Evidence) (f : String → Fact) :
    ((review check_7dd7269b174e_6 e).1 = .recorded ↔
      check_7dd7269b174e_6.verbs ≠ [] ∧ e.scope check_7dd7269b174e_6.context = .yes ∧
      e.sameSubject check_7dd7269b174e_6.subject = .yes ∧
      ∀ v ∈ check_7dd7269b174e_6.verbs, e.measure v check_7dd7269b174e_6.subject = .yes) ∧
    review check_7dd7269b174e_6 {e with outcome := f} = ((review check_7dd7269b174e_6 e).1, f check_7dd7269b174e_6.subject) :=
  ⟨recorded_iff check_7dd7269b174e_6 e, outcome_independent check_7dd7269b174e_6 e f⟩
example : tests check_7dd7269b174e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第十一条（节选）　本省实施文化研究工程，开展浙江历史文化和当代发展研究，加强以红色根脉为核心的革命文化、浙江精神为主题的社会主义先进文化、宋韵文化等为标识的优秀传统文化研究，形成原创性、标志性文化研究成果。
工作措施与目标分列核对
-/
def check_847150fa57fb_11 : Rule :=
  ⟨"本省", ["实施"], "文化研究工程，开展浙江历史文化和当代发展研究，加强以红色根脉为核心的革命文化、浙江精神为主题的社会主义先进文化、宋韵文化等为标识的优秀传统文化研究，形成原创性、标志性文化研究成果"⟩
theorem rule_847150fa57fb_11 (e : Evidence) (f : String → Fact) :
    ((review check_847150fa57fb_11 e).1 = .recorded ↔
      check_847150fa57fb_11.verbs ≠ [] ∧ e.scope check_847150fa57fb_11.context = .yes ∧
      e.sameSubject check_847150fa57fb_11.subject = .yes ∧
      ∀ v ∈ check_847150fa57fb_11.verbs, e.measure v check_847150fa57fb_11.subject = .yes) ∧
    review check_847150fa57fb_11 {e with outcome := f} = ((review check_847150fa57fb_11 e).1, f check_847150fa57fb_11.subject) :=
  ⟨recorded_iff check_847150fa57fb_11 e, outcome_independent check_847150fa57fb_11 e f⟩
example : tests check_847150fa57fb_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第三条（节选）　国家依法保护集体土地所有者的合法权益，保障承包方的土地承包经营权，维护农村土地承包关系的长期稳定。
工作措施与目标分列核对
-/
def check_368ae3638870_3 : Rule :=
  ⟨"国家", ["依法保护"], "集体土地所有者的合法权益，保障承包方的土地承包经营权，维护农村土地承包关系的长期稳定"⟩
theorem rule_368ae3638870_3 (e : Evidence) (f : String → Fact) :
    ((review check_368ae3638870_3 e).1 = .recorded ↔
      check_368ae3638870_3.verbs ≠ [] ∧ e.scope check_368ae3638870_3.context = .yes ∧
      e.sameSubject check_368ae3638870_3.subject = .yes ∧
      ∀ v ∈ check_368ae3638870_3.verbs, e.measure v check_368ae3638870_3.subject = .yes) ∧
    review check_368ae3638870_3 {e with outcome := f} = ((review check_368ae3638870_3 e).1, f check_368ae3638870_3.subject) :=
  ⟨recorded_iff check_368ae3638870_3 e, outcome_independent check_368ae3638870_3 e f⟩
example : tests check_368ae3638870_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第十七条（节选）　省人民政府及其教育、人力资源社会保障、财政等部门应当定期组织开展普通高等学校、职业学校（含技工学校，下同）毕业生就业状况评估，制定差异化生均经费拨款制度，引导普通高等学校、职业学校根据社会和市场需求状况设置或者调整专业和课程，促进教育与就业相协调。
工作措施与目标分列核对
-/
def check_14fe127ce9b8_17 : Rule :=
  ⟨"省人民政府及其教育、人力资源社会保障、财政等部门应当定期", ["组织"], "开展普通高等学校、职业学校（含技工学校，下同）毕业生就业状况评估，制定差异化生均经费拨款制度，引导普通高等学校、职业学校根据社会和市场需求状况设置或者调整专业和课程，促进教育与就业相协调"⟩
theorem rule_14fe127ce9b8_17 (e : Evidence) (f : String → Fact) :
    ((review check_14fe127ce9b8_17 e).1 = .recorded ↔
      check_14fe127ce9b8_17.verbs ≠ [] ∧ e.scope check_14fe127ce9b8_17.context = .yes ∧
      e.sameSubject check_14fe127ce9b8_17.subject = .yes ∧
      ∀ v ∈ check_14fe127ce9b8_17.verbs, e.measure v check_14fe127ce9b8_17.subject = .yes) ∧
    review check_14fe127ce9b8_17 {e with outcome := f} = ((review check_14fe127ce9b8_17 e).1, f check_14fe127ce9b8_17.subject) :=
  ⟨recorded_iff check_14fe127ce9b8_17 e, outcome_independent check_14fe127ce9b8_17 e f⟩
example : tests check_14fe127ce9b8_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第二十条（节选）　本省推动建立长三角一体化就业创业服务协作机制，加强相关工作联系和信息共享，创新人才交流合作模式，促进人力资源畅通流动。
工作措施与目标分列核对
-/
def check_14fe127ce9b8_20 : Rule :=
  ⟨"本省", ["推动"], "建立长三角一体化就业创业服务协作机制，加强相关工作联系和信息共享，创新人才交流合作模式，促进人力资源畅通流动"⟩
theorem rule_14fe127ce9b8_20 (e : Evidence) (f : String → Fact) :
    ((review check_14fe127ce9b8_20 e).1 = .recorded ↔
      check_14fe127ce9b8_20.verbs ≠ [] ∧ e.scope check_14fe127ce9b8_20.context = .yes ∧
      e.sameSubject check_14fe127ce9b8_20.subject = .yes ∧
      ∀ v ∈ check_14fe127ce9b8_20.verbs, e.measure v check_14fe127ce9b8_20.subject = .yes) ∧
    review check_14fe127ce9b8_20 {e with outcome := f} = ((review check_14fe127ce9b8_20 e).1, f check_14fe127ce9b8_20.subject) :=
  ⟨recorded_iff check_14fe127ce9b8_20 e, outcome_independent check_14fe127ce9b8_20 e f⟩
example : tests check_14fe127ce9b8_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第九条（节选）　县级以上人民政府及其科技、林业等行政主管部门鼓励和支持相关科研、教学、生产单位开展松材线虫病及其防治研究，推广应用先进适用技术。
两项措施逐项核对
-/
def check_8c7969bfd8c5_9 : Rule :=
  ⟨"县级以上人民政府及其科技、林业等行政主管部门", ["鼓励", "支持"], "相关科研、教学、生产单位开展松材线虫病及其防治研究，推广应用先进适用技术"⟩
theorem rule_8c7969bfd8c5_9 (e : Evidence) (f : String → Fact) :
    ((review check_8c7969bfd8c5_9 e).1 = .recorded ↔
      check_8c7969bfd8c5_9.verbs ≠ [] ∧ e.scope check_8c7969bfd8c5_9.context = .yes ∧
      e.sameSubject check_8c7969bfd8c5_9.subject = .yes ∧
      ∀ v ∈ check_8c7969bfd8c5_9.verbs, e.measure v check_8c7969bfd8c5_9.subject = .yes) ∧
    review check_8c7969bfd8c5_9 {e with outcome := f} = ((review check_8c7969bfd8c5_9 e).1, f check_8c7969bfd8c5_9.subject) :=
  ⟨recorded_iff check_8c7969bfd8c5_9 e, outcome_independent check_8c7969bfd8c5_9 e f⟩
example : tests check_8c7969bfd8c5_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第二十四条（节选）　本省实行重要河湖重点保护制度。
工作措施与目标分列核对
-/
def check_0f4c5c2f849f_24 : Rule :=
  ⟨"本省", ["实行"], "重要河湖重点保护制度"⟩
theorem rule_0f4c5c2f849f_24 (e : Evidence) (f : String → Fact) :
    ((review check_0f4c5c2f849f_24 e).1 = .recorded ↔
      check_0f4c5c2f849f_24.verbs ≠ [] ∧ e.scope check_0f4c5c2f849f_24.context = .yes ∧
      e.sameSubject check_0f4c5c2f849f_24.subject = .yes ∧
      ∀ v ∈ check_0f4c5c2f849f_24.verbs, e.measure v check_0f4c5c2f849f_24.subject = .yes) ∧
    review check_0f4c5c2f849f_24 {e with outcome := f} = ((review check_0f4c5c2f849f_24 e).1, f check_0f4c5c2f849f_24.subject) :=
  ⟨recorded_iff check_0f4c5c2f849f_24 e, outcome_independent check_0f4c5c2f849f_24 e f⟩
example : tests check_0f4c5c2f849f_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第七条（节选）　提倡特种设备使用单位办理第三者责任保险。
工作措施与目标分列核对
-/
def check_1b573c856149_7 : Rule :=
  ⟨"", ["提倡"], "特种设备使用单位办理第三者责任保险"⟩
theorem rule_1b573c856149_7 (e : Evidence) (f : String → Fact) :
    ((review check_1b573c856149_7 e).1 = .recorded ↔
      check_1b573c856149_7.verbs ≠ [] ∧ e.scope check_1b573c856149_7.context = .yes ∧
      e.sameSubject check_1b573c856149_7.subject = .yes ∧
      ∀ v ∈ check_1b573c856149_7.verbs, e.measure v check_1b573c856149_7.subject = .yes) ∧
    review check_1b573c856149_7 {e with outcome := f} = ((review check_1b573c856149_7 e).1, f check_1b573c856149_7.subject) :=
  ⟨recorded_iff check_1b573c856149_7 e, outcome_independent check_1b573c856149_7 e f⟩
example : tests check_1b573c856149_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第五十一条（节选）　鼓励有关单位通过共享的方式使用大型科学仪器、设施。
工作措施与目标分列核对
-/
def check_84498656d85e_51 : Rule :=
  ⟨"", ["鼓励"], "有关单位通过共享的方式使用大型科学仪器、设施"⟩
theorem rule_84498656d85e_51 (e : Evidence) (f : String → Fact) :
    ((review check_84498656d85e_51 e).1 = .recorded ↔
      check_84498656d85e_51.verbs ≠ [] ∧ e.scope check_84498656d85e_51.context = .yes ∧
      e.sameSubject check_84498656d85e_51.subject = .yes ∧
      ∀ v ∈ check_84498656d85e_51.verbs, e.measure v check_84498656d85e_51.subject = .yes) ∧
    review check_84498656d85e_51 {e with outcome := f} = ((review check_84498656d85e_51 e).1, f check_84498656d85e_51.subject) :=
  ⟨recorded_iff check_84498656d85e_51 e, outcome_independent check_84498656d85e_51 e f⟩
example : tests check_84498656d85e_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第四十一条（节选）　鼓励重要旧址、遗址、遗迹、代表性建筑、纪念设施或者场所管理单位与国家机关、社会团体、企业事业单位和其他组织建立共建共享机制，为开展爱国主义教育等活动提供便利。
工作措施与目标分列核对
-/
def check_a0a93f3d2fce_41 : Rule :=
  ⟨"", ["鼓励"], "重要旧址、遗址、遗迹、代表性建筑、纪念设施或者场所管理单位与国家机关、社会团体、企业事业单位和其他组织建立共建共享机制，为开展爱国主义教育等活动提供便利"⟩
theorem rule_a0a93f3d2fce_41 (e : Evidence) (f : String → Fact) :
    ((review check_a0a93f3d2fce_41 e).1 = .recorded ↔
      check_a0a93f3d2fce_41.verbs ≠ [] ∧ e.scope check_a0a93f3d2fce_41.context = .yes ∧
      e.sameSubject check_a0a93f3d2fce_41.subject = .yes ∧
      ∀ v ∈ check_a0a93f3d2fce_41.verbs, e.measure v check_a0a93f3d2fce_41.subject = .yes) ∧
    review check_a0a93f3d2fce_41 {e with outcome := f} = ((review check_a0a93f3d2fce_41 e).1, f check_a0a93f3d2fce_41.subject) :=
  ⟨recorded_iff check_a0a93f3d2fce_41 e, outcome_independent check_a0a93f3d2fce_41 e f⟩
example : tests check_a0a93f3d2fce_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第十四条（节选）　本省加强能源产供储销体系建设，推进非化石能源安全可靠有序替代化石能源，优化能源结构，加快构建新型能源体系，推动能源保供稳价、清洁低碳、安全高效。
工作措施与目标分列核对
-/
def check_d7b78ac9e847_14 : Rule :=
  ⟨"本省", ["加强"], "能源产供储销体系建设，推进非化石能源安全可靠有序替代化石能源，优化能源结构，加快构建新型能源体系，推动能源保供稳价、清洁低碳、安全高效"⟩
theorem rule_d7b78ac9e847_14 (e : Evidence) (f : String → Fact) :
    ((review check_d7b78ac9e847_14 e).1 = .recorded ↔
      check_d7b78ac9e847_14.verbs ≠ [] ∧ e.scope check_d7b78ac9e847_14.context = .yes ∧
      e.sameSubject check_d7b78ac9e847_14.subject = .yes ∧
      ∀ v ∈ check_d7b78ac9e847_14.verbs, e.measure v check_d7b78ac9e847_14.subject = .yes) ∧
    review check_d7b78ac9e847_14 {e with outcome := f} = ((review check_d7b78ac9e847_14 e).1, f check_d7b78ac9e847_14.subject) :=
  ⟨recorded_iff check_d7b78ac9e847_14 e, outcome_independent check_d7b78ac9e847_14 e f⟩
example : tests check_d7b78ac9e847_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第二十二条（节选）　本省加快产业结构绿色低碳转型，大力发展战略性新兴产业和现代服务业，鼓励绿色低碳导向的新产业、新业态、新商业模式加快发展，推进传统产业绿色低碳改造升级。
工作措施与目标分列核对
-/
def check_d7b78ac9e847_22 : Rule :=
  ⟨"本省", ["加快"], "产业结构绿色低碳转型，大力发展战略性新兴产业和现代服务业，鼓励绿色低碳导向的新产业、新业态、新商业模式加快发展，推进传统产业绿色低碳改造升级"⟩
theorem rule_d7b78ac9e847_22 (e : Evidence) (f : String → Fact) :
    ((review check_d7b78ac9e847_22 e).1 = .recorded ↔
      check_d7b78ac9e847_22.verbs ≠ [] ∧ e.scope check_d7b78ac9e847_22.context = .yes ∧
      e.sameSubject check_d7b78ac9e847_22.subject = .yes ∧
      ∀ v ∈ check_d7b78ac9e847_22.verbs, e.measure v check_d7b78ac9e847_22.subject = .yes) ∧
    review check_d7b78ac9e847_22 {e with outcome := f} = ((review check_d7b78ac9e847_22 e).1, f check_d7b78ac9e847_22.subject) :=
  ⟨recorded_iff check_d7b78ac9e847_22 e, outcome_independent check_d7b78ac9e847_22 e f⟩
example : tests check_d7b78ac9e847_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第十八条（节选）　鼓励有条件的企业在境外、省外设立高新技术研究开发机构，与境外、省外高等院校、科研机构、企业联合建立研究开发机构，充分运用境外、省外的人才、信息和科研成果等科技资源，提高研究开发能力，并依法给予相应的支持。
工作措施与目标分列核对
-/
def check_1eb9bd6134b5_18 : Rule :=
  ⟨"", ["鼓励"], "有条件的企业在境外、省外设立高新技术研究开发机构，与境外、省外高等院校、科研机构、企业联合建立研究开发机构，充分运用境外、省外的人才、信息和科研成果等科技资源，提高研究开发能力，并依法给予相应的支持"⟩
theorem rule_1eb9bd6134b5_18 (e : Evidence) (f : String → Fact) :
    ((review check_1eb9bd6134b5_18 e).1 = .recorded ↔
      check_1eb9bd6134b5_18.verbs ≠ [] ∧ e.scope check_1eb9bd6134b5_18.context = .yes ∧
      e.sameSubject check_1eb9bd6134b5_18.subject = .yes ∧
      ∀ v ∈ check_1eb9bd6134b5_18.verbs, e.measure v check_1eb9bd6134b5_18.subject = .yes) ∧
    review check_1eb9bd6134b5_18 {e with outcome := f} = ((review check_1eb9bd6134b5_18 e).1, f check_1eb9bd6134b5_18.subject) :=
  ⟨recorded_iff check_1eb9bd6134b5_18 e, outcome_independent check_1eb9bd6134b5_18 e f⟩
example : tests check_1eb9bd6134b5_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
