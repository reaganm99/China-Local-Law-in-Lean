import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十四条（节选）　在太平湖风景区内进行下列活动，应当经管委会审核后，依照有关法律、法规的规定报有关主管部门批准：（一）在户外设置、张贴商业广告；（二）拍摄电影、电视，举办大型文化、体育、宣传活动；（三）占用、围圈、遮掩水体，设置水上浮动设施；（四）引进、投放外来生物物种；（五）其他可能影响生态、环境的。
连续编号分项核对·列举事项的分项归属
-/
def check_11481a4da9fc_14 : Rule :=
  ⟨"在太平湖风景区内进行下列活动，应当经管委会审核后，依照有关法律、法规的规定报有关主管部门批准：", .candidate, ["在户外设置、张贴商业广告", "拍摄电影、电视，举办大型文化、体育、宣传活动", "占用、围圈、遮掩水体，设置水上浮动设施", "引进、投放外来生物物种", "其他可能影响生态、环境的"]⟩
theorem rule_11481a4da9fc_14 (e : Evidence) :
    confirmed check_11481a4da9fc_14 e = true ↔ e.sameCase = true ∧ e.common check_11481a4da9fc_14.head = .yes ∧
      (∃ s ∈ check_11481a4da9fc_14.items, matched check_11481a4da9fc_14 e s = true) ∧
      (requiresAll check_11481a4da9fc_14.mode = true → ∀ s ∈ check_11481a4da9fc_14.items, accounted check_11481a4da9fc_14 e s = true) :=
  confirmed_iff check_11481a4da9fc_14 e
set_option maxRecDepth 4096 in
example : tests check_11481a4da9fc_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第二十条（节选）　鼓励在屯溪老街依法从事下列活动：（一）传承、利用老字号和非物质文化遗产，发展当地传统手工业，采用前店后坊的形式，经营具有徽州文化特色的新安医学、徽州美食、文化创意产品及本地名优特产品等；（二）开发具有地方特色的文化演艺、文化体验、主题民宿等产品；（三）设立新安医学馆、博物馆、纪念馆、艺术馆、摄影馆、名家工作室等；（四）其他有利于屯溪老街保护和文化传承、传播的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_0a4f9a15755d_20 : Rule :=
  ⟨"鼓励在屯溪老街依法从事下列活动：", .candidate, ["传承、利用老字号和非物质文化遗产，发展当地传统手工业，采用前店后坊的形式，经营具有徽州文化特色的新安医学、徽州美食、文化创意产品及本地名优特产品等", "开发具有地方特色的文化演艺、文化体验、主题民宿等产品", "设立新安医学馆、博物馆、纪念馆、艺术馆、摄影馆、名家工作室等", "其他有利于屯溪老街保护和文化传承、传播的活动"]⟩
theorem rule_0a4f9a15755d_20 (e : Evidence) :
    confirmed check_0a4f9a15755d_20 e = true ↔ e.sameCase = true ∧ e.common check_0a4f9a15755d_20.head = .yes ∧
      (∃ s ∈ check_0a4f9a15755d_20.items, matched check_0a4f9a15755d_20 e s = true) ∧
      (requiresAll check_0a4f9a15755d_20.mode = true → ∀ s ∈ check_0a4f9a15755d_20.items, accounted check_0a4f9a15755d_20 e s = true) :=
  confirmed_iff check_0a4f9a15755d_20 e
set_option maxRecDepth 4096 in
example : tests check_0a4f9a15755d_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
