import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第二十条（节选）　城市绿地养护管理按照下列规定分工负责：（一）政府投资建设的公共绿地，由城市园林绿化主管部门负责；（二）居住区绿地，实行自主管理的，由业主共同负责；实行委托管理的，由受托人负责；（三）单位附属绿地，由单位负责；（四）生产绿地，由生产经营者负责；（五）其它类型绿地，由其所有权人负责。
连续编号分项核对·列举事项的分项归属
-/
def check_76e0923632b9_20 : Rule :=
  ⟨"城市绿地养护管理按照下列规定分工负责：", .candidate, ["政府投资建设的公共绿地，由城市园林绿化主管部门负责", "居住区绿地，实行自主管理的，由业主共同负责；实行委托管理的，由受托人负责", "单位附属绿地，由单位负责", "生产绿地，由生产经营者负责", "其它类型绿地，由其所有权人负责"]⟩
theorem rule_76e0923632b9_20 (e : Evidence) :
    confirmed check_76e0923632b9_20 e = true ↔ e.sameCase = true ∧ e.common check_76e0923632b9_20.head = .yes ∧
      (∃ s ∈ check_76e0923632b9_20.items, matched check_76e0923632b9_20 e s = true) ∧
      (requiresAll check_76e0923632b9_20.mode = true → ∀ s ∈ check_76e0923632b9_20.items, accounted check_76e0923632b9_20 e s = true) :=
  confirmed_iff check_76e0923632b9_20 e
set_option maxRecDepth 4096 in
example : tests check_76e0923632b9_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第四十二条（节选）　城市绿地养护管理按照下列规定分工负责：（一）公园绿地、广场用地、道路与交通设施用地附属绿地、湿地公园，由市、市辖区人民政府园林绿化行政主管部门或其专业机构负责；（二）防护绿地、区域绿地，由市、市辖区人民政府林业行政主管部门或辖区管理部门负责。
连续编号分项核对·列举事项的分项归属
-/
def check_cff42ec3936d_42 : Rule :=
  ⟨"城市绿地养护管理按照下列规定分工负责：", .candidate, ["公园绿地、广场用地、道路与交通设施用地附属绿地、湿地公园，由市、市辖区人民政府园林绿化行政主管部门或其专业机构负责", "防护绿地、区域绿地，由市、市辖区人民政府林业行政主管部门或辖区管理部门负责"]⟩
theorem rule_cff42ec3936d_42 (e : Evidence) :
    confirmed check_cff42ec3936d_42 e = true ↔ e.sameCase = true ∧ e.common check_cff42ec3936d_42.head = .yes ∧
      (∃ s ∈ check_cff42ec3936d_42.items, matched check_cff42ec3936d_42 e s = true) ∧
      (requiresAll check_cff42ec3936d_42.mode = true → ∀ s ∈ check_cff42ec3936d_42.items, accounted check_cff42ec3936d_42 e s = true) :=
  confirmed_iff check_cff42ec3936d_42 e
set_option maxRecDepth 4096 in
example : tests check_cff42ec3936d_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二十三条（节选）　运行维护责任人按照下列规定确定：（一）政府投资建设的海绵设施，相关职能部门或者其受托人为运行维护责任人；社会资本投资建设的海绵设施，所有权人或者其受托人为运行维护责任人；（二）通过特许经营、政府购买服务等模式建设的海绵设施，合同约定负责运行维护的主体为运行维护责任人；（三）运行维护责任人不明确或者有争议的，由市、县（市、区）人民政府确定运行维护责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_5e3af66f11c0_23 : Rule :=
  ⟨"运行维护责任人按照下列规定确定：", .candidate, ["政府投资建设的海绵设施，相关职能部门或者其受托人为运行维护责任人；社会资本投资建设的海绵设施，所有权人或者其受托人为运行维护责任人", "通过特许经营、政府购买服务等模式建设的海绵设施，合同约定负责运行维护的主体为运行维护责任人", "运行维护责任人不明确或者有争议的，由市、县（市、区）人民政府确定运行维护责任人"]⟩
theorem rule_5e3af66f11c0_23 (e : Evidence) :
    confirmed check_5e3af66f11c0_23 e = true ↔ e.sameCase = true ∧ e.common check_5e3af66f11c0_23.head = .yes ∧
      (∃ s ∈ check_5e3af66f11c0_23.items, matched check_5e3af66f11c0_23 e s = true) ∧
      (requiresAll check_5e3af66f11c0_23.mode = true → ∀ s ∈ check_5e3af66f11c0_23.items, accounted check_5e3af66f11c0_23 e s = true) :=
  confirmed_iff check_5e3af66f11c0_23 e
set_option maxRecDepth 4096 in
example : tests check_5e3af66f11c0_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
