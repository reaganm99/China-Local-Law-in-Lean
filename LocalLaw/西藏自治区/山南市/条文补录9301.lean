import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第二十五条（节选）　县级以上河长制湖长制工作机构、河长制湖长制责任单位未按照规定履行职责，有下列情形之一的，本级河（湖）长可以约谈该部门负责人，也可以提请总河（湖）长约谈该部门负责人：(一)未按照河（湖）长的督查要求履行日常监督检查或者处理职责的；(二)未落实整改措施和整改要求的；(三)接到属于河长制湖长制职责范围的投诉举报，未依法履行处理或者查处职责的；(四)其他违反河长制湖长制相关规定的行为。
按项核对择一事由
-/
def check_cff69a0b8181_25 : Rule :=
  ⟨"县级以上河长制湖长制工作机构、河长制湖长制责任单位未按照规定履行职责，有下列情形之一的，本级河（湖）长可以约谈该部门负责人，也可以提请总河（湖）长约谈该部门负责人：", .trigger, ["未按照河（湖）长的督查要求履行日常监督检查或者处理职责的", "未落实整改措施和整改要求的", "接到属于河长制湖长制职责范围的投诉举报，未依法履行处理或者查处职责的", "其他违反河长制湖长制相关规定的行为"]⟩
theorem rule_cff69a0b8181_25 (i : Nat) (e : Evidence) :
    review check_cff69a0b8181_25 i e = positive check_cff69a0b8181_25.mode ↔
    e.scope check_cff69a0b8181_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cff69a0b8181_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cff69a0b8181_25 i e
example : tests check_cff69a0b8181_25 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第十四条（节选）　倡导下列文明行为：（一）注重公共行为，遵守公共礼仪，衣着得体，用语礼貌，不大声喧哗，不影响他人；（二）在非禁止吸烟场所吸烟时合理避开他人；（三）节约粮食、文明用餐，合理消费、适量点餐，践行“光盘行动”，并在集体用餐时使用公筷公勺；（四）遵守村规民约、居民公约、学生守则、行业规范以及其他行为准则；（五）文明旅游，遵守旅游文明行为规范；（六）爱惜公共设施设备；（七）爱护公共绿地，不踩踏草坪、采摘花果、损坏树木等；（八）分类投放生活垃圾；（九）文明节庆、文明婚丧、文明祭扫；（十）理性、文明煨桑；（十一）文明上网，遵守网络文明公约；（十二）其他应当倡导的文明行为。
按项核对政策支持
-/
def check_7e072be06668_14 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["注重公共行为，遵守公共礼仪，衣着得体，用语礼貌，不大声喧哗，不影响他人", "在非禁止吸烟场所吸烟时合理避开他人", "节约粮食、文明用餐，合理消费、适量点餐，践行“光盘行动”，并在集体用餐时使用公筷公勺", "遵守村规民约、居民公约、学生守则、行业规范以及其他行为准则", "文明旅游，遵守旅游文明行为规范", "爱惜公共设施设备", "爱护公共绿地，不踩踏草坪、采摘花果、损坏树木等", "分类投放生活垃圾", "文明节庆、文明婚丧、文明祭扫", "理性、文明煨桑", "文明上网，遵守网络文明公约", "其他应当倡导的文明行为"]⟩
theorem rule_7e072be06668_14 (i : Nat) (e : Evidence) :
    review check_7e072be06668_14 i e = positive check_7e072be06668_14.mode ↔
    e.scope check_7e072be06668_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e072be06668_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7e072be06668_14 i e
example : tests check_7e072be06668_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
