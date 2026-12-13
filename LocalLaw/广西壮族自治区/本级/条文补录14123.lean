import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十五条（节选）　县级以上人民政府应当根据中小企业发展的需要，在国土空间规划中统筹安排必要的用地和设施，为中小企业获得生产经营场所提供便利；
义务履行逐份记录核对
-/
def check_1d5c2d7c2c8b_25 : Rule :=
  ⟨"县级以上人民政府", .duty, "根据中小企业发展的需要，在国土空间规划中统筹安排必要的用地和设施，为中小企业获得生产经营场所提供便利"⟩
theorem rule_1d5c2d7c2c8b_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_1d5c2d7c2c8b_25 s allSeen xs = positive check_1d5c2d7c2c8b_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1d5c2d7c2c8b_25 x) ∧
    (review check_1d5c2d7c2c8b_25 s allSeen xs = negative check_1d5c2d7c2c8b_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1d5c2d7c2c8b_25 xs = .no) :=
  ⟨positive_iff check_1d5c2d7c2c8b_25 s allSeen xs, negative_iff check_1d5c2d7c2c8b_25 s allSeen xs⟩
example : tests check_1d5c2d7c2c8b_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十六条（节选）　各级人民政府应当鼓励和支持发展多种形式适度规模经营，扶持专业大户、家庭农场、农民专业合作社、农业专业化社会化服务组织等新型农业经营主体，加快建立新型农业经营主体支持政策体系；
义务履行逐份记录核对
-/
def check_0abd633ae6c7_26 : Rule :=
  ⟨"各级人民政府", .duty, "鼓励和支持发展多种形式适度规模经营，扶持专业大户、家庭农场、农民专业合作社、农业专业化社会化服务组织等新型农业经营主体，加快建立新型农业经营主体支持政策体系"⟩
theorem rule_0abd633ae6c7_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_0abd633ae6c7_26 s allSeen xs = positive check_0abd633ae6c7_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0abd633ae6c7_26 x) ∧
    (review check_0abd633ae6c7_26 s allSeen xs = negative check_0abd633ae6c7_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0abd633ae6c7_26 xs = .no) :=
  ⟨positive_iff check_0abd633ae6c7_26 s allSeen xs, negative_iff check_0abd633ae6c7_26 s allSeen xs⟩
example : tests check_0abd633ae6c7_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十条（节选）　政府平台公司、大型企业不得利用优势地位拖欠中小企业账款；
禁止行为逐份记录核对
-/
def check_07de1756cc35_20 : Rule :=
  ⟨"政府平台公司、大型企业", .ban, "利用优势地位拖欠中小企业账款"⟩
theorem rule_07de1756cc35_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_07de1756cc35_20 s allSeen xs = positive check_07de1756cc35_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_07de1756cc35_20 x) ∧
    (review check_07de1756cc35_20 s allSeen xs = negative check_07de1756cc35_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_07de1756cc35_20 xs = .no) :=
  ⟨positive_iff check_07de1756cc35_20 s allSeen xs, negative_iff check_07de1756cc35_20 s allSeen xs⟩
example : tests check_07de1756cc35_20 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十四条（节选）　养老服务从业人员应当接受岗前培训；
义务履行逐份记录核对
-/
def check_9d2660b36a4d_54 : Rule :=
  ⟨"养老服务从业人员", .duty, "接受岗前培训"⟩
theorem rule_9d2660b36a4d_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d2660b36a4d_54 s allSeen xs = positive check_9d2660b36a4d_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d2660b36a4d_54 x) ∧
    (review check_9d2660b36a4d_54 s allSeen xs = negative check_9d2660b36a4d_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d2660b36a4d_54 xs = .no) :=
  ⟨positive_iff check_9d2660b36a4d_54 s allSeen xs, negative_iff check_9d2660b36a4d_54 s allSeen xs⟩
