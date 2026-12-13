import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第二十条（节选）　承办者在大型活动举办期间，应当落实各项安全措施，配备足够的工作人员维持现场秩序，必要时可以申请公安机关协助。
相邻行为分别核对义务与可选行为
-/
def check_c0a529df17ad_20 : Rule :=
  ⟨⟨"承办者在大型活动举办期间，", .duty, "落实各项安全措施，配备足够的工作人员维持现场秩序"⟩, ⟨"必要时", .option, "申请公安机关协助"⟩⟩
theorem rule_c0a529df17ad_20 (a b : Evidence) :
    review check_c0a529df17ad_20 a b =
      (interpret check_c0a529df17ad_20.first.mode .yes, interpret check_c0a529df17ad_20.second.mode .yes) ↔
      (a.applies check_c0a529df17ad_20.first = .yes ∧ a.occurrence check_c0a529df17ad_20.first = .yes) ∧
      (b.applies check_c0a529df17ad_20.second = .yes ∧ b.occurrence check_c0a529df17ad_20.second = .yes) :=
  review_iff check_c0a529df17ad_20 a b
example : tests check_c0a529df17ad_20 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十五条（节选）　夫妻一方有权持本人身份证和结婚证或者其他证明夫妻关系的有效证件，向市场监管部门、房地产、车辆等登记机构查询另一方的财产状况，有关部门应当给予查询。
相邻行为分别核对权利与义务
-/
def check_ccfc7a60feb6_25 : Rule :=
  ⟨⟨"夫妻一方", .right, "持本人身份证和结婚证或者其他证明夫妻关系的有效证件，向市场监管部门、房地产、车辆等登记机构查询另一方的财产状况"⟩, ⟨"有关部门", .duty, "给予查询"⟩⟩
theorem rule_ccfc7a60feb6_25 (a b : Evidence) :
    review check_ccfc7a60feb6_25 a b =
      (interpret check_ccfc7a60feb6_25.first.mode .yes, interpret check_ccfc7a60feb6_25.second.mode .yes) ↔
      (a.applies check_ccfc7a60feb6_25.first = .yes ∧ a.occurrence check_ccfc7a60feb6_25.first = .yes) ∧
      (b.applies check_ccfc7a60feb6_25.second = .yes ∧ b.occurrence check_ccfc7a60feb6_25.second = .yes) :=
  review_iff check_ccfc7a60feb6_25 a b
example : tests check_ccfc7a60feb6_25 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
