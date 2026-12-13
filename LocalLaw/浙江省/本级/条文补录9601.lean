import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第十一条（节选）　乌溪江水资源的开发和利用必须统筹兼顾，保持乌溪江干流各区段的合理流量，维护水体的自然净化能力。
核对同一事项的多项行动记录
-/
def check_dd9aa989e981_11 : Rule :=
  ⟨"乌溪江水资源的开发和利用必须", ["统筹兼顾", "保持乌溪江干流各区段的合理流量", "维护水体的自然净化能力"]⟩
theorem rule_dd9aa989e981_11 (e : Evidence) :
    (review check_dd9aa989e981_11 e = .supported ↔
      check_dd9aa989e981_11.actions ≠ [] ∧ e.scope check_dd9aa989e981_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dd9aa989e981_11.actions, e.action s = .yes) ∧
    (review check_dd9aa989e981_11 e = .gap ↔
      check_dd9aa989e981_11.actions ≠ [] ∧ e.scope check_dd9aa989e981_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dd9aa989e981_11.actions, e.action s = .no) :=
  outcomes check_dd9aa989e981_11 e
example : tests check_dd9aa989e981_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第三条（节选）　促进乡村振兴，推动高质量创建乡村振兴示范省，应当坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进。
核对同一事项的多项行动记录
-/
def check_5ed8b659626d_3 : Rule :=
  ⟨"促进乡村振兴，推动高质量创建乡村振兴示范省，应当", ["坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持改革创新", "坚持因地制宜、规划先行、循序渐进"]⟩
theorem rule_5ed8b659626d_3 (e : Evidence) :
    (review check_5ed8b659626d_3 e = .supported ↔
      check_5ed8b659626d_3.actions ≠ [] ∧ e.scope check_5ed8b659626d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5ed8b659626d_3.actions, e.action s = .yes) ∧
    (review check_5ed8b659626d_3 e = .gap ↔
      check_5ed8b659626d_3.actions ≠ [] ∧ e.scope check_5ed8b659626d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5ed8b659626d_3.actions, e.action s = .no) :=
  outcomes check_5ed8b659626d_3 e
example : tests check_5ed8b659626d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第三十条（节选）　价格主管部门应当建立价格违法行为投诉举报制度，公布举报电话、电子邮箱等举报方式，及时受理和处理对价格违法行为的举报。
核对同一事项的多项行动记录
-/
def check_f86e7cb33047_30 : Rule :=
  ⟨"价格主管部门应当", ["建立价格违法行为投诉举报制度", "公布举报电话、电子邮箱等举报方式", "及时受理和处理对价格违法行为的举报"]⟩
theorem rule_f86e7cb33047_30 (e : Evidence) :
    (review check_f86e7cb33047_30 e = .supported ↔
      check_f86e7cb33047_30.actions ≠ [] ∧ e.scope check_f86e7cb33047_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f86e7cb33047_30.actions, e.action s = .yes) ∧
    (review check_f86e7cb33047_30 e = .gap ↔
      check_f86e7cb33047_30.actions ≠ [] ∧ e.scope check_f86e7cb33047_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f86e7cb33047_30.actions, e.action s = .no) :=
  outcomes check_f86e7cb33047_30 e
example : tests check_f86e7cb33047_30 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第八条（节选）　广播、电视、报刊和新媒体等应当发挥舆论宣传引导作用，弘扬诚信文化和契约精神。
核对同一事项的多项行动记录
-/
def check_9254a041d75b_8 : Rule :=
  ⟨"广播、电视、报刊和新媒体等应当", ["发挥舆论宣传引导作用", "弘扬诚信文化和契约精神"]⟩
theorem rule_9254a041d75b_8 (e : Evidence) :
    (review check_9254a041d75b_8 e = .supported ↔
      check_9254a041d75b_8.actions ≠ [] ∧ e.scope check_9254a041d75b_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9254a041d75b_8.actions, e.action s = .yes) ∧
    (review check_9254a041d75b_8 e = .gap ↔
      check_9254a041d75b_8.actions ≠ [] ∧ e.scope check_9254a041d75b_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9254a041d75b_8.actions, e.action s = .no) :=
  outcomes check_9254a041d75b_8 e
example : tests check_9254a041d75b_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当采取措施，引导和鼓励社会资本参与固体废物收集、贮存、利用、处置设施建设和运营。
核对同一事项的多项行动记录
-/
def check_309bb9be6370_12 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", ["采取措施", "引导和鼓励社会资本参与固体废物收集、贮存、利用、处置设施建设和运营"]⟩
theorem rule_309bb9be6370_12 (e : Evidence) :
    (review check_309bb9be6370_12 e = .supported ↔
      check_309bb9be6370_12.actions ≠ [] ∧ e.scope check_309bb9be6370_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_309bb9be6370_12.actions, e.action s = .yes) ∧
    (review check_309bb9be6370_12 e = .gap ↔
      check_309bb9be6370_12.actions ≠ [] ∧ e.scope check_309bb9be6370_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_309bb9be6370_12.actions, e.action s = .no) :=
  outcomes check_309bb9be6370_12 e
