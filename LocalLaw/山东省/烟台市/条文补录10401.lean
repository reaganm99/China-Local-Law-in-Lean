import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第九条（节选）　倡导文明停车，鼓励开展维护停车秩序志愿服务。
工作措施与目标分列核对
-/
def check_1bd7a1e7e2e0_9 : Rule :=
  ⟨"", ["倡导"], "文明停车，鼓励开展维护停车秩序志愿服务"⟩
theorem rule_1bd7a1e7e2e0_9 (e : Evidence) (f : String → Fact) :
    ((review check_1bd7a1e7e2e0_9 e).1 = .recorded ↔
      check_1bd7a1e7e2e0_9.verbs ≠ [] ∧ e.scope check_1bd7a1e7e2e0_9.context = .yes ∧
      e.sameSubject check_1bd7a1e7e2e0_9.subject = .yes ∧
      ∀ v ∈ check_1bd7a1e7e2e0_9.verbs, e.measure v check_1bd7a1e7e2e0_9.subject = .yes) ∧
    review check_1bd7a1e7e2e0_9 {e with outcome := f} = ((review check_1bd7a1e7e2e0_9 e).1, f check_1bd7a1e7e2e0_9.subject) :=
  ⟨recorded_iff check_1bd7a1e7e2e0_9 e, outcome_independent check_1bd7a1e7e2e0_9 e f⟩
example : tests check_1bd7a1e7e2e0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第十四条（节选）　鼓励在停车供需矛盾突出的区域建设停车楼、机械式立体停车场等集约化停车设施。
工作措施与目标分列核对
-/
def check_1bd7a1e7e2e0_14 : Rule :=
  ⟨"", ["鼓励"], "在停车供需矛盾突出的区域建设停车楼、机械式立体停车场等集约化停车设施"⟩
theorem rule_1bd7a1e7e2e0_14 (e : Evidence) (f : String → Fact) :
    ((review check_1bd7a1e7e2e0_14 e).1 = .recorded ↔
      check_1bd7a1e7e2e0_14.verbs ≠ [] ∧ e.scope check_1bd7a1e7e2e0_14.context = .yes ∧
      e.sameSubject check_1bd7a1e7e2e0_14.subject = .yes ∧
      ∀ v ∈ check_1bd7a1e7e2e0_14.verbs, e.measure v check_1bd7a1e7e2e0_14.subject = .yes) ∧
    review check_1bd7a1e7e2e0_14 {e with outcome := f} = ((review check_1bd7a1e7e2e0_14 e).1, f check_1bd7a1e7e2e0_14.subject) :=
  ⟨recorded_iff check_1bd7a1e7e2e0_14 e, outcome_independent check_1bd7a1e7e2e0_14 e f⟩
example : tests check_1bd7a1e7e2e0_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第二十四条（节选）　支持新建养老机构配建护理型床位，鼓励已建成的养老机构逐步提高护理型床位比例。
工作措施与目标分列核对
-/
def check_bd1639866ec0_24 : Rule :=
  ⟨"", ["支持"], "新建养老机构配建护理型床位，鼓励已建成的养老机构逐步提高护理型床位比例"⟩
theorem rule_bd1639866ec0_24 (e : Evidence) (f : String → Fact) :
    ((review check_bd1639866ec0_24 e).1 = .recorded ↔
      check_bd1639866ec0_24.verbs ≠ [] ∧ e.scope check_bd1639866ec0_24.context = .yes ∧
      e.sameSubject check_bd1639866ec0_24.subject = .yes ∧
      ∀ v ∈ check_bd1639866ec0_24.verbs, e.measure v check_bd1639866ec0_24.subject = .yes) ∧
    review check_bd1639866ec0_24 {e with outcome := f} = ((review check_bd1639866ec0_24 e).1, f check_bd1639866ec0_24.subject) :=
  ⟨recorded_iff check_bd1639866ec0_24 e, outcome_independent check_bd1639866ec0_24 e f⟩
example : tests check_bd1639866ec0_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第八条（节选）　市人民代表大会及其常务委员会加强对制定地方性法规工作的组织协调，发挥在制定地方性法规工作中的主导作用。
工作措施与目标分列核对
-/
def check_77fa3048e858_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对制定地方性法规工作的组织协调，发挥在制定地方性法规工作中的主导作用"⟩
theorem rule_77fa3048e858_8 (e : Evidence) (f : String → Fact) :
    ((review check_77fa3048e858_8 e).1 = .recorded ↔
      check_77fa3048e858_8.verbs ≠ [] ∧ e.scope check_77fa3048e858_8.context = .yes ∧
      e.sameSubject check_77fa3048e858_8.subject = .yes ∧
      ∀ v ∈ check_77fa3048e858_8.verbs, e.measure v check_77fa3048e858_8.subject = .yes) ∧
    review check_77fa3048e858_8 {e with outcome := f} = ((review check_77fa3048e858_8 e).1, f check_77fa3048e858_8.subject) :=
  ⟨recorded_iff check_77fa3048e858_8 e, outcome_independent check_77fa3048e858_8 e f⟩
