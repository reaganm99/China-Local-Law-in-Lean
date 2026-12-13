import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第一条（节选）　为了加强对产品质量的监督管理，提高产品质量水平，明确产品质量责任，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》（以下简称《产品质量法》）以及有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d5e72f3df432_1 : Rule :=
  ⟨["加强对产品质量的监督管理", "提高产品质量水平", "明确产品质量责任", "保护消费者的合法权益", "维护社会经济秩序"], some "根据《中华人民共和国产品质量法》（以下简称《产品质量法》）以及有关法律、法规", some "结合本省实际"⟩
theorem rule_d5e72f3df432_1 (e : Review) :
    linked check_d5e72f3df432_1 e = true ↔ e.sameVersion = true ∧ check_d5e72f3df432_1.goals ≠ [] ∧
      (∀ g ∈ check_d5e72f3df432_1.goals, e.supported g = true) ∧
      (∀ s, check_d5e72f3df432_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d5e72f3df432_1.background = some s → e.identified s = true) :=
  linked_iff check_d5e72f3df432_1 e
set_option maxRecDepth 4096 in
example : tests check_d5e72f3df432_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第一条（节选）　为了加强企业、事业单位的民主管理和民主监督，保障职工的合法权益，促进企业、事业单位发展，根据《中华人民共和国宪法》和《中华人民共和国劳动法》、《中华人民共和国工会法》及其他有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ee18577bbcff_1 : Rule :=
  ⟨["加强企业、事业单位的民主管理和民主监督", "保障职工的合法权益", "促进企业、事业单位发展"], some "根据《中华人民共和国宪法》和《中华人民共和国劳动法》、《中华人民共和国工会法》及其他有关法律、法规", some "结合本省实际"⟩
theorem rule_ee18577bbcff_1 (e : Review) :
    linked check_ee18577bbcff_1 e = true ↔ e.sameVersion = true ∧ check_ee18577bbcff_1.goals ≠ [] ∧
      (∀ g ∈ check_ee18577bbcff_1.goals, e.supported g = true) ∧
      (∀ s, check_ee18577bbcff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ee18577bbcff_1.background = some s → e.identified s = true) :=
  linked_iff check_ee18577bbcff_1 e
set_option maxRecDepth 4096 in
example : tests check_ee18577bbcff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第一条（节选）　为加强体育场所的建设和管理，发展体育事业，促进社会主义物质文明和精神文明建设，根据《中华人民共和国体育法》和有关法律法规，结合本省实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c19d20ccd193_1 : Rule :=
  ⟨["加强体育场所的建设和管理", "发展体育事业", "促进社会主义物质文明和精神文明建设"], some "根据《中华人民共和国体育法》和有关法律法规", some "结合本省实际情况"⟩
theorem rule_c19d20ccd193_1 (e : Review) :
    linked check_c19d20ccd193_1 e = true ↔ e.sameVersion = true ∧ check_c19d20ccd193_1.goals ≠ [] ∧
      (∀ g ∈ check_c19d20ccd193_1.goals, e.supported g = true) ∧
      (∀ s, check_c19d20ccd193_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c19d20ccd193_1.background = some s → e.identified s = true) :=
  linked_iff check_c19d20ccd193_1 e
set_option maxRecDepth 4096 in
example : tests check_c19d20ccd193_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第一条（节选）　为了发展和完善农村承包经营责任制，正确处理农村合作经济组织与承包者的经济关系，加强农村合作经济承包合同的管理，维护合同双方的合法权益，促进农村生产力的发展，根据国家有关法律、法规，结合我省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0df572eb6a0a_1 : Rule :=
  ⟨["发展和完善农村承包经营责任制", "正确处理农村合作经济组织与承包者的经济关系", "加强农村合作经济承包合同的管理", "维护合同双方的合法权益", "促进农村生产力的发展"], some "根据国家有关法律、法规", some "结合我省实际"⟩
theorem rule_0df572eb6a0a_1 (e : Review) :
    linked check_0df572eb6a0a_1 e = true ↔ e.sameVersion = true ∧ check_0df572eb6a0a_1.goals ≠ [] ∧
      (∀ g ∈ check_0df572eb6a0a_1.goals, e.supported g = true) ∧
      (∀ s, check_0df572eb6a0a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0df572eb6a0a_1.background = some s → e.identified s = true) :=
  linked_iff check_0df572eb6a0a_1 e