example : tests check_309bb9be6370_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第四条（节选）　发展学前教育事业，应当坚持公益性和普惠性，坚持政府主导、社会参与、公办民办并举的原则。
核对同一事项的多项行动记录
-/
def check_0c1cdcfae74b_4 : Rule :=
  ⟨"发展学前教育事业，应当", ["坚持公益性和普惠性", "坚持政府主导、社会参与、公办民办并举的原则"]⟩
theorem rule_0c1cdcfae74b_4 (e : Evidence) :
    (review check_0c1cdcfae74b_4 e = .supported ↔
      check_0c1cdcfae74b_4.actions ≠ [] ∧ e.scope check_0c1cdcfae74b_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c1cdcfae74b_4.actions, e.action s = .yes) ∧
    (review check_0c1cdcfae74b_4 e = .gap ↔
      check_0c1cdcfae74b_4.actions ≠ [] ∧ e.scope check_0c1cdcfae74b_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c1cdcfae74b_4.actions, e.action s = .no) :=
  outcomes check_0c1cdcfae74b_4 e
example : tests check_0c1cdcfae74b_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十四条（节选）　幼儿园应当推广使用普通话和规范汉字，使用经省级教材审定委员会审定的课程资源和教师指导用书。
核对同一事项的多项行动记录
-/
def check_0c1cdcfae74b_34 : Rule :=
  ⟨"幼儿园应当", ["推广使用普通话和规范汉字", "使用经省级教材审定委员会审定的课程资源和教师指导用书"]⟩
theorem rule_0c1cdcfae74b_34 (e : Evidence) :
    (review check_0c1cdcfae74b_34 e = .supported ↔
      check_0c1cdcfae74b_34.actions ≠ [] ∧ e.scope check_0c1cdcfae74b_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c1cdcfae74b_34.actions, e.action s = .yes) ∧
    (review check_0c1cdcfae74b_34 e = .gap ↔
      check_0c1cdcfae74b_34.actions ≠ [] ∧ e.scope check_0c1cdcfae74b_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c1cdcfae74b_34.actions, e.action s = .no) :=
  outcomes check_0c1cdcfae74b_34 e
example : tests check_0c1cdcfae74b_34 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第四条（节选）　促进家庭教育工作应当坚持党的领导，实行政府主导、家庭尽责、学校指导、社会协同的工作机制。
核对同一事项的多项行动记录
-/
def check_454992841977_4 : Rule :=
  ⟨"促进家庭教育工作应当", ["坚持党的领导", "实行政府主导、家庭尽责、学校指导、社会协同的工作机制"]⟩
theorem rule_454992841977_4 (e : Evidence) :
    (review check_454992841977_4 e = .supported ↔
      check_454992841977_4.actions ≠ [] ∧ e.scope check_454992841977_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_454992841977_4.actions, e.action s = .yes) ∧
    (review check_454992841977_4 e = .gap ↔
      check_454992841977_4.actions ≠ [] ∧ e.scope check_454992841977_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_454992841977_4.actions, e.action s = .no) :=
  outcomes check_454992841977_4 e
example : tests check_454992841977_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第九条（节选）　广播电视工作人员应当遵守法律、法规，严格履行职责，遵守职业道德准则，不断提高政治、业务素质。
核对同一事项的多项行动记录
-/
def check_572cf33c114c_9 : Rule :=
  ⟨"广播电视工作人员应当", ["遵守法律、法规", "严格履行职责", "遵守职业道德准则", "不断提高政治、业务素质"]⟩
theorem rule_572cf33c114c_9 (e : Evidence) :
    (review check_572cf33c114c_9 e = .supported ↔
      check_572cf33c114c_9.actions ≠ [] ∧ e.scope check_572cf33c114c_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_572cf33c114c_9.actions, e.action s = .yes) ∧
    (review check_572cf33c114c_9 e = .gap ↔
      check_572cf33c114c_9.actions ≠ [] ∧ e.scope check_572cf33c114c_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_572cf33c114c_9.actions, e.action s = .no) :=
  outcomes check_572cf33c114c_9 e
example : tests check_572cf33c114c_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第三条（节选）　生态环境保护工作应当坚持中国共产党的领导，坚持人与自然和谐共生、绿水青山就是金山银山、山水林田湖草沙是生命共同体的理念，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
核对同一事项的多项行动记录
-/
def check_2f965052cd82_3 : Rule :=
  ⟨"生态环境保护工作应当", ["坚持中国共产党的领导", "坚持人与自然和谐共生、绿水青山就是金山银山、山水林田湖草沙是生命共同体的理念", "坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"]⟩
