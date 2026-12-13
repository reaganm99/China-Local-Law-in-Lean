import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十九条（节选）　推动区内符合条件的对外开放口岸实施更加便利的过境免签证政策。
地方行动与政策成效分开记录
-/
def check_8238a70eabf2_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区内符合条件的对外开放口岸实施更加便利的过境免签证政策"⟩
theorem rule_8238a70eabf2_19 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_19 e).1 = .recorded ↔
      check_8238a70eabf2_19.verbs ≠ [] ∧ e.scope check_8238a70eabf2_19.context = .yes ∧
      e.sameSubject check_8238a70eabf2_19.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_19.verbs, e.measure v check_8238a70eabf2_19.subject = .yes) ∧
    review check_8238a70eabf2_19 {e with outcome := f} = ((review check_8238a70eabf2_19 e).1, f check_8238a70eabf2_19.subject) :=
  ⟨recorded_iff check_8238a70eabf2_19 e, outcome_independent check_8238a70eabf2_19 e f⟩
example : tests check_8238a70eabf2_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十六条（节选）　实行继续教育证书制度。
地方行动与政策成效分开记录
-/
def check_60835743f05b_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "继续教育证书制度"⟩
theorem rule_60835743f05b_16 (e : Evidence) (f : String → Fact) :
    ((review check_60835743f05b_16 e).1 = .recorded ↔
      check_60835743f05b_16.verbs ≠ [] ∧ e.scope check_60835743f05b_16.context = .yes ∧
      e.sameSubject check_60835743f05b_16.subject = .yes ∧
      ∀ v ∈ check_60835743f05b_16.verbs, e.measure v check_60835743f05b_16.subject = .yes) ∧
    review check_60835743f05b_16 {e with outcome := f} = ((review check_60835743f05b_16 e).1, f check_60835743f05b_16.subject) :=
  ⟨recorded_iff check_60835743f05b_16 e, outcome_independent check_60835743f05b_16 e f⟩
example : tests check_60835743f05b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第三十六条（节选）　学校坚持立德树人，寓德育于教育教学、学校管理、校园文化和社会实践活动中，培育社会主义核心价值观，弘扬优秀传统文化，加强爱国主义、公民道德、民主法治、生命安全、行为规范、文明礼仪、生态文明等方面教育，强化学生德育实践，增强学生社会责任感。
地方行动与政策成效分开记录
-/
def check_6d460a97e7f6_36 : Rule :=
  ⟨"学校", ["坚持"], "立德树人，寓德育于教育教学、学校管理、校园文化和社会实践活动中，培育社会主义核心价值观，弘扬优秀传统文化，加强爱国主义、公民道德、民主法治、生命安全、行为规范、文明礼仪、生态文明等方面教育，强化学生德育实践，增强学生社会责任感"⟩
theorem rule_6d460a97e7f6_36 (e : Evidence) (f : String → Fact) :
    ((review check_6d460a97e7f6_36 e).1 = .recorded ↔
      check_6d460a97e7f6_36.verbs ≠ [] ∧ e.scope check_6d460a97e7f6_36.context = .yes ∧
      e.sameSubject check_6d460a97e7f6_36.subject = .yes ∧
      ∀ v ∈ check_6d460a97e7f6_36.verbs, e.measure v check_6d460a97e7f6_36.subject = .yes) ∧
    review check_6d460a97e7f6_36 {e with outcome := f} = ((review check_6d460a97e7f6_36 e).1, f check_6d460a97e7f6_36.subject) :=
  ⟨recorded_iff check_6d460a97e7f6_36 e, outcome_independent check_6d460a97e7f6_36 e f⟩
example : tests check_6d460a97e7f6_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第三十七条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村治理体制。
地方行动与政策成效分开记录
-/
def check_08a28d5b3716_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村治理体制"⟩
theorem rule_08a28d5b3716_37 (e : Evidence) (f : String → Fact) :
    ((review check_08a28d5b3716_37 e).1 = .recorded ↔
      check_08a28d5b3716_37.verbs ≠ [] ∧ e.scope check_08a28d5b3716_37.context = .yes ∧
      e.sameSubject check_08a28d5b3716_37.subject = .yes ∧
      ∀ v ∈ check_08a28d5b3716_37.verbs, e.measure v check_08a28d5b3716_37.subject = .yes) ∧
    review check_08a28d5b3716_37 {e with outcome := f} = ((review check_08a28d5b3716_37 e).1, f check_08a28d5b3716_37.subject) :=
  ⟨recorded_iff check_08a28d5b3716_37 e, outcome_independent check_08a28d5b3716_37 e f⟩
example : tests check_08a28d5b3716_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二条（节选）　省人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，坚持全过程人民民主，实行民主集中制原则，集体行使宪法和法律赋予的职权。
地方行动与政策成效分开记录
-/
def check_5c39907991c8_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，坚持全过程人民民主，实行民主集中制原则，集体行使宪法和法律赋予的职权"⟩
theorem rule_5c39907991c8_2 (e : Evidence) (f : String → Fact) :
    ((review check_5c39907991c8_2 e).1 = .recorded ↔
      check_5c39907991c8_2.verbs ≠ [] ∧ e.scope check_5c39907991c8_2.context = .yes ∧
      e.sameSubject check_5c39907991c8_2.subject = .yes ∧
      ∀ v ∈ check_5c39907991c8_2.verbs, e.measure v check_5c39907991c8_2.subject = .yes) ∧
    review check_5c39907991c8_2 {e with outcome := f} = ((review check_5c39907991c8_2 e).1, f check_5c39907991c8_2.subject) :=
  ⟨recorded_iff check_5c39907991c8_2 e, outcome_independent check_5c39907991c8_2 e f⟩
