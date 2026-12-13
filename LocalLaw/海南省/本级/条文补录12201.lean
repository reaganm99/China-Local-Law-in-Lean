import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第一条（节选）　为了加强海南热带雨林国家公园的保护和管理，保持海南热带雨林自然生态系统原真性和完整性，维护生态安全，推进国家生态文明试验区建设，筑牢海南自由贸易港绿色生态屏障，根据《中华人民共和国海南自由贸易港法》、《中华人民共和国国家公园法》等有关法律、行政法规，结合海南热带雨林国家公园实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_498efbd5e64d_1 : Rule :=
  ⟨["加强海南热带雨林国家公园的保护和管理", "保持海南热带雨林自然生态系统原真性和完整性", "维护生态安全", "推进国家生态文明试验区建设", "筑牢海南自由贸易港绿色生态屏障"], some "根据《中华人民共和国海南自由贸易港法》、《中华人民共和国国家公园法》等有关法律、行政法规", some "结合海南热带雨林国家公园实际"⟩
theorem rule_498efbd5e64d_1 (e : Review) :
    linked check_498efbd5e64d_1 e = true ↔ e.sameVersion = true ∧ check_498efbd5e64d_1.goals ≠ [] ∧
      (∀ g ∈ check_498efbd5e64d_1.goals, e.supported g = true) ∧
      (∀ s, check_498efbd5e64d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_498efbd5e64d_1.background = some s → e.identified s = true) :=
  linked_iff check_498efbd5e64d_1 e
set_option maxRecDepth 4096 in
example : tests check_498efbd5e64d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会（以下简称常委会）制度建设，规范常委会组成人员行使职权的行为，保证其依法履行职责，根据宪法、法律的有关规定，结合常委会的工作实际，制定本守则。
制定目的与依据及本地背景核对
-/
def check_b046d4df3410_1 : Rule :=
  ⟨["加强省人民代表大会常务委员会（以下简称常委会）制度建设", "规范常委会组成人员行使职权的行为", "保证其依法履行职责"], some "根据宪法、法律的有关规定", some "结合常委会的工作实际"⟩
theorem rule_b046d4df3410_1 (e : Review) :
    linked check_b046d4df3410_1 e = true ↔ e.sameVersion = true ∧ check_b046d4df3410_1.goals ≠ [] ∧
      (∀ g ∈ check_b046d4df3410_1.goals, e.supported g = true) ∧
      (∀ s, check_b046d4df3410_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b046d4df3410_1.background = some s → e.identified s = true) :=
  linked_iff check_b046d4df3410_1 e