set_option maxRecDepth 4096 in
example : tests check_0df572eb6a0a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第一条（节选）　为了促进、扶持和引导乡镇企业持续健康发展，保护乡镇企业合法权益，规范乡镇企业行为，发挥乡镇企业在国民经济和社会发展中的重要作用，根据《中华人民共和国乡镇企业法》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_be3312706a53_1 : Rule :=
  ⟨["促进、扶持和引导乡镇企业持续健康发展", "保护乡镇企业合法权益", "规范乡镇企业行为", "发挥乡镇企业在国民经济和社会发展中的重要作用"], some "根据《中华人民共和国乡镇企业法》", some "结合本省实际"⟩
theorem rule_be3312706a53_1 (e : Review) :
    linked check_be3312706a53_1 e = true ↔ e.sameVersion = true ∧ check_be3312706a53_1.goals ≠ [] ∧
      (∀ g ∈ check_be3312706a53_1.goals, e.supported g = true) ∧
      (∀ s, check_be3312706a53_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_be3312706a53_1.background = some s → e.identified s = true) :=
  linked_iff check_be3312706a53_1 e
set_option maxRecDepth 4096 in
example : tests check_be3312706a53_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第一条（节选）　为加强唐渤海国上京龙泉府遗址的保护和利用，根据《中华人民共和国文物保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_65200513a5f1_1 : Rule :=
  ⟨["加强唐渤海国上京龙泉府遗址的保护和利用"], some "根据《中华人民共和国文物保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_65200513a5f1_1 (e : Review) :
    linked check_65200513a5f1_1 e = true ↔ e.sameVersion = true ∧ check_65200513a5f1_1.goals ≠ [] ∧
      (∀ g ∈ check_65200513a5f1_1.goals, e.supported g = true) ∧
      (∀ s, check_65200513a5f1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65200513a5f1_1.background = some s → e.identified s = true) :=
  linked_iff check_65200513a5f1_1 e
set_option maxRecDepth 4096 in
example : tests check_65200513a5f1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第一条（节选）　为加强城市民族工作，保障城市少数民族的合法权益，促进城市少数民族事业的发展，根据宪法和有关法律规定，结合我省实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ffe702c5e8ef_1 : Rule :=
  ⟨["加强城市民族工作", "保障城市少数民族的合法权益", "促进城市少数民族事业的发展"], some "根据宪法和有关法律规定", some "结合我省实际情况"⟩
theorem rule_ffe702c5e8ef_1 (e : Review) :
    linked check_ffe702c5e8ef_1 e = true ↔ e.sameVersion = true ∧ check_ffe702c5e8ef_1.goals ≠ [] ∧
      (∀ g ∈ check_ffe702c5e8ef_1.goals, e.supported g = true) ∧
      (∀ s, check_ffe702c5e8ef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ffe702c5e8ef_1.background = some s → e.identified s = true) :=
  linked_iff check_ffe702c5e8ef_1 e
set_option maxRecDepth 4096 in
example : tests check_ffe702c5e8ef_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第一条（节选）　为了保障失业人员失业期间的基本生活，促进其再就业，根据《中华人民共和国劳动法》和国务院《失业保险条例》、《社会保险费征缴暂行条例》等有关法律、法规规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fe251720b6fc_1 : Rule :=
  ⟨["保障失业人员失业期间的基本生活", "促进其再就业"], some "根据《中华人民共和国劳动法》和国务院《失业保险条例》、《社会保险费征缴暂行条例》等有关法律、法规规定", some "结合本省实际"⟩
theorem rule_fe251720b6fc_1 (e : Review) :
    linked check_fe251720b6fc_1 e = true ↔ e.sameVersion = true ∧ check_fe251720b6fc_1.goals ≠ [] ∧
      (∀ g ∈ check_fe251720b6fc_1.goals, e.supported g = true) ∧
      (∀ s, check_fe251720b6fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fe251720b6fc_1.background = some s → e.identified s = true) :=
  linked_iff check_fe251720b6fc_1 e
set_option maxRecDepth 4096 in
example : tests check_fe251720b6fc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第一条（节选）　为实施《中华人民共和国公益事业捐赠法》，鼓励社会捐赠，规范捐赠、受赠行为，促进我省公益事业的发展，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_7cfc5bd2fa3b_1 : Rule :=
  ⟨["实施《中华人民共和国公益事业捐赠法》", "鼓励社会捐赠", "规范捐赠、受赠行为", "促进我省公益事业的发展"], none, some "结合本省实际"⟩
