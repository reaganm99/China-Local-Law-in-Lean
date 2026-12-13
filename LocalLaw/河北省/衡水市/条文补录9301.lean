import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第四十四条（节选）　禁止任何单位和个人实施下列用水行为：（一）擅自在城市公共供水管网或者庭院供水管网系统上取水；（二）擅自转供城市公共供水，或者改变用水性质；（三）擅自拆装及调整结算水表，毁坏结算水表及附属设施，或者干扰结算水表及附属设施正常计量；（四）绕过结算水表接管取水；（五）在与城市公共供水管道相连的管道上直接装泵抽水或者安装影响正常供水的其他设施；（六）擅自在水表井、阀门井内接装水管或穿插其他管道；（七）法律、法规规定的其他非法用水行为。
按项核对明列禁止
-/
def check_08883c70dd4b_44 : Rule :=
  ⟨"禁止任何单位和个人实施下列用水行为：", .ban, ["擅自在城市公共供水管网或者庭院供水管网系统上取水", "擅自转供城市公共供水，或者改变用水性质", "擅自拆装及调整结算水表，毁坏结算水表及附属设施，或者干扰结算水表及附属设施正常计量", "绕过结算水表接管取水", "在与城市公共供水管道相连的管道上直接装泵抽水或者安装影响正常供水的其他设施", "擅自在水表井、阀门井内接装水管或穿插其他管道", "法律、法规规定的其他非法用水行为"]⟩
theorem rule_08883c70dd4b_44 (i : Nat) (e : Evidence) :
    review check_08883c70dd4b_44 i e = positive check_08883c70dd4b_44.mode ↔
    e.scope check_08883c70dd4b_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_08883c70dd4b_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_08883c70dd4b_44 i e
example : tests check_08883c70dd4b_44 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第二十条（节选）　倡导公民采取文明健康、绿色环保的生活方式，遵守下列规定：（一）文明就餐，倡导适量点餐，推行分餐制，使用公筷公勺，不酗酒、不劝酒，践行“光盘行动”，餐后打包；（二）低碳生活，倡导优先使用可循环利用的产品，减少生活垃圾产生，主动做好生活垃圾的源头控制、分类投放、资源化利用；（三）绿色出行，倡导优先选择步行、骑行、乘坐公共交通工具等方式出行；（四）移风易俗，倡导文明节俭操办婚丧喜庆等事宜，提倡不收彩礼、礼金；（五）健康活动，鼓励参与全民阅读、全民健身、爱国卫生等活动；（六）其他符合文明健康生活方式的行为。
按项核对政策支持
-/
def check_a072fd6734b9_20 : Rule :=
  ⟨"倡导公民采取文明健康、绿色环保的生活方式，遵守下列规定：", .support, ["文明就餐，倡导适量点餐，推行分餐制，使用公筷公勺，不酗酒、不劝酒，践行“光盘行动”，餐后打包", "低碳生活，倡导优先使用可循环利用的产品，减少生活垃圾产生，主动做好生活垃圾的源头控制、分类投放、资源化利用", "绿色出行，倡导优先选择步行、骑行、乘坐公共交通工具等方式出行", "移风易俗，倡导文明节俭操办婚丧喜庆等事宜，提倡不收彩礼、礼金", "健康活动，鼓励参与全民阅读、全民健身、爱国卫生等活动", "其他符合文明健康生活方式的行为"]⟩
theorem rule_a072fd6734b9_20 (i : Nat) (e : Evidence) :
    review check_a072fd6734b9_20 i e = positive check_a072fd6734b9_20.mode ↔
    e.scope check_a072fd6734b9_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a072fd6734b9_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a072fd6734b9_20 i e
example : tests check_a072fd6734b9_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第十四条（节选）　新建、改建、扩建建设项目，应当按照下列规定配套建设海绵城市设施：（一）建筑与住宅小区按照低影响开发要求，规划建设雨水系统，提高对雨水的积存和滞蓄能力；（二）道路、广场和停车场采取低影响开发措施，改变雨水快排、直排方式，增强绿色空间对雨水的消纳功能；（三）公园和绿地采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（四）城市坑塘、河湖、湿地等水体采取低影响开发措施，合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力；（五）城市排水防涝实施雨污分流，科学布局雨水调蓄利用设施，因地制宜建设行泄通道，提高内涝防治水平；（六）国家和省对海绵城市设施建设的其他要求。
按项核对办理要求
-/
def check_a9f786702985_14 : Rule :=
  ⟨"新建、改建、扩建建设项目，应当按照下列规定配套建设海绵城市设施：", .duty, ["建筑与住宅小区按照低影响开发要求，规划建设雨水系统，提高对雨水的积存和滞蓄能力", "道路、广场和停车场采取低影响开发措施，改变雨水快排、直排方式，增强绿色空间对雨水的消纳功能", "公园和绿地采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "城市坑塘、河湖、湿地等水体采取低影响开发措施，合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力", "城市排水防涝实施雨污分流，科学布局雨水调蓄利用设施，因地制宜建设行泄通道，提高内涝防治水平", "国家和省对海绵城市设施建设的其他要求"]⟩
theorem rule_a9f786702985_14 (i : Nat) (e : Evidence) :
    review check_a9f786702985_14 i e = positive check_a9f786702985_14.mode ↔
    e.scope check_a9f786702985_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9f786702985_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9f786702985_14 i e
example : tests check_a9f786702985_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
