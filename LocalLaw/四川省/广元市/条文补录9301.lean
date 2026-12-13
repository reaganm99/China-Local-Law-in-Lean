import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第二十八条（节选）　建设工程施工现场以及城市道路施工、管道维修、沟渠清疏、打围作业、装卸物品的，应当保持施工场地和周围环境整洁并遵守下列规定：（一）施工中应当采取降尘降噪等有效措施防治扬尘和噪声污染；（二）施工产生的建筑垃圾等固体废物应当及时清运，并按照环境卫生主管部门的规定进行利用或者处置；（三）施工废水、泥浆不得流出场外，浸漫路面、堵塞管道；（四）施工造成城市道路、广场等公共场所路面、地面破损的，应当按照不低于原有路面、地面质量标准进行修复，修复工程完工后应当通过相关主管部门验收。
按项核对办理要求
-/
def check_76ff025e8a28_28 : Rule :=
  ⟨"建设工程施工现场以及城市道路施工、管道维修、沟渠清疏、打围作业、装卸物品的，应当保持施工场地和周围环境整洁并遵守下列规定：", .duty, ["施工中应当采取降尘降噪等有效措施防治扬尘和噪声污染", "施工产生的建筑垃圾等固体废物应当及时清运，并按照环境卫生主管部门的规定进行利用或者处置", "施工废水、泥浆不得流出场外，浸漫路面、堵塞管道", "施工造成城市道路、广场等公共场所路面、地面破损的，应当按照不低于原有路面、地面质量标准进行修复，修复工程完工后应当通过相关主管部门验收"]⟩
theorem rule_76ff025e8a28_28 (i : Nat) (e : Evidence) :
    review check_76ff025e8a28_28 i e = positive check_76ff025e8a28_28.mode ↔
    e.scope check_76ff025e8a28_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76ff025e8a28_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_76ff025e8a28_28 i e
example : tests check_76ff025e8a28_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第十条（节选）　鼓励下列文明行为：（一）参加无偿献血等活动；（二）参与扶贫济困、扶老救孤、助残助学、赈灾救助等公益活动；（三）参加文明创建、生态环保和社会治理等志愿服务活动；（四）其他鼓励的文明行为。
按项核对政策支持
-/
def check_b4f5e94db980_10 : Rule :=
  ⟨"鼓励下列文明行为：", .support, ["参加无偿献血等活动", "参与扶贫济困、扶老救孤、助残助学、赈灾救助等公益活动", "参加文明创建、生态环保和社会治理等志愿服务活动", "其他鼓励的文明行为"]⟩
theorem rule_b4f5e94db980_10 (i : Nat) (e : Evidence) :
    review check_b4f5e94db980_10 i e = positive check_b4f5e94db980_10.mode ↔
    e.scope check_b4f5e94db980_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4f5e94db980_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b4f5e94db980_10 i e
example : tests check_b4f5e94db980_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第十一条（节选）　倡导下列文明行为：（一）优先选择步行、骑行或者乘坐公共交通工具等绿色出行方式；（二）优先使用可循环利用产品，减少使用一次性产品；（三）节约使用水、电、气等资源；（四）参与全民阅读、全民健身活动；（五）推行分餐制，使用公勺公筷，杜绝餐饮浪费；（六）餐饮服务人员工作期间佩戴口罩；（七）其他倡导的文明行为。
按项核对政策支持
-/
def check_b4f5e94db980_11 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["优先选择步行、骑行或者乘坐公共交通工具等绿色出行方式", "优先使用可循环利用产品，减少使用一次性产品", "节约使用水、电、气等资源", "参与全民阅读、全民健身活动", "推行分餐制，使用公勺公筷，杜绝餐饮浪费", "餐饮服务人员工作期间佩戴口罩", "其他倡导的文明行为"]⟩
theorem rule_b4f5e94db980_11 (i : Nat) (e : Evidence) :
    review check_b4f5e94db980_11 i e = positive check_b4f5e94db980_11.mode ↔
    e.scope check_b4f5e94db980_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4f5e94db980_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b4f5e94db980_11 i e
example : tests check_b4f5e94db980_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