example : tests check_5c39907991c8_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第九条（节选）　加强应急物流设施设备建设，选择和培育一批具有应急能力的物流企业，建立应急物流体系，提高应急反应能力。
地方行动与政策成效分开记录
-/
def check_63bd457f2811_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "应急物流设施设备建设，选择和培育一批具有应急能力的物流企业，建立应急物流体系，提高应急反应能力"⟩
theorem rule_63bd457f2811_9 (e : Evidence) (f : String → Fact) :
    ((review check_63bd457f2811_9 e).1 = .recorded ↔
      check_63bd457f2811_9.verbs ≠ [] ∧ e.scope check_63bd457f2811_9.context = .yes ∧
      e.sameSubject check_63bd457f2811_9.subject = .yes ∧
      ∀ v ∈ check_63bd457f2811_9.verbs, e.measure v check_63bd457f2811_9.subject = .yes) ∧
    review check_63bd457f2811_9 {e with outcome := f} = ((review check_63bd457f2811_9 e).1, f check_63bd457f2811_9.subject) :=
  ⟨recorded_iff check_63bd457f2811_9 e, outcome_independent check_63bd457f2811_9 e f⟩
example : tests check_63bd457f2811_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第二十一条（节选）　积极发展货代、船代、报关、报检等物流中介服务组织，为物流企业的发展提供社会化、专业化服务。
地方行动与政策成效分开记录
-/
def check_63bd457f2811_21 : Rule :=
  ⟨"积极", ["发展"], "货代、船代、报关、报检等物流中介服务组织，为物流企业的发展提供社会化、专业化服务"⟩
theorem rule_63bd457f2811_21 (e : Evidence) (f : String → Fact) :
    ((review check_63bd457f2811_21 e).1 = .recorded ↔
      check_63bd457f2811_21.verbs ≠ [] ∧ e.scope check_63bd457f2811_21.context = .yes ∧
      e.sameSubject check_63bd457f2811_21.subject = .yes ∧
      ∀ v ∈ check_63bd457f2811_21.verbs, e.measure v check_63bd457f2811_21.subject = .yes) ∧
    review check_63bd457f2811_21 {e with outcome := f} = ((review check_63bd457f2811_21 e).1, f check_63bd457f2811_21.subject) :=
  ⟨recorded_iff check_63bd457f2811_21 e, outcome_independent check_63bd457f2811_21 e f⟩
example : tests check_63bd457f2811_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第五条（节选）　建立以企业为主体、市场为导向、产学研深度融合的技术创新体系，加强对中小企业创新的支持，发挥企业在研究开发投入、方向选择、项目实施和成果应用中的主导作用，促进科技成果转化。
地方行动与政策成效分开记录
-/
def check_36b1793e431f_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以企业为主体、市场为导向、产学研深度融合的技术创新体系，加强对中小企业创新的支持，发挥企业在研究开发投入、方向选择、项目实施和成果应用中的主导作用，促进科技成果转化"⟩
theorem rule_36b1793e431f_5 (e : Evidence) (f : String → Fact) :
    ((review check_36b1793e431f_5 e).1 = .recorded ↔
      check_36b1793e431f_5.verbs ≠ [] ∧ e.scope check_36b1793e431f_5.context = .yes ∧
      e.sameSubject check_36b1793e431f_5.subject = .yes ∧
      ∀ v ∈ check_36b1793e431f_5.verbs, e.measure v check_36b1793e431f_5.subject = .yes) ∧
    review check_36b1793e431f_5 {e with outcome := f} = ((review check_36b1793e431f_5 e).1, f check_36b1793e431f_5.subject) :=
  ⟨recorded_iff check_36b1793e431f_5 e, outcome_independent check_36b1793e431f_5 e f⟩
example : tests check_36b1793e431f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十三条（节选）　鼓励引进和推广适宜本省的台湾农业新品种、新技术、新农药、新肥料和新机具，设立台湾农业技术、新产品推广中心。
地方行动与政策成效分开记录
-/
def check_ef0f175013c2_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "引进和推广适宜本省的台湾农业新品种、新技术、新农药、新肥料和新机具，设立台湾农业技术、新产品推广中心"⟩
theorem rule_ef0f175013c2_13 (e : Evidence) (f : String → Fact) :
    ((review check_ef0f175013c2_13 e).1 = .recorded ↔
      check_ef0f175013c2_13.verbs ≠ [] ∧ e.scope check_ef0f175013c2_13.context = .yes ∧
      e.sameSubject check_ef0f175013c2_13.subject = .yes ∧
      ∀ v ∈ check_ef0f175013c2_13.verbs, e.measure v check_ef0f175013c2_13.subject = .yes) ∧
    review check_ef0f175013c2_13 {e with outcome := f} = ((review check_ef0f175013c2_13 e).1, f check_ef0f175013c2_13.subject) :=
  ⟨recorded_iff check_ef0f175013c2_13 e, outcome_independent check_ef0f175013c2_13 e f⟩
