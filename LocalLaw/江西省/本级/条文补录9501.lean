import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第二十条（节选）　传统村落应当整体保护，保持和延续其传统格局和历史风貌，不得改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_ec49ceb88006_20 : Rule :=
  ⟨"传统村落", "整体保护，保持和延续其传统格局和历史风貌", "改变与其相互依存的自然景观和环境"⟩
theorem rule_ec49ceb88006_20 (e : Evidence) :
    (review check_ec49ceb88006_20 e = .bothMet ↔
      e.scope check_ec49ceb88006_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ec49ceb88006_20.required = .yes ∧ e.occurred check_ec49ceb88006_20.forbidden = .no) ∧
    (review check_ec49ceb88006_20 e = .bothFailed ↔
      e.scope check_ec49ceb88006_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ec49ceb88006_20.required = .no ∧ e.occurred check_ec49ceb88006_20.forbidden = .yes) :=
  outcomes check_ec49ceb88006_20 e
example : tests check_ec49ceb88006_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第十七条（节选）　绿化费由绿化委员会统一管理，必须用于与义务植树有关的雇用植树人员的劳动报酬和义务植树宣传教育，不得挪作他用。
对应履行行为与禁止行为
-/
def check_2928b3afe208_17 : Rule :=
  ⟨"绿化费由绿化委员会统一管理，", "用于与义务植树有关的雇用植树人员的劳动报酬和义务植树宣传教育", "挪作他用"⟩
theorem rule_2928b3afe208_17 (e : Evidence) :
    (review check_2928b3afe208_17 e = .bothMet ↔
      e.scope check_2928b3afe208_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2928b3afe208_17.required = .yes ∧ e.occurred check_2928b3afe208_17.forbidden = .no) ∧
    (review check_2928b3afe208_17 e = .bothFailed ↔
      e.scope check_2928b3afe208_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2928b3afe208_17.required = .no ∧ e.occurred check_2928b3afe208_17.forbidden = .yes) :=
  outcomes check_2928b3afe208_17 e
example : tests check_2928b3afe208_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第四十三条（节选）　从事出版活动的单位和个人应当按照《中华人民共和国统计法》等法律、法规，向所在地出版行政部门如实报送统计资料，不得拒报、迟报、虚报、瞒报以及伪造和篡改统计资料。
对应履行行为与禁止行为
-/
def check_246ea1019564_43 : Rule :=
  ⟨"从事出版活动的单位和个人", "按照《中华人民共和国统计法》等法律、法规，向所在地出版行政部门如实报送统计资料", "拒报、迟报、虚报、瞒报以及伪造和篡改统计资料"⟩
theorem rule_246ea1019564_43 (e : Evidence) :
    (review check_246ea1019564_43 e = .bothMet ↔
      e.scope check_246ea1019564_43.context = .yes ∧ e.linked = .yes ∧
      e.performed check_246ea1019564_43.required = .yes ∧ e.occurred check_246ea1019564_43.forbidden = .no) ∧
    (review check_246ea1019564_43 e = .bothFailed ↔
      e.scope check_246ea1019564_43.context = .yes ∧ e.linked = .yes ∧
      e.performed check_246ea1019564_43.required = .no ∧ e.occurred check_246ea1019564_43.forbidden = .yes) :=
  outcomes check_246ea1019564_43 e
example : tests check_246ea1019564_43 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第二十三条（节选）　当事人或者有关人员在接受价格调查或者检查时，应当予以协助，如实回答询问，提供有关资料，不得拒绝、阻挠。
对应履行行为与禁止行为
-/
def check_c771d5297f5d_23 : Rule :=
  ⟨"当事人或者有关人员在接受价格调查或者检查时，", "予以协助，如实回答询问，提供有关资料", "拒绝、阻挠"⟩
theorem rule_c771d5297f5d_23 (e : Evidence) :
    (review check_c771d5297f5d_23 e = .bothMet ↔
      e.scope check_c771d5297f5d_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c771d5297f5d_23.required = .yes ∧ e.occurred check_c771d5297f5d_23.forbidden = .no) ∧
    (review check_c771d5297f5d_23 e = .bothFailed ↔
      e.scope check_c771d5297f5d_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c771d5297f5d_23.required = .no ∧ e.occurred check_c771d5297f5d_23.forbidden = .yes) :=
  outcomes check_c771d5297f5d_23 e
example : tests check_c771d5297f5d_23 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第二十条（节选）　风景区内新建、改建、扩建项目的布局、高度、体量、造型和色彩等，应当注重保持庐山特色，与周围景观和环境相协调，不得破坏景观、污染环境、妨碍游览。
对应履行行为与禁止行为
-/
def check_7ccb75805a56_20 : Rule :=
  ⟨"风景区内新建、改建、扩建项目的布局、高度、体量、造型和色彩等，", "注重保持庐山特色，与周围景观和环境相协调", "破坏景观、污染环境、妨碍游览"⟩
theorem rule_7ccb75805a56_20 (e : Evidence) :
    (review check_7ccb75805a56_20 e = .bothMet ↔
      e.scope check_7ccb75805a56_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7ccb75805a56_20.required = .yes ∧ e.occurred check_7ccb75805a56_20.forbidden = .no) ∧
    (review check_7ccb75805a56_20 e = .bothFailed ↔
      e.scope check_7ccb75805a56_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7ccb75805a56_20.required = .no ∧ e.occurred check_7ccb75805a56_20.forbidden = .yes) :=
  outcomes check_7ccb75805a56_20 e
