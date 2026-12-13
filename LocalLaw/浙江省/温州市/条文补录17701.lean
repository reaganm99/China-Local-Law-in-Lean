import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第十九条（节选）　检验机构在电梯定期检验中发现井道、底坑、机房、导轨支架预埋等土建结构发生改变，或者出现渗水、墙体剥落、坍塌等情况，影响电梯安全运行的，应当立即告知电梯使用管理单位，电梯使用管理单位应当予以整改。
相邻行为分别核对义务与义务
-/
def check_66a98cf0ce13_19 : Rule :=
  ⟨⟨"检验机构在电梯定期检验中发现井道、底坑、机房、导轨支架预埋等土建结构发生改变，或者出现渗水、墙体剥落、坍塌等情况，影响电梯安全运行的，", .duty, "立即告知电梯使用管理单位"⟩, ⟨"电梯使用管理单位", .duty, "予以整改"⟩⟩
theorem rule_66a98cf0ce13_19 (a b : Evidence) :
    review check_66a98cf0ce13_19 a b =
      (interpret check_66a98cf0ce13_19.first.mode .yes, interpret check_66a98cf0ce13_19.second.mode .yes) ↔
      (a.applies check_66a98cf0ce13_19.first = .yes ∧ a.occurrence check_66a98cf0ce13_19.first = .yes) ∧
      (b.applies check_66a98cf0ce13_19.second = .yes ∧ b.occurrence check_66a98cf0ce13_19.second = .yes) :=
  review_iff check_66a98cf0ce13_19 a b
example : tests check_66a98cf0ce13_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