theorem rule_7cfc5bd2fa3b_1 (e : Review) :
    linked check_7cfc5bd2fa3b_1 e = true ↔ e.sameVersion = true ∧ check_7cfc5bd2fa3b_1.goals ≠ [] ∧
      (∀ g ∈ check_7cfc5bd2fa3b_1.goals, e.supported g = true) ∧
      (∀ s, check_7cfc5bd2fa3b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7cfc5bd2fa3b_1.background = some s → e.identified s = true) :=
  linked_iff check_7cfc5bd2fa3b_1 e
set_option maxRecDepth 4096 in
example : tests check_7cfc5bd2fa3b_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第一条（节选）　为保护和鼓励台湾同胞来黑龙江省投资，依据《中华人民共和国台湾同胞投资保护法》及国家有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8c060a090c18_1 : Rule :=
  ⟨["保护和鼓励台湾同胞来黑龙江省投资"], some "依据《中华人民共和国台湾同胞投资保护法》及国家有关法律、法规", some "结合本省实际"⟩
theorem rule_8c060a090c18_1 (e : Review) :
    linked check_8c060a090c18_1 e = true ↔ e.sameVersion = true ∧ check_8c060a090c18_1.goals ≠ [] ∧
      (∀ g ∈ check_8c060a090c18_1.goals, e.supported g = true) ∧
      (∀ s, check_8c060a090c18_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c060a090c18_1.background = some s → e.identified s = true) :=
  linked_iff check_8c060a090c18_1 e
set_option maxRecDepth 4096 in
example : tests check_8c060a090c18_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第一条（节选）　为推进地方红十字事业的发展，根据《中华人民共和国红十字会法》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bc1c7fcb64f3_1 : Rule :=
  ⟨["推进地方红十字事业的发展"], some "根据《中华人民共和国红十字会法》", some "结合本省实际"⟩
theorem rule_bc1c7fcb64f3_1 (e : Review) :
    linked check_bc1c7fcb64f3_1 e = true ↔ e.sameVersion = true ∧ check_bc1c7fcb64f3_1.goals ≠ [] ∧
      (∀ g ∈ check_bc1c7fcb64f3_1.goals, e.supported g = true) ∧
      (∀ s, check_bc1c7fcb64f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bc1c7fcb64f3_1.background = some s → e.identified s = true) :=
  linked_iff check_bc1c7fcb64f3_1 e
set_option maxRecDepth 4096 in
example : tests check_bc1c7fcb64f3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第一条（节选）　为加强本省审计监督，维护财政经济秩序，促进廉政建设，保障国民经济健康发展，根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》有关法律、法规规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b8b5bce993c6_1 : Rule :=
  ⟨["加强本省审计监督", "维护财政经济秩序", "促进廉政建设", "保障国民经济健康发展"], some "根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》有关法律、法规规定", some "结合本省实际"⟩
theorem rule_b8b5bce993c6_1 (e : Review) :
    linked check_b8b5bce993c6_1 e = true ↔ e.sameVersion = true ∧ check_b8b5bce993c6_1.goals ≠ [] ∧
      (∀ g ∈ check_b8b5bce993c6_1.goals, e.supported g = true) ∧
      (∀ s, check_b8b5bce993c6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b8b5bce993c6_1.background = some s → e.identified s = true) :=
  linked_iff check_b8b5bce993c6_1 e
set_option maxRecDepth 4096 in
example : tests check_b8b5bce993c6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第一条（节选）　为保障技术交易各方的合法权益，加速技术成果商品化，推动科学技术为经济建设和社会发展服务，根据《中华人民共和国科学技术进步法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_67b1e7f64844_1 : Rule :=
  ⟨["保障技术交易各方的合法权益", "加速技术成果商品化", "推动科学技术为经济建设和社会发展服务"], some "根据《中华人民共和国科学技术进步法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_67b1e7f64844_1 (e : Review) :
    linked check_67b1e7f64844_1 e = true ↔ e.sameVersion = true ∧ check_67b1e7f64844_1.goals ≠ [] ∧
      (∀ g ∈ check_67b1e7f64844_1.goals, e.supported g = true) ∧
      (∀ s, check_67b1e7f64844_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_67b1e7f64844_1.background = some s → e.identified s = true) :=
  linked_iff check_67b1e7f64844_1 e
