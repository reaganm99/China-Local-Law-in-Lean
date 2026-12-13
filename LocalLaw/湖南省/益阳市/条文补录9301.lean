import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第十六条（节选）　市政公用设施、城市道路、地下管线等工程的施工及其维护维修除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求：（一）实施路面挖掘、破碎、铣刨等作业时，采取喷淋、洒水等防尘措施；（二）道路或者绿地内各类管线敷设工程完工后，四十八小时内恢复原貌；（三）清扫施工现场和路面基层养护期间采取覆盖、喷淋、洒水等防尘措施，施工泥浆不得排入市政管道。
按项核对办理要求
-/
def check_729396205fcc_16 : Rule :=
  ⟨"市政公用设施、城市道路、地下管线等工程的施工及其维护维修除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求：", .duty, ["实施路面挖掘、破碎、铣刨等作业时，采取喷淋、洒水等防尘措施", "道路或者绿地内各类管线敷设工程完工后，四十八小时内恢复原貌", "清扫施工现场和路面基层养护期间采取覆盖、喷淋、洒水等防尘措施，施工泥浆不得排入市政管道"]⟩
theorem rule_729396205fcc_16 (i : Nat) (e : Evidence) :
    review check_729396205fcc_16 i e = positive check_729396205fcc_16.mode ↔
    e.scope check_729396205fcc_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_729396205fcc_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_729396205fcc_16 i e
example : tests check_729396205fcc_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第十六条（节选）　市、县(市、区)人民政府及有关部门应当科学规划、合理布局，建设完善下列设施：（一）人行横道、机动车泊位、公共厕所、垃圾分类投放点以及垃圾分类处置设施、电动车充电桩等市政设施；（二）盲道、坡道、电梯、扶手等无障碍设施；（三）户外宣传栏（牌）、公益景观小品等宣传设施；（四）公共图书馆、博物馆、文化馆、体育场馆、健身活动场所等公共文化体育设施；（五）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_9c19719dea49_16 : Rule :=
  ⟨"市、县(市、区)人民政府及有关部门应当科学规划、合理布局，建设完善下列设施：", .duty, ["人行横道、机动车泊位、公共厕所、垃圾分类投放点以及垃圾分类处置设施、电动车充电桩等市政设施", "盲道、坡道、电梯、扶手等无障碍设施", "户外宣传栏（牌）、公益景观小品等宣传设施", "公共图书馆、博物馆、文化馆、体育场馆、健身活动场所等公共文化体育设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_9c19719dea49_16 (i : Nat) (e : Evidence) :
    review check_9c19719dea49_16 i e = positive check_9c19719dea49_16.mode ↔
    e.scope check_9c19719dea49_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c19719dea49_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c19719dea49_16 i e
example : tests check_9c19719dea49_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第二十八条（节选）　市、县（市、区）人民政府可以通过资金奖补等方式对下列对象给予激励：（一）粪污零排放的畜禽养殖场、养殖小区、养殖专业户；（二）采取制取沼气、制造有机肥等方法，对养殖废弃物进行综合利用的畜禽养殖场、养殖小区、养殖专业户；（三）从事畜禽养殖污染防治社会化服务的第三方；（四）开发推广畜禽、水产养殖污染防治新技术和新工艺的单位和个人。
按项核对可选方式
-/
def check_dde632f7bb66_28 : Rule :=
  ⟨"市、县（市、区）人民政府可以通过资金奖补等方式对下列对象给予激励：", .option, ["粪污零排放的畜禽养殖场、养殖小区、养殖专业户", "采取制取沼气、制造有机肥等方法，对养殖废弃物进行综合利用的畜禽养殖场、养殖小区、养殖专业户", "从事畜禽养殖污染防治社会化服务的第三方", "开发推广畜禽、水产养殖污染防治新技术和新工艺的单位和个人"]⟩
theorem rule_dde632f7bb66_28 (i : Nat) (e : Evidence) :
    review check_dde632f7bb66_28 i e = positive check_dde632f7bb66_28.mode ↔
    e.scope check_dde632f7bb66_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dde632f7bb66_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dde632f7bb66_28 i e
example : tests check_dde632f7bb66_28 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
