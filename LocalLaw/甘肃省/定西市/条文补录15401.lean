import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第十条（节选）　市、县人民政府应当支持岷县当归生产经营者建立符合以下条件的生产基地：（一）具有适宜种植岷县当归的土壤、气候、地形、环境等自然条件；（二）已经形成科学的种植方法、良好的质量管控体系，具有一定的资源、技术和效益等优势；（三）执行岷县当归生产技术规程，对种子种苗、农业投入品、种植技术、采收、初加工等各环节严格质量控制。
连续编号分项核对·列举事项的分项归属
-/
def check_4ea9200a929a_10 : Rule :=
  ⟨"市、县人民政府应当支持岷县当归生产经营者建立符合以下条件的生产基地：", .candidate, ["具有适宜种植岷县当归的土壤、气候、地形、环境等自然条件", "已经形成科学的种植方法、良好的质量管控体系，具有一定的资源、技术和效益等优势", "执行岷县当归生产技术规程，对种子种苗、农业投入品、种植技术、采收、初加工等各环节严格质量控制"]⟩
theorem rule_4ea9200a929a_10 (e : Evidence) :
    confirmed check_4ea9200a929a_10 e = true ↔ e.sameCase = true ∧ e.common check_4ea9200a929a_10.head = .yes ∧
      (∃ s ∈ check_4ea9200a929a_10.items, matched check_4ea9200a929a_10 e s = true) ∧
      (requiresAll check_4ea9200a929a_10.mode = true → ∀ s ∈ check_4ea9200a929a_10.items, accounted check_4ea9200a929a_10 e s = true) :=
  confirmed_iff check_4ea9200a929a_10 e
set_option maxRecDepth 4096 in
example : tests check_4ea9200a929a_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
