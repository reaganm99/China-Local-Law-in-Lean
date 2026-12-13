import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第五十八条（节选）　金融机构应当规范信贷融资各环节收费，降低企业综合融资成本，不得收取有关规定之外的费用。
对应履行行为与禁止行为
-/
def check_f3f86511181f_58 : Rule :=
  ⟨"金融机构", "规范信贷融资各环节收费，降低企业综合融资成本", "收取有关规定之外的费用"⟩
theorem rule_f3f86511181f_58 (e : Evidence) :
    (review check_f3f86511181f_58 e = .bothMet ↔
      e.scope check_f3f86511181f_58.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f3f86511181f_58.required = .yes ∧ e.occurred check_f3f86511181f_58.forbidden = .no) ∧
    (review check_f3f86511181f_58 e = .bothFailed ↔
      e.scope check_f3f86511181f_58.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f3f86511181f_58.required = .no ∧ e.occurred check_f3f86511181f_58.forbidden = .yes) :=
  outcomes check_f3f86511181f_58 e
example : tests check_f3f86511181f_58 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第十一条（节选）　地方金融组织开展业务，应当遵守法律法规，审慎经营、诚实守信、自担风险，不得损害国家利益、社会公共利益和他人合法权益。
对应履行行为与禁止行为
-/
def check_3654ed5b08b4_11 : Rule :=
  ⟨"地方金融组织开展业务，", "遵守法律法规，审慎经营、诚实守信、自担风险", "损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_3654ed5b08b4_11 (e : Evidence) :
    (review check_3654ed5b08b4_11 e = .bothMet ↔
      e.scope check_3654ed5b08b4_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3654ed5b08b4_11.required = .yes ∧ e.occurred check_3654ed5b08b4_11.forbidden = .no) ∧
    (review check_3654ed5b08b4_11 e = .bothFailed ↔
      e.scope check_3654ed5b08b4_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3654ed5b08b4_11.required = .no ∧ e.occurred check_3654ed5b08b4_11.forbidden = .yes) :=
  outcomes check_3654ed5b08b4_11 e
example : tests check_3654ed5b08b4_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十五条（节选）　工会对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查时，有关单位应当予以协助，提供有关材料和便利条件，不得设置障碍、阻挠或者拒绝调查。
对应履行行为与禁止行为
-/
def check_bef7a32f49c4_15 : Rule :=
  ⟨"工会对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查时，有关单位", "予以协助，提供有关材料和便利条件", "设置障碍、阻挠或者拒绝调查"⟩
theorem rule_bef7a32f49c4_15 (e : Evidence) :
    (review check_bef7a32f49c4_15 e = .bothMet ↔
      e.scope check_bef7a32f49c4_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_bef7a32f49c4_15.required = .yes ∧ e.occurred check_bef7a32f49c4_15.forbidden = .no) ∧
    (review check_bef7a32f49c4_15 e = .bothFailed ↔
      e.scope check_bef7a32f49c4_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_bef7a32f49c4_15.required = .no ∧ e.occurred check_bef7a32f49c4_15.forbidden = .yes) :=
  outcomes check_bef7a32f49c4_15 e
example : tests check_bef7a32f49c4_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十条（节选）　确需撤销、合并或者变更区域界限的，应当按照法定程序办理，不得损害其利益。
对应履行行为与禁止行为
-/
def check_510bd08061f5_20 : Rule :=
  ⟨"确需撤销、合并或者变更区域界限的，", "按照法定程序办理", "损害其利益"⟩
theorem rule_510bd08061f5_20 (e : Evidence) :
    (review check_510bd08061f5_20 e = .bothMet ↔
      e.scope check_510bd08061f5_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_510bd08061f5_20.required = .yes ∧ e.occurred check_510bd08061f5_20.forbidden = .no) ∧
    (review check_510bd08061f5_20 e = .bothFailed ↔
      e.scope check_510bd08061f5_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_510bd08061f5_20.required = .no ∧ e.occurred check_510bd08061f5_20.forbidden = .yes) :=
  outcomes check_510bd08061f5_20 e
example : tests check_510bd08061f5_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十一条（节选）　旅游经营者从事旅游经营业务，应当制作和保存完整的业务档案，按照国家有关规定以及旅游主管部门的要求，向旅游主管部门报送经营和财务信息统计材料，不得提供虚假数据、伪造统计报表。
对应履行行为与禁止行为
-/
def check_919056f00d1e_41 : Rule :=
  ⟨"旅游经营者从事旅游经营业务，", "制作和保存完整的业务档案，按照国家有关规定以及旅游主管部门的要求，向旅游主管部门报送经营和财务信息统计材料", "提供虚假数据、伪造统计报表"⟩