example : tests check_9d2660b36a4d_54 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十七条（节选）　县级以上人民政府应当逐年增加公益性农业机械化基础设施、技术推广、培训的投入，把农村机耕道路、规模化育秧（苗）场所、粮食烘干场所等农业机械化基础设施的建设和维护纳入地方年度基础设施计划；
义务履行逐份记录核对
-/
def check_b059cde410f3_27 : Rule :=
  ⟨"县级以上人民政府", .duty, "逐年增加公益性农业机械化基础设施、技术推广、培训的投入，把农村机耕道路、规模化育秧（苗）场所、粮食烘干场所等农业机械化基础设施的建设和维护纳入地方年度基础设施计划"⟩
theorem rule_b059cde410f3_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_b059cde410f3_27 s allSeen xs = positive check_b059cde410f3_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b059cde410f3_27 x) ∧
    (review check_b059cde410f3_27 s allSeen xs = negative check_b059cde410f3_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b059cde410f3_27 xs = .no) :=
  ⟨positive_iff check_b059cde410f3_27 s allSeen xs, negative_iff check_b059cde410f3_27 s allSeen xs⟩
example : tests check_b059cde410f3_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处、村（居）民委员会和有关单位应当给予支持和协助。
义务履行逐份记录核对
-/
def check_b794883fe0ab_29 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村（居）民委员会和有关单位", .duty, "给予支持和协助"⟩
theorem rule_b794883fe0ab_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_b794883fe0ab_29 s allSeen xs = positive check_b794883fe0ab_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b794883fe0ab_29 x) ∧
    (review check_b794883fe0ab_29 s allSeen xs = negative check_b794883fe0ab_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b794883fe0ab_29 xs = .no) :=
  ⟨positive_iff check_b794883fe0ab_29 s allSeen xs, negative_iff check_b794883fe0ab_29 s allSeen xs⟩
example : tests check_b794883fe0ab_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第六条（节选）　各级人民政府应当鼓励和支持科研单位、大专院校和群众性科技组织研究、开发和推广先进适用的农村能源技术和开发新能源、普及能源科技知识；
义务履行逐份记录核对
-/
def check_81c1f7a66fad_6 : Rule :=
  ⟨"各级人民政府", .duty, "鼓励和支持科研单位、大专院校和群众性科技组织研究、开发和推广先进适用的农村能源技术和开发新能源、普及能源科技知识"⟩
theorem rule_81c1f7a66fad_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_81c1f7a66fad_6 s allSeen xs = positive check_81c1f7a66fad_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81c1f7a66fad_6 x) ∧
    (review check_81c1f7a66fad_6 s allSeen xs = negative check_81c1f7a66fad_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81c1f7a66fad_6 xs = .no) :=
  ⟨positive_iff check_81c1f7a66fad_6 s allSeen xs, negative_iff check_81c1f7a66fad_6 s allSeen xs⟩
example : tests check_81c1f7a66fad_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第五条（节选）　外商投资企业工会应尊重投资者的合法权益，支持企业依法搞好生产经营管理。
义务履行逐份记录核对
-/
def check_56290dbb403d_5 : Rule :=
  ⟨"外商投资企业工会", .duty, "尊重投资者的合法权益，支持企业依法搞好生产经营管理"⟩
theorem rule_56290dbb403d_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_56290dbb403d_5 s allSeen xs = positive check_56290dbb403d_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_56290dbb403d_5 x) ∧
    (review check_56290dbb403d_5 s allSeen xs = negative check_56290dbb403d_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_56290dbb403d_5 xs = .no) :=
  ⟨positive_iff check_56290dbb403d_5 s allSeen xs, negative_iff check_56290dbb403d_5 s allSeen xs⟩
example : tests check_56290dbb403d_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第五条（节选）　县级以上人民政府应当把安置归侨的农、林场的发展纳入当地国民经济和社会发展的规划，在水、电、交通等基础设施建设方面给予扶持；
义务履行逐份记录核对
-/
def check_fc59ea3c9b87_5 : Rule :=
  ⟨"县级以上人民政府", .duty, "把安置归侨的农、林场的发展纳入当地国民经济和社会发展的规划，在水、电、交通等基础设施建设方面给予扶持"⟩