example : tests check_ef0f175013c2_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第十八条（节选）　省人民政府重点促进原中央苏区、闽东苏区的县（市、区）和其他革命老区中欠发达的县（市、区）的发展，统筹安排相对较发达的设区的市、县（市、区）支援和帮扶原中央苏区、闽东苏区的县（市、区）和其他革命老区中欠发达的县（市、区），并把欠发达的革命老区村（居）作为挂钩驻点帮扶的重点。
地方行动与政策成效分开记录
-/
def check_c2f246ebaae2_18 : Rule :=
  ⟨"省人民政府重点", ["促进"], "原中央苏区、闽东苏区的县（市、区）和其他革命老区中欠发达的县（市、区）的发展，统筹安排相对较发达的设区的市、县（市、区）支援和帮扶原中央苏区、闽东苏区的县（市、区）和其他革命老区中欠发达的县（市、区），并把欠发达的革命老区村（居）作为挂钩驻点帮扶的重点"⟩
theorem rule_c2f246ebaae2_18 (e : Evidence) (f : String → Fact) :
    ((review check_c2f246ebaae2_18 e).1 = .recorded ↔
      check_c2f246ebaae2_18.verbs ≠ [] ∧ e.scope check_c2f246ebaae2_18.context = .yes ∧
      e.sameSubject check_c2f246ebaae2_18.subject = .yes ∧
      ∀ v ∈ check_c2f246ebaae2_18.verbs, e.measure v check_c2f246ebaae2_18.subject = .yes) ∧
    review check_c2f246ebaae2_18 {e with outcome := f} = ((review check_c2f246ebaae2_18 e).1, f check_c2f246ebaae2_18.subject) :=
  ⟨recorded_iff check_c2f246ebaae2_18 e, outcome_independent check_c2f246ebaae2_18 e f⟩
example : tests check_c2f246ebaae2_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第十四条（节选）　完善以支持创新为导向的考核评价体系，鼓励探索首台（套）技术装备研制和推广应用的工作措施，建立首台（套）技术装备推广应用容错机制；
地方行动与政策成效分开记录
-/
def check_adacbab48a8b_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "以支持创新为导向的考核评价体系，鼓励探索首台（套）技术装备研制和推广应用的工作措施，建立首台（套）技术装备推广应用容错机制"⟩
theorem rule_adacbab48a8b_14 (e : Evidence) (f : String → Fact) :
    ((review check_adacbab48a8b_14 e).1 = .recorded ↔
      check_adacbab48a8b_14.verbs ≠ [] ∧ e.scope check_adacbab48a8b_14.context = .yes ∧
      e.sameSubject check_adacbab48a8b_14.subject = .yes ∧
      ∀ v ∈ check_adacbab48a8b_14.verbs, e.measure v check_adacbab48a8b_14.subject = .yes) ∧
    review check_adacbab48a8b_14 {e with outcome := f} = ((review check_adacbab48a8b_14 e).1, f check_adacbab48a8b_14.subject) :=
  ⟨recorded_iff check_adacbab48a8b_14 e, outcome_independent check_adacbab48a8b_14 e f⟩
example : tests check_adacbab48a8b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十七条（节选）　鼓励和支持农户销售食用农产品时开具承诺达标合格证或者通过并行系统生成追溯凭证。
同一事项的两项地方行动记录
-/
def check_7638779670e2_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "农户销售食用农产品时开具承诺达标合格证或者通过并行系统生成追溯凭证"⟩
theorem rule_7638779670e2_27 (e : Evidence) (f : String → Fact) :
    ((review check_7638779670e2_27 e).1 = .recorded ↔
      check_7638779670e2_27.verbs ≠ [] ∧ e.scope check_7638779670e2_27.context = .yes ∧
      e.sameSubject check_7638779670e2_27.subject = .yes ∧
      ∀ v ∈ check_7638779670e2_27.verbs, e.measure v check_7638779670e2_27.subject = .yes) ∧
    review check_7638779670e2_27 {e with outcome := f} = ((review check_7638779670e2_27 e).1, f check_7638779670e2_27.subject) :=
  ⟨recorded_iff check_7638779670e2_27 e, outcome_independent check_7638779670e2_27 e f⟩
example : tests check_7638779670e2_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第八条（节选）　鼓励申请人根据国家规定和实际需要创新合作社形式，拓展生产经营服务领域。
地方行动与政策成效分开记录
-/
def check_a8884e08eb54_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "申请人根据国家规定和实际需要创新合作社形式，拓展生产经营服务领域"⟩
theorem rule_a8884e08eb54_8 (e : Evidence) (f : String → Fact) :
    ((review check_a8884e08eb54_8 e).1 = .recorded ↔
      check_a8884e08eb54_8.verbs ≠ [] ∧ e.scope check_a8884e08eb54_8.context = .yes ∧
      e.sameSubject check_a8884e08eb54_8.subject = .yes ∧
      ∀ v ∈ check_a8884e08eb54_8.verbs, e.measure v check_a8884e08eb54_8.subject = .yes) ∧
    review check_a8884e08eb54_8 {e with outcome := f} = ((review check_a8884e08eb54_8 e).1, f check_a8884e08eb54_8.subject) :=
  ⟨recorded_iff check_a8884e08eb54_8 e, outcome_independent check_a8884e08eb54_8 e f⟩