example : tests check_77fa3048e858_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第七条（节选）　市、县（市、区）人民政府应当推进混合所有制经济发展，支持民营经济组织通过参股、控股等多种形式参与国有企业的改制上市、兼并重组、项目投资。
工作措施与目标分列核对
-/
def check_e5b0635233d0_7 : Rule :=
  ⟨"市、县（市、区）人民政府应当", ["推进"], "混合所有制经济发展，支持民营经济组织通过参股、控股等多种形式参与国有企业的改制上市、兼并重组、项目投资"⟩
theorem rule_e5b0635233d0_7 (e : Evidence) (f : String → Fact) :
    ((review check_e5b0635233d0_7 e).1 = .recorded ↔
      check_e5b0635233d0_7.verbs ≠ [] ∧ e.scope check_e5b0635233d0_7.context = .yes ∧
      e.sameSubject check_e5b0635233d0_7.subject = .yes ∧
      ∀ v ∈ check_e5b0635233d0_7.verbs, e.measure v check_e5b0635233d0_7.subject = .yes) ∧
    review check_e5b0635233d0_7 {e with outcome := f} = ((review check_e5b0635233d0_7 e).1, f check_e5b0635233d0_7.subject) :=
  ⟨recorded_iff check_e5b0635233d0_7 e, outcome_independent check_e5b0635233d0_7 e f⟩
example : tests check_e5b0635233d0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十二条（节选）　市、县（市、区）人民政府应当支持有条件的民营经济组织通过境内外上市、发行债券、股权融资、融资租赁等法律、法规允许的各种方式融资。
工作措施与目标分列核对
-/
def check_e5b0635233d0_12 : Rule :=
  ⟨"市、县（市、区）人民政府应当", ["支持"], "有条件的民营经济组织通过境内外上市、发行债券、股权融资、融资租赁等法律、法规允许的各种方式融资"⟩
theorem rule_e5b0635233d0_12 (e : Evidence) (f : String → Fact) :
    ((review check_e5b0635233d0_12 e).1 = .recorded ↔
      check_e5b0635233d0_12.verbs ≠ [] ∧ e.scope check_e5b0635233d0_12.context = .yes ∧
      e.sameSubject check_e5b0635233d0_12.subject = .yes ∧
      ∀ v ∈ check_e5b0635233d0_12.verbs, e.measure v check_e5b0635233d0_12.subject = .yes) ∧
    review check_e5b0635233d0_12 {e with outcome := f} = ((review check_e5b0635233d0_12 e).1, f check_e5b0635233d0_12.subject) :=
  ⟨recorded_iff check_e5b0635233d0_12 e, outcome_independent check_e5b0635233d0_12 e f⟩
example : tests check_e5b0635233d0_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十九条（节选）　鼓励和引导科学技术研究开发机构、高等学校按照先使用后付费方式，将科技成果许可给中小微企业使用。
两项措施逐项核对
-/
def check_fe5095ff7cc8_19 : Rule :=
  ⟨"", ["鼓励", "引导"], "科学技术研究开发机构、高等学校按照先使用后付费方式，将科技成果许可给中小微企业使用"⟩
theorem rule_fe5095ff7cc8_19 (e : Evidence) (f : String → Fact) :
    ((review check_fe5095ff7cc8_19 e).1 = .recorded ↔
      check_fe5095ff7cc8_19.verbs ≠ [] ∧ e.scope check_fe5095ff7cc8_19.context = .yes ∧
      e.sameSubject check_fe5095ff7cc8_19.subject = .yes ∧
      ∀ v ∈ check_fe5095ff7cc8_19.verbs, e.measure v check_fe5095ff7cc8_19.subject = .yes) ∧
    review check_fe5095ff7cc8_19 {e with outcome := f} = ((review check_fe5095ff7cc8_19 e).1, f check_fe5095ff7cc8_19.subject) :=
  ⟨recorded_iff check_fe5095ff7cc8_19 e, outcome_independent check_fe5095ff7cc8_19 e f⟩
