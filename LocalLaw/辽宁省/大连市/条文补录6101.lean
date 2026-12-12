import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十三条（节选）　代表团团长的主要职责是：（一）召集并主持代表团全体会议；（二）组织代表团审议会议议案和审议、审查有关报告；
列举前两项归类核对
-/
def check_212099df0f53_13 : Rule :=
  ⟨"代表团团长的主要职责是", .member, "召集并主持代表团全体会议", "组织代表团审议会议议案和审议、审查有关报告"⟩
theorem rule_212099df0f53_13 (e : Evidence) (i : Position) :
    review check_212099df0f53_13 e i = .listed ↔
    e.applies check_212099df0f53_13 i (words check_212099df0f53_13 i) = .yes ∧
    e.fact check_212099df0f53_13 i (words check_212099df0f53_13 i) = .yes :=
  positive_iff check_212099df0f53_13 e i
example : tests check_212099df0f53_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十八条（节选）　主席团常务主席的职责是：（一）召集并主持主席团会议；（二）对属于主席团职权范围内的事项向主席团提出建议；
列举前两项归类核对
-/
def check_212099df0f53_18 : Rule :=
  ⟨"主席团常务主席的职责是", .member, "召集并主持主席团会议", "对属于主席团职权范围内的事项向主席团提出建议"⟩
theorem rule_212099df0f53_18 (e : Evidence) (i : Position) :
    review check_212099df0f53_18 e i = .listed ↔
    e.applies check_212099df0f53_18 i (words check_212099df0f53_18 i) = .yes ∧
    e.fact check_212099df0f53_18 i (words check_212099df0f53_18 i) = .yes :=
  positive_iff check_212099df0f53_18 e i
example : tests check_212099df0f53_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十一条（节选）　秘书处的主要职责是：（一）负责会议组织、服务、保障、文件起草等工作；（二）联络协调各代表团、秘书处各工作机构的具体事宜；
列举前两项归类核对
-/
def check_212099df0f53_21 : Rule :=
  ⟨"秘书处的主要职责是", .member, "负责会议组织、服务、保障、文件起草等工作", "联络协调各代表团、秘书处各工作机构的具体事宜"⟩
theorem rule_212099df0f53_21 (e : Evidence) (i : Position) :
    review check_212099df0f53_21 e i = .listed ↔
    e.applies check_212099df0f53_21 i (words check_212099df0f53_21 i) = .yes ∧
    e.fact check_212099df0f53_21 i (words check_212099df0f53_21 i) = .yes :=
  positive_iff check_212099df0f53_21 e i
example : tests check_212099df0f53_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第四十九条（节选）　乡镇人民政府、街道办事处应当按照职责对本辖区生产经营单位安全生产状况进行监督检查，并行使下列职权：（一）进入生产经营单位进行检查，调阅有关资料，向有关单位和人员了解情况；（二）对检查中发现的安全生产违法行为，督促当场予以纠正或者限期改正；
列举前两项归类核对
-/
def check_a35407d43299_49 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当按照职责对本辖区生产经营单位安全生产状况进行监督检查，并行使下列职权", .member, "进入生产经营单位进行检查，调阅有关资料，向有关单位和人员了解情况", "对检查中发现的安全生产违法行为，督促当场予以纠正或者限期改正"⟩
theorem rule_a35407d43299_49 (e : Evidence) (i : Position) :
    review check_a35407d43299_49 e i = .listed ↔
    e.applies check_a35407d43299_49 i (words check_a35407d43299_49 i) = .yes ∧
    e.fact check_a35407d43299_49 i (words check_a35407d43299_49 i) = .yes :=
  positive_iff check_a35407d43299_49 e i
example : tests check_a35407d43299_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第六条（节选）　教育督导机构的主要职责：（一）统筹规划并组织实施教育督导工作，按照国家有关规定拟订教育督导评估标准和工作方案，指导下级教育督导机构的工作；（二）监督、检查本级人民政府有关部门和下级人民政府依法履行教育工作职责情况；
列举前两项归类核对
-/
def check_d7e5847b1a5c_6 : Rule :=
  ⟨"教育督导机构的主要职责", .member, "统筹规划并组织实施教育督导工作，按照国家有关规定拟订教育督导评估标准和工作方案，指导下级教育督导机构的工作", "监督、检查本级人民政府有关部门和下级人民政府依法履行教育工作职责情况"⟩
theorem rule_d7e5847b1a5c_6 (e : Evidence) (i : Position) :
    review check_d7e5847b1a5c_6 e i = .listed ↔
    e.applies check_d7e5847b1a5c_6 i (words check_d7e5847b1a5c_6 i) = .yes ∧
    e.fact check_d7e5847b1a5c_6 i (words check_d7e5847b1a5c_6 i) = .yes :=
  positive_iff check_d7e5847b1a5c_6 e i
