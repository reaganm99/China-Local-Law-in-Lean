import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第十四条（节选）　服务对象可以通过热线提出以下事项：（一）对政务信息、公共服务信息等方面的咨询；（二）依法应当由国家机关和承担公共管理服务职能的企事业单位解决的事项；（三）对经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的意见建议；（四）对国家机关和承担公共管理服务职能的企事业单位及其工作人员在工作作风、工作质量、工作效率等方面的投诉、举报；（五）其他应当由热线受理的事项。
按项核对可选方式
-/
def check_7cec47f9997d_14 : Rule :=
  ⟨"服务对象可以通过热线提出以下事项：", .option, ["对政务信息、公共服务信息等方面的咨询", "依法应当由国家机关和承担公共管理服务职能的企事业单位解决的事项", "对经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的意见建议", "对国家机关和承担公共管理服务职能的企事业单位及其工作人员在工作作风、工作质量、工作效率等方面的投诉、举报", "其他应当由热线受理的事项"]⟩
theorem rule_7cec47f9997d_14 (i : Nat) (e : Evidence) :
    review check_7cec47f9997d_14 i e = positive check_7cec47f9997d_14.mode ↔
    e.scope check_7cec47f9997d_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cec47f9997d_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7cec47f9997d_14 i e
example : tests check_7cec47f9997d_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第十八条（节选）　服务对象提出下列事项的，应当如实提供姓名、身份证号码、联系方式等基本信息，有事发地的应当提供具体地址：（一）涉及个人信息的查询事项；（二）涉及纠纷调解、侵权行为投诉等需要与服务对象取得联系、核实真实信息后方可办理的事项；（三）根据有关规定需要服务对象提供个人信息方可办理的事项。
按项核对办理要求
-/
def check_7cec47f9997d_18 : Rule :=
  ⟨"服务对象提出下列事项的，应当如实提供姓名、身份证号码、联系方式等基本信息，有事发地的应当提供具体地址：", .duty, ["涉及个人信息的查询事项", "涉及纠纷调解、侵权行为投诉等需要与服务对象取得联系、核实真实信息后方可办理的事项", "根据有关规定需要服务对象提供个人信息方可办理的事项"]⟩
theorem rule_7cec47f9997d_18 (i : Nat) (e : Evidence) :
    review check_7cec47f9997d_18 i e = positive check_7cec47f9997d_18.mode ↔
    e.scope check_7cec47f9997d_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cec47f9997d_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7cec47f9997d_18 i e
example : tests check_7cec47f9997d_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第三十五条（节选）　承办单位应当采取下列措施，强化数据应用，及时发现问题，主动解决问题，开展源头治理：（一）分析诉求办理情况，改进工作薄弱环节；（二）专题研究服务对象集中反映、反复提出的热线事项，制定措施予以解决；（三）研究新业态、新领域问题，加强服务指导和监督管理。
按项核对办理要求
-/
def check_7cec47f9997d_35 : Rule :=
  ⟨"承办单位应当采取下列措施，强化数据应用，及时发现问题，主动解决问题，开展源头治理：", .duty, ["分析诉求办理情况，改进工作薄弱环节", "专题研究服务对象集中反映、反复提出的热线事项，制定措施予以解决", "研究新业态、新领域问题，加强服务指导和监督管理"]⟩
theorem rule_7cec47f9997d_35 (i : Nat) (e : Evidence) :
    review check_7cec47f9997d_35 i e = positive check_7cec47f9997d_35.mode ↔
    e.scope check_7cec47f9997d_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cec47f9997d_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7cec47f9997d_35 i e
example : tests check_7cec47f9997d_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第十六条（节选）　市、县（区）人民政府应当按照下列规定为老年人提供基本公共服务：（一）定期免费基础体检和健康指导；（二）推进落实八十周岁以上老年人高龄津贴制度；（三）对六十周岁以上经济困难老年人给予生活补贴和护理补贴；（四）对分散供养的特困老年人发放基本生活费和照料护理费；（五）对符合条件的特困、高龄、失能、重残老年人和计划生育特殊家庭中的老年人实施居家适老化改造；（六）享受乘坐城市公交、参观旅游景点、社区食堂助餐等基本优惠服务政策；（七）国家、省和市规定的其他基本公共服务。
按项核对办理要求
-/
def check_3d1a6aedcaf1_16 : Rule :=
  ⟨"市、县（区）人民政府应当按照下列规定为老年人提供基本公共服务：", .duty, ["定期免费基础体检和健康指导", "推进落实八十周岁以上老年人高龄津贴制度", "对六十周岁以上经济困难老年人给予生活补贴和护理补贴", "对分散供养的特困老年人发放基本生活费和照料护理费", "对符合条件的特困、高龄、失能、重残老年人和计划生育特殊家庭中的老年人实施居家适老化改造", "享受乘坐城市公交、参观旅游景点、社区食堂助餐等基本优惠服务政策", "国家、省和市规定的其他基本公共服务"]⟩
