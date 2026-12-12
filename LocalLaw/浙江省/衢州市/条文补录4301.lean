import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十一条（节选）　市人民政府应当组织高校、科研机构和企业等单位开展下列烂柯围棋文化研究工作：（一）烂柯围棋文化传说、民间故事、历史典籍、棋谱、碑刻、题刻、诗词以及口述史的整理与研究；（二）烂柯围棋文化出版物编撰，围棋期刊的创办与运行；（三）烂柯围棋文化论坛等活动的组织与交流；（四）烂柯围棋文化知识产权产品、棋具的开发设计；（五）其他与烂柯围棋文化相关的研究工作。
逐项履行核对
-/
def check_1c458dddcc82_11 : Rule := ⟨.duty, "市人民政府应当组织高校、科研机构和企业等单位开展下列烂柯围棋文化研究工作：", ["烂柯围棋文化传说、民间故事、历史典籍、棋谱、碑刻、题刻、诗词以及口述史的整理与研究", "烂柯围棋文化出版物编撰，围棋期刊的创办与运行", "烂柯围棋文化论坛等活动的组织与交流", "烂柯围棋文化知识产权产品、棋具的开发设计", "其他与烂柯围棋文化相关的研究工作"]⟩
theorem rule_1c458dddcc82_11 (e : Evidence) (k : Nat) (s : String) (h : check_1c458dddcc82_11.items[k]? = some s) :
    (review check_1c458dddcc82_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1c458dddcc82_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1c458dddcc82_11 e k s h, applicable check_1c458dddcc82_11 e k s h⟩
example : probes check_1c458dddcc82_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
