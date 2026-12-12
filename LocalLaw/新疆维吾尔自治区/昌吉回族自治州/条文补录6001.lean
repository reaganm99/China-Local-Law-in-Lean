import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第三十七条（节选）　以拍卖或者招标等方式依法处置土地使用权及地面附着物时，负责处置的机构应当事先向城乡规划主管部门核实该宗土地及地面附着物的规划要求，并将规划要求纳入拍卖或者招标等相关文件。
同案两步履行核对
-/
def check_da8b8b846083_37 : Rule :=
  ⟨"以拍卖或者招标等方式依法处置土地使用权及地面附着物时，负责处置的机构应当", "事先向城乡规划主管部门核实该宗土地及地面附着物的规划要求", "并", "将规划要求纳入拍卖或者招标等相关文件", .must⟩
theorem rule_da8b8b846083_37 (e : Evidence) :
    review check_da8b8b846083_37 e = .met ↔ complete check_da8b8b846083_37 e :=
  met_iff check_da8b8b846083_37 e
example : tests check_da8b8b846083_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
