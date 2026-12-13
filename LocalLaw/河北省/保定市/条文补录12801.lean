import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第五十二条（节选）　市、县级人民政府交通运输主管部门对城市公共汽车客运企业行使以下监督检查职责：（一）要求企业提供有关凭证、票据、账簿、文件及其他相关材料；（二）进行检查，调阅、复制相关材料；（三）向有关单位和人员了解情况。
职责清单中适用项目的记录
-/
def check_5d78b5f33c4b_52 : Rule :=
  ⟨"市、县级人民政府交通运输主管部门对城市公共汽车客运企业行使以下监督检查职责：", .role, ["要求企业提供有关凭证、票据、账簿、文件及其他相关材料", "进行检查，调阅、复制相关材料", "向有关单位和人员了解情况"]⟩
theorem rule_5d78b5f33c4b_52 (e : Evidence) :
    confirmed check_5d78b5f33c4b_52 e = true ↔ e.sameCase = true ∧ e.common check_5d78b5f33c4b_52.head = .yes ∧
      (∃ s ∈ check_5d78b5f33c4b_52.items, matched check_5d78b5f33c4b_52 e s = true) ∧
      (requiresAll check_5d78b5f33c4b_52.mode = true → ∀ s ∈ check_5d78b5f33c4b_52.items, accounted check_5d78b5f33c4b_52 e s = true) :=
  confirmed_iff check_5d78b5f33c4b_52 e
set_option maxRecDepth 4096 in
example : tests check_5d78b5f33c4b_52 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第十一条（节选）　本条例第十条规定范围以外的下列定窑文化资源，可以经申请列入保护名录：（一）定窑特色制瓷工艺和流程；（二）能够反映定窑陶瓷传统制作技艺且保存相对完好的窑炉、作坊和矿址等；（三）具有定窑文化价值的重要实物、文献、手稿、图书资料、影像资料等；（四）具有定窑文化价值的定窑传统制作技艺项目及能够熟练掌握、运用和传承相关技艺的技艺代表人；（五）具有定窑文化价值的民间文学、艺术和民俗等；（六）其他需要保护的定窑文化资源。
列举事项的分项归属
-/
def check_269d24d62c1c_11 : Rule :=
  ⟨"本条例第十条规定范围以外的下列定窑文化资源，可以经申请列入保护名录：", .candidate, ["定窑特色制瓷工艺和流程", "能够反映定窑陶瓷传统制作技艺且保存相对完好的窑炉、作坊和矿址等", "具有定窑文化价值的重要实物、文献、手稿、图书资料、影像资料等", "具有定窑文化价值的定窑传统制作技艺项目及能够熟练掌握、运用和传承相关技艺的技艺代表人", "具有定窑文化价值的民间文学、艺术和民俗等", "其他需要保护的定窑文化资源"]⟩
theorem rule_269d24d62c1c_11 (e : Evidence) :
    confirmed check_269d24d62c1c_11 e = true ↔ e.sameCase = true ∧ e.common check_269d24d62c1c_11.head = .yes ∧
      (∃ s ∈ check_269d24d62c1c_11.items, matched check_269d24d62c1c_11 e s = true) ∧
      (requiresAll check_269d24d62c1c_11.mode = true → ∀ s ∈ check_269d24d62c1c_11.items, accounted check_269d24d62c1c_11 e s = true) :=
  confirmed_iff check_269d24d62c1c_11 e
set_option maxRecDepth 4096 in
example : tests check_269d24d62c1c_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
