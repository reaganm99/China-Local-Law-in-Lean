import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第四十五条（节选）　建设工程施工现场作业应当遵守下列规定，采取措施保持施工场地和周围环境的整洁：（一）业主单位、所有权人、施工单位应当在施工前与项目所在地的城市市容和环境卫生行政主管部门签订市容和环境卫生责任书；（二）施工产生的建筑垃圾、工程渣土等废弃物应当及时清运，并采取有效措施减少作业扬尘；（三）施工废水、泥浆不得流出场外、浸漫路面和堵塞管道；（四）施工造成的路面破损应当按照规定及时修复，工程竣工时应当平整现场、恢复路面；（五）建设工程竣工时，应当清理施工现场和周边环境，经城市市容和环境卫生行政主管部门验收合格，方能撤离施工现场。
按项核对办理要求
-/
def check_cd9587d1fa35_45 : Rule :=
  ⟨"建设工程施工现场作业应当遵守下列规定，采取措施保持施工场地和周围环境的整洁：", .duty, ["业主单位、所有权人、施工单位应当在施工前与项目所在地的城市市容和环境卫生行政主管部门签订市容和环境卫生责任书", "施工产生的建筑垃圾、工程渣土等废弃物应当及时清运，并采取有效措施减少作业扬尘", "施工废水、泥浆不得流出场外、浸漫路面和堵塞管道", "施工造成的路面破损应当按照规定及时修复，工程竣工时应当平整现场、恢复路面", "建设工程竣工时，应当清理施工现场和周边环境，经城市市容和环境卫生行政主管部门验收合格，方能撤离施工现场"]⟩
theorem rule_cd9587d1fa35_45 (i : Nat) (e : Evidence) :
    review check_cd9587d1fa35_45 i e = positive check_cd9587d1fa35_45.mode ↔
    e.scope check_cd9587d1fa35_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cd9587d1fa35_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cd9587d1fa35_45 i e
example : tests check_cd9587d1fa35_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
