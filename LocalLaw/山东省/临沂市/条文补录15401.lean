import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十六条（节选）　建设项目相关单位应当依法履行对建设工程的质量责任和义务，并按照下列要求落实海绵城市设施建设责任：（一）建设单位应当在编制项目建议书、可行性研究报告、建设工程设计方案、初步设计和施工图设计时，按照海绵城市专项规划要求、有关技术标准和规范，落实海绵城市建设控制指标；在隐蔽建设或者易发生危险的海绵城市设施区域，设置必要的警示标识；（二）设计单位应当按照海绵城市专项规划要求、有关技术标准和规范开展设计，并对设计质量负责；在开展施工图设计时，编制海绵城市设计专篇；（三）施工单位应当按照施工图设计文件、海绵城市建设技术标准和规范组织施工，不得降低海绵城市建设质量标准；（四）监理单位应当依照法律、法规以及施工图设计文件、海绵城市建设技术标准和规范等实施监理，并对施工质量承担监理责任。
连续编号分项核对·列举事项的分项归属
-/
def check_8e079a8d6a6a_16 : Rule :=
  ⟨"建设项目相关单位应当依法履行对建设工程的质量责任和义务，并按照下列要求落实海绵城市设施建设责任：", .candidate, ["建设单位应当在编制项目建议书、可行性研究报告、建设工程设计方案、初步设计和施工图设计时，按照海绵城市专项规划要求、有关技术标准和规范，落实海绵城市建设控制指标；在隐蔽建设或者易发生危险的海绵城市设施区域，设置必要的警示标识", "设计单位应当按照海绵城市专项规划要求、有关技术标准和规范开展设计，并对设计质量负责；在开展施工图设计时，编制海绵城市设计专篇", "施工单位应当按照施工图设计文件、海绵城市建设技术标准和规范组织施工，不得降低海绵城市建设质量标准", "监理单位应当依照法律、法规以及施工图设计文件、海绵城市建设技术标准和规范等实施监理，并对施工质量承担监理责任"]⟩
theorem rule_8e079a8d6a6a_16 (e : Evidence) :
    confirmed check_8e079a8d6a6a_16 e = true ↔ e.sameCase = true ∧ e.common check_8e079a8d6a6a_16.head = .yes ∧
      (∃ s ∈ check_8e079a8d6a6a_16.items, matched check_8e079a8d6a6a_16 e s = true) ∧
      (requiresAll check_8e079a8d6a6a_16.mode = true → ∀ s ∈ check_8e079a8d6a6a_16.items, accounted check_8e079a8d6a6a_16 e s = true) :=
  confirmed_iff check_8e079a8d6a6a_16 e
set_option maxRecDepth 4096 in
example : tests check_8e079a8d6a6a_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