example : tests check_a8884e08eb54_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第六条（节选）　县级医疗预防保健机构应指导和帮助乡、村两级卫生机构开展初级卫生保健工作。
地方行动与政策成效分开记录
-/
def check_476a402fd75c_6 : Rule :=
  ⟨"县级医疗预防保健机构应指导和帮助乡、村两级卫生机构", ["开展"], "初级卫生保健工作"⟩
theorem rule_476a402fd75c_6 (e : Evidence) (f : String → Fact) :
    ((review check_476a402fd75c_6 e).1 = .recorded ↔
      check_476a402fd75c_6.verbs ≠ [] ∧ e.scope check_476a402fd75c_6.context = .yes ∧
      e.sameSubject check_476a402fd75c_6.subject = .yes ∧
      ∀ v ∈ check_476a402fd75c_6.verbs, e.measure v check_476a402fd75c_6.subject = .yes) ∧
    review check_476a402fd75c_6 {e with outcome := f} = ((review check_476a402fd75c_6 e).1, f check_476a402fd75c_6.subject) :=
  ⟨recorded_iff check_476a402fd75c_6 e, outcome_independent check_476a402fd75c_6 e f⟩
example : tests check_476a402fd75c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第七条（节选）　推行乡、村两级卫生机构在人员、业务、药品、财务等方面的一体化管理。
地方行动与政策成效分开记录
-/
def check_476a402fd75c_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "乡、村两级卫生机构在人员、业务、药品、财务等方面的一体化管理"⟩
theorem rule_476a402fd75c_7 (e : Evidence) (f : String → Fact) :
    ((review check_476a402fd75c_7 e).1 = .recorded ↔
      check_476a402fd75c_7.verbs ≠ [] ∧ e.scope check_476a402fd75c_7.context = .yes ∧
      e.sameSubject check_476a402fd75c_7.subject = .yes ∧
      ∀ v ∈ check_476a402fd75c_7.verbs, e.measure v check_476a402fd75c_7.subject = .yes) ∧
    review check_476a402fd75c_7 {e with outcome := f} = ((review check_476a402fd75c_7 e).1, f check_476a402fd75c_7.subject) :=
  ⟨recorded_iff check_476a402fd75c_7 e, outcome_independent check_476a402fd75c_7 e f⟩
example : tests check_476a402fd75c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第十七条（节选）　支持社会组织、各类院校和职业培训机构开展安全生产知识和技能培训。
地方行动与政策成效分开记录
-/
def check_9fd29a9da5cc_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "社会组织、各类院校和职业培训机构开展安全生产知识和技能培训"⟩
theorem rule_9fd29a9da5cc_17 (e : Evidence) (f : String → Fact) :
    ((review check_9fd29a9da5cc_17 e).1 = .recorded ↔
      check_9fd29a9da5cc_17.verbs ≠ [] ∧ e.scope check_9fd29a9da5cc_17.context = .yes ∧
      e.sameSubject check_9fd29a9da5cc_17.subject = .yes ∧
      ∀ v ∈ check_9fd29a9da5cc_17.verbs, e.measure v check_9fd29a9da5cc_17.subject = .yes) ∧
    review check_9fd29a9da5cc_17 {e with outcome := f} = ((review check_9fd29a9da5cc_17 e).1, f check_9fd29a9da5cc_17.subject) :=
  ⟨recorded_iff check_9fd29a9da5cc_17 e, outcome_independent check_9fd29a9da5cc_17 e f⟩
example : tests check_9fd29a9da5cc_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十五条（节选）　县级以上的地方各级人民代表大会常务委员会建立健全代表议案建议会商工作机制，将视察、专题调研与代表提出议案建议相结合，组织有关单位向代表通报工作情况，解读法律政策，提供信息资料，协助代表提出高质量议案建议，加强全链条服务保障，推动承办单位高质量办理议案建议。
地方行动与政策成效分开记录
-/
def check_79188b42c64e_35 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["建立健全"], "代表议案建议会商工作机制，将视察、专题调研与代表提出议案建议相结合，组织有关单位向代表通报工作情况，解读法律政策，提供信息资料，协助代表提出高质量议案建议，加强全链条服务保障，推动承办单位高质量办理议案建议"⟩
theorem rule_79188b42c64e_35 (e : Evidence) (f : String → Fact) :
    ((review check_79188b42c64e_35 e).1 = .recorded ↔
      check_79188b42c64e_35.verbs ≠ [] ∧ e.scope check_79188b42c64e_35.context = .yes ∧
      e.sameSubject check_79188b42c64e_35.subject = .yes ∧
      ∀ v ∈ check_79188b42c64e_35.verbs, e.measure v check_79188b42c64e_35.subject = .yes) ∧
    review check_79188b42c64e_35 {e with outcome := f} = ((review check_79188b42c64e_35 e).1, f check_79188b42c64e_35.subject) :=
  ⟨recorded_iff check_79188b42c64e_35 e, outcome_independent check_79188b42c64e_35 e f⟩