set_option maxRecDepth 4096 in
example : tests check_b046d4df3410_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第一条（节选）　为了保障海南省人民代表大会常务委员会(以下简称省人大常委会)依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》和国家有关法律的规定，结合本省的实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_20dd169fba70_1 : Rule :=
  ⟨["保障海南省人民代表大会常务委员会(以下简称省人大常委会)依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》和国家有关法律的规定", some "结合本省的实际"⟩
theorem rule_20dd169fba70_1 (e : Review) :
    linked check_20dd169fba70_1 e = true ↔ e.sameVersion = true ∧ check_20dd169fba70_1.goals ≠ [] ∧
      (∀ g ∈ check_20dd169fba70_1.goals, e.supported g = true) ∧
      (∀ s, check_20dd169fba70_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_20dd169fba70_1.background = some s → e.identified s = true) :=
  linked_iff check_20dd169fba70_1 e
set_option maxRecDepth 4096 in
example : tests check_20dd169fba70_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第一条（节选）　为了保护和合理利用农作物种质资源，规范品种选育、种子生产经营和管理行为，促进南繁健康、持续发展，保障供种安全和粮食安全，根据《中华人民共和国种子法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d9e6a14006ed_1 : Rule :=
  ⟨["保护和合理利用农作物种质资源", "规范品种选育、种子生产经营和管理行为", "促进南繁健康、持续发展", "保障供种安全和粮食安全"], some "根据《中华人民共和国种子法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_d9e6a14006ed_1 (e : Review) :
    linked check_d9e6a14006ed_1 e = true ↔ e.sameVersion = true ∧ check_d9e6a14006ed_1.goals ≠ [] ∧
      (∀ g ∈ check_d9e6a14006ed_1.goals, e.supported g = true) ∧
      (∀ s, check_d9e6a14006ed_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d9e6a14006ed_1.background = some s → e.identified s = true) :=
  linked_iff check_d9e6a14006ed_1 e
set_option maxRecDepth 4096 in
example : tests check_d9e6a14006ed_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第一条（节选）　为了规范本省各级人民代表大会常务委员会规范性文件备案审查工作，履行宪法、法律赋予的监督职责，加强对规范性文件的监督，提高规范性文件质量，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_df5c3177541b_1 : Rule :=
  ⟨["规范本省各级人民代表大会常务委员会规范性文件备案审查工作", "履行宪法、法律赋予的监督职责", "加强对规范性文件的监督", "提高规范性文件质量"], some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定", some "结合本省实际"⟩
theorem rule_df5c3177541b_1 (e : Review) :
    linked check_df5c3177541b_1 e = true ↔ e.sameVersion = true ∧ check_df5c3177541b_1.goals ≠ [] ∧
      (∀ g ∈ check_df5c3177541b_1.goals, e.supported g = true) ∧
      (∀ s, check_df5c3177541b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_df5c3177541b_1.background = some s → e.identified s = true) :=
  linked_iff check_df5c3177541b_1 e
set_option maxRecDepth 4096 in
example : tests check_df5c3177541b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第一条（节选）　为了规范地方志工作，科学、合理地开发利用地方志资源，服务经济建设和社会发展，根据国务院《地方志工作条例》，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_2cb58eb95cb1_1 : Rule :=
  ⟨["规范地方志工作", "科学、合理地开发利用地方志资源", "服务经济建设和社会发展"], some "根据国务院《地方志工作条例》", some "结合本省实际"⟩
theorem rule_2cb58eb95cb1_1 (e : Review) :
    linked check_2cb58eb95cb1_1 e = true ↔ e.sameVersion = true ∧ check_2cb58eb95cb1_1.goals ≠ [] ∧
      (∀ g ∈ check_2cb58eb95cb1_1.goals, e.supported g = true) ∧
      (∀ s, check_2cb58eb95cb1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2cb58eb95cb1_1.background = some s → e.identified s = true) :=
  linked_iff check_2cb58eb95cb1_1 e
set_option maxRecDepth 4096 in
example : tests check_2cb58eb95cb1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第一条（节选）　为了加强城乡容貌和环境卫生管理，提高城乡管理水平，创建整洁、优美的环境，促进国际旅游岛建设，根据国务院《城市市容和环境卫生管理条例》等有关法律和法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_062b51c15ee9_1 : Rule :=
  ⟨["加强城乡容貌和环境卫生管理", "提高城乡管理水平", "创建整洁、优美的环境", "促进国际旅游岛建设"], some "根据国务院《城市市容和环境卫生管理条例》等有关法律和法规", some "结合本省实际"⟩
theorem rule_062b51c15ee9_1 (e : Review) :
    linked check_062b51c15ee9_1 e = true ↔ e.sameVersion = true ∧ check_062b51c15ee9_1.goals ≠ [] ∧
      (∀ g ∈ check_062b51c15ee9_1.goals, e.supported g = true) ∧
      (∀ s, check_062b51c15ee9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_062b51c15ee9_1.background = some s → e.identified s = true) :=
  linked_iff check_062b51c15ee9_1 e
set_option maxRecDepth 4096 in
example : tests check_062b51c15ee9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第一条（节选）　为了加强城市市政设施管理，充分发挥市政设施的使用功能，保持设施完好，有利生产，方便生活，根据国家有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_814bb514de71_1 : Rule :=
  ⟨["加强城市市政设施管理", "充分发挥市政设施的使用功能", "保持设施完好", "有利生产", "方便生活"], some "根据国家有关规定", some "结合本省实际"⟩
theorem rule_814bb514de71_1 (e : Review) :
    linked check_814bb514de71_1 e = true ↔ e.sameVersion = true ∧ check_814bb514de71_1.goals ≠ [] ∧
      (∀ g ∈ check_814bb514de71_1.goals, e.supported g = true) ∧
      (∀ s, check_814bb514de71_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_814bb514de71_1.background = some s → e.identified s = true) :=
  linked_iff check_814bb514de71_1 e
set_option maxRecDepth 4096 in
example : tests check_814bb514de71_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第一条（节选）　为保证《中华人民共和国义务教育法》在本省的贯彻实施，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_ad1ec645f7f7_1 : Rule :=
  ⟨["保证《中华人民共和国义务教育法》在本省的贯彻实施"], none, some "结合本省实际"⟩
theorem rule_ad1ec645f7f7_1 (e : Review) :
    linked check_ad1ec645f7f7_1 e = true ↔ e.sameVersion = true ∧ check_ad1ec645f7f7_1.goals ≠ [] ∧
      (∀ g ∈ check_ad1ec645f7f7_1.goals, e.supported g = true) ∧
      (∀ s, check_ad1ec645f7f7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ad1ec645f7f7_1.background = some s → e.identified s = true) :=
  linked_iff check_ad1ec645f7f7_1 e
set_option maxRecDepth 4096 in
example : tests check_ad1ec645f7f7_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第一条（节选）　为了实施《中华人民共和国人民调解法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_78e0ec4873ab_1 : Rule :=
  ⟨["实施《中华人民共和国人民调解法》"], none, some "结合本省实际"⟩
theorem rule_78e0ec4873ab_1 (e : Review) :
    linked check_78e0ec4873ab_1 e = true ↔ e.sameVersion = true ∧ check_78e0ec4873ab_1.goals ≠ [] ∧
      (∀ g ∈ check_78e0ec4873ab_1.goals, e.supported g = true) ∧
      (∀ s, check_78e0ec4873ab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_78e0ec4873ab_1.background = some s → e.identified s = true) :=
  linked_iff check_78e0ec4873ab_1 e
set_option maxRecDepth 4096 in
example : tests check_78e0ec4873ab_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第一条（节选）　为了实施《中华人民共和国家庭教育促进法》，根据有关法律、法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_99cf8c9b3150_1 : Rule :=
  ⟨["实施《中华人民共和国家庭教育促进法》"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_99cf8c9b3150_1 (e : Review) :
    linked check_99cf8c9b3150_1 e = true ↔ e.sameVersion = true ∧ check_99cf8c9b3150_1.goals ≠ [] ∧
      (∀ g ∈ check_99cf8c9b3150_1.goals, e.supported g = true) ∧
      (∀ s, check_99cf8c9b3150_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99cf8c9b3150_1.background = some s → e.identified s = true) :=
  linked_iff check_99cf8c9b3150_1 e
set_option maxRecDepth 4096 in
example : tests check_99cf8c9b3150_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第一条（节选）　为了对永久基本农田实行特殊保护，促进热带高效农业和社会经济的可持续发展，根据《中华人民共和国土地管理法》和国务院发布的《基本农田保护条例》等有关法律、法规，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_64607af8c7d6_1 : Rule :=
  ⟨["对永久基本农田实行特殊保护", "促进热带高效农业和社会经济的可持续发展"], some "根据《中华人民共和国土地管理法》和国务院发布的《基本农田保护条例》等有关法律、法规", some "结合本省实际"⟩
theorem rule_64607af8c7d6_1 (e : Review) :
    linked check_64607af8c7d6_1 e = true ↔ e.sameVersion = true ∧ check_64607af8c7d6_1.goals ≠ [] ∧
      (∀ g ∈ check_64607af8c7d6_1.goals, e.supported g = true) ∧
      (∀ s, check_64607af8c7d6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_64607af8c7d6_1.background = some s → e.identified s = true) :=
  linked_iff check_64607af8c7d6_1 e
set_option maxRecDepth 4096 in
example : tests check_64607af8c7d6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第一条（节选）　为创新社会治理，提升公共服务能力，保障和改善民生，推动建立以社会保障卡为载体的一卡通服务管理模式，根据国家有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9df6b84a995e_1 : Rule :=
  ⟨["创新社会治理", "提升公共服务能力", "保障和改善民生", "推动建立以社会保障卡为载体的一卡通服务管理模式"], some "根据国家有关规定", some "结合本省实际"⟩
theorem rule_9df6b84a995e_1 (e : Review) :
    linked check_9df6b84a995e_1 e = true ↔ e.sameVersion = true ∧ check_9df6b84a995e_1.goals ≠ [] ∧
      (∀ g ∈ check_9df6b84a995e_1.goals, e.supported g = true) ∧
      (∀ s, check_9df6b84a995e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9df6b84a995e_1.background = some s → e.identified s = true) :=
  linked_iff check_9df6b84a995e_1 e
set_option maxRecDepth 4096 in
example : tests check_9df6b84a995e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第一条（节选）　为贯彻绿色发展理念，促进绿色建筑高质量发展，规范绿色建筑活动，降低碳排放，推进国家生态文明试验区建设，根据《中华人民共和国建筑法》、国务院《民用建筑节能条例》等法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6f95e019e52d_1 : Rule :=
  ⟨["贯彻绿色发展理念", "促进绿色建筑高质量发展", "规范绿色建筑活动", "降低碳排放", "推进国家生态文明试验区建设"], some "根据《中华人民共和国建筑法》、国务院《民用建筑节能条例》等法律法规", some "结合本省实际"⟩
theorem rule_6f95e019e52d_1 (e : Review) :
    linked check_6f95e019e52d_1 e = true ↔ e.sameVersion = true ∧ check_6f95e019e52d_1.goals ≠ [] ∧
      (∀ g ∈ check_6f95e019e52d_1.goals, e.supported g = true) ∧
      (∀ s, check_6f95e019e52d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6f95e019e52d_1.background = some s → e.identified s = true) :=
  linked_iff check_6f95e019e52d_1 e
set_option maxRecDepth 4096 in
example : tests check_6f95e019e52d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
