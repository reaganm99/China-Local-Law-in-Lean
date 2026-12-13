import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第三十七条（节选）　听证机构应当将听证报告印发听证机构的全体组成人员和提议举行听证会的组织或者个人；
义务履行逐份记录核对
-/
def check_4c4d338f2d56_37 : Rule :=
  ⟨"听证机构", .duty, "将听证报告印发听证机构的全体组成人员和提议举行听证会的组织或者个人"⟩
theorem rule_4c4d338f2d56_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_4c4d338f2d56_37 s allSeen xs = positive check_4c4d338f2d56_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4c4d338f2d56_37 x) ∧
    (review check_4c4d338f2d56_37 s allSeen xs = negative check_4c4d338f2d56_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4c4d338f2d56_37 xs = .no) :=
  ⟨positive_iff check_4c4d338f2d56_37 s allSeen xs, negative_iff check_4c4d338f2d56_37 s allSeen xs⟩
example : tests check_4c4d338f2d56_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二十条（节选）　已婚居民应当以家庭为单位申请住房保障。
义务履行逐份记录核对
-/
def check_7257f4aa1490_20 : Rule :=
  ⟨"已婚居民", .duty, "以家庭为单位申请住房保障"⟩
theorem rule_7257f4aa1490_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_7257f4aa1490_20 s allSeen xs = positive check_7257f4aa1490_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7257f4aa1490_20 x) ∧
    (review check_7257f4aa1490_20 s allSeen xs = negative check_7257f4aa1490_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7257f4aa1490_20 xs = .no) :=
  ⟨positive_iff check_7257f4aa1490_20 s allSeen xs, negative_iff check_7257f4aa1490_20 s allSeen xs⟩
example : tests check_7257f4aa1490_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第六十条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_7257f4aa1490_60 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_7257f4aa1490_60 (s allSeen : Fact) (xs : List Entry) :
    (review check_7257f4aa1490_60 s allSeen xs = positive check_7257f4aa1490_60.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7257f4aa1490_60 x) ∧
    (review check_7257f4aa1490_60 s allSeen xs = negative check_7257f4aa1490_60.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7257f4aa1490_60 xs = .no) :=
  ⟨positive_iff check_7257f4aa1490_60 s allSeen xs, negative_iff check_7257f4aa1490_60 s allSeen xs⟩
example : tests check_7257f4aa1490_60 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第五十九条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_6ddc9235b69d_59 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_6ddc9235b69d_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_6ddc9235b69d_59 s allSeen xs = positive check_6ddc9235b69d_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6ddc9235b69d_59 x) ∧
    (review check_6ddc9235b69d_59 s allSeen xs = negative check_6ddc9235b69d_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6ddc9235b69d_59 xs = .no) :=
  ⟨positive_iff check_6ddc9235b69d_59 s allSeen xs, negative_iff check_6ddc9235b69d_59 s allSeen xs⟩
example : tests check_6ddc9235b69d_59 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第六十四条（节选）　市政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_63f3a9233628_64 : Rule :=
  ⟨"市政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_63f3a9233628_64 (s allSeen : Fact) (xs : List Entry) :
    (review check_63f3a9233628_64 s allSeen xs = positive check_63f3a9233628_64.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_63f3a9233628_64 x) ∧
    (review check_63f3a9233628_64 s allSeen xs = negative check_63f3a9233628_64.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_63f3a9233628_64 xs = .no) :=
  ⟨positive_iff check_63f3a9233628_64 s allSeen xs, negative_iff check_63f3a9233628_64 s allSeen xs⟩
example : tests check_63f3a9233628_64 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第十三条（节选）　管理责任人可以将生态公益林的日常养护及其他专业性工作，委托当地集体经济组织或者有关企业、个人承担，并签订书面委托合同。
可选行为逐份记录核对
-/
def check_19e478816fca_13 : Rule :=
  ⟨"管理责任人", .permission, "将生态公益林的日常养护及其他专业性工作，委托当地集体经济组织或者有关企业、个人承担，并签订书面委托合同"⟩
theorem rule_19e478816fca_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_19e478816fca_13 s allSeen xs = positive check_19e478816fca_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_19e478816fca_13 x) ∧
    (review check_19e478816fca_13 s allSeen xs = negative check_19e478816fca_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_19e478816fca_13 xs = .no) :=
  ⟨positive_iff check_19e478816fca_13 s allSeen xs, negative_iff check_19e478816fca_13 s allSeen xs⟩
