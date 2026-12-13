import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第三十四条（节选）　本规定所称民用建筑装饰装修，是指为了保护建筑物的主体结构、完善建筑物的使用功能和美化建筑物，装修人采用装饰装修材料或者饰物对民用建筑的内外表面以及空间进行处理的活动。
本法规术语与完整定义的双向比对
-/
def check_a922e41480ae_34 : Rule :=
  ⟨"民用建筑装饰装修", "为了保护建筑物的主体结构、完善建筑物的使用功能和美化建筑物，装修人采用装饰装修材料或者饰物对民用建筑的内外表面以及空间进行处理的活动"⟩
theorem rule_a922e41480ae_34 (e : Review) :
    assess check_a922e41480ae_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a922e41480ae_34.term = .yes ∧
      ((e.description check_a922e41480ae_34.meaning = .yes ∧ e.usage check_a922e41480ae_34.term = .no) ∨
       (e.description check_a922e41480ae_34.meaning = .no ∧ e.usage check_a922e41480ae_34.term = .yes)) :=
  conflict_iff check_a922e41480ae_34 e
example : tests check_a922e41480ae_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