set_option maxRecDepth 4096 in
example : tests check_67b1e7f64844_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第一条（节选）　为加强全省文物的保护和管理，根据《中华人民共和国文物保护法》和国家有关规定，结合我省具体情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_68dcd8146f67_1 : Rule :=
  ⟨["加强全省文物的保护和管理"], some "根据《中华人民共和国文物保护法》和国家有关规定", some "结合我省具体情况"⟩
theorem rule_68dcd8146f67_1 (e : Review) :
    linked check_68dcd8146f67_1 e = true ↔ e.sameVersion = true ∧ check_68dcd8146f67_1.goals ≠ [] ∧
      (∀ g ∈ check_68dcd8146f67_1.goals, e.supported g = true) ∧
      (∀ s, check_68dcd8146f67_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_68dcd8146f67_1.background = some s → e.identified s = true) :=
  linked_iff check_68dcd8146f67_1 e
set_option maxRecDepth 4096 in
example : tests check_68dcd8146f67_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第一条（节选）　为保障和促进民族乡的政治、经济、文化等各项事业的发展，根据《中华人民共和国宪法》及有关法律规定，结合本省实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8d80eb2d91e9_1 : Rule :=
  ⟨["保障和促进民族乡的政治、经济、文化等各项事业的发展"], some "根据《中华人民共和国宪法》及有关法律规定", some "结合本省实际情况"⟩
theorem rule_8d80eb2d91e9_1 (e : Review) :
    linked check_8d80eb2d91e9_1 e = true ↔ e.sameVersion = true ∧ check_8d80eb2d91e9_1.goals ≠ [] ∧
      (∀ g ∈ check_8d80eb2d91e9_1.goals, e.supported g = true) ∧
      (∀ s, check_8d80eb2d91e9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8d80eb2d91e9_1.background = some s → e.identified s = true) :=
  linked_iff check_8d80eb2d91e9_1 e
set_option maxRecDepth 4096 in
example : tests check_8d80eb2d91e9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第一条（节选）　为保障和发展民族教育事业，根据《中华人民共和国教育法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a82d1d841bfd_1 : Rule :=
  ⟨["保障和发展民族教育事业"], some "根据《中华人民共和国教育法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_a82d1d841bfd_1 (e : Review) :
    linked check_a82d1d841bfd_1 e = true ↔ e.sameVersion = true ∧ check_a82d1d841bfd_1.goals ≠ [] ∧
      (∀ g ∈ check_a82d1d841bfd_1.goals, e.supported g = true) ∧
      (∀ s, check_a82d1d841bfd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a82d1d841bfd_1.background = some s → e.identified s = true) :=
  linked_iff check_a82d1d841bfd_1 e
set_option maxRecDepth 4096 in
example : tests check_a82d1d841bfd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第一条（节选）　为了加强汉语言文字应用管理，使汉语言文字更好地为社会主义物质文明和精神文明建设服务，根据《中华人民共和国通用语言文字法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_eb04d6a5d824_1 : Rule :=
  ⟨["加强汉语言文字应用管理", "使汉语言文字更好地为社会主义物质文明和精神文明建设服务"], some "根据《中华人民共和国通用语言文字法》和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_eb04d6a5d824_1 (e : Review) :
    linked check_eb04d6a5d824_1 e = true ↔ e.sameVersion = true ∧ check_eb04d6a5d824_1.goals ≠ [] ∧
      (∀ g ∈ check_eb04d6a5d824_1.goals, e.supported g = true) ∧
      (∀ s, check_eb04d6a5d824_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eb04d6a5d824_1.background = some s → e.identified s = true) :=
  linked_iff check_eb04d6a5d824_1 e
set_option maxRecDepth 4096 in
example : tests check_eb04d6a5d824_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第一条（节选）　为了规范涉案物价格鉴证行为，维护国家利益以及公民、法人和其他组织的合法权益，促进司法、行政执法（执纪）和仲裁活动的公正进行，根据《中华人民共和国价格法》等有关法律、行政法规规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_70c73e77f330_1 : Rule :=
  ⟨["规范涉案物价格鉴证行为", "维护国家利益以及公民、法人和其他组织的合法权益", "促进司法、行政执法（执纪）和仲裁活动的公正进行"], some "根据《中华人民共和国价格法》等有关法律、行政法规规定", some "结合本省实际"⟩
