import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第八条（节选）　物业服务区域核定后，建设单位在出售房屋时，应当将下列内容向买受人明示，并作为房屋买卖合同的附件：（一）物业服务区域的范围；（二）公共场所、公共绿地的面积和位置；（三）地下室、底层架空层等共用部位的名称、位置、面积及权属；（四）共用设施设备名称、用途及权属；（五）物业服务用房的面积和位置；（六）规划用于停放机动车、非机动车的车位、车库数量、位置以及电动自行车充电场所；（七）其他需要明示的场所和设施设备。
按项核对办理要求
-/
def check_a557d4ea7abe_8 : Rule :=
  ⟨"物业服务区域核定后，建设单位在出售房屋时，应当将下列内容向买受人明示，并作为房屋买卖合同的附件：", .duty, ["物业服务区域的范围", "公共场所、公共绿地的面积和位置", "地下室、底层架空层等共用部位的名称、位置、面积及权属", "共用设施设备名称、用途及权属", "物业服务用房的面积和位置", "规划用于停放机动车、非机动车的车位、车库数量、位置以及电动自行车充电场所", "其他需要明示的场所和设施设备"]⟩
theorem rule_a557d4ea7abe_8 (i : Nat) (e : Evidence) :
    review check_a557d4ea7abe_8 i e = positive check_a557d4ea7abe_8.mode ↔
    e.scope check_a557d4ea7abe_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a557d4ea7abe_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a557d4ea7abe_8 i e
example : tests check_a557d4ea7abe_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第六条（节选）　在本市立法权限内，下列事项由市人民代表大会制定地方性法规：（一）上位法规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会及其常务委员会立法程序的事项；（三）其他需要提请市人民代表大会制定地方性法规的特别重大事项。
按项核对地方立法事项
-/
def check_66c67b599b06_6 : Rule :=
  ⟨"在本市立法权限内，下列事项由市人民代表大会制定地方性法规：", .legislation, ["上位法规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会及其常务委员会立法程序的事项", "其他需要提请市人民代表大会制定地方性法规的特别重大事项"]⟩
theorem rule_66c67b599b06_6 (i : Nat) (e : Evidence) :
    review check_66c67b599b06_6 i e = positive check_66c67b599b06_6.mode ↔
    e.scope check_66c67b599b06_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66c67b599b06_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_66c67b599b06_6 i e
example : tests check_66c67b599b06_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三十条（节选）　在吉安武功山景区内进行下列活动，应当经安福武功山管委会审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_1c5f80e3536d_30 : Rule :=
  ⟨"在吉安武功山景区内进行下列活动，应当经安福武功山管委会审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_1c5f80e3536d_30 (i : Nat) (e : Evidence) :
    review check_1c5f80e3536d_30 i e = positive check_1c5f80e3536d_30.mode ↔
    e.scope check_1c5f80e3536d_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c5f80e3536d_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1c5f80e3536d_30 i e
example : tests check_1c5f80e3536d_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
