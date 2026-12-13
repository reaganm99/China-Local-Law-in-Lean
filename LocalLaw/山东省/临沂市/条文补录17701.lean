import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二十三条（节选）　市、县（区）热线工作机构和承办单位应当加强热线信息数据安全保障，完善业务系统访问查询、共享信息使用的全过程安全管理，对涉及的国家秘密、商业秘密、个人隐私以及有关个人信息依法履行保密义务，不得泄露或者非法向他人提供。
相邻行为分别核对义务与禁止
-/
def check_40881c0ebe39_23 : Rule :=
  ⟨⟨"市、县（区）热线工作机构和承办单位", .duty, "加强热线信息数据安全保障，完善业务系统访问查询、共享信息使用的全过程安全管理，对涉及的国家秘密、商业秘密、个人隐私以及有关个人信息依法履行保密义务"⟩, ⟨"", .ban, "泄露或者非法向他人提供"⟩⟩
theorem rule_40881c0ebe39_23 (a b : Evidence) :
    review check_40881c0ebe39_23 a b =
      (interpret check_40881c0ebe39_23.first.mode .yes, interpret check_40881c0ebe39_23.second.mode .yes) ↔
      (a.applies check_40881c0ebe39_23.first = .yes ∧ a.occurrence check_40881c0ebe39_23.first = .yes) ∧
      (b.applies check_40881c0ebe39_23.second = .yes ∧ b.occurrence check_40881c0ebe39_23.second = .yes) :=
  review_iff check_40881c0ebe39_23 a b
example : tests check_40881c0ebe39_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第四十六条（节选）　养老机构可以依法设立卫生室、医务室等医疗机构，也可以与医疗机构签订合作协议，为入住的老年人提供医疗卫生服务。
相邻行为分别核对可选行为与可选行为
-/
def check_dfa819ccc36d_46 : Rule :=
  ⟨⟨"养老机构", .option, "依法设立卫生室、医务室等医疗机构"⟩, ⟨"也", .option, "与医疗机构签订合作协议，为入住的老年人提供医疗卫生服务"⟩⟩
theorem rule_dfa819ccc36d_46 (a b : Evidence) :
    review check_dfa819ccc36d_46 a b =
      (interpret check_dfa819ccc36d_46.first.mode .yes, interpret check_dfa819ccc36d_46.second.mode .yes) ↔
      (a.applies check_dfa819ccc36d_46.first = .yes ∧ a.occurrence check_dfa819ccc36d_46.first = .yes) ∧
      (b.applies check_dfa819ccc36d_46.second = .yes ∧ b.occurrence check_dfa819ccc36d_46.second = .yes) :=
  review_iff check_dfa819ccc36d_46 a b
example : tests check_dfa819ccc36d_46 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