theorem rule_70c73e77f330_1 (e : Review) :
    linked check_70c73e77f330_1 e = true ↔ e.sameVersion = true ∧ check_70c73e77f330_1.goals ≠ [] ∧
      (∀ g ∈ check_70c73e77f330_1.goals, e.supported g = true) ∧
      (∀ s, check_70c73e77f330_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_70c73e77f330_1.background = some s → e.identified s = true) :=
  linked_iff check_70c73e77f330_1 e
set_option maxRecDepth 4096 in
example : tests check_70c73e77f330_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第一条（节选）　为了促进科学技术进步，实施科教兴省战略，发挥各级科学技术协会（以下简称科协）在社会主义现代化建设中的作用，根据《中华人民共和国科学技术进步法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c65493e8105c_1 : Rule :=
  ⟨["促进科学技术进步", "实施科教兴省战略", "发挥各级科学技术协会（以下简称科协）在社会主义现代化建设中的作用"], some "根据《中华人民共和国科学技术进步法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_c65493e8105c_1 (e : Review) :
    linked check_c65493e8105c_1 e = true ↔ e.sameVersion = true ∧ check_c65493e8105c_1.goals ≠ [] ∧
      (∀ g ∈ check_c65493e8105c_1.goals, e.supported g = true) ∧
      (∀ s, check_c65493e8105c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c65493e8105c_1.background = some s → e.identified s = true) :=
  linked_iff check_c65493e8105c_1 e
set_option maxRecDepth 4096 in
example : tests check_c65493e8105c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第一条（节选）　为规范绿色食品生产经营活动，维护绿色食品信誉，保证绿色食品安全，保护生产者、经营者和消费者合法权益，防范公共卫生风险，促进绿色食品产业健康有序发展，根据国家有关法律、法规规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b37d833d52df_1 : Rule :=
  ⟨["规范绿色食品生产经营活动", "维护绿色食品信誉", "保证绿色食品安全", "保护生产者、经营者和消费者合法权益", "防范公共卫生风险", "促进绿色食品产业健康有序发展"], some "根据国家有关法律、法规规定", some "结合本省实际"⟩
theorem rule_b37d833d52df_1 (e : Review) :
    linked check_b37d833d52df_1 e = true ↔ e.sameVersion = true ∧ check_b37d833d52df_1.goals ≠ [] ∧
      (∀ g ∈ check_b37d833d52df_1.goals, e.supported g = true) ∧
      (∀ s, check_b37d833d52df_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b37d833d52df_1.background = some s → e.identified s = true) :=
  linked_iff check_b37d833d52df_1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第一条（节选）　为实施科教兴省战略，发展职业教育，提高劳动者素质，适应现代化建设需要，根据《中华人民共和国职业教育法》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_98b9df1fa250_1 : Rule :=
  ⟨["实施科教兴省战略", "发展职业教育", "提高劳动者素质", "适应现代化建设需要"], some "根据《中华人民共和国职业教育法》", some "结合本省实际"⟩
theorem rule_98b9df1fa250_1 (e : Review) :
    linked check_98b9df1fa250_1 e = true ↔ e.sameVersion = true ∧ check_98b9df1fa250_1.goals ≠ [] ∧
      (∀ g ∈ check_98b9df1fa250_1.goals, e.supported g = true) ∧
      (∀ s, check_98b9df1fa250_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_98b9df1fa250_1.background = some s → e.identified s = true) :=
  linked_iff check_98b9df1fa250_1 e
set_option maxRecDepth 4096 in
example : tests check_98b9df1fa250_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第一条（节选）　为了进一步发展对外经济贸易合作，加快边境开放城市建设，促进边境地区的繁荣与稳定，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_dbb87c3a9025_1 : Rule :=
  ⟨["进一步发展对外经济贸易合作", "加快边境开放城市建设", "促进边境地区的繁荣与稳定"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_dbb87c3a9025_1 (e : Review) :
    linked check_dbb87c3a9025_1 e = true ↔ e.sameVersion = true ∧ check_dbb87c3a9025_1.goals ≠ [] ∧
      (∀ g ∈ check_dbb87c3a9025_1.goals, e.supported g = true) ∧
      (∀ s, check_dbb87c3a9025_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dbb87c3a9025_1.background = some s → e.identified s = true) :=
  linked_iff check_dbb87c3a9025_1 e
set_option maxRecDepth 4096 in
example : tests check_dbb87c3a9025_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
