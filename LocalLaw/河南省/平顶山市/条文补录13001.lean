import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第九条（节选）　经市、县（市）、石龙区人民政府批准，在确保城市公共汽车客运设施用地功能以及规模的基础上，可以对城市公共汽车客运设施用地综合开发利用，收益应当用于城市公共汽车客运基础设施建设和运营。
同句分段核对可选行为与义务
-/
def check_010104d99d63_9 : Rule :=
  ⟨⟨"经市、县（市）、石龙区人民政府批准，在确保城市公共汽车客运设施用地功能以及规模的基础上，", .option, "对城市公共汽车客运设施用地综合开发利用"⟩, ⟨"收益", .duty, "用于城市公共汽车客运基础设施建设和运营"⟩⟩
theorem rule_010104d99d63_9 (a b : Evidence) :
    review check_010104d99d63_9 a b =
      (interpret check_010104d99d63_9.first.mode .yes, interpret check_010104d99d63_9.second.mode .yes) ↔
      (a.applies check_010104d99d63_9.first = .yes ∧ a.occurrence check_010104d99d63_9.first = .yes) ∧
      (b.applies check_010104d99d63_9.second = .yes ∧ b.occurrence check_010104d99d63_9.second = .yes) :=
  review_iff check_010104d99d63_9 a b
example : tests check_010104d99d63_9 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第三十二条（节选）　采（运）砂机具不得在禁采区滞留，未取得河道采砂许可证的采（运）砂机具不得在可采区滞留。
同句分段核对禁止与禁止
-/
def check_64c74ade5b74_32 : Rule :=
  ⟨⟨"采（运）砂机具", .ban, "在禁采区滞留"⟩, ⟨"未取得河道采砂许可证的采（运）砂机具", .ban, "在可采区滞留"⟩⟩
theorem rule_64c74ade5b74_32 (a b : Evidence) :
    review check_64c74ade5b74_32 a b =
      (interpret check_64c74ade5b74_32.first.mode .yes, interpret check_64c74ade5b74_32.second.mode .yes) ↔
      (a.applies check_64c74ade5b74_32.first = .yes ∧ a.occurrence check_64c74ade5b74_32.first = .yes) ∧
      (b.applies check_64c74ade5b74_32.second = .yes ∧ b.occurrence check_64c74ade5b74_32.second = .yes) :=
  review_iff check_64c74ade5b74_32 a b
example : tests check_64c74ade5b74_32 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
