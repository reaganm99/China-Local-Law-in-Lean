import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第十二条（节选）　市容和环境卫生责任区的责任人，按照下列规定确定：（一）居住区实行物业管理的，物业服务企业为责任人；未实行物业管理的，所在地社区居民委员会为责任人；（二）机场、车站、码头、文化、体育、娱乐、旅游景点、公园、公共绿地、广场等公共场所，经营管理者为责任人；（三）商场、集贸市场、超市、宾馆、饭店、展览展销等经营场所，经营管理者为责任人；（四）机关、部队、企业事业单位、社会团体以及其他组织的办公和生产经营场所，单位为责任人；（五）建设工地的施工现场，施工单位为责任人；待建地块，产权人为责任人；（六）河湖水面及其管理范围，管理单位为责任人；（七）城市道路、公路、铁路、桥梁、人行天桥、地下通道等公共区域，县（市、区）人民政府确定的市容和环境卫生专业单位为责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_9747cfaed074_12 : Rule :=
  ⟨"市容和环境卫生责任区的责任人，按照下列规定确定：", .candidate, ["居住区实行物业管理的，物业服务企业为责任人；未实行物业管理的，所在地社区居民委员会为责任人", "机场、车站、码头、文化、体育、娱乐、旅游景点、公园、公共绿地、广场等公共场所，经营管理者为责任人", "商场、集贸市场、超市、宾馆、饭店、展览展销等经营场所，经营管理者为责任人", "机关、部队、企业事业单位、社会团体以及其他组织的办公和生产经营场所，单位为责任人", "建设工地的施工现场，施工单位为责任人；待建地块，产权人为责任人", "河湖水面及其管理范围，管理单位为责任人", "城市道路、公路、铁路、桥梁、人行天桥、地下通道等公共区域，县（市、区）人民政府确定的市容和环境卫生专业单位为责任人"]⟩
theorem rule_9747cfaed074_12 (e : Evidence) :
    confirmed check_9747cfaed074_12 e = true ↔ e.sameCase = true ∧ e.common check_9747cfaed074_12.head = .yes ∧
      (∃ s ∈ check_9747cfaed074_12.items, matched check_9747cfaed074_12 e s = true) ∧
      (requiresAll check_9747cfaed074_12.mode = true → ∀ s ∈ check_9747cfaed074_12.items, accounted check_9747cfaed074_12 e s = true) :=
  confirmed_iff check_9747cfaed074_12 e
set_option maxRecDepth 4096 in
example : tests check_9747cfaed074_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
