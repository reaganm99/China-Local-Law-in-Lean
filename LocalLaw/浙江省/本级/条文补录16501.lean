import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第三十一条（节选）　公安机关和有关部门、单位及其工作人员对流动人口服务管理中知悉的流动人口信息，应当予以保密，不得违法违规披露、提供和使用。
并列分句核对义务与禁止
-/
def check_cd41d87a21bb_31 : Rule :=
  ⟨⟨"公安机关和有关部门、单位及其工作人员对流动人口服务管理中知悉的流动人口信息，", .duty, "予以保密"⟩, ⟨"", .ban, "违法违规披露、提供和使用"⟩⟩
theorem rule_cd41d87a21bb_31 (a b : Evidence) :
    review check_cd41d87a21bb_31 a b =
      (interpret check_cd41d87a21bb_31.first.mode .yes, interpret check_cd41d87a21bb_31.second.mode .yes) ↔
      (a.applies check_cd41d87a21bb_31.first = .yes ∧ a.occurrence check_cd41d87a21bb_31.first = .yes) ∧
      (b.applies check_cd41d87a21bb_31.second = .yes ∧ b.occurrence check_cd41d87a21bb_31.second = .yes) :=
  review_iff check_cd41d87a21bb_31 a b
example : tests check_cd41d87a21bb_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
