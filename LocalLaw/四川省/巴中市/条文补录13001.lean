import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第二十七条（节选）　尚未核定为文物保护单位的不可移动红军文物需要迁移、拆除的，应当报县级人民政府文物行政主管部门批准，批准前应当征得市人民政府文物行政主管部门同意。
同句分段核对义务与义务
-/
def check_05d6aa0fa83f_27 : Rule :=
  ⟨⟨"尚未核定为文物保护单位的不可移动红军文物需要迁移、拆除的，", .duty, "报县级人民政府文物行政主管部门批准"⟩, ⟨"批准前", .duty, "征得市人民政府文物行政主管部门同意"⟩⟩
theorem rule_05d6aa0fa83f_27 (a b : Evidence) :
    review check_05d6aa0fa83f_27 a b =
      (interpret check_05d6aa0fa83f_27.first.mode .yes, interpret check_05d6aa0fa83f_27.second.mode .yes) ↔
      (a.applies check_05d6aa0fa83f_27.first = .yes ∧ a.occurrence check_05d6aa0fa83f_27.first = .yes) ∧
      (b.applies check_05d6aa0fa83f_27.second = .yes ∧ b.occurrence check_05d6aa0fa83f_27.second = .yes) :=
  review_iff check_05d6aa0fa83f_27 a b
example : tests check_05d6aa0fa83f_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
