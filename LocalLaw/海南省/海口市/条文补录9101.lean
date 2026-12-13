import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第六十条（节选）　市人大常委会应当根据法律、法规或者经济社会发展需要，及时组织市人民代表大会专门委员会、市人大常委会工作机构、市人民政府有关部门和相关组织清理地方性法规。
义务履行逐份记录核对
-/
def check_8857ef91bd5b_60 : Rule :=
  ⟨"市人大常委会", .duty, "根据法律、法规或者经济社会发展需要，及时组织市人民代表大会专门委员会、市人大常委会工作机构、市人民政府有关部门和相关组织清理地方性法规"⟩
theorem rule_8857ef91bd5b_60 (s allSeen : Fact) (xs : List Entry) :
    (review check_8857ef91bd5b_60 s allSeen xs = positive check_8857ef91bd5b_60.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8857ef91bd5b_60 x) ∧
    (review check_8857ef91bd5b_60 s allSeen xs = negative check_8857ef91bd5b_60.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8857ef91bd5b_60 xs = .no) :=
  ⟨positive_iff check_8857ef91bd5b_60 s allSeen xs, negative_iff check_8857ef91bd5b_60 s allSeen xs⟩
example : tests check_8857ef91bd5b_60 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第十八条（节选）　宠物饲养人或者管理人应当采取有效措施，避免宠物发出的噪声干扰他人正常生活、工作和学习。
义务履行逐份记录核对
-/
def check_c6b1965e2153_18 : Rule :=
  ⟨"宠物饲养人或者管理人", .duty, "采取有效措施，避免宠物发出的噪声干扰他人正常生活、工作和学习"⟩
theorem rule_c6b1965e2153_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_c6b1965e2153_18 s allSeen xs = positive check_c6b1965e2153_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c6b1965e2153_18 x) ∧
    (review check_c6b1965e2153_18 s allSeen xs = negative check_c6b1965e2153_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c6b1965e2153_18 xs = .no) :=
  ⟨positive_iff check_c6b1965e2153_18 s allSeen xs, negative_iff check_c6b1965e2153_18 s allSeen xs⟩
example : tests check_c6b1965e2153_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第十条（节选）　市有关行政主管部门应当对公共性质的公园绿地依法办理有关产权证书。
义务履行逐份记录核对
-/
def check_478a8727bc8a_10 : Rule :=
  ⟨"市有关行政主管部门", .duty, "对公共性质的公园绿地依法办理有关产权证书"⟩
theorem rule_478a8727bc8a_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_478a8727bc8a_10 s allSeen xs = positive check_478a8727bc8a_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_478a8727bc8a_10 x) ∧
    (review check_478a8727bc8a_10 s allSeen xs = negative check_478a8727bc8a_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_478a8727bc8a_10 xs = .no) :=
  ⟨positive_iff check_478a8727bc8a_10 s allSeen xs, negative_iff check_478a8727bc8a_10 s allSeen xs⟩
example : tests check_478a8727bc8a_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二十二条（节选）　市、区人民政府及有关单位应当引导企业开放数据资源和平台计算能力等，支持企业、科研机构及其他单位或者个人创建数字经济领域众创空间、科技企业孵化器和科技企业加速器等创新创业载体，培育协同共生的数字经济产业创新生态。
义务履行逐份记录核对
-/
def check_43fca26123dc_22 : Rule :=
  ⟨"市、区人民政府及有关单位", .duty, "引导企业开放数据资源和平台计算能力等，支持企业、科研机构及其他单位或者个人创建数字经济领域众创空间、科技企业孵化器和科技企业加速器等创新创业载体，培育协同共生的数字经济产业创新生态"⟩
theorem rule_43fca26123dc_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_43fca26123dc_22 s allSeen xs = positive check_43fca26123dc_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_43fca26123dc_22 x) ∧
    (review check_43fca26123dc_22 s allSeen xs = negative check_43fca26123dc_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_43fca26123dc_22 xs = .no) :=
  ⟨positive_iff check_43fca26123dc_22 s allSeen xs, negative_iff check_43fca26123dc_22 s allSeen xs⟩
example : tests check_43fca26123dc_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第二十一条（节选）　燃气经营企业应向用户提供安全用气手册，加强对用户的安全宣传和教育。
义务履行逐份记录核对
-/
def check_a85441047056_21 : Rule :=
  ⟨"燃气经营企业", .duty, "向用户提供安全用气手册，加强对用户的安全宣传和教育"⟩
theorem rule_a85441047056_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_a85441047056_21 s allSeen xs = positive check_a85441047056_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a85441047056_21 x) ∧
    (review check_a85441047056_21 s allSeen xs = negative check_a85441047056_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a85441047056_21 xs = .no) :=
  ⟨positive_iff check_a85441047056_21 s allSeen xs, negative_iff check_a85441047056_21 s allSeen xs⟩
example : tests check_a85441047056_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十八条（节选）　市、区工会、共青团、妇联等人民团体应当根据本行政区域内的科普工作规划并结合各自的特点、联系对象开展科普活动。
义务履行逐份记录核对
-/
def check_beea3571e9a6_18 : Rule :=
  ⟨"市、区工会、共青团、妇联等人民团体", .duty, "根据本行政区域内的科普工作规划并结合各自的特点、联系对象开展科普活动"⟩
theorem rule_beea3571e9a6_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_beea3571e9a6_18 s allSeen xs = positive check_beea3571e9a6_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_beea3571e9a6_18 x) ∧
    (review check_beea3571e9a6_18 s allSeen xs = negative check_beea3571e9a6_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_beea3571e9a6_18 xs = .no) :=
  ⟨positive_iff check_beea3571e9a6_18 s allSeen xs, negative_iff check_beea3571e9a6_18 s allSeen xs⟩
example : tests check_beea3571e9a6_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
