import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第十八条（节选）　倡导下列文明健康、绿色环保的生活方式：（一）节约使用水、电、气等资源；（二）减少使用塑料袋、一次性餐饮器具等用品；（三）优先选择步行、骑车或者乘坐公共交通工具出行；（四）移风易俗，文明节俭操办婚丧祭贺等事宜。
按项核对政策支持
-/
def check_a05c95beddff_18 : Rule :=
  ⟨"倡导下列文明健康、绿色环保的生活方式：", .support, ["节约使用水、电、气等资源", "减少使用塑料袋、一次性餐饮器具等用品", "优先选择步行、骑车或者乘坐公共交通工具出行", "移风易俗，文明节俭操办婚丧祭贺等事宜"]⟩
theorem rule_a05c95beddff_18 (i : Nat) (e : Evidence) :
    review check_a05c95beddff_18 i e = positive check_a05c95beddff_18.mode ↔
    e.scope check_a05c95beddff_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a05c95beddff_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a05c95beddff_18 i e
example : tests check_a05c95beddff_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当采取下列措施，推动非物质文化遗产与旅游融合发展：（一）支持非物质文化遗产融入旅游景区、度假区、休闲街区、乡村旅游重点村镇、红色旅游景区等旅游空间；（二）支持在重点文化旅游项目、乡村振兴项目、文化产业园、餐饮、住宿场所等建设非物质文化遗产展示、体验新业态；（三）支持利用非物质文化遗产传承体验设施，培育旅游体验基地；（四）鼓励开发具有非物质文化遗产特色的主题旅游线路、研学旅游产品和文创产品。
按项核对办理要求
-/
def check_32ac79206290_18 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当采取下列措施，推动非物质文化遗产与旅游融合发展：", .duty, ["支持非物质文化遗产融入旅游景区、度假区、休闲街区、乡村旅游重点村镇、红色旅游景区等旅游空间", "支持在重点文化旅游项目、乡村振兴项目、文化产业园、餐饮、住宿场所等建设非物质文化遗产展示、体验新业态", "支持利用非物质文化遗产传承体验设施，培育旅游体验基地", "鼓励开发具有非物质文化遗产特色的主题旅游线路、研学旅游产品和文创产品"]⟩
theorem rule_32ac79206290_18 (i : Nat) (e : Evidence) :
    review check_32ac79206290_18 i e = positive check_32ac79206290_18.mode ↔
    e.scope check_32ac79206290_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32ac79206290_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32ac79206290_18 i e
example : tests check_32ac79206290_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