theorem rule_919056f00d1e_41 (e : Evidence) :
    (review check_919056f00d1e_41 e = .bothMet ↔
      e.scope check_919056f00d1e_41.context = .yes ∧ e.linked = .yes ∧
      e.performed check_919056f00d1e_41.required = .yes ∧ e.occurred check_919056f00d1e_41.forbidden = .no) ∧
    (review check_919056f00d1e_41 e = .bothFailed ↔
      e.scope check_919056f00d1e_41.context = .yes ∧ e.linked = .yes ∧
      e.performed check_919056f00d1e_41.required = .no ∧ e.occurred check_919056f00d1e_41.forbidden = .yes) :=
  outcomes check_919056f00d1e_41 e
example : tests check_919056f00d1e_41 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二十二条（节选）　探矿权人、采矿权人应当按期填报年度基层矿产资源储量表，绘制储量计算图，不得虚报、瞒报、拒报、伪造有关统计资料。
对应履行行为与禁止行为
-/
def check_958672ca2485_22 : Rule :=
  ⟨"探矿权人、采矿权人", "按期填报年度基层矿产资源储量表，绘制储量计算图", "虚报、瞒报、拒报、伪造有关统计资料"⟩
theorem rule_958672ca2485_22 (e : Evidence) :
    (review check_958672ca2485_22 e = .bothMet ↔
      e.scope check_958672ca2485_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_958672ca2485_22.required = .yes ∧ e.occurred check_958672ca2485_22.forbidden = .no) ∧
    (review check_958672ca2485_22 e = .bothFailed ↔
      e.scope check_958672ca2485_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_958672ca2485_22.required = .no ∧ e.occurred check_958672ca2485_22.forbidden = .yes) :=
  outcomes check_958672ca2485_22 e
example : tests check_958672ca2485_22 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十五条（节选）　取水人必须按照水行政主管部门下达的取水计划取水，不得擅自增加取水量。
对应履行行为与禁止行为
-/
def check_2aea0b61f66b_15 : Rule :=
  ⟨"取水人", "按照水行政主管部门下达的取水计划取水", "擅自增加取水量"⟩
theorem rule_2aea0b61f66b_15 (e : Evidence) :
    (review check_2aea0b61f66b_15 e = .bothMet ↔
      e.scope check_2aea0b61f66b_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2aea0b61f66b_15.required = .yes ∧ e.occurred check_2aea0b61f66b_15.forbidden = .no) ∧
    (review check_2aea0b61f66b_15 e = .bothFailed ↔
      e.scope check_2aea0b61f66b_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2aea0b61f66b_15.required = .no ∧ e.occurred check_2aea0b61f66b_15.forbidden = .yes) :=
  outcomes check_2aea0b61f66b_15 e
example : tests check_2aea0b61f66b_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第三十五条（节选）　工业集聚区污水集中处理设施运营单位应当保证污水处理设施正常运行，不得擅自停运。
对应履行行为与禁止行为
-/
def check_219ff7648ca9_35 : Rule :=
  ⟨"工业集聚区污水集中处理设施运营单位", "保证污水处理设施正常运行", "擅自停运"⟩
theorem rule_219ff7648ca9_35 (e : Evidence) :
    (review check_219ff7648ca9_35 e = .bothMet ↔
      e.scope check_219ff7648ca9_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_219ff7648ca9_35.required = .yes ∧ e.occurred check_219ff7648ca9_35.forbidden = .no) ∧
    (review check_219ff7648ca9_35 e = .bothFailed ↔
      e.scope check_219ff7648ca9_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_219ff7648ca9_35.required = .no ∧ e.occurred check_219ff7648ca9_35.forbidden = .yes) :=
  outcomes check_219ff7648ca9_35 e
example : tests check_219ff7648ca9_35 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第三十条（节选）　森林、林木和林地流转后，受让方应当按照合同的约定，进行森林资源的开发利用管护，不得改变林地用途。
对应履行行为与禁止行为
-/
def check_97747815740f_30 : Rule :=
  ⟨"森林、林木和林地流转后，受让方", "按照合同的约定，进行森林资源的开发利用管护", "改变林地用途"⟩
theorem rule_97747815740f_30 (e : Evidence) :
    (review check_97747815740f_30 e = .bothMet ↔
      e.scope check_97747815740f_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_97747815740f_30.required = .yes ∧ e.occurred check_97747815740f_30.forbidden = .no) ∧
    (review check_97747815740f_30 e = .bothFailed ↔
      e.scope check_97747815740f_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_97747815740f_30.required = .no ∧ e.occurred check_97747815740f_30.forbidden = .yes) :=
  outcomes check_97747815740f_30 e
example : tests check_97747815740f_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
