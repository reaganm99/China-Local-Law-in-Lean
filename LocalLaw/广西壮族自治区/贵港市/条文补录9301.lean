import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第六条（节选）　在辖区通航水域行驶船舶，自觉遵守下列规定：（一）服从调度管理，诚信排队待闸，有序通过船闸；（二）文明驾驶，规范操作，不碍航，不强行横越船头；（三）生活垃圾分类上岸，生活污水定期接收；（四）法律、法规的其他规定。
按项核对办理规定
-/
def check_5defb0597a9a_6 : Rule :=
  ⟨"在辖区通航水域行驶船舶，自觉遵守下列规定：", .standard, ["服从调度管理，诚信排队待闸，有序通过船闸", "文明驾驶，规范操作，不碍航，不强行横越船头", "生活垃圾分类上岸，生活污水定期接收", "法律、法规的其他规定"]⟩
theorem rule_5defb0597a9a_6 (i : Nat) (e : Evidence) :
    review check_5defb0597a9a_6 i e = positive check_5defb0597a9a_6.mode ↔
    e.scope check_5defb0597a9a_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5defb0597a9a_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5defb0597a9a_6 i e
example : tests check_5defb0597a9a_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第七条（节选）　践行绿色发展理念，崇尚健康生活方式，倡导下列文明行为：（一）文明用餐，理性消费，践行“光盘行动”，使用公勺公筷；（二）优先选择步行、骑行自行车或者乘坐公共交通工具等绿色低碳出行方式；（三）节约使用水、电、燃油、天然气等资源，使用节能环保电器等绿色产品；（四）优先使用环保购物纸袋、布袋等可循环利用产品，减少和避免使用一次性用品；（五）其他健康绿色环保的生活行为。
按项核对政策支持
-/
def check_5defb0597a9a_7 : Rule :=
  ⟨"践行绿色发展理念，崇尚健康生活方式，倡导下列文明行为：", .support, ["文明用餐，理性消费，践行“光盘行动”，使用公勺公筷", "优先选择步行、骑行自行车或者乘坐公共交通工具等绿色低碳出行方式", "节约使用水、电、燃油、天然气等资源，使用节能环保电器等绿色产品", "优先使用环保购物纸袋、布袋等可循环利用产品，减少和避免使用一次性用品", "其他健康绿色环保的生活行为"]⟩
theorem rule_5defb0597a9a_7 (i : Nat) (e : Evidence) :
    review check_5defb0597a9a_7 i e = positive check_5defb0597a9a_7.mode ↔
    e.scope check_5defb0597a9a_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5defb0597a9a_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5defb0597a9a_7 i e
example : tests check_5defb0597a9a_7 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第十条（节选）　畜禽养殖专业户、散养户不得在下列区域内从事畜禽养殖活动：（一）饮用水水源一级保护区；（二）风景名胜区的核心景区；（三）自然保护区的核心区和缓冲区；（四）城镇居民区、文化教育科学研究区等人口集中区域；（五）法律、法规规定的其他禁止养殖区域。
按项核对明列禁止
-/
def check_f912e94e4d4f_10 : Rule :=
  ⟨"畜禽养殖专业户、散养户不得在下列区域内从事畜禽养殖活动：", .ban, ["饮用水水源一级保护区", "风景名胜区的核心景区", "自然保护区的核心区和缓冲区", "城镇居民区、文化教育科学研究区等人口集中区域", "法律、法规规定的其他禁止养殖区域"]⟩
theorem rule_f912e94e4d4f_10 (i : Nat) (e : Evidence) :
    review check_f912e94e4d4f_10 i e = positive check_f912e94e4d4f_10.mode ↔
    e.scope check_f912e94e4d4f_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f912e94e4d4f_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f912e94e4d4f_10 i e
example : tests check_f912e94e4d4f_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
