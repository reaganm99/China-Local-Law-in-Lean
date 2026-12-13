import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十五条（节选）　农民工对用人单位管理人员违章指挥、强令冒险作业，有权拒绝执行；对危害生命安全和身体健康的行为，有权提出批评、检举和控告。
同句分段核对权利与权利
-/
def check_f4e25d1c64d6_15 : Rule :=
  ⟨⟨"农民工对用人单位管理人员违章指挥、强令冒险作业，", .right, "拒绝执行"⟩, ⟨"对危害生命安全和身体健康的行为，", .right, "提出批评、检举和控告"⟩⟩
theorem rule_f4e25d1c64d6_15 (a b : Evidence) :
    review check_f4e25d1c64d6_15 a b =
      (interpret check_f4e25d1c64d6_15.first.mode .yes, interpret check_f4e25d1c64d6_15.second.mode .yes) ↔
      (a.applies check_f4e25d1c64d6_15.first = .yes ∧ a.occurrence check_f4e25d1c64d6_15.first = .yes) ∧
      (b.applies check_f4e25d1c64d6_15.second = .yes ∧ b.occurrence check_f4e25d1c64d6_15.second = .yes) :=
  review_iff check_f4e25d1c64d6_15 a b
example : tests check_f4e25d1c64d6_15 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第十六条（节选）　任何单位和个人对于餐饮浪费的行为，有权向12345政务服务便民热线和有关部门举报，接到举报的部门应当依法受理并及时办理。
同句分段核对权利与义务
-/
def check_5ecfb808a05d_16 : Rule :=
  ⟨⟨"任何单位和个人对于餐饮浪费的行为，", .right, "向12345政务服务便民热线和有关部门举报"⟩, ⟨"接到举报的部门", .duty, "依法受理并及时办理"⟩⟩
theorem rule_5ecfb808a05d_16 (a b : Evidence) :
    review check_5ecfb808a05d_16 a b =
      (interpret check_5ecfb808a05d_16.first.mode .yes, interpret check_5ecfb808a05d_16.second.mode .yes) ↔
      (a.applies check_5ecfb808a05d_16.first = .yes ∧ a.occurrence check_5ecfb808a05d_16.first = .yes) ∧
      (b.applies check_5ecfb808a05d_16.second = .yes ∧ b.occurrence check_5ecfb808a05d_16.second = .yes) :=
  review_iff check_5ecfb808a05d_16 a b
example : tests check_5ecfb808a05d_16 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
