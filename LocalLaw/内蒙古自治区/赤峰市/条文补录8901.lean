import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第三十一条（节选）　违反本条例第二十三条规定，供电企业向未取得取水许可批准文件或者未经水行政主管部门核实材料的单位或者个人供电的，由市或者旗县区人民政府电力主管部门责令停止供电。
责令停止事项核对
-/
def check_793c0398bb33_31 : Rule :=
  ⟨"违反本条例第二十三条规定，供电企业向未取得取水许可批准文件或者未经水行政主管部门核实材料的单位或者个人供电的", "市或者旗县区人民政府电力主管部门", "停止供电", .unspecified⟩
theorem rule_793c0398bb33_31 (e : Evidence) :
    review check_793c0398bb33_31 e = .matched ↔ confirmed check_793c0398bb33_31 e :=
  matched_iff check_793c0398bb33_31 e
example : tests check_793c0398bb33_31 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
