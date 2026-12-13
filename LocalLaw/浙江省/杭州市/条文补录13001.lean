import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第六条（节选）　全民健身活动应当科学、文明、健康，任何组织和个人不得利用全民健身活动宣传封建迷信或者从事其他违法活动。
同句分段核对义务与禁止
-/
def check_30e8f663053d_6 : Rule :=
  ⟨⟨"全民健身活动", .duty, "科学、文明、健康"⟩, ⟨"任何组织和个人", .ban, "利用全民健身活动宣传封建迷信或者从事其他违法活动"⟩⟩
theorem rule_30e8f663053d_6 (a b : Evidence) :
    review check_30e8f663053d_6 a b =
      (interpret check_30e8f663053d_6.first.mode .yes, interpret check_30e8f663053d_6.second.mode .yes) ↔
      (a.applies check_30e8f663053d_6.first = .yes ∧ a.occurrence check_30e8f663053d_6.first = .yes) ∧
      (b.applies check_30e8f663053d_6.second = .yes ∧ b.occurrence check_30e8f663053d_6.second = .yes) :=
  review_iff check_30e8f663053d_6 a b
example : tests check_30e8f663053d_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第三十三条（节选）　业主委员会应当在任期届满三个月前，向所在地的街道办事处、乡镇人民政府书面报告本届业主委员会届满日期、需要交接的物业管理重要事项等情况，并按照规定选举产生新一届业主委员会，街道办事处、乡镇人民政府应当予以指导。
同句分段核对义务与义务
-/
def check_2b7f3803d975_33 : Rule :=
  ⟨⟨"业主委员会", .duty, "在任期届满三个月前，向所在地的街道办事处、乡镇人民政府书面报告本届业主委员会届满日期、需要交接的物业管理重要事项等情况，并按照规定选举产生新一届业主委员会"⟩, ⟨"街道办事处、乡镇人民政府", .duty, "予以指导"⟩⟩
theorem rule_2b7f3803d975_33 (a b : Evidence) :
    review check_2b7f3803d975_33 a b =
      (interpret check_2b7f3803d975_33.first.mode .yes, interpret check_2b7f3803d975_33.second.mode .yes) ↔
      (a.applies check_2b7f3803d975_33.first = .yes ∧ a.occurrence check_2b7f3803d975_33.first = .yes) ∧
      (b.applies check_2b7f3803d975_33.second = .yes ∧ b.occurrence check_2b7f3803d975_33.second = .yes) :=
  review_iff check_2b7f3803d975_33 a b
example : tests check_2b7f3803d975_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