theorem rule_fc59ea3c9b87_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_fc59ea3c9b87_5 s allSeen xs = positive check_fc59ea3c9b87_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fc59ea3c9b87_5 x) ∧
    (review check_fc59ea3c9b87_5 s allSeen xs = negative check_fc59ea3c9b87_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fc59ea3c9b87_5 xs = .no) :=
  ⟨positive_iff check_fc59ea3c9b87_5 s allSeen xs, negative_iff check_fc59ea3c9b87_5 s allSeen xs⟩
example : tests check_fc59ea3c9b87_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十一条（节选）　县级以上人民政府应当将残疾人教育纳入教育事业发展总体规划，保障残疾人享有平等接受教育的权利；
义务履行逐份记录核对
-/
def check_aabcd80cb4c1_11 : Rule :=
  ⟨"县级以上人民政府", .duty, "将残疾人教育纳入教育事业发展总体规划，保障残疾人享有平等接受教育的权利"⟩
theorem rule_aabcd80cb4c1_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_aabcd80cb4c1_11 s allSeen xs = positive check_aabcd80cb4c1_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_aabcd80cb4c1_11 x) ∧
    (review check_aabcd80cb4c1_11 s allSeen xs = negative check_aabcd80cb4c1_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_aabcd80cb4c1_11 xs = .no) :=
  ⟨positive_iff check_aabcd80cb4c1_11 s allSeen xs, negative_iff check_aabcd80cb4c1_11 s allSeen xs⟩
example : tests check_aabcd80cb4c1_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十二条（节选）　高速公路经营者应当加强日常养护巡查，保证高速公路及其附属设施完好；
义务履行逐份记录核对
-/
def check_641e3d33b94c_32 : Rule :=
  ⟨"高速公路经营者", .duty, "加强日常养护巡查，保证高速公路及其附属设施完好"⟩
theorem rule_641e3d33b94c_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_641e3d33b94c_32 s allSeen xs = positive check_641e3d33b94c_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_641e3d33b94c_32 x) ∧
    (review check_641e3d33b94c_32 s allSeen xs = negative check_641e3d33b94c_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_641e3d33b94c_32 xs = .no) :=
  ⟨positive_iff check_641e3d33b94c_32 s allSeen xs, negative_iff check_641e3d33b94c_32 s allSeen xs⟩
example : tests check_641e3d33b94c_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十三条（节选）　监理单位应当按照工程监理规范要求对民用建筑节能施工全过程实施监理；
义务履行逐份记录核对
-/
def check_bc71b5b9cbe7_13 : Rule :=
  ⟨"监理单位", .duty, "按照工程监理规范要求对民用建筑节能施工全过程实施监理"⟩
theorem rule_bc71b5b9cbe7_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc71b5b9cbe7_13 s allSeen xs = positive check_bc71b5b9cbe7_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc71b5b9cbe7_13 x) ∧
    (review check_bc71b5b9cbe7_13 s allSeen xs = negative check_bc71b5b9cbe7_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc71b5b9cbe7_13 xs = .no) :=
  ⟨positive_iff check_bc71b5b9cbe7_13 s allSeen xs, negative_iff check_bc71b5b9cbe7_13 s allSeen xs⟩
example : tests check_bc71b5b9cbe7_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第五条（节选）　沿海县级以上人民政府应当加强海洋环境保护法律、法规的宣传，鼓励、支持海洋环境保护科技创新、海洋资源综合利用，推行清洁生产；
义务履行逐份记录核对
-/
def check_14f0bb271a82_5 : Rule :=
  ⟨"沿海县级以上人民政府", .duty, "加强海洋环境保护法律、法规的宣传，鼓励、支持海洋环境保护科技创新、海洋资源综合利用，推行清洁生产"⟩
theorem rule_14f0bb271a82_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_14f0bb271a82_5 s allSeen xs = positive check_14f0bb271a82_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_14f0bb271a82_5 x) ∧
    (review check_14f0bb271a82_5 s allSeen xs = negative check_14f0bb271a82_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_14f0bb271a82_5 xs = .no) :=
  ⟨positive_iff check_14f0bb271a82_5 s allSeen xs, negative_iff check_14f0bb271a82_5 s allSeen xs⟩
