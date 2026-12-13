import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第四十八条（节选）　物业服务合同期限终止90日前，业主大会、业主委员会与物业服务企业应当协商续约事宜，续约的应当续签合同。
同句分段核对义务与义务
-/
def check_eb7a7c354e0f_48 : Rule :=
  ⟨⟨"物业服务合同期限终止90日前，业主大会、业主委员会与物业服务企业", .duty, "协商续约事宜"⟩, ⟨"续约的", .duty, "续签合同"⟩⟩
theorem rule_eb7a7c354e0f_48 (a b : Evidence) :
    review check_eb7a7c354e0f_48 a b =
      (interpret check_eb7a7c354e0f_48.first.mode .yes, interpret check_eb7a7c354e0f_48.second.mode .yes) ↔
      (a.applies check_eb7a7c354e0f_48.first = .yes ∧ a.occurrence check_eb7a7c354e0f_48.first = .yes) ∧
      (b.applies check_eb7a7c354e0f_48.second = .yes ∧ b.occurrence check_eb7a7c354e0f_48.second = .yes) :=
  review_iff check_eb7a7c354e0f_48 a b
example : tests check_eb7a7c354e0f_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第十五条（节选）　农村或城市建设项目中的绿化工程，应当和建设工程同时设计，完成绿化的时间不得迟于主体工程投入使用后的第二年度绿化季节。
同句分段核对义务与禁止
-/
def check_97a3e3e7b107_15 : Rule :=
  ⟨⟨"农村或城市建设项目中的绿化工程，", .duty, "和建设工程同时设计"⟩, ⟨"完成绿化的时间", .ban, "迟于主体工程投入使用后的第二年度绿化季节"⟩⟩
theorem rule_97a3e3e7b107_15 (a b : Evidence) :
    review check_97a3e3e7b107_15 a b =
      (interpret check_97a3e3e7b107_15.first.mode .yes, interpret check_97a3e3e7b107_15.second.mode .yes) ↔
      (a.applies check_97a3e3e7b107_15.first = .yes ∧ a.occurrence check_97a3e3e7b107_15.first = .yes) ∧
      (b.applies check_97a3e3e7b107_15.second = .yes ∧ b.occurrence check_97a3e3e7b107_15.second = .yes) :=
  review_iff check_97a3e3e7b107_15 a b
example : tests check_97a3e3e7b107_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
