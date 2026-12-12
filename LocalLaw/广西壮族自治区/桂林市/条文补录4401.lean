import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十七条（节选）　市、县级人民政府商务主管部门应当联合相关主管部门建立健全保护与促进桂林米粉老字号发展的政策措施，支持桂林米粉生产企业和门店申报中华老字号，保护和传播桂林米粉老字号品牌历史文化。
联合办理义务核对
-/
def check_5b2b4ccb410b_17 : Rule := ⟨"", "市、县级人民政府商务主管部门", .duty, .combine, "相关主管部门", "建立健全保护与促进桂林米粉老字号发展的政策措施，支持桂林米粉生产企业和门店申报中华老字号，保护和传播桂林米粉老字号品牌历史文化"⟩
theorem rule_5b2b4ccb410b_17 (e : Evidence) :
    review check_5b2b4ccb410b_17 e = outcome .duty (e check_5b2b4ccb410b_17).performed ∧
      outcome .duty (e check_5b2b4ccb410b_17).performed ≠ .pending ↔
    corresponds check_5b2b4ccb410b_17 e ∧ outcome .duty (e check_5b2b4ccb410b_17).performed ≠ .pending :=
  review_iff check_5b2b4ccb410b_17 e
example : tests check_5b2b4ccb410b_17 =
    [.otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .fulfilled, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文节选
第十八条（节选）　为没有取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的建设工程提供勘察、设计、施工和监理的，由城乡规划主管部门会同同级住房和城乡建设行政主管部门依法予以查处。
会同分工核对
-/
def check_7dd1fb7a5705_18 : Rule := ⟨"为没有取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的建设工程提供勘察、设计、施工和监理的，", "城乡规划主管部门", .assignment, .joint, "同级住房和城乡建设行政主管部门", "依法予以查处"⟩
theorem rule_7dd1fb7a5705_18 (e : Evidence) :
    review check_7dd1fb7a5705_18 e = outcome .assignment (e check_7dd1fb7a5705_18).performed ∧
      outcome .assignment (e check_7dd1fb7a5705_18).performed ≠ .pending ↔
    corresponds check_7dd1fb7a5705_18 e ∧ outcome .assignment (e check_7dd1fb7a5705_18).performed ≠ .pending :=
  review_iff check_7dd1fb7a5705_18 e
example : tests check_7dd1fb7a5705_18 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
