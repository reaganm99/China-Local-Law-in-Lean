import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第七条（节选）　自治州、县（市）疾病预防控制机构应当发挥专业技术优势开展病媒生物预防控制工作，履行下列职责：（一）组织开展病媒生物预防控制的技术指导和专业培训；（二）组织开展病媒生物种群分布、密度、抗药性监测；（三）建立病媒生物监测网络，定期开展风险评估、风险报告；（四）协助同级爱卫会开展病媒生物预防控制效果评估、监督检查、考核等工作；（五）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_060b251a21fb_7 : Rule :=
  ⟨"自治州、县（市）疾病预防控制机构应当发挥专业技术优势开展病媒生物预防控制工作，履行下列职责：", .role, ["组织开展病媒生物预防控制的技术指导和专业培训", "组织开展病媒生物种群分布、密度、抗药性监测", "建立病媒生物监测网络，定期开展风险评估、风险报告", "协助同级爱卫会开展病媒生物预防控制效果评估、监督检查、考核等工作", "法律、法规规定的其他职责"]⟩
theorem rule_060b251a21fb_7 (e : Evidence) :
    confirmed check_060b251a21fb_7 e = true ↔ e.sameCase = true ∧ e.common check_060b251a21fb_7.head = .yes ∧
      (∃ s ∈ check_060b251a21fb_7.items, matched check_060b251a21fb_7 e s = true) ∧
      (requiresAll check_060b251a21fb_7.mode = true → ∀ s ∈ check_060b251a21fb_7.items, accounted check_060b251a21fb_7 e s = true) :=
  confirmed_iff check_060b251a21fb_7 e
set_option maxRecDepth 4096 in
example : tests check_060b251a21fb_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
