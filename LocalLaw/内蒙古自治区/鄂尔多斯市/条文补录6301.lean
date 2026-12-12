import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十一条（节选）　已建生产矿山应当按照有关规定限期达到绿色矿山建设标准。
明示办理依据核对
-/
def check_b092dfed780c_21 : Rule :=
  ⟨"已建生产矿山应当", false, "按照有关规定", "限期达到绿色矿山建设标准", .rules, false⟩
theorem rule_b092dfed780c_21 (e : Evidence) :
    review check_b092dfed780c_21 e = .met ↔ observed check_b092dfed780c_21 e :=
  met_iff check_b092dfed780c_21 e
example : tests check_b092dfed780c_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第二十九条（节选）　出资加装电梯中缴存住房公积金的业主，可以按照有关规定提取住房公积金，
可选办理依据核对
-/
def check_7071c553e9c2_29 : Rule :=
  ⟨"出资加装电梯中缴存住房公积金的业主，可以", true, "按照有关规定", "提取住房公积金", .rules, false⟩
theorem rule_7071c553e9c2_29 (e : Evidence) :
    review check_7071c553e9c2_29 e = .met ↔ observed check_7071c553e9c2_29 e :=
  met_iff check_7071c553e9c2_29 e
example : tests check_7071c553e9c2_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
