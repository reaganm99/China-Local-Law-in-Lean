import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第二十二条（节选）　青海湖景区的资源和环境，应当根据可持续发展的原则，严格保护，不得破坏或者随意改变。
对应履行行为与禁止行为
-/
def check_ca7e241896f9_22 : Rule :=
  ⟨"青海湖景区的资源和环境，", "根据可持续发展的原则，严格保护", "破坏或者随意改变"⟩
theorem rule_ca7e241896f9_22 (e : Evidence) :
    (review check_ca7e241896f9_22 e = .bothMet ↔
      e.scope check_ca7e241896f9_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ca7e241896f9_22.required = .yes ∧ e.occurred check_ca7e241896f9_22.forbidden = .no) ∧
    (review check_ca7e241896f9_22 e = .bothFailed ↔
      e.scope check_ca7e241896f9_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ca7e241896f9_22.required = .no ∧ e.occurred check_ca7e241896f9_22.forbidden = .yes) :=
  outcomes check_ca7e241896f9_22 e
example : tests check_ca7e241896f9_22 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第十八条（节选）　用人单位在职工晋职、晋级、评聘专业技术职务时，应当坚持男女平等的原则，不得歧视妇女。
对应履行行为与禁止行为
-/
def check_dfad5a081c20_18 : Rule :=
  ⟨"用人单位在职工晋职、晋级、评聘专业技术职务时，", "坚持男女平等的原则", "歧视妇女"⟩
theorem rule_dfad5a081c20_18 (e : Evidence) :
    (review check_dfad5a081c20_18 e = .bothMet ↔
      e.scope check_dfad5a081c20_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_dfad5a081c20_18.required = .yes ∧ e.occurred check_dfad5a081c20_18.forbidden = .no) ∧
    (review check_dfad5a081c20_18 e = .bothFailed ↔
      e.scope check_dfad5a081c20_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_dfad5a081c20_18.required = .no ∧ e.occurred check_dfad5a081c20_18.forbidden = .yes) :=
  outcomes check_dfad5a081c20_18 e
example : tests check_dfad5a081c20_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第十八条（节选）　取得采砂许可证，在河道从事采砂的单位和个人，应当按照防洪安全的需要，及时清理尾堆，平整河道，不得在河道内堆积砂石或者废弃物。
对应履行行为与禁止行为
-/
def check_df3cae04d503_18 : Rule :=
  ⟨"取得采砂许可证，在河道从事采砂的单位和个人，", "按照防洪安全的需要，及时清理尾堆，平整河道", "在河道内堆积砂石或者废弃物"⟩
theorem rule_df3cae04d503_18 (e : Evidence) :
    (review check_df3cae04d503_18 e = .bothMet ↔
      e.scope check_df3cae04d503_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_df3cae04d503_18.required = .yes ∧ e.occurred check_df3cae04d503_18.forbidden = .no) ∧
    (review check_df3cae04d503_18 e = .bothFailed ↔
      e.scope check_df3cae04d503_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_df3cae04d503_18.required = .no ∧ e.occurred check_df3cae04d503_18.forbidden = .yes) :=
  outcomes check_df3cae04d503_18 e
example : tests check_df3cae04d503_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第五十条（节选）　对依法实施的监督检查，有关单位和个人应当配合，如实说明情况并提供文件、资料，不得拒绝、阻碍和隐瞒。
对应履行行为与禁止行为
-/
def check_6b7d01b36648_50 : Rule :=
  ⟨"对依法实施的监督检查，有关单位和个人", "配合，如实说明情况并提供文件、资料", "拒绝、阻碍和隐瞒"⟩
theorem rule_6b7d01b36648_50 (e : Evidence) :
    (review check_6b7d01b36648_50 e = .bothMet ↔
      e.scope check_6b7d01b36648_50.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6b7d01b36648_50.required = .yes ∧ e.occurred check_6b7d01b36648_50.forbidden = .no) ∧
    (review check_6b7d01b36648_50 e = .bothFailed ↔
      e.scope check_6b7d01b36648_50.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6b7d01b36648_50.required = .no ∧ e.occurred check_6b7d01b36648_50.forbidden = .yes) :=
  outcomes check_6b7d01b36648_50 e
example : tests check_6b7d01b36648_50 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十八条（节选）　在水利工程管理范围内建设桥梁、码头、鱼道、公路、铁路、取排水工程以及铺设管道、缆线等，应当符合国家有关规定，不得影响水利工程运行或者危害水利工程安全。
对应履行行为与禁止行为
-/
def check_a5ccae2ed23d_28 : Rule :=
  ⟨"在水利工程管理范围内建设桥梁、码头、鱼道、公路、铁路、取排水工程以及铺设管道、缆线等，", "符合国家有关规定", "影响水利工程运行或者危害水利工程安全"⟩
theorem rule_a5ccae2ed23d_28 (e : Evidence) :
    (review check_a5ccae2ed23d_28 e = .bothMet ↔
      e.scope check_a5ccae2ed23d_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a5ccae2ed23d_28.required = .yes ∧ e.occurred check_a5ccae2ed23d_28.forbidden = .no) ∧
    (review check_a5ccae2ed23d_28 e = .bothFailed ↔
      e.scope check_a5ccae2ed23d_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a5ccae2ed23d_28.required = .no ∧ e.occurred check_a5ccae2ed23d_28.forbidden = .yes) :=
  outcomes check_a5ccae2ed23d_28 e
example : tests check_a5ccae2ed23d_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第五条（节选）　食品小作坊和食品摊贩应当依法从事生产经营活动，遵守食品安全标准和监督管理制度，诚信自律，接受社会监督，对其生产经营食品的安全负责，不得生产销售危害人体健康和生命安全的食品。
对应履行行为与禁止行为
-/
def check_356f829d330f_5 : Rule :=
  ⟨"食品小作坊和食品摊贩", "依法从事生产经营活动，遵守食品安全标准和监督管理制度，诚信自律，接受社会监督，对其生产经营食品的安全负责", "生产销售危害人体健康和生命安全的食品"⟩
theorem rule_356f829d330f_5 (e : Evidence) :
    (review check_356f829d330f_5 e = .bothMet ↔
      e.scope check_356f829d330f_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_356f829d330f_5.required = .yes ∧ e.occurred check_356f829d330f_5.forbidden = .no) ∧
    (review check_356f829d330f_5 e = .bothFailed ↔
      e.scope check_356f829d330f_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_356f829d330f_5.required = .no ∧ e.occurred check_356f829d330f_5.forbidden = .yes) :=
  outcomes check_356f829d330f_5 e
example : tests check_356f829d330f_5 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第二十八条（节选）　进入高速公路的车辆，应当依法交纳车辆通行费，不得拒交、逃交、少交车辆通行费。
对应履行行为与禁止行为
-/
def check_32250ed8d37c_28 : Rule :=
  ⟨"进入高速公路的车辆，", "依法交纳车辆通行费", "拒交、逃交、少交车辆通行费"⟩
theorem rule_32250ed8d37c_28 (e : Evidence) :
    (review check_32250ed8d37c_28 e = .bothMet ↔
      e.scope check_32250ed8d37c_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_32250ed8d37c_28.required = .yes ∧ e.occurred check_32250ed8d37c_28.forbidden = .no) ∧
    (review check_32250ed8d37c_28 e = .bothFailed ↔
      e.scope check_32250ed8d37c_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_32250ed8d37c_28.required = .no ∧ e.occurred check_32250ed8d37c_28.forbidden = .yes) :=
  outcomes check_32250ed8d37c_28 e
example : tests check_32250ed8d37c_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