theorem rule_2f965052cd82_3 (e : Evidence) :
    (review check_2f965052cd82_3 e = .supported ↔
      check_2f965052cd82_3.actions ≠ [] ∧ e.scope check_2f965052cd82_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2f965052cd82_3.actions, e.action s = .yes) ∧
    (review check_2f965052cd82_3 e = .gap ↔
      check_2f965052cd82_3.actions ≠ [] ∧ e.scope check_2f965052cd82_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2f965052cd82_3.actions, e.action s = .no) :=
  outcomes check_2f965052cd82_3 e
example : tests check_2f965052cd82_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第十条（节选）　编制电力相关规划应当广泛征求政府部门、电力企业、社会公众和专家的意见，进行科学评估论证。
核对同一事项的多项行动记录
-/
def check_db3c70e51283_10 : Rule :=
  ⟨"编制电力相关规划应当", ["广泛征求政府部门、电力企业、社会公众和专家的意见", "进行科学评估论证"]⟩
theorem rule_db3c70e51283_10 (e : Evidence) :
    (review check_db3c70e51283_10 e = .supported ↔
      check_db3c70e51283_10.actions ≠ [] ∧ e.scope check_db3c70e51283_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_db3c70e51283_10.actions, e.action s = .yes) ∧
    (review check_db3c70e51283_10 e = .gap ↔
      check_db3c70e51283_10.actions ≠ [] ∧ e.scope check_db3c70e51283_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_db3c70e51283_10.actions, e.action s = .no) :=
  outcomes check_db3c70e51283_10 e
example : tests check_db3c70e51283_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第三条（节选）　科普工作应当坚持政府推动、公众参与、社会协同、开放合作的原则，构建政府、社会、市场等协同推进的科普工作体系，营造崇尚科学、崇尚创新的社会氛围。
核对同一事项的多项行动记录
-/
def check_3d9c7892e2ec_3 : Rule :=
  ⟨"科普工作应当", ["坚持政府推动、公众参与、社会协同、开放合作的原则", "构建政府、社会、市场等协同推进的科普工作体系", "营造崇尚科学、崇尚创新的社会氛围"]⟩
theorem rule_3d9c7892e2ec_3 (e : Evidence) :
    (review check_3d9c7892e2ec_3 e = .supported ↔
      check_3d9c7892e2ec_3.actions ≠ [] ∧ e.scope check_3d9c7892e2ec_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3d9c7892e2ec_3.actions, e.action s = .yes) ∧
    (review check_3d9c7892e2ec_3 e = .gap ↔
      check_3d9c7892e2ec_3.actions ≠ [] ∧ e.scope check_3d9c7892e2ec_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3d9c7892e2ec_3.actions, e.action s = .no) :=
  outcomes check_3d9c7892e2ec_3 e
example : tests check_3d9c7892e2ec_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第三条（节选）　街道人大工作应当坚持中国共产党的领导，坚持民主集中制，坚持依法办事。
核对同一事项的多项行动记录
-/
def check_ce53aa3e66e1_3 : Rule :=
  ⟨"街道人大工作应当", ["坚持中国共产党的领导", "坚持民主集中制", "坚持依法办事"]⟩
theorem rule_ce53aa3e66e1_3 (e : Evidence) :
    (review check_ce53aa3e66e1_3 e = .supported ↔
      check_ce53aa3e66e1_3.actions ≠ [] ∧ e.scope check_ce53aa3e66e1_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ce53aa3e66e1_3.actions, e.action s = .yes) ∧
    (review check_ce53aa3e66e1_3 e = .gap ↔
      check_ce53aa3e66e1_3.actions ≠ [] ∧ e.scope check_ce53aa3e66e1_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ce53aa3e66e1_3.actions, e.action s = .no) :=
  outcomes check_ce53aa3e66e1_3 e
example : tests check_ce53aa3e66e1_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第三条（节选）　示范区建设应当坚持中国共产党的领导，坚持以人民为中心，坚持共建共享，坚持改革创新，坚持循序渐进、尽力而为、量力而行。
核对同一事项的多项行动记录
-/
def check_968e59c30dc9_3 : Rule :=
  ⟨"示范区建设应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持共建共享", "坚持改革创新", "坚持循序渐进、尽力而为、量力而行"]⟩
theorem rule_968e59c30dc9_3 (e : Evidence) :
    (review check_968e59c30dc9_3 e = .supported ↔
      check_968e59c30dc9_3.actions ≠ [] ∧ e.scope check_968e59c30dc9_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_968e59c30dc9_3.actions, e.action s = .yes) ∧
    (review check_968e59c30dc9_3 e = .gap ↔
      check_968e59c30dc9_3.actions ≠ [] ∧ e.scope check_968e59c30dc9_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_968e59c30dc9_3.actions, e.action s = .no) :=
  outcomes check_968e59c30dc9_3 e
example : tests check_968e59c30dc9_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
