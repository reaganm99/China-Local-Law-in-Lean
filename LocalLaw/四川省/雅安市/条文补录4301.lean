import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第三十条（节选）　在新村聚居点内不得有下列影响环境卫生的行为：（一）户外乱堆杂物；（二）乱扔秸秆、烟蒂、纸屑、果皮及食品包装袋等废弃物；（三）非指定地点倾倒垃圾、污水、粪便等废弃物；（四）露天场所或者垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物；（五）从事产生废气、废水、废渣、噪声的经营活动，影响居民正常生活；（六）占用道路、桥梁、广场以及其他公共场所设摊经营、堆放物料、售卖物品，影响容貌秩序和环境卫生；（七）在道路、建（构）筑物、树木以及其他设施上乱涂乱画，擅自张贴广告、墙报、标语和海报等宣传品；（八）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_4242d7f52e37_30 : Rule := ⟨.prohibition, "在新村聚居点内不得有下列影响环境卫生的行为：", ["户外乱堆杂物", "乱扔秸秆、烟蒂、纸屑、果皮及食品包装袋等废弃物", "非指定地点倾倒垃圾、污水、粪便等废弃物", "露天场所或者垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物", "从事产生废气、废水、废渣、噪声的经营活动，影响居民正常生活", "占用道路、桥梁、广场以及其他公共场所设摊经营、堆放物料、售卖物品，影响容貌秩序和环境卫生", "在道路、建（构）筑物、树木以及其他设施上乱涂乱画，擅自张贴广告、墙报、标语和海报等宣传品", "法律、法规禁止的其他行为"]⟩
theorem rule_4242d7f52e37_30 (e : Evidence) (k : Nat) (s : String) (h : check_4242d7f52e37_30.items[k]? = some s) :
    (review check_4242d7f52e37_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4242d7f52e37_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4242d7f52e37_30 e k s h, applicable check_4242d7f52e37_30 e k s h⟩
example : probes check_4242d7f52e37_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第七条（节选）　村级河（湖）长应当符合下列条件:（一）在本村（社区）连续居住一年以上的公民；（二）身体健康；（三）熟悉本村（社区）情况；（四）奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力。
逐项履行核对
-/
def check_8ed7f38ad01a_7 : Rule := ⟨.duty, "村级河（湖）长应当符合下列条件:", ["在本村（社区）连续居住一年以上的公民", "身体健康", "熟悉本村（社区）情况", "奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力"]⟩
theorem rule_8ed7f38ad01a_7 (e : Evidence) (k : Nat) (s : String) (h : check_8ed7f38ad01a_7.items[k]? = some s) :
    (review check_8ed7f38ad01a_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8ed7f38ad01a_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8ed7f38ad01a_7 e k s h, applicable check_8ed7f38ad01a_7 e k s h⟩
example : probes check_8ed7f38ad01a_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
