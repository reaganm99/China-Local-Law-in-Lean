import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十四条（节选）　市、县级人民政府及其部门应当大力支持和配合12345热线平台建设，积极推动热线平台功能的拓展与升级，鼓励和引导人民团体、社会组织、企业事业单位等社会力量和公众参与诉求办理和社会治理，探索建立12345热线+行政执法、调解等模式，拓宽诉求办理渠道，优化办理流程，提升政务服务效能。承担公共服务职能的企业事业单位应当不断提高公共服务保障能力，建立完善应急处置预案，对涉及水、电、气、热、网络通信等重点民生领域的诉求提供全天候服务。
两项义务分句核对
-/
def check_1880feb9a82f_44 : Rule :=
  ⟨⟨"市、县级人民政府及其部门", .must, "大力支持和配合12345热线平台建设，积极推动热线平台功能的拓展与升级，鼓励和引导人民团体、社会组织、企业事业单位等社会力量和公众参与诉求办理和社会治理，探索建立12345热线+行政执法、调解等模式，拓宽诉求办理渠道，优化办理流程，提升政务服务效能"⟩, ⟨"承担公共服务职能的企业事业单位", .must, "不断提高公共服务保障能力，建立完善应急处置预案，对涉及水、电、气、热、网络通信等重点民生领域的诉求提供全天候服务"⟩⟩
theorem rule_1880feb9a82f_44 (e : Evidence) :
    review check_1880feb9a82f_44 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1880feb9a82f_44.first = .yes ∧ e.happened true check_1880feb9a82f_44.first = desired .must) ∧
      (e.applies false check_1880feb9a82f_44.second = .yes ∧ e.happened false check_1880feb9a82f_44.second = desired .must) :=
  both_iff check_1880feb9a82f_44 e
example : tests check_1880feb9a82f_44 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第二十八条（节选）　入廊管线单位应当与管廊运营管理单位签订协议，明确入廊管线种类、费用及各方的权利和义务；入廊管线单位应当按照规定在相关部门监督下施工。
两项义务分句核对
-/
def check_935e61382b9c_28 : Rule :=
  ⟨⟨"入廊管线单位", .must, "与管廊运营管理单位签订协议，明确入廊管线种类、费用及各方的权利和义务"⟩, ⟨"入廊管线单位", .must, "按照规定在相关部门监督下施工"⟩⟩
theorem rule_935e61382b9c_28 (e : Evidence) :
    review check_935e61382b9c_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_935e61382b9c_28.first = .yes ∧ e.happened true check_935e61382b9c_28.first = desired .must) ∧
      (e.applies false check_935e61382b9c_28.second = .yes ∧ e.happened false check_935e61382b9c_28.second = desired .must) :=
  both_iff check_935e61382b9c_28 e
example : tests check_935e61382b9c_28 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