example : tests check_14f0bb271a82_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十一条（节选）　消费者权益保护委员会可以根据需要，在乡镇、街道、商场、商品交易市场等消费者集中的地方，设立投诉点。
可选行为逐份记录核对
-/
def check_806d2f66e240_51 : Rule :=
  ⟨"消费者权益保护委员会", .permission, "根据需要，在乡镇、街道、商场、商品交易市场等消费者集中的地方，设立投诉点"⟩
theorem rule_806d2f66e240_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_806d2f66e240_51 s allSeen xs = positive check_806d2f66e240_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_806d2f66e240_51 x) ∧
    (review check_806d2f66e240_51 s allSeen xs = negative check_806d2f66e240_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_806d2f66e240_51 xs = .no) :=
  ⟨positive_iff check_806d2f66e240_51 s allSeen xs, negative_iff check_806d2f66e240_51 s allSeen xs⟩
example : tests check_806d2f66e240_51 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十五条（节选）　公民应当树立全面、均衡、适量、科学的饮食习惯，戒烟限酒；
义务履行逐份记录核对
-/
def check_ffdad61ffdf1_35 : Rule :=
  ⟨"公民", .duty, "树立全面、均衡、适量、科学的饮食习惯，戒烟限酒"⟩
theorem rule_ffdad61ffdf1_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffdad61ffdf1_35 s allSeen xs = positive check_ffdad61ffdf1_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffdad61ffdf1_35 x) ∧
    (review check_ffdad61ffdf1_35 s allSeen xs = negative check_ffdad61ffdf1_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffdad61ffdf1_35 xs = .no) :=
  ⟨positive_iff check_ffdad61ffdf1_35 s allSeen xs, negative_iff check_ffdad61ffdf1_35 s allSeen xs⟩
example : tests check_ffdad61ffdf1_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十二条（节选）　县级以上人民政府自然资源、住房城乡建设等主管部门应当合理规划被污染场地的土地用途，严格控制受污染场地的土地流转；
义务履行逐份记录核对
-/
def check_bb557d6e4999_22 : Rule :=
  ⟨"县级以上人民政府自然资源、住房城乡建设等主管部门", .duty, "合理规划被污染场地的土地用途，严格控制受污染场地的土地流转"⟩
theorem rule_bb557d6e4999_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb557d6e4999_22 s allSeen xs = positive check_bb557d6e4999_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb557d6e4999_22 x) ∧
    (review check_bb557d6e4999_22 s allSeen xs = negative check_bb557d6e4999_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb557d6e4999_22 xs = .no) :=
  ⟨positive_iff check_bb557d6e4999_22 s allSeen xs, negative_iff check_bb557d6e4999_22 s allSeen xs⟩
example : tests check_bb557d6e4999_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十五条（节选）　任何单位或者个人不得擅自改动或者迁移他人的电信线路及其他电信设施；
禁止行为逐份记录核对
-/
def check_26eca55bd551_35 : Rule :=
  ⟨"任何单位或者个人", .ban, "擅自改动或者迁移他人的电信线路及其他电信设施"⟩
theorem rule_26eca55bd551_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_26eca55bd551_35 s allSeen xs = positive check_26eca55bd551_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_26eca55bd551_35 x) ∧
    (review check_26eca55bd551_35 s allSeen xs = negative check_26eca55bd551_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_26eca55bd551_35 xs = .no) :=
  ⟨positive_iff check_26eca55bd551_35 s allSeen xs, negative_iff check_26eca55bd551_35 s allSeen xs⟩
example : tests check_26eca55bd551_35 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十六条（节选）　电梯安装、改造、修理单位应当采取措施确保任何单位或者个人无法擅自启用电梯。
义务履行逐份记录核对
-/
def check_aa9480b84d91_16 : Rule :=
  ⟨"电梯安装、改造、修理单位", .duty, "采取措施确保任何单位或者个人无法擅自启用电梯"⟩
