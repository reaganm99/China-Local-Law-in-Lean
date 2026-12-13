import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第十条（节选）　市人民政府应当向县（市）区人民政府和开发区管委会以及纳入市级工业节能监督管理的重点用能单位下达年度节能目标；县（市）区人民政府和开发区管委会应当向纳入本级工业节能监督管理的重点用能单位和其他用能单位下达年度节能目标。
同句分段核对义务与义务
-/
def check_0939d49d0a2d_10 : Rule :=
  ⟨⟨"市人民政府", .duty, "向县（市）区人民政府和开发区管委会以及纳入市级工业节能监督管理的重点用能单位下达年度节能目标"⟩, ⟨"县（市）区人民政府和开发区管委会", .duty, "向纳入本级工业节能监督管理的重点用能单位和其他用能单位下达年度节能目标"⟩⟩
theorem rule_0939d49d0a2d_10 (a b : Evidence) :
    review check_0939d49d0a2d_10 a b =
      (interpret check_0939d49d0a2d_10.first.mode .yes, interpret check_0939d49d0a2d_10.second.mode .yes) ↔
      (a.applies check_0939d49d0a2d_10.first = .yes ∧ a.occurrence check_0939d49d0a2d_10.first = .yes) ∧
      (b.applies check_0939d49d0a2d_10.second = .yes ∧ b.occurrence check_0939d49d0a2d_10.second = .yes) :=
  review_iff check_0939d49d0a2d_10 a b
example : tests check_0939d49d0a2d_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第七条（节选）　死亡者的遗体应当尽快运送至专门存尸场所，不得随意存放。
同句分段核对义务与禁止
-/
def check_2db5647f2741_7 : Rule :=
  ⟨⟨"死亡者的遗体", .duty, "尽快运送至专门存尸场所"⟩, ⟨"", .ban, "随意存放"⟩⟩
theorem rule_2db5647f2741_7 (a b : Evidence) :
    review check_2db5647f2741_7 a b =
      (interpret check_2db5647f2741_7.first.mode .yes, interpret check_2db5647f2741_7.second.mode .yes) ↔
      (a.applies check_2db5647f2741_7.first = .yes ∧ a.occurrence check_2db5647f2741_7.first = .yes) ∧
      (b.applies check_2db5647f2741_7.second = .yes ∧ b.occurrence check_2db5647f2741_7.second = .yes) :=
  review_iff check_2db5647f2741_7 a b
example : tests check_2db5647f2741_7 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十八条（节选）　物业共用部位、共用设施设备的大修、中修和更新、改造费用，应当通过物业专项维修资金予以列支，不得计入物业服务支出或者物业服务成本。
同句分段核对义务与禁止
-/
def check_eb7a7c354e0f_58 : Rule :=
  ⟨⟨"物业共用部位、共用设施设备的大修、中修和更新、改造费用，", .duty, "通过物业专项维修资金予以列支"⟩, ⟨"", .ban, "计入物业服务支出或者物业服务成本"⟩⟩
theorem rule_eb7a7c354e0f_58 (a b : Evidence) :
    review check_eb7a7c354e0f_58 a b =
      (interpret check_eb7a7c354e0f_58.first.mode .yes, interpret check_eb7a7c354e0f_58.second.mode .yes) ↔
      (a.applies check_eb7a7c354e0f_58.first = .yes ∧ a.occurrence check_eb7a7c354e0f_58.first = .yes) ∧
      (b.applies check_eb7a7c354e0f_58.second = .yes ∧ b.occurrence check_eb7a7c354e0f_58.second = .yes) :=
  review_iff check_eb7a7c354e0f_58 a b
example : tests check_eb7a7c354e0f_58 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
