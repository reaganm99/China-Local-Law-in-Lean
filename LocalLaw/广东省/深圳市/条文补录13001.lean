import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二十四条（节选）　生产经营区、办公区应当设置可回收物、有害垃圾和其他垃圾收集容器，其他公共场所应当结合区域特点合理设置可回收物和其他垃圾收集容器。
同句分段核对义务与义务
-/
def check_c9757f2a337c_24 : Rule :=
  ⟨⟨"生产经营区、办公区", .duty, "设置可回收物、有害垃圾和其他垃圾收集容器"⟩, ⟨"其他公共场所", .duty, "结合区域特点合理设置可回收物和其他垃圾收集容器"⟩⟩
theorem rule_c9757f2a337c_24 (a b : Evidence) :
    review check_c9757f2a337c_24 a b =
      (interpret check_c9757f2a337c_24.first.mode .yes, interpret check_c9757f2a337c_24.second.mode .yes) ↔
      (a.applies check_c9757f2a337c_24.first = .yes ∧ a.occurrence check_c9757f2a337c_24.first = .yes) ∧
      (b.applies check_c9757f2a337c_24.second = .yes ∧ b.occurrence check_c9757f2a337c_24.second = .yes) :=
  review_iff check_c9757f2a337c_24 a b
example : tests check_c9757f2a337c_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