theorem rule_aa9480b84d91_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_aa9480b84d91_16 s allSeen xs = positive check_aa9480b84d91_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_aa9480b84d91_16 x) ∧
    (review check_aa9480b84d91_16 s allSeen xs = negative check_aa9480b84d91_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_aa9480b84d91_16 xs = .no) :=
  ⟨positive_iff check_aa9480b84d91_16 s allSeen xs, negative_iff check_aa9480b84d91_16 s allSeen xs⟩
example : tests check_aa9480b84d91_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第十九条（节选）　各级人民政府应当将科协主管的科学技术馆、青少年科技活动中心等科学技术普及设施，纳入当地市政建设规划；
义务履行逐份记录核对
-/
def check_bcadcf823a91_19 : Rule :=
  ⟨"各级人民政府", .duty, "将科协主管的科学技术馆、青少年科技活动中心等科学技术普及设施，纳入当地市政建设规划"⟩
theorem rule_bcadcf823a91_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_bcadcf823a91_19 s allSeen xs = positive check_bcadcf823a91_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bcadcf823a91_19 x) ∧
    (review check_bcadcf823a91_19 s allSeen xs = negative check_bcadcf823a91_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bcadcf823a91_19 xs = .no) :=
  ⟨positive_iff check_bcadcf823a91_19 s allSeen xs, negative_iff check_bcadcf823a91_19 s allSeen xs⟩
example : tests check_bcadcf823a91_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第七条（节选）　县级以上人民政府统计机构可以在其编制限额内设置统计检查机构和专职统计检查员；
可选行为逐份记录核对
-/
def check_a95482820f0a_7 : Rule :=
  ⟨"县级以上人民政府统计机构", .permission, "在其编制限额内设置统计检查机构和专职统计检查员"⟩
theorem rule_a95482820f0a_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_a95482820f0a_7 s allSeen xs = positive check_a95482820f0a_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a95482820f0a_7 x) ∧
    (review check_a95482820f0a_7 s allSeen xs = negative check_a95482820f0a_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a95482820f0a_7 xs = .no) :=
  ⟨positive_iff check_a95482820f0a_7 s allSeen xs, negative_iff check_a95482820f0a_7 s allSeen xs⟩
example : tests check_a95482820f0a_7 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十一条（节选）　县级以上人民政府应当在预算报告中说明上一年度债券发行、资金使用和偿还、债务风险等情况，本年度举借债务的主要用途、偿还计划等情况；
义务履行逐份记录核对
-/
def check_716111822760_21 : Rule :=
  ⟨"县级以上人民政府", .duty, "在预算报告中说明上一年度债券发行、资金使用和偿还、债务风险等情况，本年度举借债务的主要用途、偿还计划等情况"⟩
theorem rule_716111822760_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_716111822760_21 s allSeen xs = positive check_716111822760_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_716111822760_21 x) ∧
    (review check_716111822760_21 s allSeen xs = negative check_716111822760_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_716111822760_21 xs = .no) :=
  ⟨positive_iff check_716111822760_21 s allSeen xs, negative_iff check_716111822760_21 s allSeen xs⟩
example : tests check_716111822760_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三条（节选）　县级以上人民政府应当加强食品小作坊、小餐饮和食品摊贩的综合治理与监督管理工作，建立健全监督管理机制；
义务履行逐份记录核对
-/
def check_a5651f64cedf_3 : Rule :=
  ⟨"县级以上人民政府", .duty, "加强食品小作坊、小餐饮和食品摊贩的综合治理与监督管理工作，建立健全监督管理机制"⟩
theorem rule_a5651f64cedf_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_a5651f64cedf_3 s allSeen xs = positive check_a5651f64cedf_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a5651f64cedf_3 x) ∧
    (review check_a5651f64cedf_3 s allSeen xs = negative check_a5651f64cedf_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a5651f64cedf_3 xs = .no) :=
  ⟨positive_iff check_a5651f64cedf_3 s allSeen xs, negative_iff check_a5651f64cedf_3 s allSeen xs⟩
example : tests check_a5651f64cedf_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
