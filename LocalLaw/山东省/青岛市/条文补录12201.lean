import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第一条（节选）　为了保护发明创造专利权,根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律、法规的规定,结合本市实际,制定本规定。
制定目的与依据及本地背景核对
-/
def check_46af0c27b3cf_1 : Rule :=
  ⟨["保护发明创造专利权"], some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_46af0c27b3cf_1 (e : Review) :
    linked check_46af0c27b3cf_1 e = true ↔ e.sameVersion = true ∧ check_46af0c27b3cf_1.goals ≠ [] ∧
      (∀ g ∈ check_46af0c27b3cf_1.goals, e.supported g = true) ∧
      (∀ s, check_46af0c27b3cf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_46af0c27b3cf_1.background = some s → e.identified s = true) :=
  linked_iff check_46af0c27b3cf_1 e
set_option maxRecDepth 4096 in
example : tests check_46af0c27b3cf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第一条（节选）　为维护个体工商户和私营企业的合法权益,促进个体私营经济健康发展,根据有关法律、法规的规定,结合本市实际情况,制定本条例。
制定目的与依据及本地背景核对
-/
def check_f5bed2c6b44f_1 : Rule :=
  ⟨["维护个体工商户和私营企业的合法权益", "促进个体私营经济健康发展"], some "根据有关法律、法规的规定", some "结合本市实际情况"⟩
theorem rule_f5bed2c6b44f_1 (e : Review) :
    linked check_f5bed2c6b44f_1 e = true ↔ e.sameVersion = true ∧ check_f5bed2c6b44f_1.goals ≠ [] ∧
      (∀ g ∈ check_f5bed2c6b44f_1.goals, e.supported g = true) ∧
      (∀ s, check_f5bed2c6b44f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f5bed2c6b44f_1.background = some s → e.identified s = true) :=
  linked_iff check_f5bed2c6b44f_1 e
