import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第十一条（节选）　国家教育考试命题应当以国家规定的考试大纲为依据，试题应当体现素质教育的要求，注重考核考生运用知识解决问题的能力。
相邻行为分别核对义务与义务
-/
def check_dcc49163d979_11 : Rule :=
  ⟨⟨"国家教育考试命题", .duty, "以国家规定的考试大纲为依据"⟩, ⟨"试题", .duty, "体现素质教育的要求，注重考核考生运用知识解决问题的能力"⟩⟩
theorem rule_dcc49163d979_11 (a b : Evidence) :
    review check_dcc49163d979_11 a b =
      (interpret check_dcc49163d979_11.first.mode .yes, interpret check_dcc49163d979_11.second.mode .yes) ↔
      (a.applies check_dcc49163d979_11.first = .yes ∧ a.occurrence check_dcc49163d979_11.first = .yes) ∧
      (b.applies check_dcc49163d979_11.second = .yes ∧ b.occurrence check_dcc49163d979_11.second = .yes) :=
  review_iff check_dcc49163d979_11 a b
example : tests check_dcc49163d979_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第五十一条（节选）　任何单位和个人发现可能危及天然气设施和安全警示标志的行为，有权予以劝阻和制止，有权告知天然气经营企业，或者向天然气管理部门和公安机关报告。
相邻行为分别核对权利与权利
-/
def check_bb459f0b56b4_51 : Rule :=
  ⟨⟨"任何单位和个人发现可能危及天然气设施和安全警示标志的行为，", .right, "予以劝阻和制止"⟩, ⟨"", .right, "告知天然气经营企业，或者向天然气管理部门和公安机关报告"⟩⟩
theorem rule_bb459f0b56b4_51 (a b : Evidence) :
    review check_bb459f0b56b4_51 a b =
      (interpret check_bb459f0b56b4_51.first.mode .yes, interpret check_bb459f0b56b4_51.second.mode .yes) ↔
      (a.applies check_bb459f0b56b4_51.first = .yes ∧ a.occurrence check_bb459f0b56b4_51.first = .yes) ∧
      (b.applies check_bb459f0b56b4_51.second = .yes ∧ b.occurrence check_bb459f0b56b4_51.second = .yes) :=
  review_iff check_bb459f0b56b4_51 a b
example : tests check_bb459f0b56b4_51 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第十五条（节选）　桌上放置国旗，可以将国旗置于桌面（台面）正中或者两旁，但是不得被其他物品遮挡。
相邻行为分别核对可选行为与禁止
-/
def check_493407d72339_15 : Rule :=
  ⟨⟨"桌上放置国旗，", .option, "将国旗置于桌面（台面）正中或者两旁"⟩, ⟨"但是", .ban, "被其他物品遮挡"⟩⟩
theorem rule_493407d72339_15 (a b : Evidence) :
    review check_493407d72339_15 a b =
      (interpret check_493407d72339_15.first.mode .yes, interpret check_493407d72339_15.second.mode .yes) ↔
      (a.applies check_493407d72339_15.first = .yes ∧ a.occurrence check_493407d72339_15.first = .yes) ∧
      (b.applies check_493407d72339_15.second = .yes ∧ b.occurrence check_493407d72339_15.second = .yes) :=
  review_iff check_493407d72339_15 a b
example : tests check_493407d72339_15 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五十八条（节选）　行为人因实施不文明行为，多次受到行政处理仍不改正的，负责处理的市、区县（自治县）行政机关经征求同级精神文明建设委员会办事机构意见，可以在合理范围内公开其不文明行为，但应当依法保护行为人的隐私和其他合法权益。
相邻行为分别核对可选行为与义务
-/
def check_5d1e7e210deb_58 : Rule :=
  ⟨⟨"行为人因实施不文明行为，多次受到行政处理仍不改正的，负责处理的市、区县（自治县）行政机关经征求同级精神文明建设委员会办事机构意见，", .option, "在合理范围内公开其不文明行为"⟩, ⟨"但", .duty, "依法保护行为人的隐私和其他合法权益"⟩⟩
theorem rule_5d1e7e210deb_58 (a b : Evidence) :
    review check_5d1e7e210deb_58 a b =
      (interpret check_5d1e7e210deb_58.first.mode .yes, interpret check_5d1e7e210deb_58.second.mode .yes) ↔
      (a.applies check_5d1e7e210deb_58.first = .yes ∧ a.occurrence check_5d1e7e210deb_58.first = .yes) ∧
      (b.applies check_5d1e7e210deb_58.second = .yes ∧ b.occurrence check_5d1e7e210deb_58.second = .yes) :=
  review_iff check_5d1e7e210deb_58 a b
example : tests check_5d1e7e210deb_58 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第十条（节选）　船舶所有者、经营者或者管理者应当对船舶治安工作负责，可以指定船舶负责人具体负责船舶治安工作。
相邻行为分别核对义务与可选行为
-/
def check_52985f94780a_10 : Rule :=
  ⟨⟨"船舶所有者、经营者或者管理者", .duty, "对船舶治安工作负责"⟩, ⟨"", .option, "指定船舶负责人具体负责船舶治安工作"⟩⟩
theorem rule_52985f94780a_10 (a b : Evidence) :
    review check_52985f94780a_10 a b =
      (interpret check_52985f94780a_10.first.mode .yes, interpret check_52985f94780a_10.second.mode .yes) ↔
      (a.applies check_52985f94780a_10.first = .yes ∧ a.occurrence check_52985f94780a_10.first = .yes) ∧
      (b.applies check_52985f94780a_10.second = .yes ∧ b.occurrence check_52985f94780a_10.second = .yes) :=
  review_iff check_52985f94780a_10 a b
example : tests check_52985f94780a_10 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第七条（节选）　有关部门编制相关规划涉及航道的，应当与航道规划相互衔接，符合国家规定的通航标准和技术要求，编制时应当征求同级交通主管部门的意见。
相邻行为分别核对义务与义务
-/
def check_01b1d183b832_7 : Rule :=
  ⟨⟨"有关部门编制相关规划涉及航道的，", .duty, "与航道规划相互衔接，符合国家规定的通航标准和技术要求"⟩, ⟨"编制时", .duty, "征求同级交通主管部门的意见"⟩⟩
theorem rule_01b1d183b832_7 (a b : Evidence) :
    review check_01b1d183b832_7 a b =
      (interpret check_01b1d183b832_7.first.mode .yes, interpret check_01b1d183b832_7.second.mode .yes) ↔
      (a.applies check_01b1d183b832_7.first = .yes ∧ a.occurrence check_01b1d183b832_7.first = .yes) ∧
      (b.applies check_01b1d183b832_7.second = .yes ∧ b.occurrence check_01b1d183b832_7.second = .yes) :=
  review_iff check_01b1d183b832_7 a b
example : tests check_01b1d183b832_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