example : tests check_79188b42c64e_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第四条（节选）　促进家庭教育实行家庭尽责、学校指导、政府推动、社会协同的工作机制。
地方行动与政策成效分开记录
-/
def check_a6192947366f_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "家庭教育实行家庭尽责、学校指导、政府推动、社会协同的工作机制"⟩
theorem rule_a6192947366f_4 (e : Evidence) (f : String → Fact) :
    ((review check_a6192947366f_4 e).1 = .recorded ↔
      check_a6192947366f_4.verbs ≠ [] ∧ e.scope check_a6192947366f_4.context = .yes ∧
      e.sameSubject check_a6192947366f_4.subject = .yes ∧
      ∀ v ∈ check_a6192947366f_4.verbs, e.measure v check_a6192947366f_4.subject = .yes) ∧
    review check_a6192947366f_4 {e with outcome := f} = ((review check_a6192947366f_4 e).1, f check_a6192947366f_4.subject) :=
  ⟨recorded_iff check_a6192947366f_4 e, outcome_independent check_a6192947366f_4 e f⟩
example : tests check_a6192947366f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第十一条（节选）　地方总工会、行业工会、基层工会设立工会劳动法律监督委员会，在本级工会的领导和上级工会劳动法律监督委员会的业务指导下，具体实施工会劳动法律监督。
地方行动与政策成效分开记录
-/
def check_65c6174df4a3_11 : Rule :=
  ⟨"地方总工会、行业工会、基层工会", ["设立"], "工会劳动法律监督委员会，在本级工会的领导和上级工会劳动法律监督委员会的业务指导下，具体实施工会劳动法律监督"⟩
theorem rule_65c6174df4a3_11 (e : Evidence) (f : String → Fact) :
    ((review check_65c6174df4a3_11 e).1 = .recorded ↔
      check_65c6174df4a3_11.verbs ≠ [] ∧ e.scope check_65c6174df4a3_11.context = .yes ∧
      e.sameSubject check_65c6174df4a3_11.subject = .yes ∧
      ∀ v ∈ check_65c6174df4a3_11.verbs, e.measure v check_65c6174df4a3_11.subject = .yes) ∧
    review check_65c6174df4a3_11 {e with outcome := f} = ((review check_65c6174df4a3_11 e).1, f check_65c6174df4a3_11.subject) :=
  ⟨recorded_iff check_65c6174df4a3_11 e, outcome_independent check_65c6174df4a3_11 e f⟩
example : tests check_65c6174df4a3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十一条（节选）　鼓励机关、团体、企业事业单位及其他组织和个人开展拥军优属活动。
地方行动与政策成效分开记录
-/
def check_39a786f2b6fd_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "机关、团体、企业事业单位及其他组织和个人开展拥军优属活动"⟩
theorem rule_39a786f2b6fd_21 (e : Evidence) (f : String → Fact) :
    ((review check_39a786f2b6fd_21 e).1 = .recorded ↔
      check_39a786f2b6fd_21.verbs ≠ [] ∧ e.scope check_39a786f2b6fd_21.context = .yes ∧
      e.sameSubject check_39a786f2b6fd_21.subject = .yes ∧
      ∀ v ∈ check_39a786f2b6fd_21.verbs, e.measure v check_39a786f2b6fd_21.subject = .yes) ∧
    review check_39a786f2b6fd_21 {e with outcome := f} = ((review check_39a786f2b6fd_21 e).1, f check_39a786f2b6fd_21.subject) :=
  ⟨recorded_iff check_39a786f2b6fd_21 e, outcome_independent check_39a786f2b6fd_21 e f⟩
example : tests check_39a786f2b6fd_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十二条（节选）　推行使用招标公告、资格预审文件和招标文件示范文本。
地方行动与政策成效分开记录
-/
def check_e6718b0a6d5c_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "使用招标公告、资格预审文件和招标文件示范文本"⟩
theorem rule_e6718b0a6d5c_22 (e : Evidence) (f : String → Fact) :
    ((review check_e6718b0a6d5c_22 e).1 = .recorded ↔
      check_e6718b0a6d5c_22.verbs ≠ [] ∧ e.scope check_e6718b0a6d5c_22.context = .yes ∧
      e.sameSubject check_e6718b0a6d5c_22.subject = .yes ∧
      ∀ v ∈ check_e6718b0a6d5c_22.verbs, e.measure v check_e6718b0a6d5c_22.subject = .yes) ∧
    review check_e6718b0a6d5c_22 {e with outcome := f} = ((review check_e6718b0a6d5c_22 e).1, f check_e6718b0a6d5c_22.subject) :=
  ⟨recorded_iff check_e6718b0a6d5c_22 e, outcome_independent check_e6718b0a6d5c_22 e f⟩
