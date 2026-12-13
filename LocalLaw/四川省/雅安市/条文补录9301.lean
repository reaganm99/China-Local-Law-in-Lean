import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第九条（节选）　市、县（区）人民政府及其有关主管部门、单位应当科学规划、合理布局、建设完善或者开放下列设施设备：（一）人行横道、过街天桥、绿化照明和充电桩等市政设施；（二）公共座椅、盲道、坡道、无障碍卫生间、母婴室和遮阳避雨场所等公益设施；（三）公共厕所、垃圾分类投放以及处置和污水收集处理等环卫设施；（四）通村通社路、便民路等农村道路设施；（五）科技馆、图书馆、文化馆（站）、体育场馆、老年人（妇女儿童）活动中心、乡镇（街道）和村（社区）基层综合性文化服务中心、农家（职工）书屋、公共阅报栏（屏）等公共文化设施；（六）广告栏、宣传栏和文明标识牌等宣传设施；（七）其他与促进文明行为有关的设施。
按项核对办理要求
-/
def check_b9cd9e1204d7_9 : Rule :=
  ⟨"市、县（区）人民政府及其有关主管部门、单位应当科学规划、合理布局、建设完善或者开放下列设施设备：", .duty, ["人行横道、过街天桥、绿化照明和充电桩等市政设施", "公共座椅、盲道、坡道、无障碍卫生间、母婴室和遮阳避雨场所等公益设施", "公共厕所、垃圾分类投放以及处置和污水收集处理等环卫设施", "通村通社路、便民路等农村道路设施", "科技馆、图书馆、文化馆（站）、体育场馆、老年人（妇女儿童）活动中心、乡镇（街道）和村（社区）基层综合性文化服务中心、农家（职工）书屋、公共阅报栏（屏）等公共文化设施", "广告栏、宣传栏和文明标识牌等宣传设施", "其他与促进文明行为有关的设施"]⟩
theorem rule_b9cd9e1204d7_9 (i : Nat) (e : Evidence) :
    review check_b9cd9e1204d7_9 i e = positive check_b9cd9e1204d7_9.mode ↔
    e.scope check_b9cd9e1204d7_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9cd9e1204d7_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b9cd9e1204d7_9 i e
example : tests check_b9cd9e1204d7_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第二十七条（节选）　倡导下列行为：（一）践行节约适度、绿色低碳、文明健康的生产生活和消费方式；（二）保持社交距离，在公共场所咳嗽、打喷嚏时遮掩口鼻，科学佩戴口罩；（三）文明节俭操办婚丧嫁娶和祭祀以及节庆等事宜；（四）乘坐公共交通工具有序上下，不进食，控制电子设备音量，主动为有需求的乘客让座；（五）上下楼梯靠右通行，乘坐电梯先出后进；（六）驾乘电动自行车佩戴头盔。
按项核对政策支持
-/
def check_b9cd9e1204d7_27 : Rule :=
  ⟨"倡导下列行为：", .support, ["践行节约适度、绿色低碳、文明健康的生产生活和消费方式", "保持社交距离，在公共场所咳嗽、打喷嚏时遮掩口鼻，科学佩戴口罩", "文明节俭操办婚丧嫁娶和祭祀以及节庆等事宜", "乘坐公共交通工具有序上下，不进食，控制电子设备音量，主动为有需求的乘客让座", "上下楼梯靠右通行，乘坐电梯先出后进", "驾乘电动自行车佩戴头盔"]⟩
theorem rule_b9cd9e1204d7_27 (i : Nat) (e : Evidence) :
    review check_b9cd9e1204d7_27 i e = positive check_b9cd9e1204d7_27.mode ↔
    e.scope check_b9cd9e1204d7_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9cd9e1204d7_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b9cd9e1204d7_27 i e
example : tests check_b9cd9e1204d7_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十三条（节选）　在新村聚居点内，利用公共设施、公共场地开展以下活动，应当经自主管理委员会同意，按照有关规定需要报请有关行政主管部门批准的，还应当报请该行政主管部门批准：（一）自办群体性宴席；（二）开展商品展销、商业演出等经营活动；（三）其他群体性活动。
按项核对办理要求
-/
def check_4242d7f52e37_23 : Rule :=
  ⟨"在新村聚居点内，利用公共设施、公共场地开展以下活动，应当经自主管理委员会同意，按照有关规定需要报请有关行政主管部门批准的，还应当报请该行政主管部门批准：", .duty, ["自办群体性宴席", "开展商品展销、商业演出等经营活动", "其他群体性活动"]⟩
theorem rule_4242d7f52e37_23 (i : Nat) (e : Evidence) :
    review check_4242d7f52e37_23 i e = positive check_4242d7f52e37_23.mode ↔
    e.scope check_4242d7f52e37_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4242d7f52e37_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4242d7f52e37_23 i e
example : tests check_4242d7f52e37_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
