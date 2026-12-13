import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第三十九条（节选）　市、镇人民政府可以依托市属国有企业或者金融机构设立人才创新创业投资专项资金，促进社会资本支持人才在本市创新创业。
可选行为逐份记录核对
-/
def check_cc1e4a14e134_39 : Rule :=
  ⟨"市、镇人民政府", .permission, "依托市属国有企业或者金融机构设立人才创新创业投资专项资金，促进社会资本支持人才在本市创新创业"⟩
theorem rule_cc1e4a14e134_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_cc1e4a14e134_39 s allSeen xs = positive check_cc1e4a14e134_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cc1e4a14e134_39 x) ∧
    (review check_cc1e4a14e134_39 s allSeen xs = negative check_cc1e4a14e134_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cc1e4a14e134_39 xs = .no) :=
  ⟨positive_iff check_cc1e4a14e134_39 s allSeen xs, negative_iff check_cc1e4a14e134_39 s allSeen xs⟩
example : tests check_cc1e4a14e134_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第五十二条（节选）　市、镇人民政府、街道办事处可以通过提供购房补贴、租房补贴、贷款贴息或者新建、购买、租赁、配建、改建人才公寓等方式，多渠道为人才提供住房保障。
可选行为逐份记录核对
-/
def check_cc1e4a14e134_52 : Rule :=
  ⟨"市、镇人民政府、街道办事处", .permission, "通过提供购房补贴、租房补贴、贷款贴息或者新建、购买、租赁、配建、改建人才公寓等方式，多渠道为人才提供住房保障"⟩
theorem rule_cc1e4a14e134_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_cc1e4a14e134_52 s allSeen xs = positive check_cc1e4a14e134_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cc1e4a14e134_52 x) ∧
    (review check_cc1e4a14e134_52 s allSeen xs = negative check_cc1e4a14e134_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cc1e4a14e134_52 xs = .no) :=
  ⟨positive_iff check_cc1e4a14e134_52 s allSeen xs, negative_iff check_cc1e4a14e134_52 s allSeen xs⟩
example : tests check_cc1e4a14e134_52 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第二十六条（节选）　市市场监管主管部门应当每五年对实行政府指导价、政府定价的停车场收费标准进行评估，评估结果作为调整收费标准的依据。
义务履行逐份记录核对
-/
def check_f0c272dc9683_26 : Rule :=
  ⟨"市市场监管主管部门", .duty, "每五年对实行政府指导价、政府定价的停车场收费标准进行评估，评估结果作为调整收费标准的依据"⟩
theorem rule_f0c272dc9683_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_f0c272dc9683_26 s allSeen xs = positive check_f0c272dc9683_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f0c272dc9683_26 x) ∧
    (review check_f0c272dc9683_26 s allSeen xs = negative check_f0c272dc9683_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f0c272dc9683_26 xs = .no) :=
  ⟨positive_iff check_f0c272dc9683_26 s allSeen xs, negative_iff check_f0c272dc9683_26 s allSeen xs⟩
example : tests check_f0c272dc9683_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第十八条（节选）　市生态环境、水行政、自然资源、农业农村等部门以及有关镇人民政府应当与珠海市有关部门、有关区人民政府协商解决前山河流域保护的有关事项；
义务履行逐份记录核对
-/
def check_07cf58786979_18 : Rule :=
  ⟨"市生态环境、水行政、自然资源、农业农村等部门以及有关镇人民政府", .duty, "与珠海市有关部门、有关区人民政府协商解决前山河流域保护的有关事项"⟩
theorem rule_07cf58786979_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_07cf58786979_18 s allSeen xs = positive check_07cf58786979_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_07cf58786979_18 x) ∧
    (review check_07cf58786979_18 s allSeen xs = negative check_07cf58786979_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_07cf58786979_18 xs = .no) :=
  ⟨positive_iff check_07cf58786979_18 s allSeen xs, negative_iff check_07cf58786979_18 s allSeen xs⟩
example : tests check_07cf58786979_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第二十八条（节选）　镇人民政府、街道办事处应当在道路两侧、居住区和人流密集地区，设置封闭式垃圾容器、果皮箱等设施。
义务履行逐份记录核对
-/
def check_1efbe0267573_28 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "在道路两侧、居住区和人流密集地区，设置封闭式垃圾容器、果皮箱等设施"⟩
theorem rule_1efbe0267573_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_1efbe0267573_28 s allSeen xs = positive check_1efbe0267573_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1efbe0267573_28 x) ∧
    (review check_1efbe0267573_28 s allSeen xs = negative check_1efbe0267573_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1efbe0267573_28 xs = .no) :=
  ⟨positive_iff check_1efbe0267573_28 s allSeen xs, negative_iff check_1efbe0267573_28 s allSeen xs⟩
example : tests check_1efbe0267573_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第三十二条（节选）　市精神文明建设委员会办事机构应当会同民政、教育、妇联等主管部门和组织，开展文明家庭创建活动，建立各级文明家庭的评选表彰工作机制；
义务履行逐份记录核对
-/
def check_26b1e29f03cf_32 : Rule :=
  ⟨"市精神文明建设委员会办事机构", .duty, "会同民政、教育、妇联等主管部门和组织，开展文明家庭创建活动，建立各级文明家庭的评选表彰工作机制"⟩
theorem rule_26b1e29f03cf_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_26b1e29f03cf_32 s allSeen xs = positive check_26b1e29f03cf_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_26b1e29f03cf_32 x) ∧
    (review check_26b1e29f03cf_32 s allSeen xs = negative check_26b1e29f03cf_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_26b1e29f03cf_32 xs = .no) :=
  ⟨positive_iff check_26b1e29f03cf_32 s allSeen xs, negative_iff check_26b1e29f03cf_32 s allSeen xs⟩
example : tests check_26b1e29f03cf_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
