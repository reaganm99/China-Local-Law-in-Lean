import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第六条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）本市特别重大的事项；（二）涉及人民代表大会法定职权、议事程序作出具体规定的事项；（三）法律规定应当由人民代表大会制定法规的事项；（四）人民代表大会认为应当由自己制定法规的事项；（五）常务委员会认为应当提请人民代表大会制定法规的事项。
按项核对地方立法事项
-/
def check_ff11cf0aafc1_6 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["本市特别重大的事项", "涉及人民代表大会法定职权、议事程序作出具体规定的事项", "法律规定应当由人民代表大会制定法规的事项", "人民代表大会认为应当由自己制定法规的事项", "常务委员会认为应当提请人民代表大会制定法规的事项"]⟩
theorem rule_ff11cf0aafc1_6 (i : Nat) (e : Evidence) :
    review check_ff11cf0aafc1_6 i e = positive check_ff11cf0aafc1_6.mode ↔
    e.scope check_ff11cf0aafc1_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff11cf0aafc1_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff11cf0aafc1_6 i e
example : tests check_ff11cf0aafc1_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第十四条（节选）　倡导下列文明健康、绿色环保的生活方式：（一）文明就餐，适量点餐，不铺张浪费，不酗酒，使用公筷公勺公夹取餐；（二）优先使用节能和可循环利用的产品，减少使用一次性消费用品；（三）节约水、电、气等资源，推行绿色新型能源运用；（四）优先选择步行、骑车或者乘坐公共交通工具出行；（五）热爱学习，崇尚科学，自觉抵制愚昧迷信及其他低俗活动；（六）开展体育锻炼，参与全民健康行动。
按项核对政策支持
-/
def check_0b7f46101442_14 : Rule :=
  ⟨"倡导下列文明健康、绿色环保的生活方式：", .support, ["文明就餐，适量点餐，不铺张浪费，不酗酒，使用公筷公勺公夹取餐", "优先使用节能和可循环利用的产品，减少使用一次性消费用品", "节约水、电、气等资源，推行绿色新型能源运用", "优先选择步行、骑车或者乘坐公共交通工具出行", "热爱学习，崇尚科学，自觉抵制愚昧迷信及其他低俗活动", "开展体育锻炼，参与全民健康行动"]⟩
theorem rule_0b7f46101442_14 (i : Nat) (e : Evidence) :
    review check_0b7f46101442_14 i e = positive check_0b7f46101442_14.mode ↔
    e.scope check_0b7f46101442_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b7f46101442_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b7f46101442_14 i e
example : tests check_0b7f46101442_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第十条（节选）　武山旋鼓舞代表性传承人应当享有下列权利：（一）传授、展示武山旋鼓舞技艺和开展学术研究；（二）享受传承人补助费；（三）开展传承活动有困难的，向文化和旅游行政主管部门申请扶持；（四）对保护传承工作提出意见、建议；（五）按照师承形式或者其他方式选择培养后继人才。
按项核对权利行使
-/
def check_d69c52f8a0f0_10 : Rule :=
  ⟨"武山旋鼓舞代表性传承人应当享有下列权利：", .right, ["传授、展示武山旋鼓舞技艺和开展学术研究", "享受传承人补助费", "开展传承活动有困难的，向文化和旅游行政主管部门申请扶持", "对保护传承工作提出意见、建议", "按照师承形式或者其他方式选择培养后继人才"]⟩
theorem rule_d69c52f8a0f0_10 (i : Nat) (e : Evidence) :
    review check_d69c52f8a0f0_10 i e = positive check_d69c52f8a0f0_10.mode ↔
    e.scope check_d69c52f8a0f0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d69c52f8a0f0_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d69c52f8a0f0_10 i e
example : tests check_d69c52f8a0f0_10 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第十四条（节选）　新建、改建、扩建建设项目应当按照下列要求建设海绵城市设施：（一）房屋建筑按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力；（二）人行道路、广场、停车场和运动场改变雨水快排、直排方式，增强对雨水的消纳功能；（三）公园和绿地采取雨水花园、下沉式绿地、小微湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间；（四）建设雨水源头控制设施和利用设施，削减雨水径流和面源污染；（五）城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力；（六）公共服务设施减少硬质铺装面积，使用透水铺装，根据需要配套建设雨水收集利用设施；（七）工矿厂区因地制宜建设雨水收集、净化、蓄存和利用设施。
按项核对办理要求
-/
def check_3391d8373615_14 : Rule :=
  ⟨"新建、改建、扩建建设项目应当按照下列要求建设海绵城市设施：", .duty, ["房屋建筑按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力", "人行道路、广场、停车场和运动场改变雨水快排、直排方式，增强对雨水的消纳功能", "公园和绿地采取雨水花园、下沉式绿地、小微湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间", "建设雨水源头控制设施和利用设施，削减雨水径流和面源污染", "城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力", "公共服务设施减少硬质铺装面积，使用透水铺装，根据需要配套建设雨水收集利用设施", "工矿厂区因地制宜建设雨水收集、净化、蓄存和利用设施"]⟩
theorem rule_3391d8373615_14 (i : Nat) (e : Evidence) :
    review check_3391d8373615_14 i e = positive check_3391d8373615_14.mode ↔
    e.scope check_3391d8373615_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3391d8373615_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3391d8373615_14 i e
example : tests check_3391d8373615_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
