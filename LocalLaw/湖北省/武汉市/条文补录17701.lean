import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第十七条（节选）　符合住房困难家庭标准且有偿还能力的职工申请住房公积金贷款购房的，公积金管理中心可以适当放宽贷款额度，但不得超过住房公积金贷款最高限额。
相邻行为分别核对可选行为与禁止
-/
def check_e181b4e11718_17 : Rule :=
  ⟨⟨"符合住房困难家庭标准且有偿还能力的职工申请住房公积金贷款购房的，公积金管理中心", .option, "适当放宽贷款额度"⟩, ⟨"但", .ban, "超过住房公积金贷款最高限额"⟩⟩
theorem rule_e181b4e11718_17 (a b : Evidence) :
    review check_e181b4e11718_17 a b =
      (interpret check_e181b4e11718_17.first.mode .yes, interpret check_e181b4e11718_17.second.mode .yes) ↔
      (a.applies check_e181b4e11718_17.first = .yes ∧ a.occurrence check_e181b4e11718_17.first = .yes) ∧
      (b.applies check_e181b4e11718_17.second = .yes ∧ b.occurrence check_e181b4e11718_17.second = .yes) :=
  review_iff check_e181b4e11718_17 a b
example : tests check_e181b4e11718_17 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第四十二条（节选）　违反国家规定，学校拒绝招收残疾学生的，当事人或者其亲属、监护人可以要求教育主管部门、人力资源部门处理，教育主管部门、人力资源部门应当责令该学校招收。
相邻行为分别核对可选行为与义务
-/
def check_088f7da97324_42 : Rule :=
  ⟨⟨"违反国家规定，学校拒绝招收残疾学生的，当事人或者其亲属、监护人", .option, "要求教育主管部门、人力资源部门处理"⟩, ⟨"教育主管部门、人力资源部门", .duty, "责令该学校招收"⟩⟩
theorem rule_088f7da97324_42 (a b : Evidence) :
    review check_088f7da97324_42 a b =
      (interpret check_088f7da97324_42.first.mode .yes, interpret check_088f7da97324_42.second.mode .yes) ↔
      (a.applies check_088f7da97324_42.first = .yes ∧ a.occurrence check_088f7da97324_42.first = .yes) ∧
      (b.applies check_088f7da97324_42.second = .yes ∧ b.occurrence check_088f7da97324_42.second = .yes) :=
  review_iff check_088f7da97324_42 a b
example : tests check_088f7da97324_42 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第四十条（节选）　工会经审会发现下一级经审会作出的审计决定违反国家有关规定或者有重大错误的，应当责成下一级经审会予以变更或者撤销，必要时可以直接作出变更或者撤销决定。
相邻行为分别核对义务与可选行为
-/
def check_c6bac84f89d1_40 : Rule :=
  ⟨⟨"工会经审会发现下一级经审会作出的审计决定违反国家有关规定或者有重大错误的，", .duty, "责成下一级经审会予以变更或者撤销"⟩, ⟨"必要时", .option, "直接作出变更或者撤销决定"⟩⟩
theorem rule_c6bac84f89d1_40 (a b : Evidence) :
    review check_c6bac84f89d1_40 a b =
      (interpret check_c6bac84f89d1_40.first.mode .yes, interpret check_c6bac84f89d1_40.second.mode .yes) ↔
      (a.applies check_c6bac84f89d1_40.first = .yes ∧ a.occurrence check_c6bac84f89d1_40.first = .yes) ∧
      (b.applies check_c6bac84f89d1_40.second = .yes ∧ b.occurrence check_c6bac84f89d1_40.second = .yes) :=
  review_iff check_c6bac84f89d1_40 a b
example : tests check_c6bac84f89d1_40 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第二十七条（节选）　市、区卫生健康主管部门应当对有关部门履行控制吸烟职责的情况进行监督，定期对有关部门监督管理的场所进行检查、抽查，可以委托第三方组织或机构进行监测、评估，督促有关部门履行控制吸烟职责。
相邻行为分别核对义务与可选行为
-/
def check_a55396d5dbd2_27 : Rule :=
  ⟨⟨"市、区卫生健康主管部门", .duty, "对有关部门履行控制吸烟职责的情况进行监督，定期对有关部门监督管理的场所进行检查、抽查"⟩, ⟨"", .option, "委托第三方组织或机构进行监测、评估，督促有关部门履行控制吸烟职责"⟩⟩
