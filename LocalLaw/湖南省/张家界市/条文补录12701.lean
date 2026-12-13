import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第三条（节选）　本条例所称城乡建筑风貌，是指城乡建筑在空间布局、高度控制、形态特征、立面材质、色彩搭配等方面相协调呈现的风格与面貌。
本法规术语与完整定义的双向比对
-/
def check_bad13381ab3a_3 : Rule :=
  ⟨"城乡建筑风貌", "城乡建筑在空间布局、高度控制、形态特征、立面材质、色彩搭配等方面相协调呈现的风格与面貌"⟩
theorem rule_bad13381ab3a_3 (e : Review) :
    assess check_bad13381ab3a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bad13381ab3a_3.term = .yes ∧
      ((e.description check_bad13381ab3a_3.meaning = .yes ∧ e.usage check_bad13381ab3a_3.term = .no) ∨
       (e.description check_bad13381ab3a_3.meaning = .no ∧ e.usage check_bad13381ab3a_3.term = .yes)) :=
  conflict_iff check_bad13381ab3a_3 e
example : tests check_bad13381ab3a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第五条（节选）　本条例所称停车设施，是指用于停放机动车的露天或者室内场所及相关停车配套设施，包括公共停车场、专用停车场、道路停车泊位及其配套的无障碍设施、充电设施等附属设施。
本法规术语与完整定义的双向比对
-/
def check_ccf69c6c2aaf_5 : Rule :=
  ⟨"停车设施", "用于停放机动车的露天或者室内场所及相关停车配套设施，包括公共停车场、专用停车场、道路停车泊位及其配套的无障碍设施、充电设施等附属设施"⟩
theorem rule_ccf69c6c2aaf_5 (e : Review) :
    assess check_ccf69c6c2aaf_5 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ccf69c6c2aaf_5.term = .yes ∧
      ((e.description check_ccf69c6c2aaf_5.meaning = .yes ∧ e.usage check_ccf69c6c2aaf_5.term = .no) ∨
       (e.description check_ccf69c6c2aaf_5.meaning = .no ∧ e.usage check_ccf69c6c2aaf_5.term = .yes)) :=
  conflict_iff check_ccf69c6c2aaf_5 e
example : tests check_ccf69c6c2aaf_5 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
