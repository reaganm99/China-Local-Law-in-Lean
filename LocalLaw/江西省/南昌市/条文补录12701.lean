import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三条（节选）　本条例所称低碳发展，是指在经济发展、城市建设和生活消费过程中，通过转变发展模式，减少温室气体排放，实现资源高效、节约、清洁利用，促进经济和社会可持续发展。
本法规术语与完整定义的双向比对
-/
def check_ee196aaff2f9_3 : Rule :=
  ⟨"低碳发展", "在经济发展、城市建设和生活消费过程中，通过转变发展模式，减少温室气体排放，实现资源高效、节约、清洁利用，促进经济和社会可持续发展"⟩
theorem rule_ee196aaff2f9_3 (e : Review) :
    assess check_ee196aaff2f9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ee196aaff2f9_3.term = .yes ∧
      ((e.description check_ee196aaff2f9_3.meaning = .yes ∧ e.usage check_ee196aaff2f9_3.term = .no) ∨
       (e.description check_ee196aaff2f9_3.meaning = .no ∧ e.usage check_ee196aaff2f9_3.term = .yes)) :=
  conflict_iff check_ee196aaff2f9_3 e
example : tests check_ee196aaff2f9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第二条（节选）　本规定所称中小学校用地是指现有用地和规划预留用地。
本法规术语与完整定义的双向比对
-/
def check_df496f307854_2 : Rule :=
  ⟨"中小学校用地", "现有用地和规划预留用地"⟩
theorem rule_df496f307854_2 (e : Review) :
    assess check_df496f307854_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_df496f307854_2.term = .yes ∧
      ((e.description check_df496f307854_2.meaning = .yes ∧ e.usage check_df496f307854_2.term = .no) ∨
       (e.description check_df496f307854_2.meaning = .no ∧ e.usage check_df496f307854_2.term = .yes)) :=
  conflict_iff check_df496f307854_2 e
example : tests check_df496f307854_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三条（节选）　本条例所称居家养老服务，是指以家庭为基础，以城乡社区为依托，由政府提供基本公共服务，企业、社会组织或者个人提供专业化服务，基层群众性自治组织和志愿者提供公益互助服务，满足居家老年人社会化服务需求的养老服务模式。
本法规术语与完整定义的双向比对
-/
def check_4883b5fc2504_3 : Rule :=
  ⟨"居家养老服务", "以家庭为基础，以城乡社区为依托，由政府提供基本公共服务，企业、社会组织或者个人提供专业化服务，基层群众性自治组织和志愿者提供公益互助服务，满足居家老年人社会化服务需求的养老服务模式"⟩
theorem rule_4883b5fc2504_3 (e : Review) :
    assess check_4883b5fc2504_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4883b5fc2504_3.term = .yes ∧
      ((e.description check_4883b5fc2504_3.meaning = .yes ∧ e.usage check_4883b5fc2504_3.term = .no) ∨
       (e.description check_4883b5fc2504_3.meaning = .no ∧ e.usage check_4883b5fc2504_3.term = .yes)) :=
  conflict_iff check_4883b5fc2504_3 e
example : tests check_4883b5fc2504_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第五十九条（节选）　本条例所称轨道交通设施，是指轨道交通的轨道、路基、桥梁、隧道、高架、车站（含出入口、通道、通风亭和冷却塔）、控制中心、车辆段、停车场、变电所等土建工程，车辆、机电设备、供电系统、通信信号系统和其他附属设施，以及为保障轨道交通运营而设置的相关设施。
本法规术语与完整定义的双向比对
-/
def check_28c96519ed73_59 : Rule :=
  ⟨"轨道交通设施", "轨道交通的轨道、路基、桥梁、隧道、高架、车站（含出入口、通道、通风亭和冷却塔）、控制中心、车辆段、停车场、变电所等土建工程，车辆、机电设备、供电系统、通信信号系统和其他附属设施，以及为保障轨道交通运营而设置的相关设施"⟩
theorem rule_28c96519ed73_59 (e : Review) :
    assess check_28c96519ed73_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_28c96519ed73_59.term = .yes ∧
      ((e.description check_28c96519ed73_59.meaning = .yes ∧ e.usage check_28c96519ed73_59.term = .no) ∨
       (e.description check_28c96519ed73_59.meaning = .no ∧ e.usage check_28c96519ed73_59.term = .yes)) :=
  conflict_iff check_28c96519ed73_59 e
example : tests check_28c96519ed73_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