theorem rule_a55396d5dbd2_27 (a b : Evidence) :
    review check_a55396d5dbd2_27 a b =
      (interpret check_a55396d5dbd2_27.first.mode .yes, interpret check_a55396d5dbd2_27.second.mode .yes) ↔
      (a.applies check_a55396d5dbd2_27.first = .yes ∧ a.occurrence check_a55396d5dbd2_27.first = .yes) ∧
      (b.applies check_a55396d5dbd2_27.second = .yes ∧ b.occurrence check_a55396d5dbd2_27.second = .yes) :=
  review_iff check_a55396d5dbd2_27 a b
example : tests check_a55396d5dbd2_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第二十七条（节选）　对在献血工作中表现突出的个人和团体，市卫生健康主管部门应当会同有关部门授予无偿献血荣誉徽章和奖牌，按照国家有关规定予以表彰奖励，并可以举荐参加先进人物、先进单位的评选。
相邻行为分别核对义务与可选行为
-/
def check_6e3473c9354e_27 : Rule :=
  ⟨⟨"对在献血工作中表现突出的个人和团体，市卫生健康主管部门", .duty, "会同有关部门授予无偿献血荣誉徽章和奖牌，按照国家有关规定予以表彰奖励"⟩, ⟨"并", .option, "举荐参加先进人物、先进单位的评选"⟩⟩
theorem rule_6e3473c9354e_27 (a b : Evidence) :
    review check_6e3473c9354e_27 a b =
      (interpret check_6e3473c9354e_27.first.mode .yes, interpret check_6e3473c9354e_27.second.mode .yes) ↔
      (a.applies check_6e3473c9354e_27.first = .yes ∧ a.occurrence check_6e3473c9354e_27.first = .yes) ∧
      (b.applies check_6e3473c9354e_27.second = .yes ∧ b.occurrence check_6e3473c9354e_27.second = .yes) :=
  review_iff check_6e3473c9354e_27 a b
example : tests check_6e3473c9354e_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十五条（节选）　轨道交通建设和运营单位行使前款规定的经营权，不得影响轨道交通的运输功能和公共服务功能，不得损害社会公共利益，所获收益专项用于轨道交通的建设和运营。
相邻行为分别核对禁止与禁止
-/
def check_172e9ad8f38b_15 : Rule :=
  ⟨⟨"轨道交通建设和运营单位行使前款规定的经营权，", .ban, "影响轨道交通的运输功能和公共服务功能"⟩, ⟨"", .ban, "损害社会公共利益，所获收益专项用于轨道交通的建设和运营"⟩⟩
theorem rule_172e9ad8f38b_15 (a b : Evidence) :
    review check_172e9ad8f38b_15 a b =
      (interpret check_172e9ad8f38b_15.first.mode .yes, interpret check_172e9ad8f38b_15.second.mode .yes) ↔
      (a.applies check_172e9ad8f38b_15.first = .yes ∧ a.occurrence check_172e9ad8f38b_15.first = .yes) ∧
      (b.applies check_172e9ad8f38b_15.second = .yes ∧ b.occurrence check_172e9ad8f38b_15.second = .yes) :=
  review_iff check_172e9ad8f38b_15 a b
example : tests check_172e9ad8f38b_15 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三十二条（节选）　轨道交通运营单位应当根据国家有关标准统一设置安全、消防、疏散等各类导向标志，周边物业的所有权人、使用权人应当予以配合。
相邻行为分别核对义务与义务
-/
def check_172e9ad8f38b_32 : Rule :=
  ⟨⟨"轨道交通运营单位", .duty, "根据国家有关标准统一设置安全、消防、疏散等各类导向标志"⟩, ⟨"周边物业的所有权人、使用权人", .duty, "予以配合"⟩⟩
theorem rule_172e9ad8f38b_32 (a b : Evidence) :
    review check_172e9ad8f38b_32 a b =
      (interpret check_172e9ad8f38b_32.first.mode .yes, interpret check_172e9ad8f38b_32.second.mode .yes) ↔
      (a.applies check_172e9ad8f38b_32.first = .yes ∧ a.occurrence check_172e9ad8f38b_32.first = .yes) ∧
      (b.applies check_172e9ad8f38b_32.second = .yes ∧ b.occurrence check_172e9ad8f38b_32.second = .yes) :=
  review_iff check_172e9ad8f38b_32 a b
example : tests check_172e9ad8f38b_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