example : tests check_e6718b0a6d5c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十五条（节选）　建立健全督学激励机制，对工作业绩突出的督学给予奖励。
地方行动与政策成效分开记录
-/
def check_96bc2f7f8a28_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "督学激励机制，对工作业绩突出的督学给予奖励"⟩
theorem rule_96bc2f7f8a28_15 (e : Evidence) (f : String → Fact) :
    ((review check_96bc2f7f8a28_15 e).1 = .recorded ↔
      check_96bc2f7f8a28_15.verbs ≠ [] ∧ e.scope check_96bc2f7f8a28_15.context = .yes ∧
      e.sameSubject check_96bc2f7f8a28_15.subject = .yes ∧
      ∀ v ∈ check_96bc2f7f8a28_15.verbs, e.measure v check_96bc2f7f8a28_15.subject = .yes) ∧
    review check_96bc2f7f8a28_15 {e with outcome := f} = ((review check_96bc2f7f8a28_15 e).1, f check_96bc2f7f8a28_15.subject) :=
  ⟨recorded_iff check_96bc2f7f8a28_15 e, outcome_independent check_96bc2f7f8a28_15 e f⟩
example : tests check_96bc2f7f8a28_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第五条（节选）　实行森林分类经营管理制度。
地方行动与政策成效分开记录
-/
def check_16e65e9f344c_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "森林分类经营管理制度"⟩
theorem rule_16e65e9f344c_5 (e : Evidence) (f : String → Fact) :
    ((review check_16e65e9f344c_5 e).1 = .recorded ↔
      check_16e65e9f344c_5.verbs ≠ [] ∧ e.scope check_16e65e9f344c_5.context = .yes ∧
      e.sameSubject check_16e65e9f344c_5.subject = .yes ∧
      ∀ v ∈ check_16e65e9f344c_5.verbs, e.measure v check_16e65e9f344c_5.subject = .yes) ∧
    review check_16e65e9f344c_5 {e with outcome := f} = ((review check_16e65e9f344c_5 e).1, f check_16e65e9f344c_5.subject) :=
  ⟨recorded_iff check_16e65e9f344c_5 e, outcome_independent check_16e65e9f344c_5 e f⟩
example : tests check_16e65e9f344c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第十七条（节选）　优化林种结构，实行多树种、多方式造林，提倡营造阔叶针叶混交林、经济林、竹林和人工促进天然更新。
地方行动与政策成效分开记录
-/
def check_16e65e9f344c_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "林种结构，实行多树种、多方式造林，提倡营造阔叶针叶混交林、经济林、竹林和人工促进天然更新"⟩
theorem rule_16e65e9f344c_17 (e : Evidence) (f : String → Fact) :
    ((review check_16e65e9f344c_17 e).1 = .recorded ↔
      check_16e65e9f344c_17.verbs ≠ [] ∧ e.scope check_16e65e9f344c_17.context = .yes ∧
      e.sameSubject check_16e65e9f344c_17.subject = .yes ∧
      ∀ v ∈ check_16e65e9f344c_17.verbs, e.measure v check_16e65e9f344c_17.subject = .yes) ∧
    review check_16e65e9f344c_17 {e with outcome := f} = ((review check_16e65e9f344c_17 e).1, f check_16e65e9f344c_17.subject) :=
  ⟨recorded_iff check_16e65e9f344c_17 e, outcome_independent check_16e65e9f344c_17 e f⟩
example : tests check_16e65e9f344c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十二条（节选）　建立省际森林防火协作机制，做好省际的森林防火联防工作。
地方行动与政策成效分开记录
-/
def check_7241dc953955_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "省际森林防火协作机制，做好省际的森林防火联防工作"⟩
theorem rule_7241dc953955_12 (e : Evidence) (f : String → Fact) :
    ((review check_7241dc953955_12 e).1 = .recorded ↔
      check_7241dc953955_12.verbs ≠ [] ∧ e.scope check_7241dc953955_12.context = .yes ∧
      e.sameSubject check_7241dc953955_12.subject = .yes ∧
      ∀ v ∈ check_7241dc953955_12.verbs, e.measure v check_7241dc953955_12.subject = .yes) ∧
    review check_7241dc953955_12 {e with outcome := f} = ((review check_7241dc953955_12 e).1, f check_7241dc953955_12.subject) :=
  ⟨recorded_iff check_7241dc953955_12 e, outcome_independent check_7241dc953955_12 e f⟩
example : tests check_7241dc953955_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第四十六条（节选）　推进闽台科技协同创新，加强闽台海洋资源开发、海洋环境协同保护、海洋综合管理等领域交流合作。
地方行动与政策成效分开记录
-/
def check_94ce44fbded7_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "闽台科技协同创新，加强闽台海洋资源开发、海洋环境协同保护、海洋综合管理等领域交流合作"⟩
theorem rule_94ce44fbded7_46 (e : Evidence) (f : String → Fact) :
    ((review check_94ce44fbded7_46 e).1 = .recorded ↔
      check_94ce44fbded7_46.verbs ≠ [] ∧ e.scope check_94ce44fbded7_46.context = .yes ∧
      e.sameSubject check_94ce44fbded7_46.subject = .yes ∧
      ∀ v ∈ check_94ce44fbded7_46.verbs, e.measure v check_94ce44fbded7_46.subject = .yes) ∧
    review check_94ce44fbded7_46 {e with outcome := f} = ((review check_94ce44fbded7_46 e).1, f check_94ce44fbded7_46.subject) :=
  ⟨recorded_iff check_94ce44fbded7_46 e, outcome_independent check_94ce44fbded7_46 e f⟩
