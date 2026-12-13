import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第五十九条（节选）　本条例所称共用部位，是指物业管理区域内属于全体业主或者单幢物业的业主、非业主使用人共同使用的公共门厅、楼梯间、电梯间、管道井、设备间、过道、值班保安室、公共停车位、房屋承重结构、户外墙面、屋面和道路、场地、绿地等部位。
本法规术语与完整定义的双向比对
-/
def check_5c9164b4ade8_59 : Rule :=
  ⟨"共用部位", "物业管理区域内属于全体业主或者单幢物业的业主、非业主使用人共同使用的公共门厅、楼梯间、电梯间、管道井、设备间、过道、值班保安室、公共停车位、房屋承重结构、户外墙面、屋面和道路、场地、绿地等部位"⟩
theorem rule_5c9164b4ade8_59 (e : Review) :
    assess check_5c9164b4ade8_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5c9164b4ade8_59.term = .yes ∧
      ((e.description check_5c9164b4ade8_59.meaning = .yes ∧ e.usage check_5c9164b4ade8_59.term = .no) ∨
       (e.description check_5c9164b4ade8_59.meaning = .no ∧ e.usage check_5c9164b4ade8_59.term = .yes)) :=
  conflict_iff check_5c9164b4ade8_59 e
example : tests check_5c9164b4ade8_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
