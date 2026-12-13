import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十一条（节选）　维护农村环境卫生，遵守下列规范：（一）保护自然生态环境，保护传统村落和乡村风貌；（二）保持村镇道路、房前屋后卫生、整洁，按照规定分类投放生活垃圾；（三）科学使用农药、化肥，科学处置农业生产废弃物；（四）规范处理畜禽粪便，保持圈舍卫生；（五）不随意倾倒、排放生活污水；（六）其他维护农村环境卫生的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_b44bda08991f_21 : Rule :=
  ⟨"维护农村环境卫生，遵守下列规范：", .candidate, ["保护自然生态环境，保护传统村落和乡村风貌", "保持村镇道路、房前屋后卫生、整洁，按照规定分类投放生活垃圾", "科学使用农药、化肥，科学处置农业生产废弃物", "规范处理畜禽粪便，保持圈舍卫生", "不随意倾倒、排放生活污水", "其他维护农村环境卫生的行为规范"]⟩
theorem rule_b44bda08991f_21 (e : Evidence) :
    confirmed check_b44bda08991f_21 e = true ↔ e.sameCase = true ∧ e.common check_b44bda08991f_21.head = .yes ∧
      (∃ s ∈ check_b44bda08991f_21.items, matched check_b44bda08991f_21 e s = true) ∧
      (requiresAll check_b44bda08991f_21.mode = true → ∀ s ∈ check_b44bda08991f_21.items, accounted check_b44bda08991f_21 e s = true) :=
  confirmed_iff check_b44bda08991f_21 e
set_option maxRecDepth 4096 in
example : tests check_b44bda08991f_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十条（节选）　下列行政主管部门应当在各自职责范围内，开展不文明行为治理工作：（一）公安机关应当依法及时制止和查处扰乱公共秩序、妨害社会治安和社会管理等领域的不文明行为，公安机关交通管理部门应当依法查处道路交通安全违法行为；（二）住房和城乡建设、城市管理、生态环境、水利等行政管理部门应当依法及时制止和查处破坏市容和环境卫生、污染生态环境、损坏绿化等不文明行为；（三）交通运输行政管理部门应当依法加强对公共汽车、出租车等公共交通工具运营单位的监督管理，提高从业者的职业道德和文明素质；（四）卫生健康、教育、商务、文化广电旅游、网信、市场监督管理、农业农村等行政管理部门应当依法建立日常检查制度，及时发现、制止、查处相关领域不文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_b44bda08991f_30 : Rule :=
  ⟨"下列行政主管部门应当在各自职责范围内，开展不文明行为治理工作：", .candidate, ["公安机关应当依法及时制止和查处扰乱公共秩序、妨害社会治安和社会管理等领域的不文明行为，公安机关交通管理部门应当依法查处道路交通安全违法行为", "住房和城乡建设、城市管理、生态环境、水利等行政管理部门应当依法及时制止和查处破坏市容和环境卫生、污染生态环境、损坏绿化等不文明行为", "交通运输行政管理部门应当依法加强对公共汽车、出租车等公共交通工具运营单位的监督管理，提高从业者的职业道德和文明素质", "卫生健康、教育、商务、文化广电旅游、网信、市场监督管理、农业农村等行政管理部门应当依法建立日常检查制度，及时发现、制止、查处相关领域不文明行为"]⟩
theorem rule_b44bda08991f_30 (e : Evidence) :
    confirmed check_b44bda08991f_30 e = true ↔ e.sameCase = true ∧ e.common check_b44bda08991f_30.head = .yes ∧
      (∃ s ∈ check_b44bda08991f_30.items, matched check_b44bda08991f_30 e s = true) ∧
      (requiresAll check_b44bda08991f_30.mode = true → ∀ s ∈ check_b44bda08991f_30.items, accounted check_b44bda08991f_30 e s = true) :=
  confirmed_iff check_b44bda08991f_30 e
set_option maxRecDepth 4096 in
example : tests check_b44bda08991f_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