example : tests check_94ce44fbded7_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第七十三条（节选）　建立物业管理工作联席会议制度，协调处理物业管理与社区管理之间的相关问题。
地方行动与政策成效分开记录
-/
def check_52156570acf2_73 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "物业管理工作联席会议制度，协调处理物业管理与社区管理之间的相关问题"⟩
theorem rule_52156570acf2_73 (e : Evidence) (f : String → Fact) :
    ((review check_52156570acf2_73 e).1 = .recorded ↔
      check_52156570acf2_73.verbs ≠ [] ∧ e.scope check_52156570acf2_73.context = .yes ∧
      e.sameSubject check_52156570acf2_73.subject = .yes ∧
      ∀ v ∈ check_52156570acf2_73.verbs, e.measure v check_52156570acf2_73.subject = .yes) ∧
    review check_52156570acf2_73 {e with outcome := f} = ((review check_52156570acf2_73 e).1, f check_52156570acf2_73.subject) :=
  ⟨recorded_iff check_52156570acf2_73 e, outcome_independent check_52156570acf2_73 e f⟩
example : tests check_52156570acf2_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第八条（节选）　建立健全社会信用体系，加强政务诚信、商务诚信、社会诚信、司法公信等重点领域诚信建设，鼓励和支持社会各方共同参与社会信用体系建设。
地方行动与政策成效分开记录
-/
def check_57dff31da651_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社会信用体系，加强政务诚信、商务诚信、社会诚信、司法公信等重点领域诚信建设，鼓励和支持社会各方共同参与社会信用体系建设"⟩
theorem rule_57dff31da651_8 (e : Evidence) (f : String → Fact) :
    ((review check_57dff31da651_8 e).1 = .recorded ↔
      check_57dff31da651_8.verbs ≠ [] ∧ e.scope check_57dff31da651_8.context = .yes ∧
      e.sameSubject check_57dff31da651_8.subject = .yes ∧
      ∀ v ∈ check_57dff31da651_8.verbs, e.measure v check_57dff31da651_8.subject = .yes) ∧
    review check_57dff31da651_8 {e with outcome := f} = ((review check_57dff31da651_8 e).1, f check_57dff31da651_8.subject) :=
  ⟨recorded_iff check_57dff31da651_8 e, outcome_independent check_57dff31da651_8 e f⟩
example : tests check_57dff31da651_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第十一条（节选）　建立健全政务失信责任追究制度。
地方行动与政策成效分开记录
-/
def check_57dff31da651_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "政务失信责任追究制度"⟩
theorem rule_57dff31da651_11 (e : Evidence) (f : String → Fact) :
    ((review check_57dff31da651_11 e).1 = .recorded ↔
      check_57dff31da651_11.verbs ≠ [] ∧ e.scope check_57dff31da651_11.context = .yes ∧
      e.sameSubject check_57dff31da651_11.subject = .yes ∧
      ∀ v ∈ check_57dff31da651_11.verbs, e.measure v check_57dff31da651_11.subject = .yes) ∧
    review check_57dff31da651_11 {e with outcome := f} = ((review check_57dff31da651_11 e).1, f check_57dff31da651_11.subject) :=
  ⟨recorded_iff check_57dff31da651_11 e, outcome_independent check_57dff31da651_11 e f⟩
example : tests check_57dff31da651_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第二十六条（节选）　建立健全守信激励制度。
地方行动与政策成效分开记录
-/
def check_57dff31da651_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "守信激励制度"⟩
theorem rule_57dff31da651_26 (e : Evidence) (f : String → Fact) :
    ((review check_57dff31da651_26 e).1 = .recorded ↔
      check_57dff31da651_26.verbs ≠ [] ∧ e.scope check_57dff31da651_26.context = .yes ∧
      e.sameSubject check_57dff31da651_26.subject = .yes ∧
      ∀ v ∈ check_57dff31da651_26.verbs, e.measure v check_57dff31da651_26.subject = .yes) ∧
    review check_57dff31da651_26 {e with outcome := f} = ((review check_57dff31da651_26 e).1, f check_57dff31da651_26.subject) :=
  ⟨recorded_iff check_57dff31da651_26 e, outcome_independent check_57dff31da651_26 e f⟩
example : tests check_57dff31da651_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第六条（节选）　加强闽台种业合作与交流。
地方行动与政策成效分开记录
-/
def check_8bdf4ba8a836_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "闽台种业合作与交流"⟩
theorem rule_8bdf4ba8a836_6 (e : Evidence) (f : String → Fact) :
    ((review check_8bdf4ba8a836_6 e).1 = .recorded ↔
      check_8bdf4ba8a836_6.verbs ≠ [] ∧ e.scope check_8bdf4ba8a836_6.context = .yes ∧
      e.sameSubject check_8bdf4ba8a836_6.subject = .yes ∧
      ∀ v ∈ check_8bdf4ba8a836_6.verbs, e.measure v check_8bdf4ba8a836_6.subject = .yes) ∧
    review check_8bdf4ba8a836_6 {e with outcome := f} = ((review check_8bdf4ba8a836_6 e).1, f check_8bdf4ba8a836_6.subject) :=
  ⟨recorded_iff check_8bdf4ba8a836_6 e, outcome_independent check_8bdf4ba8a836_6 e f⟩
