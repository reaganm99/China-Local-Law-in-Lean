import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第一条（节选）　为保证市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定本行政区域重大事项的职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_65b9e3a65d68_1 : Rule :=
  ⟨["保证市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定本行政区域重大事项的职权"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关规定", some "结合本市实际"⟩
theorem rule_65b9e3a65d68_1 (e : Review) :
    linked check_65b9e3a65d68_1 e = true ↔ e.sameVersion = true ∧ check_65b9e3a65d68_1.goals ≠ [] ∧
      (∀ g ∈ check_65b9e3a65d68_1.goals, e.supported g = true) ∧
      (∀ s, check_65b9e3a65d68_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65b9e3a65d68_1.background = some s → e.identified s = true) :=
  linked_iff check_65b9e3a65d68_1 e
set_option maxRecDepth 4096 in
example : tests check_65b9e3a65d68_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第一条（节选）　为加强对银川历史文化名城的保护和管理，弘扬传承中华优秀传统文化，延续城市历史文脉，统筹协调历史文化保护利用与城乡建设发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c0619fd4103b_1 : Rule :=
  ⟨["加强对银川历史文化名城的保护和管理", "弘扬传承中华优秀传统文化", "延续城市历史文脉", "统筹协调历史文化保护利用与城乡建设发展"], some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律法规", some "结合本市实际"⟩
theorem rule_c0619fd4103b_1 (e : Review) :
    linked check_c0619fd4103b_1 e = true ↔ e.sameVersion = true ∧ check_c0619fd4103b_1.goals ≠ [] ∧
      (∀ g ∈ check_c0619fd4103b_1.goals, e.supported g = true) ∧
      (∀ s, check_c0619fd4103b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c0619fd4103b_1.background = some s → e.identified s = true) :=
  linked_iff check_c0619fd4103b_1 e
set_option maxRecDepth 4096 in
example : tests check_c0619fd4103b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第一条（节选）　为了加强古树名木的保护管理工作，根据《中华人民共和国森林法》、国务院《城市绿化条例》、《宁夏回族自治区城市绿化管理条例》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_43ae04c9d50b_1 : Rule :=
  ⟨["加强古树名木的保护管理工作"], some "根据《中华人民共和国森林法》、国务院《城市绿化条例》、《宁夏回族自治区城市绿化管理条例》", some "结合本市实际"⟩
theorem rule_43ae04c9d50b_1 (e : Review) :
    linked check_43ae04c9d50b_1 e = true ↔ e.sameVersion = true ∧ check_43ae04c9d50b_1.goals ≠ [] ∧
      (∀ g ∈ check_43ae04c9d50b_1.goals, e.supported g = true) ∧
      (∀ s, check_43ae04c9d50b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_43ae04c9d50b_1.background = some s → e.identified s = true) :=
  linked_iff check_43ae04c9d50b_1 e
set_option maxRecDepth 4096 in
example : tests check_43ae04c9d50b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第一条（节选）　为加强城市房地产开发管理，规范房地产开发行为，维护房地产开发经营当事人的合法权益，促进和保障本市房地产业的健康发展，根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1b968d79ad37_1 : Rule :=
  ⟨["加强城市房地产开发管理", "规范房地产开发行为", "维护房地产开发经营当事人的合法权益", "促进和保障本市房地产业的健康发展"], some "根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》", some "结合本市实际"⟩
theorem rule_1b968d79ad37_1 (e : Review) :
    linked check_1b968d79ad37_1 e = true ↔ e.sameVersion = true ∧ check_1b968d79ad37_1.goals ≠ [] ∧
      (∀ g ∈ check_1b968d79ad37_1.goals, e.supported g = true) ∧
      (∀ s, check_1b968d79ad37_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1b968d79ad37_1.background = some s → e.identified s = true) :=
  linked_iff check_1b968d79ad37_1 e
set_option maxRecDepth 4096 in
example : tests check_1b968d79ad37_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第一条（节选）　为了加强户外广告设施设置管理，规范户外广告设施设置行为，维护城市景观和容貌，保障公共安全，根据《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_eb1a1ed4a351_1 : Rule :=
  ⟨["加强户外广告设施设置管理", "规范户外广告设施设置行为", "维护城市景观和容貌", "保障公共安全"], some "根据《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》", some "结合本市实际"⟩
theorem rule_eb1a1ed4a351_1 (e : Review) :
    linked check_eb1a1ed4a351_1 e = true ↔ e.sameVersion = true ∧ check_eb1a1ed4a351_1.goals ≠ [] ∧
      (∀ g ∈ check_eb1a1ed4a351_1.goals, e.supported g = true) ∧
      (∀ s, check_eb1a1ed4a351_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eb1a1ed4a351_1.background = some s → e.identified s = true) :=
  linked_iff check_eb1a1ed4a351_1 e
set_option maxRecDepth 4096 in
example : tests check_eb1a1ed4a351_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第一条（节选）　为了促进智慧城市建设和管理，根据相关法律法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_92b08fe211a7_1 : Rule :=
  ⟨["促进智慧城市建设和管理"], some "根据相关法律法规", some "结合实际"⟩
theorem rule_92b08fe211a7_1 (e : Review) :
    linked check_92b08fe211a7_1 e = true ↔ e.sameVersion = true ∧ check_92b08fe211a7_1.goals ≠ [] ∧
      (∀ g ∈ check_92b08fe211a7_1.goals, e.supported g = true) ∧
      (∀ s, check_92b08fe211a7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_92b08fe211a7_1.background = some s → e.identified s = true) :=
  linked_iff check_92b08fe211a7_1 e
set_option maxRecDepth 4096 in
example : tests check_92b08fe211a7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文节选
第一条（节选）　为了维护城市市容整洁，制止乱涂写、乱刻画、乱张贴行为，根据国务院《城市市容和环境卫生管理条例》，结合本市实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_c15825dd3461_1 : Rule :=
  ⟨["维护城市市容整洁", "制止乱涂写、乱刻画、乱张贴行为"], some "根据国务院《城市市容和环境卫生管理条例》", some "结合本市实际"⟩
theorem rule_c15825dd3461_1 (e : Review) :
    linked check_c15825dd3461_1 e = true ↔ e.sameVersion = true ∧ check_c15825dd3461_1.goals ≠ [] ∧
      (∀ g ∈ check_c15825dd3461_1.goals, e.supported g = true) ∧
      (∀ s, check_c15825dd3461_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c15825dd3461_1.background = some s → e.identified s = true) :=
  linked_iff check_c15825dd3461_1 e
set_option maxRecDepth 4096 in
example : tests check_c15825dd3461_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第一条（节选）　为了加强牌匾标识管理，规范牌匾标识设置行为，根据有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_246ce45bf2fa_1 : Rule :=
  ⟨["加强牌匾标识管理", "规范牌匾标识设置行为"], some "根据有关法律、法规", none⟩
theorem rule_246ce45bf2fa_1 (e : Review) :
    linked check_246ce45bf2fa_1 e = true ↔ e.sameVersion = true ∧ check_246ce45bf2fa_1.goals ≠ [] ∧
      (∀ g ∈ check_246ce45bf2fa_1.goals, e.supported g = true) ∧
      (∀ s, check_246ce45bf2fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_246ce45bf2fa_1.background = some s → e.identified s = true) :=
  linked_iff check_246ce45bf2fa_1 e
set_option maxRecDepth 4096 in
example : tests check_246ce45bf2fa_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第一条（节选）　为了加强物业管理，规范物业管理活动，维护业主和物业服务企业的合法权益，为人民群众营造安全、文明、舒适、优美、和谐的生活、工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c722dd296872_1 : Rule :=
  ⟨["加强物业管理", "规范物业管理活动", "维护业主和物业服务企业的合法权益", "为人民群众营造安全、文明、舒适、优美、和谐的生活、工作环境"], some "根据《中华人民共和国民法典》、国务院《物业管理条例》", some "结合本市实际"⟩
theorem rule_c722dd296872_1 (e : Review) :
    linked check_c722dd296872_1 e = true ↔ e.sameVersion = true ∧ check_c722dd296872_1.goals ≠ [] ∧
      (∀ g ∈ check_c722dd296872_1.goals, e.supported g = true) ∧
      (∀ s, check_c722dd296872_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c722dd296872_1.background = some s → e.identified s = true) :=
  linked_iff check_c722dd296872_1 e
set_option maxRecDepth 4096 in
example : tests check_c722dd296872_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
