import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第八十一条（节选）　本条例所称的公共部位是指住宅主体承重结构部位（包括基础、内外承重墙体、柱、梁、楼板、屋顶等）、户外墙面、门厅、楼梯间、走廊通道等。
本法规术语与完整定义的双向比对
-/
def check_1688784fbd3c_81 : Rule :=
  ⟨"公共部位", "住宅主体承重结构部位（包括基础、内外承重墙体、柱、梁、楼板、屋顶等）、户外墙面、门厅、楼梯间、走廊通道等"⟩
theorem rule_1688784fbd3c_81 (e : Review) :
    assess check_1688784fbd3c_81 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1688784fbd3c_81.term = .yes ∧
      ((e.description check_1688784fbd3c_81.meaning = .yes ∧ e.usage check_1688784fbd3c_81.term = .no) ∨
       (e.description check_1688784fbd3c_81.meaning = .no ∧ e.usage check_1688784fbd3c_81.term = .yes)) :=
  conflict_iff check_1688784fbd3c_81 e
example : tests check_1688784fbd3c_81 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