example : tests check_8bdf4ba8a836_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第三十条（节选）　鼓励种子生产经营者、品种选育者依法成立种子行业协会，加强行业自律，维护成员合法权益，促进依法诚信经营，为成员和行业发展提供技术培训、信用建设、市场营销和咨询等服务。
地方行动与政策成效分开记录
-/
def check_8bdf4ba8a836_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "种子生产经营者、品种选育者依法成立种子行业协会，加强行业自律，维护成员合法权益，促进依法诚信经营，为成员和行业发展提供技术培训、信用建设、市场营销和咨询等服务"⟩
theorem rule_8bdf4ba8a836_30 (e : Evidence) (f : String → Fact) :
    ((review check_8bdf4ba8a836_30 e).1 = .recorded ↔
      check_8bdf4ba8a836_30.verbs ≠ [] ∧ e.scope check_8bdf4ba8a836_30.context = .yes ∧
      e.sameSubject check_8bdf4ba8a836_30.subject = .yes ∧
      ∀ v ∈ check_8bdf4ba8a836_30.verbs, e.measure v check_8bdf4ba8a836_30.subject = .yes) ∧
    review check_8bdf4ba8a836_30 {e with outcome := f} = ((review check_8bdf4ba8a836_30 e).1, f check_8bdf4ba8a836_30.subject) :=
  ⟨recorded_iff check_8bdf4ba8a836_30 e, outcome_independent check_8bdf4ba8a836_30 e f⟩
example : tests check_8bdf4ba8a836_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四条（节选）　健全完善保障老年人权益的各项制度，改善和保障老年人生活、健康、安全以及参与社会发展的条件，关心老年人的精神文化需求，实现老有所养、老有所医、老有所学、老有所为、老有所乐。
地方行动与政策成效分开记录
-/
def check_852b3b54a213_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "完善保障老年人权益的各项制度，改善和保障老年人生活、健康、安全以及参与社会发展的条件，关心老年人的精神文化需求，实现老有所养、老有所医、老有所学、老有所为、老有所乐"⟩
theorem rule_852b3b54a213_4 (e : Evidence) (f : String → Fact) :
    ((review check_852b3b54a213_4 e).1 = .recorded ↔
      check_852b3b54a213_4.verbs ≠ [] ∧ e.scope check_852b3b54a213_4.context = .yes ∧
      e.sameSubject check_852b3b54a213_4.subject = .yes ∧
      ∀ v ∈ check_852b3b54a213_4.verbs, e.measure v check_852b3b54a213_4.subject = .yes) ∧
    review check_852b3b54a213_4 {e with outcome := f} = ((review check_852b3b54a213_4 e).1, f check_852b3b54a213_4.subject) :=
  ⟨recorded_iff check_852b3b54a213_4 e, outcome_independent check_852b3b54a213_4 e f⟩
example : tests check_852b3b54a213_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十条（节选）　实行阶梯电价、峰谷分时电价和蓄冷、蓄热以及其他蓄能电价等价格制度，鼓励电力用户合理调整用电负荷；
地方行动与政策成效分开记录
-/
def check_d3d7983851b4_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "阶梯电价、峰谷分时电价和蓄冷、蓄热以及其他蓄能电价等价格制度，鼓励电力用户合理调整用电负荷"⟩
theorem rule_d3d7983851b4_40 (e : Evidence) (f : String → Fact) :
    ((review check_d3d7983851b4_40 e).1 = .recorded ↔
      check_d3d7983851b4_40.verbs ≠ [] ∧ e.scope check_d3d7983851b4_40.context = .yes ∧
      e.sameSubject check_d3d7983851b4_40.subject = .yes ∧
      ∀ v ∈ check_d3d7983851b4_40.verbs, e.measure v check_d3d7983851b4_40.subject = .yes) ∧
    review check_d3d7983851b4_40 {e with outcome := f} = ((review check_d3d7983851b4_40 e).1, f check_d3d7983851b4_40.subject) :=
  ⟨recorded_iff check_d3d7983851b4_40 e, outcome_independent check_d3d7983851b4_40 e f⟩
example : tests check_d3d7983851b4_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第十一条（节选）　建立健全行政执法和刑事司法衔接机制，完善行政执法机关与监察机关、公安机关、检察机关、审判机关的信息共享、案件移送等制度。
地方行动与政策成效分开记录
-/
def check_10af3cef6da8_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "行政执法和刑事司法衔接机制，完善行政执法机关与监察机关、公安机关、检察机关、审判机关的信息共享、案件移送等制度"⟩
theorem rule_10af3cef6da8_11 (e : Evidence) (f : String → Fact) :
    ((review check_10af3cef6da8_11 e).1 = .recorded ↔
      check_10af3cef6da8_11.verbs ≠ [] ∧ e.scope check_10af3cef6da8_11.context = .yes ∧
      e.sameSubject check_10af3cef6da8_11.subject = .yes ∧
      ∀ v ∈ check_10af3cef6da8_11.verbs, e.measure v check_10af3cef6da8_11.subject = .yes) ∧
    review check_10af3cef6da8_11 {e with outcome := f} = ((review check_10af3cef6da8_11 e).1, f check_10af3cef6da8_11.subject) :=
  ⟨recorded_iff check_10af3cef6da8_11 e, outcome_independent check_10af3cef6da8_11 e f⟩
example : tests check_10af3cef6da8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
