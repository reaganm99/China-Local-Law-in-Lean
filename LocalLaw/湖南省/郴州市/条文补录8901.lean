import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十七条（节选）　违反本条例第二十七条规定建（构）筑物超过控制高度的，由市人民政府以及北湖区人民政府、苏仙区人民政府相关主管部门责令限期拆除。
责令限期改正事项核对
-/
def check_2e11101802d3_37 : Rule :=
  ⟨"违反本条例第二十七条规定建（构）筑物超过控制高度的", "市人民政府以及北湖区人民政府、苏仙区人民政府相关主管部门", "拆除", .deadline⟩
theorem rule_2e11101802d3_37 (e : Evidence) :
    review check_2e11101802d3_37 e = .matched ↔ confirmed check_2e11101802d3_37 e :=
  matched_iff check_2e11101802d3_37 e
example : tests check_2e11101802d3_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