set_option maxRecDepth 4096 in
example : tests check_f5bed2c6b44f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第一条（节选）　为加强农村集体资产管理,保护农村集体资产所有者、经营者的合法权益,促进农村集体经济发展,根据有关法律、法规的规定,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_1673aa77b109_1 : Rule :=
  ⟨["加强农村集体资产管理", "保护农村集体资产所有者、经营者的合法权益", "促进农村集体经济发展"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_1673aa77b109_1 (e : Review) :
    linked check_1673aa77b109_1 e = true ↔ e.sameVersion = true ∧ check_1673aa77b109_1.goals ≠ [] ∧
      (∀ g ∈ check_1673aa77b109_1.goals, e.supported g = true) ∧
      (∀ s, check_1673aa77b109_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1673aa77b109_1.background = some s → e.identified s = true) :=
  linked_iff check_1673aa77b109_1 e
set_option maxRecDepth 4096 in
example : tests check_1673aa77b109_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第一条（节选）　为了加强城市供水管理,保障生活、生产和其他各项用水,维护用户和供水企业的合法权益,根据有关法律、法规的规定,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_4b925ffb6665_1 : Rule :=
  ⟨["加强城市供水管理", "保障生活、生产和其他各项用水", "维护用户和供水企业的合法权益"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_4b925ffb6665_1 (e : Review) :
    linked check_4b925ffb6665_1 e = true ↔ e.sameVersion = true ∧ check_4b925ffb6665_1.goals ≠ [] ∧
      (∀ g ∈ check_4b925ffb6665_1.goals, e.supported g = true) ∧
      (∀ s, check_4b925ffb6665_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4b925ffb6665_1.background = some s → e.identified s = true) :=
  linked_iff check_4b925ffb6665_1 e
set_option maxRecDepth 4096 in
example : tests check_4b925ffb6665_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第一条（节选）　为了加强城市公共汽车客运管理,维护城市公共汽车客运市场秩序,保障乘客与城市公共汽车客运经营者（以下简称客运经营者）的合法权益,促进城市公共汽车客运事业的发展,根据国家有关规定,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_aad1d9883f2f_1 : Rule :=
  ⟨["加强城市公共汽车客运管理", "维护城市公共汽车客运市场秩序", "保障乘客与城市公共汽车客运经营者（以下简称客运经营者）的合法权益", "促进城市公共汽车客运事业的发展"], some "根据国家有关规定", some "结合本市实际"⟩
theorem rule_aad1d9883f2f_1 (e : Review) :
    linked check_aad1d9883f2f_1 e = true ↔ e.sameVersion = true ∧ check_aad1d9883f2f_1.goals ≠ [] ∧
      (∀ g ∈ check_aad1d9883f2f_1.goals, e.supported g = true) ∧
      (∀ s, check_aad1d9883f2f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aad1d9883f2f_1.background = some s → e.identified s = true) :=
  linked_iff check_aad1d9883f2f_1 e
set_option maxRecDepth 4096 in
example : tests check_aad1d9883f2f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第一条（节选）　为加强城市节约用水管理,根据国家法律法规的有关规定,结合本市实际情况,制定本条例。
制定目的与依据及本地背景核对
-/
def check_4d2331ec7b76_1 : Rule :=
  ⟨["加强城市节约用水管理"], some "根据国家法律法规的有关规定", some "结合本市实际情况"⟩
theorem rule_4d2331ec7b76_1 (e : Review) :
    linked check_4d2331ec7b76_1 e = true ↔ e.sameVersion = true ∧ check_4d2331ec7b76_1.goals ≠ [] ∧
      (∀ g ∈ check_4d2331ec7b76_1.goals, e.supported g = true) ∧
      (∀ s, check_4d2331ec7b76_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4d2331ec7b76_1.background = some s → e.identified s = true) :=
  linked_iff check_4d2331ec7b76_1 e
set_option maxRecDepth 4096 in
example : tests check_4d2331ec7b76_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第一条（节选）　为了实施《中华人民共和国教师法》,结合本市实际,制定本规定。
制定目的与本地前提核对
-/
def check_95d79d4d917f_1 : Rule :=
  ⟨["实施《中华人民共和国教师法》"], none, some "结合本市实际"⟩
theorem rule_95d79d4d917f_1 (e : Review) :
    linked check_95d79d4d917f_1 e = true ↔ e.sameVersion = true ∧ check_95d79d4d917f_1.goals ≠ [] ∧
      (∀ g ∈ check_95d79d4d917f_1.goals, e.supported g = true) ∧
      (∀ s, check_95d79d4d917f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_95d79d4d917f_1.background = some s → e.identified s = true) :=
  linked_iff check_95d79d4d917f_1 e
set_option maxRecDepth 4096 in
example : tests check_95d79d4d917f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第一条（节选）　为实施《中华人民共和国民办教育促进法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_05729b110018_1 : Rule :=
  ⟨["实施《中华人民共和国民办教育促进法》"], none, some "结合本市实际"⟩
theorem rule_05729b110018_1 (e : Review) :
    linked check_05729b110018_1 e = true ↔ e.sameVersion = true ∧ check_05729b110018_1.goals ≠ [] ∧
      (∀ g ∈ check_05729b110018_1.goals, e.supported g = true) ∧
      (∀ s, check_05729b110018_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_05729b110018_1.background = some s → e.identified s = true) :=
  linked_iff check_05729b110018_1 e
set_option maxRecDepth 4096 in
example : tests check_05729b110018_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第一条（节选）　为了实施《中华人民共和国烟草专卖法》,结合本市实际,制定本办法。
制定目的与本地前提核对
-/
def check_0c68bfe09d54_1 : Rule :=
  ⟨["实施《中华人民共和国烟草专卖法》"], none, some "结合本市实际"⟩
theorem rule_0c68bfe09d54_1 (e : Review) :
    linked check_0c68bfe09d54_1 e = true ↔ e.sameVersion = true ∧ check_0c68bfe09d54_1.goals ≠ [] ∧
      (∀ g ∈ check_0c68bfe09d54_1.goals, e.supported g = true) ∧
      (∀ s, check_0c68bfe09d54_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0c68bfe09d54_1.background = some s → e.identified s = true) :=
  linked_iff check_0c68bfe09d54_1 e
set_option maxRecDepth 4096 in
example : tests check_0c68bfe09d54_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国献血法》，结合本市实际，制定本规定。
制定目的与本地前提核对
-/
def check_64e46ae96f62_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国献血法》"], none, some "结合本市实际"⟩
theorem rule_64e46ae96f62_1 (e : Review) :
    linked check_64e46ae96f62_1 e = true ↔ e.sameVersion = true ∧ check_64e46ae96f62_1.goals ≠ [] ∧
      (∀ g ∈ check_64e46ae96f62_1.goals, e.supported g = true) ∧
      (∀ s, check_64e46ae96f62_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_64e46ae96f62_1.background = some s → e.identified s = true) :=
  linked_iff check_64e46ae96f62_1 e
set_option maxRecDepth 4096 in
example : tests check_64e46ae96f62_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第一条（节选）　为了实施《中华人民共和国老年人权益保障法》,结合本市实际,制定本规定。
制定目的与本地前提核对
-/
def check_18ac2ae92b39_1 : Rule :=
  ⟨["实施《中华人民共和国老年人权益保障法》"], none, some "结合本市实际"⟩
theorem rule_18ac2ae92b39_1 (e : Review) :
    linked check_18ac2ae92b39_1 e = true ↔ e.sameVersion = true ∧ check_18ac2ae92b39_1.goals ≠ [] ∧
      (∀ g ∈ check_18ac2ae92b39_1.goals, e.supported g = true) ∧
      (∀ s, check_18ac2ae92b39_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_18ac2ae92b39_1.background = some s → e.identified s = true) :=
  linked_iff check_18ac2ae92b39_1 e
set_option maxRecDepth 4096 in
example : tests check_18ac2ae92b39_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第一条（节选）　为了促进志愿服务事业发展,规范志愿服务活动,保障志愿者、志愿服务组织和志愿服务对象的合法权益,根据法律、法规的有关规定,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_7c01f934b1eb_1 : Rule :=
  ⟨["促进志愿服务事业发展", "规范志愿服务活动", "保障志愿者、志愿服务组织和志愿服务对象的合法权益"], some "根据法律、法规的有关规定", some "结合本市实际"⟩
theorem rule_7c01f934b1eb_1 (e : Review) :
    linked check_7c01f934b1eb_1 e = true ↔ e.sameVersion = true ∧ check_7c01f934b1eb_1.goals ≠ [] ∧
      (∀ g ∈ check_7c01f934b1eb_1.goals, e.supported g = true) ∧
      (∀ s, check_7c01f934b1eb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7c01f934b1eb_1.background = some s → e.identified s = true) :=
  linked_iff check_7c01f934b1eb_1 e
set_option maxRecDepth 4096 in
example : tests check_7c01f934b1eb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第一条（节选）　为了保障房屋使用安全，维护自然人、法人和其他组织的人身、财产安全,根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_967f3f687f43_1 : Rule :=
  ⟨["保障房屋使用安全", "维护自然人、法人和其他组织的人身、财产安全"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_967f3f687f43_1 (e : Review) :
    linked check_967f3f687f43_1 e = true ↔ e.sameVersion = true ∧ check_967f3f687f43_1.goals ≠ [] ∧
      (∀ g ∈ check_967f3f687f43_1.goals, e.supported g = true) ∧
      (∀ s, check_967f3f687f43_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_967f3f687f43_1.background = some s → e.identified s = true) :=
  linked_iff check_967f3f687f43_1 e
set_option maxRecDepth 4096 in
example : tests check_967f3f687f43_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第一条（节选）　为加强档案管理,有效地保护和利用档案,为国民经济和社会发展服务,根据《中华人民共和国档案法》和有关法律、法规,结合本市实际情况,制定本条例。
制定目的与依据及本地背景核对
-/
def check_51c366a4ef51_1 : Rule :=
  ⟨["加强档案管理", "有效地保护和利用档案", "为国民经济和社会发展服务"], some "根据《中华人民共和国档案法》和有关法律、法规", some "结合本市实际情况"⟩
theorem rule_51c366a4ef51_1 (e : Review) :
    linked check_51c366a4ef51_1 e = true ↔ e.sameVersion = true ∧ check_51c366a4ef51_1.goals ≠ [] ∧
      (∀ g ∈ check_51c366a4ef51_1.goals, e.supported g = true) ∧
      (∀ s, check_51c366a4ef51_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_51c366a4ef51_1.background = some s → e.identified s = true) :=
  linked_iff check_51c366a4ef51_1 e
set_option maxRecDepth 4096 in
example : tests check_51c366a4ef51_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第一条（节选）　为了加强海洋渔业资源保护、增殖、开发和合理利用,保障渔业生产者、经营者的合法权益,促进海洋渔业生产的可持续发展,根据《中华人民共和国渔业法》等有关法律、法规的规定,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_0072a0012f50_1 : Rule :=
  ⟨["加强海洋渔业资源保护、增殖、开发和合理利用", "保障渔业生产者、经营者的合法权益", "促进海洋渔业生产的可持续发展"], some "根据《中华人民共和国渔业法》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_0072a0012f50_1 (e : Review) :
    linked check_0072a0012f50_1 e = true ↔ e.sameVersion = true ∧ check_0072a0012f50_1.goals ≠ [] ∧
      (∀ g ∈ check_0072a0012f50_1.goals, e.supported g = true) ∧
      (∀ s, check_0072a0012f50_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0072a0012f50_1.background = some s → e.identified s = true) :=
  linked_iff check_0072a0012f50_1 e
set_option maxRecDepth 4096 in
example : tests check_0072a0012f50_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
