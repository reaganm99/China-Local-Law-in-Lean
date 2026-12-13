import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第十四条（节选）　市区主、次道路两侧的单位和经营者，应当按城市市容环境卫生行政主管部门划定的责任区，履行包秩序、包绿化、包卫生的责任。
义务履行逐份记录核对
-/
def check_17f102269b67_14 : Rule :=
  ⟨"市区主、次道路两侧的单位和经营者", .duty, "按城市市容环境卫生行政主管部门划定的责任区，履行包秩序、包绿化、包卫生的责任"⟩
theorem rule_17f102269b67_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_17f102269b67_14 s allSeen xs = positive check_17f102269b67_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_17f102269b67_14 x) ∧
    (review check_17f102269b67_14 s allSeen xs = negative check_17f102269b67_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_17f102269b67_14 xs = .no) :=
  ⟨positive_iff check_17f102269b67_14 s allSeen xs, negative_iff check_17f102269b67_14 s allSeen xs⟩
example : tests check_17f102269b67_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第三条（节选）　发展与改革、国土资源、规划、建设、城市绿化、环保、民政、文化等部门以及风景名胜区管理机构应当各司其职，共同做好山林保护工作。
义务履行逐份记录核对
-/
def check_3c4888a1fbf9_3 : Rule :=
  ⟨"发展与改革、国土资源、规划、建设、城市绿化、环保、民政、文化等部门以及风景名胜区管理机构", .duty, "各司其职，共同做好山林保护工作"⟩
theorem rule_3c4888a1fbf9_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c4888a1fbf9_3 s allSeen xs = positive check_3c4888a1fbf9_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c4888a1fbf9_3 x) ∧
    (review check_3c4888a1fbf9_3 s allSeen xs = negative check_3c4888a1fbf9_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c4888a1fbf9_3 xs = .no) :=
  ⟨positive_iff check_3c4888a1fbf9_3 s allSeen xs, negative_iff check_3c4888a1fbf9_3 s allSeen xs⟩
example : tests check_3c4888a1fbf9_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第七条（节选）　有关单位和个人应当予以配合。
义务履行逐份记录核对
-/
def check_352ab8a51149_7 : Rule :=
  ⟨"有关单位和个人", .duty, "予以配合"⟩
theorem rule_352ab8a51149_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_352ab8a51149_7 s allSeen xs = positive check_352ab8a51149_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_352ab8a51149_7 x) ∧
    (review check_352ab8a51149_7 s allSeen xs = negative check_352ab8a51149_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_352ab8a51149_7 xs = .no) :=
  ⟨positive_iff check_352ab8a51149_7 s allSeen xs, negative_iff check_352ab8a51149_7 s allSeen xs⟩
example : tests check_352ab8a51149_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第四十条（节选）　环境卫生、物业服务、再生资源、农贸市场、餐饮服务等相关行业协会应当通过行业自律规范引导、督促会员单位参与生活垃圾源头减量和分类活动。
义务履行逐份记录核对
-/
def check_ccf36245318f_40 : Rule :=
  ⟨"环境卫生、物业服务、再生资源、农贸市场、餐饮服务等相关行业协会", .duty, "通过行业自律规范引导、督促会员单位参与生活垃圾源头减量和分类活动"⟩
theorem rule_ccf36245318f_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_ccf36245318f_40 s allSeen xs = positive check_ccf36245318f_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ccf36245318f_40 x) ∧
    (review check_ccf36245318f_40 s allSeen xs = negative check_ccf36245318f_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ccf36245318f_40 xs = .no) :=
  ⟨positive_iff check_ccf36245318f_40 s allSeen xs, negative_iff check_ccf36245318f_40 s allSeen xs⟩
example : tests check_ccf36245318f_40 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第五条（节选）　市、县（市）、铜山区、贾汪区人民政府有关部门应当各司其职，共同做好节约用水工作。
义务履行逐份记录核对
-/
def check_0ff0dd7d5023_5 : Rule :=
  ⟨"市、县（市）、铜山区、贾汪区人民政府有关部门", .duty, "各司其职，共同做好节约用水工作"⟩
theorem rule_0ff0dd7d5023_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ff0dd7d5023_5 s allSeen xs = positive check_0ff0dd7d5023_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ff0dd7d5023_5 x) ∧
    (review check_0ff0dd7d5023_5 s allSeen xs = negative check_0ff0dd7d5023_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ff0dd7d5023_5 xs = .no) :=
  ⟨positive_iff check_0ff0dd7d5023_5 s allSeen xs, negative_iff check_0ff0dd7d5023_5 s allSeen xs⟩
example : tests check_0ff0dd7d5023_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第十七条（节选）　审计机关应当对征收、收取以及使用情况进行审计。
义务履行逐份记录核对
-/
def check_0ff0dd7d5023_17 : Rule :=
  ⟨"审计机关", .duty, "对征收、收取以及使用情况进行审计"⟩
theorem rule_0ff0dd7d5023_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ff0dd7d5023_17 s allSeen xs = positive check_0ff0dd7d5023_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ff0dd7d5023_17 x) ∧
    (review check_0ff0dd7d5023_17 s allSeen xs = negative check_0ff0dd7d5023_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ff0dd7d5023_17 xs = .no) :=
  ⟨positive_iff check_0ff0dd7d5023_17 s allSeen xs, negative_iff check_0ff0dd7d5023_17 s allSeen xs⟩
example : tests check_0ff0dd7d5023_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