theorem rule_3d1a6aedcaf1_16 (i : Nat) (e : Evidence) :
    review check_3d1a6aedcaf1_16 i e = positive check_3d1a6aedcaf1_16.mode ↔
    e.scope check_3d1a6aedcaf1_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d1a6aedcaf1_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d1a6aedcaf1_16 i e
example : tests check_3d1a6aedcaf1_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十条（节选）　提倡下列文明行为：（一）行人遇机动车礼让时安全、快速通过；（二）文明乘坐公共交通工具，主动为老、弱、病、残、孕和怀抱婴儿的乘客让座；（三）关爱空巢老人、留守儿童和外来务工人员未成年子女；（四）友善待人，扶老助残，为他人提供必要的便利和帮助；（五）文明就餐，适量点餐，不讲排场，合理消费；（六）不吸烟不劝酒；（七）自觉抵制不良婚丧习俗，安全文明绿色祭祀；（八）其他有益于社会文明和谐的行为。
按项核对政策支持
-/
def check_bae0ef3174bd_10 : Rule :=
  ⟨"提倡下列文明行为：", .support, ["行人遇机动车礼让时安全、快速通过", "文明乘坐公共交通工具，主动为老、弱、病、残、孕和怀抱婴儿的乘客让座", "关爱空巢老人、留守儿童和外来务工人员未成年子女", "友善待人，扶老助残，为他人提供必要的便利和帮助", "文明就餐，适量点餐，不讲排场，合理消费", "不吸烟不劝酒", "自觉抵制不良婚丧习俗，安全文明绿色祭祀", "其他有益于社会文明和谐的行为"]⟩
theorem rule_bae0ef3174bd_10 (i : Nat) (e : Evidence) :
    review check_bae0ef3174bd_10 i e = positive check_bae0ef3174bd_10.mode ↔
    e.scope check_bae0ef3174bd_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bae0ef3174bd_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bae0ef3174bd_10 i e
example : tests check_bae0ef3174bd_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第十五条（节选）　在海岸带范围内，下列区域应当划为限制开发区域：（一）海洋特别保护区内重点保护区以外的其他区域；（二）水产种质资源保护区的实验区；（三）产卵场、索饵场、越冬场、洄游通道等重要渔业水域；（四）重要海洋历史遗迹；（五）滨海海岸生态廊道；（六）海滨风景名胜区的限制开发范围；（七）重要基岩岸线、一般砂质岸线和砂源保护岸带；（八）海岸侵蚀岸段和生态环境脆弱岸段；（九）其他自然形态基本保持完好、生态功能较好和资源价值较高的区域。
按项核对办理要求
-/
def check_12cac828da32_15 : Rule :=
  ⟨"在海岸带范围内，下列区域应当划为限制开发区域：", .duty, ["海洋特别保护区内重点保护区以外的其他区域", "水产种质资源保护区的实验区", "产卵场、索饵场、越冬场、洄游通道等重要渔业水域", "重要海洋历史遗迹", "滨海海岸生态廊道", "海滨风景名胜区的限制开发范围", "重要基岩岸线、一般砂质岸线和砂源保护岸带", "海岸侵蚀岸段和生态环境脆弱岸段", "其他自然形态基本保持完好、生态功能较好和资源价值较高的区域"]⟩
theorem rule_12cac828da32_15 (i : Nat) (e : Evidence) :
    review check_12cac828da32_15 i e = positive check_12cac828da32_15.mode ↔
    e.scope check_12cac828da32_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12cac828da32_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_12cac828da32_15 i e
example : tests check_12cac828da32_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十条（节选）　禁止在阳光海岸范围内实施下列行为：（一）擅自进行建（构）筑物、道路、管线和其他工程建设；（二）倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾、建筑垃圾等固体废物。（三）擅自开采海砂；（四）损毁礁石；（五）捡拾并带离卵石；（六）擅自引进动植物物种；（七）法律、法规禁止的其他行为。
按项核对明列禁止
-/
def check_1fb9812f3fb9_20 : Rule :=
  ⟨"禁止在阳光海岸范围内实施下列行为：", .ban, ["擅自进行建（构）筑物、道路、管线和其他工程建设", "倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾、建筑垃圾等固体废物", "擅自开采海砂", "损毁礁石", "捡拾并带离卵石", "擅自引进动植物物种", "法律、法规禁止的其他行为"]⟩
theorem rule_1fb9812f3fb9_20 (i : Nat) (e : Evidence) :
    review check_1fb9812f3fb9_20 i e = positive check_1fb9812f3fb9_20.mode ↔
    e.scope check_1fb9812f3fb9_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1fb9812f3fb9_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1fb9812f3fb9_20 i e
example : tests check_1fb9812f3fb9_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
