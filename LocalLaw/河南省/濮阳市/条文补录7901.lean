import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第八条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）在公共场所着装整洁得体，不赤膊裸背；（二）语言文明，不大声喧哗，不粗言秽语；（三）等候服务依次排队，有序礼让，遵守公共场所设置的引导标识；（四）开展健身、娱乐、宣传、销售、庆典、祭祀等活动时，应当合理使用场地及设施设备，符合环境噪声管理有关规定，避免噪声扰民；（五）观看体育比赛、文艺演出时，应当尊重运动员、裁判员、演职员和其他观众，有序进出场地，文明喝彩助威，服从现场管理；（六）在图书馆、纪念馆、博物馆、影剧院等场馆内应当遵守秩序，不干扰他人；（七）在公共场所和公共交通工具内使用手机及其他电子设备时，应当控制音量，避免影响他人；（八）不在公共区域内擅自设置地桩、地锁或者其他障碍物阻碍机动车停放和通行；（九）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_1c24497c05ff_8 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定：", .joint, "在公共场所着装整洁得体，不赤膊裸背", "语言文明，不大声喧哗，不粗言秽语", ["等候服务依次排队，有序礼让，遵守公共场所设置的引导标识",
   "开展健身、娱乐、宣传、销售、庆典、祭祀等活动时，应当合理使用场地及设施设备，符合环境噪声管理有关规定，避免噪声扰民",
   "观看体育比赛、文艺演出时，应当尊重运动员、裁判员、演职员和其他观众，有序进出场地，文明喝彩助威，服从现场管理",
   "在图书馆、纪念馆、博物馆、影剧院等场馆内应当遵守秩序，不干扰他人",
   "在公共场所和公共交通工具内使用手机及其他电子设备时，应当控制音量，避免影响他人",
   "不在公共区域内擅自设置地桩、地锁或者其他障碍物阻碍机动车停放和通行",
   "法律、法规的其他规定"]⟩
theorem rule_1c24497c05ff_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1c24497c05ff_8 s xs = hit check_1c24497c05ff_8.mode ↔
      s = .yes ∧ xs.length = count check_1c24497c05ff_8 ∧ witness check_1c24497c05ff_8.mode ∈ xs :=
  hit_iff check_1c24497c05ff_8 s xs
example : tests check_1c24497c05ff_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第十二条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统，尊重英雄烈士和历史文化名人；（二）爱护文物古迹；（三）爱护景区景点公共设施，维护景区环境；（四）遵守景区景点秩序，服从管理；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_1c24497c05ff_12 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地风俗习惯、文化传统，尊重英雄烈士和历史文化名人", "爱护文物古迹", ["爱护景区景点公共设施，维护景区环境",
   "遵守景区景点秩序，服从管理",
   "法律、法规的其他规定"]⟩
theorem rule_1c24497c05ff_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1c24497c05ff_12 s xs = hit check_1c24497c05ff_12.mode ↔
      s = .yes ∧ xs.length = count check_1c24497c05ff_12 ∧ witness check_1c24497c05ff_12.mode ∈ xs :=
  hit_iff check_1c24497c05ff_12 s xs
example : tests check_1c24497c05ff_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第十五条（节选）　公民在城市管理区域内饲养犬只应当自觉遵守下列规定：（一）不在居民生活区饲养烈性犬、大型犬等列入禁养名录的犬只；（二）不携带除警犬、导盲犬等特殊犬之外的犬只进入学校、博物馆、商场、宾馆、饭店等公共场所或者乘坐公共交通工具；（三）携带犬只出户应当采取束犬链（绳）牵引等安全措施；（四）避免犬只噪音扰民；（五）即时清除犬粪。
逐项履行和适用性核对
-/
def check_1c24497c05ff_15 : Rule :=
  ⟨"公民在城市管理区域内饲养犬只应当自觉遵守下列规定：", .joint, "不在居民生活区饲养烈性犬、大型犬等列入禁养名录的犬只", "不携带除警犬、导盲犬等特殊犬之外的犬只进入学校、博物馆、商场、宾馆、饭店等公共场所或者乘坐公共交通工具", ["携带犬只出户应当采取束犬链（绳）牵引等安全措施",
   "避免犬只噪音扰民",
   "即时清除犬粪"]⟩
theorem rule_1c24497c05ff_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1c24497c05ff_15 s xs = hit check_1c24497c05ff_15.mode ↔
      s = .yes ∧ xs.length = count check_1c24497c05ff_15 ∧ witness check_1c24497c05ff_15.mode ∈ xs :=
  hit_iff check_1c24497c05ff_15 s xs
example : tests check_1c24497c05ff_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
