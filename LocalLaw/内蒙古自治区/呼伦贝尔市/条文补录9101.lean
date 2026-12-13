import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二十一条（节选）　市、旗(市、区)人民政府有关部门、苏木乡镇人民政府和街道办事处应当结合区域自然条件、乡村特点、文化传承等因素在村庄内部和周边、道路两旁、房前屋后开展植树绿化活动，建设小微公园和公共绿地，保护和美化自然景观和田园景观。
义务履行逐份记录核对
-/
def check_23f7c63f326b_21 : Rule :=
  ⟨"市、旗(市、区)人民政府有关部门、苏木乡镇人民政府和街道办事处", .duty, "结合区域自然条件、乡村特点、文化传承等因素在村庄内部和周边、道路两旁、房前屋后开展植树绿化活动，建设小微公园和公共绿地，保护和美化自然景观和田园景观"⟩
theorem rule_23f7c63f326b_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_23f7c63f326b_21 s allSeen xs = positive check_23f7c63f326b_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_23f7c63f326b_21 x) ∧
    (review check_23f7c63f326b_21 s allSeen xs = negative check_23f7c63f326b_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_23f7c63f326b_21 xs = .no) :=
  ⟨positive_iff check_23f7c63f326b_21 s allSeen xs, negative_iff check_23f7c63f326b_21 s allSeen xs⟩
example : tests check_23f7c63f326b_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第三十四条（节选）　旗（市、区）人民政府应当制定和公布本辖区内生活垃圾分类处理具体办法。
义务履行逐份记录核对
-/
def check_23f7c63f326b_34 : Rule :=
  ⟨"旗（市、区）人民政府", .duty, "制定和公布本辖区内生活垃圾分类处理具体办法"⟩
theorem rule_23f7c63f326b_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_23f7c63f326b_34 s allSeen xs = positive check_23f7c63f326b_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_23f7c63f326b_34 x) ∧
    (review check_23f7c63f326b_34 s allSeen xs = negative check_23f7c63f326b_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_23f7c63f326b_34 xs = .no) :=
  ⟨positive_iff check_23f7c63f326b_34 s allSeen xs, negative_iff check_23f7c63f326b_34 s allSeen xs⟩
example : tests check_23f7c63f326b_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第三十七条（节选）　旗（市、区）、苏木乡镇人民政府应当建设、指定废旧物资或者再生资源集中回收点，实行集中封闭管理。
义务履行逐份记录核对
-/
def check_23f7c63f326b_37 : Rule :=
  ⟨"旗（市、区）、苏木乡镇人民政府", .duty, "建设、指定废旧物资或者再生资源集中回收点，实行集中封闭管理"⟩
theorem rule_23f7c63f326b_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_23f7c63f326b_37 s allSeen xs = positive check_23f7c63f326b_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_23f7c63f326b_37 x) ∧
    (review check_23f7c63f326b_37 s allSeen xs = negative check_23f7c63f326b_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_23f7c63f326b_37 xs = .no) :=
  ⟨positive_iff check_23f7c63f326b_37 s allSeen xs, negative_iff check_23f7c63f326b_37 s allSeen xs⟩
example : tests check_23f7c63f326b_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十二条（节选）　旗（市、区）人民政府应当因地制宜建设苏木乡镇、嘎查村集中式供水工程，推进城市供水系统向城市近郊苏木乡镇、嘎查村延伸，促进城乡供水一体化。
义务履行逐份记录核对
-/
def check_23f7c63f326b_52 : Rule :=
  ⟨"旗（市、区）人民政府", .duty, "因地制宜建设苏木乡镇、嘎查村集中式供水工程，推进城市供水系统向城市近郊苏木乡镇、嘎查村延伸，促进城乡供水一体化"⟩
theorem rule_23f7c63f326b_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_23f7c63f326b_52 s allSeen xs = positive check_23f7c63f326b_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_23f7c63f326b_52 x) ∧
    (review check_23f7c63f326b_52 s allSeen xs = negative check_23f7c63f326b_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_23f7c63f326b_52 xs = .no) :=
  ⟨positive_iff check_23f7c63f326b_52 s allSeen xs, negative_iff check_23f7c63f326b_52 s allSeen xs⟩
example : tests check_23f7c63f326b_52 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第六十三条（节选）　苏木乡镇人民政府、嘎查村（居）民委员会应当经常性开展民俗文化活动、文艺演出、讲座展览、电影放映、体育比赛等群众性文体活动。
义务履行逐份记录核对
-/
def check_23f7c63f326b_63 : Rule :=
  ⟨"苏木乡镇人民政府、嘎查村（居）民委员会", .duty, "经常性开展民俗文化活动、文艺演出、讲座展览、电影放映、体育比赛等群众性文体活动"⟩
theorem rule_23f7c63f326b_63 (s allSeen : Fact) (xs : List Entry) :
    (review check_23f7c63f326b_63 s allSeen xs = positive check_23f7c63f326b_63.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_23f7c63f326b_63 x) ∧
    (review check_23f7c63f326b_63 s allSeen xs = negative check_23f7c63f326b_63.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_23f7c63f326b_63 xs = .no) :=
  ⟨positive_iff check_23f7c63f326b_63 s allSeen xs, negative_iff check_23f7c63f326b_63 s allSeen xs⟩
example : tests check_23f7c63f326b_63 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十二条（节选）　市、旗（市、区）人民政府住房和城乡建设主管部门应当将保护要求书面告知历史建筑的保护责任人。
义务履行逐份记录核对
-/
def check_52afc730ab25_22 : Rule :=
  ⟨"市、旗（市、区）人民政府住房和城乡建设主管部门", .duty, "将保护要求书面告知历史建筑的保护责任人"⟩
theorem rule_52afc730ab25_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_52afc730ab25_22 s allSeen xs = positive check_52afc730ab25_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_52afc730ab25_22 x) ∧
    (review check_52afc730ab25_22 s allSeen xs = negative check_52afc730ab25_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_52afc730ab25_22 xs = .no) :=
  ⟨positive_iff check_52afc730ab25_22 s allSeen xs, negative_iff check_52afc730ab25_22 s allSeen xs⟩
example : tests check_52afc730ab25_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第八条（节选）　市、旗（市、区）人民政府文化主管部门应当每三至五年组织一次本级非物质文化遗产代表性传承人认定工作。
义务履行逐份记录核对
-/
def check_091e3df74af0_8 : Rule :=
  ⟨"市、旗（市、区）人民政府文化主管部门", .duty, "每三至五年组织一次本级非物质文化遗产代表性传承人认定工作"⟩
theorem rule_091e3df74af0_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_091e3df74af0_8 s allSeen xs = positive check_091e3df74af0_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_091e3df74af0_8 x) ∧
    (review check_091e3df74af0_8 s allSeen xs = negative check_091e3df74af0_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_091e3df74af0_8 xs = .no) :=
  ⟨positive_iff check_091e3df74af0_8 s allSeen xs, negative_iff check_091e3df74af0_8 s allSeen xs⟩
example : tests check_091e3df74af0_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
