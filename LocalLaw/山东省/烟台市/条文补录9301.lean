import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第十六条（节选）　绿色健康生活，倡导下列行为：（一）节约粮食，文明健康用餐，就餐消费时适量点餐，提倡分餐，使用公筷、公勺；（二）低碳生活，节约水、电、燃油、天然气等公共资源，主动减少使用一次性用品、一次性塑料制品，自觉抵制过度包装；（三）绿色出行，提倡乘坐、使用公共交通工具；（四）自觉参加植树造林、护林防火、养绿护绿等活动；（五）文明办理婚丧嫁娶事宜；（六）文明祭奠，节地生态安葬、绿色环保祭祀，不随意焚烧、抛撒祭奠物品。
按项核对政策支持
-/
def check_b4325cb4e769_16 : Rule :=
  ⟨"绿色健康生活，倡导下列行为：", .support, ["节约粮食，文明健康用餐，就餐消费时适量点餐，提倡分餐，使用公筷、公勺", "低碳生活，节约水、电、燃油、天然气等公共资源，主动减少使用一次性用品、一次性塑料制品，自觉抵制过度包装", "绿色出行，提倡乘坐、使用公共交通工具", "自觉参加植树造林、护林防火、养绿护绿等活动", "文明办理婚丧嫁娶事宜", "文明祭奠，节地生态安葬、绿色环保祭祀，不随意焚烧、抛撒祭奠物品"]⟩
theorem rule_b4325cb4e769_16 (i : Nat) (e : Evidence) :
    review check_b4325cb4e769_16 i e = positive check_b4325cb4e769_16.mode ↔
    e.scope check_b4325cb4e769_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4325cb4e769_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b4325cb4e769_16 i e
example : tests check_b4325cb4e769_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十条（节选）　建设项目应当按照下列要求建设海绵城市设施：（一）建筑与小区建设应当按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力；（二）道路、广场和停车场建设应当改变雨水快排、直排方式，做好竖向设计并扩大使用透水铺装，增强对雨水的消纳功能；（三）公园和绿地建设应当采取低影响开发措施，增强城市海绵体功能，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（四）城市排水防涝设施建设应当科学布局雨水调蓄利用设施，实施雨污分流，因地制宜建设并维护行泄通道，提高内涝防治水平；（五）城市坑塘、河湖、湿地等水体整治应当注重保护和恢复水系生态岸线，合理有序开展水系连通，增强水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力；（六）工矿企业和工业厂区应当因地制宜建设雨水收集、净化、蓄存和利用设施。
按项核对办理要求
-/
def check_dc5d019adc77_10 : Rule :=
  ⟨"建设项目应当按照下列要求建设海绵城市设施：", .duty, ["建筑与小区建设应当按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力", "道路、广场和停车场建设应当改变雨水快排、直排方式，做好竖向设计并扩大使用透水铺装，增强对雨水的消纳功能", "公园和绿地建设应当采取低影响开发措施，增强城市海绵体功能，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "城市排水防涝设施建设应当科学布局雨水调蓄利用设施，实施雨污分流，因地制宜建设并维护行泄通道，提高内涝防治水平", "城市坑塘、河湖、湿地等水体整治应当注重保护和恢复水系生态岸线，合理有序开展水系连通，增强水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力", "工矿企业和工业厂区应当因地制宜建设雨水收集、净化、蓄存和利用设施"]⟩
theorem rule_dc5d019adc77_10 (i : Nat) (e : Evidence) :
    review check_dc5d019adc77_10 i e = positive check_dc5d019adc77_10.mode ↔
    e.scope check_dc5d019adc77_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc5d019adc77_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc5d019adc77_10 i e
example : tests check_dc5d019adc77_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十三条（节选）　下列建设项目的海绵城市设计方案应当进行专家论证并出具书面意见：（一）国家、省、市级重点建设项目；（二）对排水流域影响重大的河、湖、渠、公园、绿地或者占用、覆盖坑塘、河湖、湿地的建设项目；（三）汇水范围超过2平方公里的河、湖、渠建设项目，面积超过5公顷的公园、绿地建设项目；（四）在重要地块占地面积超过3公顷的建设项目；（五）其他需要专家论证的建设项目。
按项核对办理要求
-/
def check_dc5d019adc77_13 : Rule :=
  ⟨"下列建设项目的海绵城市设计方案应当进行专家论证并出具书面意见：", .duty, ["国家、省、市级重点建设项目", "对排水流域影响重大的河、湖、渠、公园、绿地或者占用、覆盖坑塘、河湖、湿地的建设项目", "汇水范围超过2平方公里的河、湖、渠建设项目，面积超过5公顷的公园、绿地建设项目", "在重要地块占地面积超过3公顷的建设项目", "其他需要专家论证的建设项目"]⟩
theorem rule_dc5d019adc77_13 (i : Nat) (e : Evidence) :
    review check_dc5d019adc77_13 i e = positive check_dc5d019adc77_13.mode ↔
    e.scope check_dc5d019adc77_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc5d019adc77_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc5d019adc77_13 i e
example : tests check_dc5d019adc77_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