example : tests check_7ccb75805a56_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第二十二条（节选）　普通高级中等学校、中等职业学校和高等院校对符合国家有关体检标准和其他录取条件的残疾学生应当予以录取，不得因其残疾而拒绝招收。
对应履行行为与禁止行为
-/
def check_2d81521eaaf1_22 : Rule :=
  ⟨"普通高级中等学校、中等职业学校和高等院校对符合国家有关体检标准和其他录取条件的残疾学生", "予以录取", "因其残疾而拒绝招收"⟩
theorem rule_2d81521eaaf1_22 (e : Evidence) :
    (review check_2d81521eaaf1_22 e = .bothMet ↔
      e.scope check_2d81521eaaf1_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2d81521eaaf1_22.required = .yes ∧ e.occurred check_2d81521eaaf1_22.forbidden = .no) ∧
    (review check_2d81521eaaf1_22 e = .bothFailed ↔
      e.scope check_2d81521eaaf1_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2d81521eaaf1_22.required = .no ∧ e.occurred check_2d81521eaaf1_22.forbidden = .yes) :=
  outcomes check_2d81521eaaf1_22 e
example : tests check_2d81521eaaf1_22 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第十六条（节选）　财政监督检查人员进行调查或者检查时，被调查、检查的单位和个人应当予以配合，如实反映情况，提供有关文件资料，不得拒绝、阻挠、拖延。
对应履行行为与禁止行为
-/
def check_423aa4a7cf33_16 : Rule :=
  ⟨"财政监督检查人员进行调查或者检查时，被调查、检查的单位和个人", "予以配合，如实反映情况，提供有关文件资料", "拒绝、阻挠、拖延"⟩
theorem rule_423aa4a7cf33_16 (e : Evidence) :
    (review check_423aa4a7cf33_16 e = .bothMet ↔
      e.scope check_423aa4a7cf33_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_423aa4a7cf33_16.required = .yes ∧ e.occurred check_423aa4a7cf33_16.forbidden = .no) ∧
    (review check_423aa4a7cf33_16 e = .bothFailed ↔
      e.scope check_423aa4a7cf33_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_423aa4a7cf33_16.required = .no ∧ e.occurred check_423aa4a7cf33_16.forbidden = .yes) :=
  outcomes check_423aa4a7cf33_16 e
example : tests check_423aa4a7cf33_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第七条（节选）　按照分级管理原则，灌区所在地的县级以上人民政府应当将列入本级财政预算的灌区水利工程建设和维护所需经费，专项用于灌区水利工程的建设和维护，不得挪作他用。
对应履行行为与禁止行为
-/
def check_8b6d3b098901_7 : Rule :=
  ⟨"按照分级管理原则，灌区所在地的县级以上人民政府", "将列入本级财政预算的灌区水利工程建设和维护所需经费，专项用于灌区水利工程的建设和维护", "挪作他用"⟩
theorem rule_8b6d3b098901_7 (e : Evidence) :
    (review check_8b6d3b098901_7 e = .bothMet ↔
      e.scope check_8b6d3b098901_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8b6d3b098901_7.required = .yes ∧ e.occurred check_8b6d3b098901_7.forbidden = .no) ∧
    (review check_8b6d3b098901_7 e = .bothFailed ↔
      e.scope check_8b6d3b098901_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8b6d3b098901_7.required = .no ∧ e.occurred check_8b6d3b098901_7.forbidden = .yes) :=
  outcomes check_8b6d3b098901_7 e
example : tests check_8b6d3b098901_7 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十二条（节选）　船舶垃圾、生活污水、含油污水、残油、废油等船舶污染物，应当按照国家和省有关规定分类收集、存储，并交付港口、码头、水上服务区、砂石装卸站、船舶污染物接收站等船舶污染物接收单位依法处理，不得违法倾倒、排放。
对应履行行为与禁止行为
-/
def check_9105903affcf_12 : Rule :=
  ⟨"船舶垃圾、生活污水、含油污水、残油、废油等船舶污染物，", "按照国家和省有关规定分类收集、存储，并交付港口、码头、水上服务区、砂石装卸站、船舶污染物接收站等船舶污染物接收单位依法处理", "违法倾倒、排放"⟩
theorem rule_9105903affcf_12 (e : Evidence) :
    (review check_9105903affcf_12 e = .bothMet ↔
      e.scope check_9105903affcf_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9105903affcf_12.required = .yes ∧ e.occurred check_9105903affcf_12.forbidden = .no) ∧
    (review check_9105903affcf_12 e = .bothFailed ↔
      e.scope check_9105903affcf_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9105903affcf_12.required = .no ∧ e.occurred check_9105903affcf_12.forbidden = .yes) :=
  outcomes check_9105903affcf_12 e
example : tests check_9105903affcf_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十一条（节选）　碘盐加工必须按国家有关规定制作，不符合国家食用盐标准的碘盐，不得出厂。
对应履行行为与禁止行为
-/
def check_b01f28c022a5_11 : Rule :=
  ⟨"碘盐加工", "按国家有关规定制作，不符合国家食用盐标准的碘盐", "出厂"⟩
theorem rule_b01f28c022a5_11 (e : Evidence) :
    (review check_b01f28c022a5_11 e = .bothMet ↔
      e.scope check_b01f28c022a5_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b01f28c022a5_11.required = .yes ∧ e.occurred check_b01f28c022a5_11.forbidden = .no) ∧
    (review check_b01f28c022a5_11 e = .bothFailed ↔
      e.scope check_b01f28c022a5_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b01f28c022a5_11.required = .no ∧ e.occurred check_b01f28c022a5_11.forbidden = .yes) :=
  outcomes check_b01f28c022a5_11 e
example : tests check_b01f28c022a5_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