example : tests check_d7e5847b1a5c_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第八条（节选）　督学的主要职责：（一）按照教育督导机构的安排参加教育督导工作；（二）为本级人民政府及其教育行政部门重大教育决策提供咨询意见；
列举前两项归类核对
-/
def check_d7e5847b1a5c_8 : Rule :=
  ⟨"督学的主要职责", .member, "按照教育督导机构的安排参加教育督导工作", "为本级人民政府及其教育行政部门重大教育决策提供咨询意见"⟩
theorem rule_d7e5847b1a5c_8 (e : Evidence) (i : Position) :
    review check_d7e5847b1a5c_8 e i = .listed ↔
    e.applies check_d7e5847b1a5c_8 i (words check_d7e5847b1a5c_8 i) = .yes ∧
    e.fact check_d7e5847b1a5c_8 i (words check_d7e5847b1a5c_8 i) = .yes :=
  positive_iff check_d7e5847b1a5c_8 e i
example : tests check_d7e5847b1a5c_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第四十七条（节选）　水土保持设施包括：（一）水平阶（带）、梯田、鱼鳞坑、竹节壕、塘坝、蓄水池、截（排）水沟、沉沙池、沟头防护、跌水等设施；（二）拦沙坝、挡土墙、护坡、护堤、谷坊等设施；
列举前两项归类核对
-/
def check_fe93f5db987d_47 : Rule :=
  ⟨"水土保持设施包括", .member, "水平阶（带）、梯田、鱼鳞坑、竹节壕、塘坝、蓄水池、截（排）水沟、沉沙池、沟头防护、跌水等设施", "拦沙坝、挡土墙、护坡、护堤、谷坊等设施"⟩
theorem rule_fe93f5db987d_47 (e : Evidence) (i : Position) :
    review check_fe93f5db987d_47 e i = .listed ↔
    e.applies check_fe93f5db987d_47 i (words check_fe93f5db987d_47 i) = .yes ∧
    e.fact check_fe93f5db987d_47 i (words check_fe93f5db987d_47 i) = .yes :=
  positive_iff check_fe93f5db987d_47 e i
example : tests check_fe93f5db987d_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第四十二条（节选）　物业服务人享有以下权利：（一）根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理；（二）依照国家、省、市有关规定和物业服务合同约定收取服务费用；
列举前两项归类核对
-/
def check_588eaf6617b7_42 : Rule :=
  ⟨"物业服务人享有以下权利", .member, "根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理", "依照国家、省、市有关规定和物业服务合同约定收取服务费用"⟩
theorem rule_588eaf6617b7_42 (e : Evidence) (i : Position) :
    review check_588eaf6617b7_42 e i = .listed ↔
    e.applies check_588eaf6617b7_42 i (words check_588eaf6617b7_42 i) = .yes ∧
    e.fact check_588eaf6617b7_42 i (words check_588eaf6617b7_42 i) = .yes :=
  positive_iff check_588eaf6617b7_42 e i
example : tests check_588eaf6617b7_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第十一条（节选）　基础信息主要包括下列内容：（一）自然人身份识别信息和职业信息；（二）法人和非法人组织的登记注册基本情况，法定代表人、董事、监事以及其他主要经营管理者的基本情况，认证认可信息，行政许可或者资质信息；
列举前两项归类核对
-/
def check_d15e3820234d_11 : Rule :=
  ⟨"基础信息主要包括下列内容", .member, "自然人身份识别信息和职业信息", "法人和非法人组织的登记注册基本情况，法定代表人、董事、监事以及其他主要经营管理者的基本情况，认证认可信息，行政许可或者资质信息"⟩
theorem rule_d15e3820234d_11 (e : Evidence) (i : Position) :
    review check_d15e3820234d_11 e i = .listed ↔
    e.applies check_d15e3820234d_11 i (words check_d15e3820234d_11 i) = .yes ∧
    e.fact check_d15e3820234d_11 i (words check_d15e3820234d_11 i) = .yes :=
  positive_iff check_d15e3820234d_11 e i
example : tests check_d15e3820234d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十九条（节选）　电信业务经营者应当对其建设的通信基础设施履行以下保护职责：（一）健全通信基础设施日常巡查、维护、检修制度，及时发现、处理受损通信基础设施；（二）健全落实通信基础设施安全分级保护、风险评估制度；
列举前两项分别核对
-/
def check_b27b22a96bca_19 : Rule :=
  ⟨"电信业务经营者应当对其建设的通信基础设施履行以下保护职责", .must, "健全通信基础设施日常巡查、维护、检修制度，及时发现、处理受损通信基础设施", "健全落实通信基础设施安全分级保护、风险评估制度"⟩
theorem rule_b27b22a96bca_19 (e : Evidence) (i : Position) :
    review check_b27b22a96bca_19 e i = .fulfilled ↔
    e.applies check_b27b22a96bca_19 i (words check_b27b22a96bca_19 i) = .yes ∧
    e.fact check_b27b22a96bca_19 i (words check_b27b22a96bca_19 i) = .yes :=
  positive_iff check_b27b22a96bca_19 e i
example : tests check_b27b22a96bca_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
