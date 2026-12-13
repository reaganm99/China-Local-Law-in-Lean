import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十三条（节选）　司法行政部门应当健全法律援助服务网络，可以依托当地妇女联合会建立法律援助工作站或者联络点，为需要帮助的受害人提供法律援助服务。
同句分段核对义务与可选行为
-/
def check_88c8522c2377_33 : Rule :=
  ⟨⟨"司法行政部门", .duty, "健全法律援助服务网络"⟩, ⟨"", .option, "依托当地妇女联合会建立法律援助工作站或者联络点，为需要帮助的受害人提供法律援助服务"⟩⟩
theorem rule_88c8522c2377_33 (a b : Evidence) :
    review check_88c8522c2377_33 a b =
      (interpret check_88c8522c2377_33.first.mode .yes, interpret check_88c8522c2377_33.second.mode .yes) ↔
      (a.applies check_88c8522c2377_33.first = .yes ∧ a.occurrence check_88c8522c2377_33.first = .yes) ∧
      (b.applies check_88c8522c2377_33.second = .yes ∧ b.occurrence check_88c8522c2377_33.second = .yes) :=
  review_iff check_88c8522c2377_33 a b
example : tests check_88c8522c2377_33 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第三十八条（节选）　县级以上人民政府应当将适合未成年人的文化、体育、科普等活动场所和设施建设纳入本地区国土空间规划，设区的市、县（市）应当建设适合未成年人的活动场所和设施。
同句分段核对义务与义务
-/
def check_fdb00678f43a_38 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "将适合未成年人的文化、体育、科普等活动场所和设施建设纳入本地区国土空间规划"⟩, ⟨"设区的市、县（市）", .duty, "建设适合未成年人的活动场所和设施"⟩⟩
theorem rule_fdb00678f43a_38 (a b : Evidence) :
    review check_fdb00678f43a_38 a b =
      (interpret check_fdb00678f43a_38.first.mode .yes, interpret check_fdb00678f43a_38.second.mode .yes) ↔
      (a.applies check_fdb00678f43a_38.first = .yes ∧ a.occurrence check_fdb00678f43a_38.first = .yes) ∧
      (b.applies check_fdb00678f43a_38.second = .yes ∧ b.occurrence check_fdb00678f43a_38.second = .yes) :=
  review_iff check_fdb00678f43a_38 a b
example : tests check_fdb00678f43a_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第十一条（节选）　气象台站站址应当保持长期稳定，任何单位或者个人不得擅自迁移气象台站。
同句分段核对义务与禁止
-/
def check_62eec632d8a4_11 : Rule :=
  ⟨⟨"气象台站站址", .duty, "保持长期稳定"⟩, ⟨"任何单位或者个人", .ban, "擅自迁移气象台站"⟩⟩
theorem rule_62eec632d8a4_11 (a b : Evidence) :
    review check_62eec632d8a4_11 a b =
      (interpret check_62eec632d8a4_11.first.mode .yes, interpret check_62eec632d8a4_11.second.mode .yes) ↔
      (a.applies check_62eec632d8a4_11.first = .yes ∧ a.occurrence check_62eec632d8a4_11.first = .yes) ∧
      (b.applies check_62eec632d8a4_11.second = .yes ∧ b.occurrence check_62eec632d8a4_11.second = .yes) :=
  review_iff check_62eec632d8a4_11 a b
example : tests check_62eec632d8a4_11 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第三十三条（节选）　公民、法人和其他组织对公开的统计资料有异议的，可以提出查询，统计机构和有关部门应当提供查询服务。
同句分段核对可选行为与义务
-/
def check_13b32714f667_33 : Rule :=
  ⟨⟨"公民、法人和其他组织对公开的统计资料有异议的，", .option, "提出查询"⟩, ⟨"统计机构和有关部门", .duty, "提供查询服务"⟩⟩
theorem rule_13b32714f667_33 (a b : Evidence) :
    review check_13b32714f667_33 a b =
      (interpret check_13b32714f667_33.first.mode .yes, interpret check_13b32714f667_33.second.mode .yes) ↔
      (a.applies check_13b32714f667_33.first = .yes ∧ a.occurrence check_13b32714f667_33.first = .yes) ∧
      (b.applies check_13b32714f667_33.second = .yes ∧ b.occurrence check_13b32714f667_33.second = .yes) :=
  review_iff check_13b32714f667_33 a b
example : tests check_13b32714f667_33 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
