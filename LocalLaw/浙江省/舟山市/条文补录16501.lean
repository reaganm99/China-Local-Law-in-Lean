import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第七条（节选）　公安机关应当会同综合行政执法部门、农业农村行政主管部门等建立养犬管理服务信息系统，有关行政管理部门应当将履行职责过程中形成的与犬只管理相关的信息及时录入系统，实现信息共享。
并列分句核对义务与义务
-/
def check_771c48d5516c_7 : Rule :=
  ⟨⟨"公安机关", .duty, "会同综合行政执法部门、农业农村行政主管部门等建立养犬管理服务信息系统"⟩, ⟨"有关行政管理部门", .duty, "将履行职责过程中形成的与犬只管理相关的信息及时录入系统，实现信息共享"⟩⟩
theorem rule_771c48d5516c_7 (a b : Evidence) :
    review check_771c48d5516c_7 a b =
      (interpret check_771c48d5516c_7.first.mode .yes, interpret check_771c48d5516c_7.second.mode .yes) ↔
      (a.applies check_771c48d5516c_7.first = .yes ∧ a.occurrence check_771c48d5516c_7.first = .yes) ∧
      (b.applies check_771c48d5516c_7.second = .yes ∧ b.occurrence check_771c48d5516c_7.second = .yes) :=
  review_iff check_771c48d5516c_7 a b
example : tests check_771c48d5516c_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
