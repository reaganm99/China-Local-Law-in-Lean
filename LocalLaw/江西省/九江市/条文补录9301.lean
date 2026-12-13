import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十六条（节选）　市、县（市、区）人民政府应当结合城市居住区所处区位、用地及公共交通条件等因素，按照下列规定配置机动车和非机动车停车场（库）：（一）地上停车位优先设置多层停车库或者机械式停车设施；（二）机动车停车场（库）内设有无障碍机动车位，并设置必要的老年人、残疾人专用车位和辅助工具用位；（三）非机动车停车场（库）设置在方便居民使用的位置；（四）新建居住区配建的机动车停车位具备充电基础设施安装条件，并根据实际需要建设充电设施。
按项核对办理要求
-/
def check_dc5044daa8a9_16 : Rule :=
  ⟨"市、县（市、区）人民政府应当结合城市居住区所处区位、用地及公共交通条件等因素，按照下列规定配置机动车和非机动车停车场（库）：", .duty, ["地上停车位优先设置多层停车库或者机械式停车设施", "机动车停车场（库）内设有无障碍机动车位，并设置必要的老年人、残疾人专用车位和辅助工具用位", "非机动车停车场（库）设置在方便居民使用的位置", "新建居住区配建的机动车停车位具备充电基础设施安装条件，并根据实际需要建设充电设施"]⟩
theorem rule_dc5044daa8a9_16 (i : Nat) (e : Evidence) :
    review check_dc5044daa8a9_16 i e = positive check_dc5044daa8a9_16.mode ↔
    e.scope check_dc5044daa8a9_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc5044daa8a9_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc5044daa8a9_16 i e
example : tests check_dc5044daa8a9_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十三条（节选）　倡导文明经营，遵守下列行为规范：（一）遵守商业规则；（二）提高服务质量；（三）商业宣传用语真实恰当；（四）招揽顾客不媚俗恶搞。
按项核对政策支持
-/
def check_d3719e2a9378_13 : Rule :=
  ⟨"倡导文明经营，遵守下列行为规范：", .support, ["遵守商业规则", "提高服务质量", "商业宣传用语真实恰当", "招揽顾客不媚俗恶搞"]⟩
theorem rule_d3719e2a9378_13 (i : Nat) (e : Evidence) :
    review check_d3719e2a9378_13 i e = positive check_d3719e2a9378_13.mode ↔
    e.scope check_d3719e2a9378_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3719e2a9378_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3719e2a9378_13 i e
example : tests check_d3719e2a9378_13 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十四条（节选）　倡导维护社区文明，遵守下列行为规范：（一）遵守市民公约、管理规约，做文明市民、文明业主；（二）不占用公共空间，不在建筑物的阳台外、窗外、屋顶、平台等空间违规悬挂、堆放物品；（三）有序停放车辆，不占用、堵塞他人车位（库）、储藏室，在指定位置为电动车充电；（四）驾驶车辆不在小区内长时间鸣笛；（五）晾晒物品、清洁卫生时，不影响他人；（六）饲养宠物采取必要的安全、卫生措施，不影响他人。
按项核对政策支持
-/
def check_d3719e2a9378_14 : Rule :=
  ⟨"倡导维护社区文明，遵守下列行为规范：", .support, ["遵守市民公约、管理规约，做文明市民、文明业主", "不占用公共空间，不在建筑物的阳台外、窗外、屋顶、平台等空间违规悬挂、堆放物品", "有序停放车辆，不占用、堵塞他人车位（库）、储藏室，在指定位置为电动车充电", "驾驶车辆不在小区内长时间鸣笛", "晾晒物品、清洁卫生时，不影响他人", "饲养宠物采取必要的安全、卫生措施，不影响他人"]⟩
theorem rule_d3719e2a9378_14 (i : Nat) (e : Evidence) :
    review check_d3719e2a9378_14 i e = positive check_d3719e2a9378_14.mode ↔
    e.scope check_d3719e2a9378_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3719e2a9378_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3719e2a9378_14 i e
example : tests check_d3719e2a9378_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十五条（节选）　倡导维护乡村文明，遵守下列行为规范：（一）遵守村规民约；（二）保持房前屋后整洁卫生，圈养家禽家畜，及时清理畜禽粪便，做好污水处理；（三）不在公路上打场晒粮、堆放建筑材料等物品影响通行。
按项核对政策支持
-/
def check_d3719e2a9378_15 : Rule :=
  ⟨"倡导维护乡村文明，遵守下列行为规范：", .support, ["遵守村规民约", "保持房前屋后整洁卫生，圈养家禽家畜，及时清理畜禽粪便，做好污水处理", "不在公路上打场晒粮、堆放建筑材料等物品影响通行"]⟩
theorem rule_d3719e2a9378_15 (i : Nat) (e : Evidence) :
    review check_d3719e2a9378_15 i e = positive check_d3719e2a9378_15.mode ↔
    e.scope check_d3719e2a9378_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3719e2a9378_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3719e2a9378_15 i e
example : tests check_d3719e2a9378_15 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十六条（节选）　倡导注重家庭、家教、家风，遵守下列行为规范：（一）孝敬父母，尊敬长辈；（二）夫妻和睦，勤劳节俭，培育和传承良好家风；（三）关爱未成年人健康成长，教育其养成文明行为习惯；（四）邻里之间互谦互让，守望相助，和谐友善相处。
按项核对政策支持
-/
def check_d3719e2a9378_16 : Rule :=
  ⟨"倡导注重家庭、家教、家风，遵守下列行为规范：", .support, ["孝敬父母，尊敬长辈", "夫妻和睦，勤劳节俭，培育和传承良好家风", "关爱未成年人健康成长，教育其养成文明行为习惯", "邻里之间互谦互让，守望相助，和谐友善相处"]⟩
theorem rule_d3719e2a9378_16 (i : Nat) (e : Evidence) :
    review check_d3719e2a9378_16 i e = positive check_d3719e2a9378_16.mode ↔
    e.scope check_d3719e2a9378_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3719e2a9378_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3719e2a9378_16 i e
example : tests check_d3719e2a9378_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第六条（节选）　在本市立法权限内，下列事项由市人民代表大会制定地方性法规：（一）法律规定应当由设区的市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会及其常务委员会立法程序的事项；（三）其他需要提请市人民代表大会制定地方性法规的特别重大事项。
按项核对地方立法事项
-/
def check_ea03e2b1a720_6 : Rule :=
  ⟨"在本市立法权限内，下列事项由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由设区的市人民代表大会制定地方性法规的事项", "涉及市人民代表大会及其常务委员会立法程序的事项", "其他需要提请市人民代表大会制定地方性法规的特别重大事项"]⟩
theorem rule_ea03e2b1a720_6 (i : Nat) (e : Evidence) :
    review check_ea03e2b1a720_6 i e = positive check_ea03e2b1a720_6.mode ↔
    e.scope check_ea03e2b1a720_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ea03e2b1a720_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ea03e2b1a720_6 i e
example : tests check_ea03e2b1a720_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
