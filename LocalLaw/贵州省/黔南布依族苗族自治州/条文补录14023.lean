import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十六条（节选）　规划预留的幼儿园用地不得擅自改作他用，任何单位和个人不得侵占。
同句分段核对禁止与禁止
-/
def check_25a9e8f2d5c8_16 : Rule :=
  ⟨⟨"规划预留的幼儿园用地", .ban, "擅自改作他用"⟩, ⟨"任何单位和个人", .ban, "侵占"⟩⟩
theorem rule_25a9e8f2d5c8_16 (a b : Evidence) :
    review check_25a9e8f2d5c8_16 a b =
      (interpret check_25a9e8f2d5c8_16.first.mode .yes, interpret check_25a9e8f2d5c8_16.second.mode .yes) ↔
      (a.applies check_25a9e8f2d5c8_16.first = .yes ∧ a.occurrence check_25a9e8f2d5c8_16.first = .yes) ∧
      (b.applies check_25a9e8f2d5c8_16.second = .yes ∧ b.occurrence check_25a9e8f2d5c8_16.second = .yes) :=
  review_iff check_25a9e8f2d5c8_16 a b
example : tests check_25a9e8f2d5c8_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十九条（节选）　任何单位和个人有权对校外托管机构的违法行为进行投诉、举报，接到投诉、举报的部门应当及时处理并反馈处理结果。
同句分段核对权利与义务
-/
def check_058ec2872ee9_19 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对校外托管机构的违法行为进行投诉、举报"⟩, ⟨"接到投诉、举报的部门", .duty, "及时处理并反馈处理结果"⟩⟩
theorem rule_058ec2872ee9_19 (a b : Evidence) :
    review check_058ec2872ee9_19 a b =
      (interpret check_058ec2872ee9_19.first.mode .yes, interpret check_058ec2872ee9_19.second.mode .yes) ↔
      (a.applies check_058ec2872ee9_19.first = .yes ∧ a.occurrence check_058ec2872ee9_19.first = .yes) ∧
      (b.applies check_058ec2872ee9_19.second = .yes ∧ b.occurrence check_058ec2872ee9_19.second = .yes) :=
  review_iff check_058ec2872ee9_19 a b
example : tests check_058ec2872ee9_19 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第二十五条（节选）　樟江流域内的新建的城镇建设、工业企业、养殖业等建设项目应当配套建设雨污分流系统，已建项目应当完善雨污分流系统。
同句分段核对义务与义务
-/
def check_8afa5423811a_25 : Rule :=
  ⟨⟨"樟江流域内的新建的城镇建设、工业企业、养殖业等建设项目", .duty, "配套建设雨污分流系统"⟩, ⟨"已建项目", .duty, "完善雨污分流系统"⟩⟩
theorem rule_8afa5423811a_25 (a b : Evidence) :
    review check_8afa5423811a_25 a b =
      (interpret check_8afa5423811a_25.first.mode .yes, interpret check_8afa5423811a_25.second.mode .yes) ↔
      (a.applies check_8afa5423811a_25.first = .yes ∧ a.occurrence check_8afa5423811a_25.first = .yes) ∧
      (b.applies check_8afa5423811a_25.second = .yes ∧ b.occurrence check_8afa5423811a_25.second = .yes) :=
  review_iff check_8afa5423811a_25 a b
example : tests check_8afa5423811a_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第十二条（节选）　境外组织或者个人在自治州行政区域内开展水书文化调查研究，应当依法报经文化主管部门批准后方可开展活动，并尊重水族风俗习惯，不得损害其合法权益。
同句分段核对义务与禁止
-/
def check_73beec086c2f_12 : Rule :=
  ⟨⟨"境外组织或者个人在自治州行政区域内开展水书文化调查研究，", .duty, "依法报经文化主管部门批准后方可开展活动，并尊重水族风俗习惯"⟩, ⟨"", .ban, "损害其合法权益"⟩⟩
theorem rule_73beec086c2f_12 (a b : Evidence) :
    review check_73beec086c2f_12 a b =
      (interpret check_73beec086c2f_12.first.mode .yes, interpret check_73beec086c2f_12.second.mode .yes) ↔
      (a.applies check_73beec086c2f_12.first = .yes ∧ a.occurrence check_73beec086c2f_12.first = .yes) ∧
      (b.applies check_73beec086c2f_12.second = .yes ∧ b.occurrence check_73beec086c2f_12.second = .yes) :=
  review_iff check_73beec086c2f_12 a b
example : tests check_73beec086c2f_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