example : tests check_19e478816fca_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十四条（节选）　市、区主管部门和街道办事处可以招募志愿者或者通过购买服务等方式，安排志愿者或者专业人员参与生活垃圾分类宣传、引导、督促和服务等活动。
可选行为逐份记录核对
-/
def check_c9757f2a337c_54 : Rule :=
  ⟨"市、区主管部门和街道办事处", .permission, "招募志愿者或者通过购买服务等方式，安排志愿者或者专业人员参与生活垃圾分类宣传、引导、督促和服务等活动"⟩
theorem rule_c9757f2a337c_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_c9757f2a337c_54 s allSeen xs = positive check_c9757f2a337c_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c9757f2a337c_54 x) ∧
    (review check_c9757f2a337c_54 s allSeen xs = negative check_c9757f2a337c_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c9757f2a337c_54 xs = .no) :=
  ⟨positive_iff check_c9757f2a337c_54 s allSeen xs, negative_iff check_c9757f2a337c_54 s allSeen xs⟩
example : tests check_c9757f2a337c_54 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第八条（节选）　职业训练机构应当遵守法律、法规，贯彻国家职业教育方针，保证职业训练质量。
义务履行逐份记录核对
-/
def check_7dfff63d680e_8 : Rule :=
  ⟨"职业训练机构", .duty, "遵守法律、法规，贯彻国家职业教育方针，保证职业训练质量"⟩
theorem rule_7dfff63d680e_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_7dfff63d680e_8 s allSeen xs = positive check_7dfff63d680e_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7dfff63d680e_8 x) ∧
    (review check_7dfff63d680e_8 s allSeen xs = negative check_7dfff63d680e_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7dfff63d680e_8 xs = .no) :=
  ⟨positive_iff check_7dfff63d680e_8 s allSeen xs, negative_iff check_7dfff63d680e_8 s allSeen xs⟩
example : tests check_7dfff63d680e_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第十三条（节选）　市、区水务主管部门应当根据全市年度用水计划、行业用水定额以及相应的产业政策、单位用户的合理用水水平和发展需求等核定单位用户的用水计划。
义务履行逐份记录核对
-/
def check_cbe905faf8ac_13 : Rule :=
  ⟨"市、区水务主管部门", .duty, "根据全市年度用水计划、行业用水定额以及相应的产业政策、单位用户的合理用水水平和发展需求等核定单位用户的用水计划"⟩
theorem rule_cbe905faf8ac_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_cbe905faf8ac_13 s allSeen xs = positive check_cbe905faf8ac_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cbe905faf8ac_13 x) ∧
    (review check_cbe905faf8ac_13 s allSeen xs = negative check_cbe905faf8ac_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cbe905faf8ac_13 xs = .no) :=
  ⟨positive_iff check_cbe905faf8ac_13 s allSeen xs, negative_iff check_cbe905faf8ac_13 s allSeen xs⟩
example : tests check_cbe905faf8ac_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十二条（节选）　市水务主管部门可以会同市税务部门、市财政部门依据本条例制定超定额、超计划用水加价收费征收管理细则。
可选行为逐份记录核对
-/
def check_cbe905faf8ac_22 : Rule :=
  ⟨"市水务主管部门", .permission, "会同市税务部门、市财政部门依据本条例制定超定额、超计划用水加价收费征收管理细则"⟩
theorem rule_cbe905faf8ac_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_cbe905faf8ac_22 s allSeen xs = positive check_cbe905faf8ac_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cbe905faf8ac_22 x) ∧
    (review check_cbe905faf8ac_22 s allSeen xs = negative check_cbe905faf8ac_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cbe905faf8ac_22 xs = .no) :=
  ⟨positive_iff check_cbe905faf8ac_22 s allSeen xs, negative_iff check_cbe905faf8ac_22 s allSeen xs⟩
example : tests check_cbe905faf8ac_22 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第五十一条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_cbe905faf8ac_51 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_cbe905faf8ac_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_cbe905faf8ac_51 s allSeen xs = positive check_cbe905faf8ac_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cbe905faf8ac_51 x) ∧
    (review check_cbe905faf8ac_51 s allSeen xs = negative check_cbe905faf8ac_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cbe905faf8ac_51 xs = .no) :=
  ⟨positive_iff check_cbe905faf8ac_51 s allSeen xs, negative_iff check_cbe905faf8ac_51 s allSeen xs⟩
example : tests check_cbe905faf8ac_51 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
