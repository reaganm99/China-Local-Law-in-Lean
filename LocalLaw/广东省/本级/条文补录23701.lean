import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第一条（节选）　为保障教师合法权益，提高教师队伍素质，促进我省教育事业的发展
立法目的中相邻的多项目标
-/
def check_af53c6979373_1 : Rule :=
  ⟨["保障教师合法权益", "提高教师队伍素质", "促进我省教育事业的发展"], none, none⟩
theorem rule_af53c6979373_1 (e : Review) :
    linked check_af53c6979373_1 e = true ↔ e.sameVersion = true ∧ check_af53c6979373_1.goals ≠ [] ∧
      (∀ g ∈ check_af53c6979373_1.goals, e.supported g = true) ∧
      (∀ s, check_af53c6979373_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_af53c6979373_1.background = some s → e.identified s = true) :=
  linked_iff check_af53c6979373_1 e
set_option maxRecDepth 4096 in
example : tests check_af53c6979373_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第一条（节选）　促进自主创新,维护公共卫生安全
立法目的中相邻的多项目标
-/
def check_ffc39548f648_1 : Rule :=
  ⟨["促进自主创新", "维护公共卫生安全"], none, none⟩
theorem rule_ffc39548f648_1 (e : Review) :
    linked check_ffc39548f648_1 e = true ↔ e.sameVersion = true ∧ check_ffc39548f648_1.goals ≠ [] ∧
      (∀ g ∈ check_ffc39548f648_1.goals, e.supported g = true) ∧
      (∀ s, check_ffc39548f648_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ffc39548f648_1.background = some s → e.identified s = true) :=
  linked_iff check_ffc39548f648_1 e
set_option maxRecDepth 4096 in
example : tests check_ffc39548f648_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第一条（节选）　为了保障水产品质量安全，加强水产品质量安全管理，维护公众的身体健康和生命安全，促进渔业经济可持续发展
立法目的中相邻的多项目标
-/
def check_60ca16bfb4cf_1 : Rule :=
  ⟨["保障水产品质量安全", "加强水产品质量安全管理", "维护公众的身体健康和生命安全", "促进渔业经济可持续发展"], none, none⟩
theorem rule_60ca16bfb4cf_1 (e : Review) :
    linked check_60ca16bfb4cf_1 e = true ↔ e.sameVersion = true ∧ check_60ca16bfb4cf_1.goals ≠ [] ∧
      (∀ g ∈ check_60ca16bfb4cf_1.goals, e.supported g = true) ∧
      (∀ s, check_60ca16bfb4cf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_60ca16bfb4cf_1.background = some s → e.identified s = true) :=
  linked_iff check_60ca16bfb4cf_1 e
set_option maxRecDepth 4096 in
example : tests check_60ca16bfb4cf_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第一条（节选）　为加强渔业资源保护、增殖、开发和合理利用，保障渔业生产者的合法权益，促进渔业的可持续发展
立法目的中相邻的多项目标
-/
def check_47305c5ca850_1 : Rule :=
  ⟨["加强渔业资源保护、增殖、开发和合理利用", "保障渔业生产者的合法权益", "促进渔业的可持续发展"], none, none⟩
theorem rule_47305c5ca850_1 (e : Review) :
    linked check_47305c5ca850_1 e = true ↔ e.sameVersion = true ∧ check_47305c5ca850_1.goals ≠ [] ∧
      (∀ g ∈ check_47305c5ca850_1.goals, e.supported g = true) ∧
      (∀ s, check_47305c5ca850_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_47305c5ca850_1.background = some s → e.identified s = true) :=
  linked_iff check_47305c5ca850_1 e
set_option maxRecDepth 4096 in
example : tests check_47305c5ca850_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第一条（节选）　推进乡村振兴和城乡融合发展，传承弘扬粤菜文化
立法目的中相邻的多项目标
-/
def check_d237fbc480b7_1 : Rule :=
  ⟨["推进乡村振兴和城乡融合发展", "传承弘扬粤菜文化"], none, none⟩
theorem rule_d237fbc480b7_1 (e : Review) :
    linked check_d237fbc480b7_1 e = true ↔ e.sameVersion = true ∧ check_d237fbc480b7_1.goals ≠ [] ∧
      (∀ g ∈ check_d237fbc480b7_1.goals, e.supported g = true) ∧
      (∀ s, check_d237fbc480b7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d237fbc480b7_1.background = some s → e.identified s = true) :=
  linked_iff check_d237fbc480b7_1 e
set_option maxRecDepth 4096 in
example : tests check_d237fbc480b7_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第一条（节选）　为了贯彻落实节约资源基本国策，节约能源（以下简称节能），提高能源利用效率，保护和改善环境，促进经济社会全面协调可持续发展
立法目的中相邻的多项目标
-/
def check_50409fafc431_1 : Rule :=
  ⟨["贯彻落实节约资源基本国策", "节约能源（以下简称节能）", "提高能源利用效率", "保护和改善环境", "促进经济社会全面协调可持续发展"], none, none⟩
theorem rule_50409fafc431_1 (e : Review) :
    linked check_50409fafc431_1 e = true ↔ e.sameVersion = true ∧ check_50409fafc431_1.goals ≠ [] ∧
      (∀ g ∈ check_50409fafc431_1.goals, e.supported g = true) ∧
      (∀ s, check_50409fafc431_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_50409fafc431_1.background = some s → e.identified s = true) :=
  linked_iff check_50409fafc431_1 e
set_option maxRecDepth 4096 in
example : tests check_50409fafc431_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
