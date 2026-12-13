import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第三十七条（节选）　本条例施行前已取得养犬登记证的犬只可以继续在重点管理区饲养，养犬人应当按照本条例规定为犬只补植电子标识。
同句分段核对可选行为与义务
-/
def check_ed78a2cbabdc_37 : Rule :=
  ⟨⟨"本条例施行前已取得养犬登记证的犬只", .option, "继续在重点管理区饲养"⟩, ⟨"养犬人", .duty, "按照本条例规定为犬只补植电子标识"⟩⟩
theorem rule_ed78a2cbabdc_37 (a b : Evidence) :
    review check_ed78a2cbabdc_37 a b =
      (interpret check_ed78a2cbabdc_37.first.mode .yes, interpret check_ed78a2cbabdc_37.second.mode .yes) ↔
      (a.applies check_ed78a2cbabdc_37.first = .yes ∧ a.occurrence check_ed78a2cbabdc_37.first = .yes) ∧
      (b.applies check_ed78a2cbabdc_37.second = .yes ∧ b.occurrence check_ed78a2cbabdc_37.second = .yes) :=
  review_iff check_ed78a2cbabdc_37 a b
example : tests check_ed78a2cbabdc_37 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
