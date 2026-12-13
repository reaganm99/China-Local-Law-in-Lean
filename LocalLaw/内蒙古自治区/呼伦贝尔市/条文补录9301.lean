import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第三十三条（节选）　苏木乡镇、嘎查村域内垃圾清扫、投放实行责任人制度，责任人按照下列规定确定：（一）嘎查村（居）民的宅基地、承包地和居住场所，嘎查村（居）民为责任人；（二）嘎查村（社区）内的街道、沟塘等公共区域，嘎查村（居）民委员会为责任人；（三）集市、农贸市场，管理者为责任人；（四）旅游、餐饮、娱乐等经营场所，经营者为责任人；（五）公园、广场、公共绿地等公共场所，管理者为责任人；（六）机关、企业事业单位、社会团体以及其他组织的办公和生产经营场所，该单位为责任人；（七）公路、铁路、机场、车站，经营管理单位为责任人；（八）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_23f7c63f326b_33 : Rule :=
  ⟨"苏木乡镇、嘎查村域内垃圾清扫、投放实行责任人制度，责任人按照下列规定确定：", .standard, ["嘎查村（居）民的宅基地、承包地和居住场所，嘎查村（居）民为责任人", "嘎查村（社区）内的街道、沟塘等公共区域，嘎查村（居）民委员会为责任人", "集市、农贸市场，管理者为责任人", "旅游、餐饮、娱乐等经营场所，经营者为责任人", "公园、广场、公共绿地等公共场所，管理者为责任人", "机关、企业事业单位、社会团体以及其他组织的办公和生产经营场所，该单位为责任人", "公路、铁路、机场、车站，经营管理单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_23f7c63f326b_33 (i : Nat) (e : Evidence) :
    review check_23f7c63f326b_33 i e = positive check_23f7c63f326b_33.mode ↔
    e.scope check_23f7c63f326b_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23f7c63f326b_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23f7c63f326b_33 i e
example : tests check_23f7c63f326b_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第十二条（节选）　倡导下列文明祭祀行为：（一）通过追思墙、追思堂、逝者信箱等公共文明祭祀场所开展祭祀；（二）通过鲜花祭奠、植树缅怀、丝带悼念、清扫墓碑、书信追思等形式祭祀；（三）其他安全、节俭、绿色环保的文明祭祀行为。
按项核对政策支持
-/
def check_d0747b4b4e1d_12 : Rule :=
  ⟨"倡导下列文明祭祀行为：", .support, ["通过追思墙、追思堂、逝者信箱等公共文明祭祀场所开展祭祀", "通过鲜花祭奠、植树缅怀、丝带悼念、清扫墓碑、书信追思等形式祭祀", "其他安全、节俭、绿色环保的文明祭祀行为"]⟩
theorem rule_d0747b4b4e1d_12 (i : Nat) (e : Evidence) :
    review check_d0747b4b4e1d_12 i e = positive check_d0747b4b4e1d_12.mode ↔
    e.scope check_d0747b4b4e1d_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0747b4b4e1d_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d0747b4b4e1d_12 i e
example : tests check_d0747b4b4e1d_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十六条（节选）　共建文明家庭，培育良好家风，自觉遵守下列规定：（一）弘扬孝德文化，尊敬长辈，赡养老人；（二）夫妻和睦，互敬互爱，相互扶持，勤俭持家；（三）关爱未成年人健康成长，培育文明行为习惯，传承优良家风家训；（四）其他共建文明家庭、培育良好家风的规定。
按项核对办理规定
-/
def check_f609c299a580_16 : Rule :=
  ⟨"共建文明家庭，培育良好家风，自觉遵守下列规定：", .standard, ["弘扬孝德文化，尊敬长辈，赡养老人", "夫妻和睦，互敬互爱，相互扶持，勤俭持家", "关爱未成年人健康成长，培育文明行为习惯，传承优良家风家训", "其他共建文明家庭、培育良好家风的规定"]⟩
theorem rule_f609c299a580_16 (i : Nat) (e : Evidence) :
    review check_f609c299a580_16 i e = positive check_f609c299a580_16.mode ↔
    e.scope check_f609c299a580_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f609c299a580_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f609c299a580_16 i e
example : tests check_f609c299a580_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十八条（节选）　践行诚信要求，自觉守信履约，遵守下列规定：（一）诚实守信，正当行使权利，自觉履行义务，不违约、不失信；（二）从事经营活动，应当遵循平等、自愿、公平、诚实信用的原则，遵守相关法律法规、交易规则和商业道德，不得制假售假、以次充好，不欺骗误导消费者；（三）其他践行诚信要求，自觉守信履约的规定。
按项核对办理规定
-/
def check_f609c299a580_18 : Rule :=
  ⟨"践行诚信要求，自觉守信履约，遵守下列规定：", .standard, ["诚实守信，正当行使权利，自觉履行义务，不违约、不失信", "从事经营活动，应当遵循平等、自愿、公平、诚实信用的原则，遵守相关法律法规、交易规则和商业道德，不得制假售假、以次充好，不欺骗误导消费者", "其他践行诚信要求，自觉守信履约的规定"]⟩
theorem rule_f609c299a580_18 (i : Nat) (e : Evidence) :
    review check_f609c299a580_18 i e = positive check_f609c299a580_18.mode ↔
    e.scope check_f609c299a580_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f609c299a580_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f609c299a580_18 i e
example : tests check_f609c299a580_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