example : tests check_fe5095ff7cc8_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第二十七条（节选）　市人民政府、有条件的区（市）人民政府应当完善企业研发财政补助制度，引导企业建立研发准备金制度，鼓励企业强化原始创新、集成创新和引进消化吸收再创新能力，开展技术合作与交流，增加研究开发和技术创新的投入。
工作措施与目标分列核对
-/
def check_fe5095ff7cc8_27 : Rule :=
  ⟨"市人民政府、有条件的区（市）人民政府应当", ["完善"], "企业研发财政补助制度，引导企业建立研发准备金制度，鼓励企业强化原始创新、集成创新和引进消化吸收再创新能力，开展技术合作与交流，增加研究开发和技术创新的投入"⟩
theorem rule_fe5095ff7cc8_27 (e : Evidence) (f : String → Fact) :
    ((review check_fe5095ff7cc8_27 e).1 = .recorded ↔
      check_fe5095ff7cc8_27.verbs ≠ [] ∧ e.scope check_fe5095ff7cc8_27.context = .yes ∧
      e.sameSubject check_fe5095ff7cc8_27.subject = .yes ∧
      ∀ v ∈ check_fe5095ff7cc8_27.verbs, e.measure v check_fe5095ff7cc8_27.subject = .yes) ∧
    review check_fe5095ff7cc8_27 {e with outcome := f} = ((review check_fe5095ff7cc8_27 e).1, f check_fe5095ff7cc8_27.subject) :=
  ⟨recorded_iff check_fe5095ff7cc8_27 e, outcome_independent check_fe5095ff7cc8_27 e f⟩
example : tests check_fe5095ff7cc8_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十四条（节选）　鼓励银行机构畅通融资渠道，优化业务审批流程，创新推出支持科技创新活动的专属信贷产品，积极开展信用贷款、知识产权质押贷款、股权质押贷款等融资服务。
工作措施与目标分列核对
-/
def check_fe5095ff7cc8_54 : Rule :=
  ⟨"", ["鼓励"], "银行机构畅通融资渠道，优化业务审批流程，创新推出支持科技创新活动的专属信贷产品，积极开展信用贷款、知识产权质押贷款、股权质押贷款等融资服务"⟩
theorem rule_fe5095ff7cc8_54 (e : Evidence) (f : String → Fact) :
    ((review check_fe5095ff7cc8_54 e).1 = .recorded ↔
      check_fe5095ff7cc8_54.verbs ≠ [] ∧ e.scope check_fe5095ff7cc8_54.context = .yes ∧
      e.sameSubject check_fe5095ff7cc8_54.subject = .yes ∧
      ∀ v ∈ check_fe5095ff7cc8_54.verbs, e.measure v check_fe5095ff7cc8_54.subject = .yes) ∧
    review check_fe5095ff7cc8_54 {e with outcome := f} = ((review check_fe5095ff7cc8_54 e).1, f check_fe5095ff7cc8_54.subject) :=
  ⟨recorded_iff check_fe5095ff7cc8_54 e, outcome_independent check_fe5095ff7cc8_54 e f⟩
example : tests check_fe5095ff7cc8_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第六十四条（节选）　市、区（市）人民政府科学技术行政等部门应当深化科技管理领域简政放权、放管结合、优化服务改革，进一步扩大科学技术人员自主权，推动实施财政科研项目经费包干制和负面清单，避免重复性检查和评估，减轻科学技术人员科研负担。
工作措施与目标分列核对
-/
def check_fe5095ff7cc8_64 : Rule :=
  ⟨"市、区（市）人民政府科学技术行政等部门应当", ["深化"], "科技管理领域简政放权、放管结合、优化服务改革，进一步扩大科学技术人员自主权，推动实施财政科研项目经费包干制和负面清单，避免重复性检查和评估，减轻科学技术人员科研负担"⟩
theorem rule_fe5095ff7cc8_64 (e : Evidence) (f : String → Fact) :
    ((review check_fe5095ff7cc8_64 e).1 = .recorded ↔
      check_fe5095ff7cc8_64.verbs ≠ [] ∧ e.scope check_fe5095ff7cc8_64.context = .yes ∧
      e.sameSubject check_fe5095ff7cc8_64.subject = .yes ∧
      ∀ v ∈ check_fe5095ff7cc8_64.verbs, e.measure v check_fe5095ff7cc8_64.subject = .yes) ∧
    review check_fe5095ff7cc8_64 {e with outcome := f} = ((review check_fe5095ff7cc8_64 e).1, f check_fe5095ff7cc8_64.subject) :=
  ⟨recorded_iff check_fe5095ff7cc8_64 e, outcome_independent check_fe5095ff7cc8_64 e f⟩
example : tests check_fe5095ff7cc8_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
