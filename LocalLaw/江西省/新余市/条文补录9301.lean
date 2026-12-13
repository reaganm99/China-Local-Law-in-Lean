import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第三条（节选）　准保护区的范围，包括下列区域：(一)除饮用水源一级保护区、二级保护区外的仙女湖水域、岛屿及沿湖岸向外延伸1000米或至山脊线的陆地；(二)袁河入湖河口上溯至分宜县与宜春交界处的河道及河岸两侧500米或至山脊线的陆地；(三)除袁河外的其他入湖河口上溯3000米(本市行政区域内)的河道、支流、溪流及其两侧500米或至山脊线的陆地。
按项核对列明范围
-/
def check_2b5c4e9dd3b9_3 : Rule :=
  ⟨"准保护区的范围，包括下列区域：", .includeItem, ["除饮用水源一级保护区、二级保护区外的仙女湖水域、岛屿及沿湖岸向外延伸1000米或至山脊线的陆地", "袁河入湖河口上溯至分宜县与宜春交界处的河道及河岸两侧500米或至山脊线的陆地", "除袁河外的其他入湖河口上溯3000米(本市行政区域内)的河道、支流、溪流及其两侧500米或至山脊线的陆地"]⟩
theorem rule_2b5c4e9dd3b9_3 (i : Nat) (e : Evidence) :
    review check_2b5c4e9dd3b9_3 i e = positive check_2b5c4e9dd3b9_3.mode ↔
    e.scope check_2b5c4e9dd3b9_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b5c4e9dd3b9_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2b5c4e9dd3b9_3 i e
example : tests check_2b5c4e9dd3b9_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第十一条（节选）　农村村民住房建设应当按下列程序办理审批手续：（一）住房建设申请人向所在村民小组提交书面申请，村民小组收到申请后，提交村民小组会议讨论并公示，公示无异议或者异议不成立的，交村民委员会或者村集体经济组织办理审查，没有分设村民小组或已统一由村民委员会或者村集体经济组织办理的，可直接向村民委员会或者村集体经济组织申请，经村民代表会议讨论通过并在本集体经济组织范围内公示；（二）审查通过的，由村民委员会或者村集体经济组织出具书面意见，报送乡（镇）人民政府审批；（三）乡（镇）人民政府收到住房建设申请相关材料后，应当组织现场审查。
按项核对办理要求
-/
def check_62e80ebdc2cd_11 : Rule :=
  ⟨"农村村民住房建设应当按下列程序办理审批手续：", .duty, ["住房建设申请人向所在村民小组提交书面申请，村民小组收到申请后，提交村民小组会议讨论并公示，公示无异议或者异议不成立的，交村民委员会或者村集体经济组织办理审查，没有分设村民小组或已统一由村民委员会或者村集体经济组织办理的，可直接向村民委员会或者村集体经济组织申请，经村民代表会议讨论通过并在本集体经济组织范围内公示", "审查通过的，由村民委员会或者村集体经济组织出具书面意见，报送乡（镇）人民政府审批", "乡（镇）人民政府收到住房建设申请相关材料后，应当组织现场审查"]⟩
theorem rule_62e80ebdc2cd_11 (i : Nat) (e : Evidence) :
    review check_62e80ebdc2cd_11 i e = positive check_62e80ebdc2cd_11.mode ↔
    e.scope check_62e80ebdc2cd_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_62e80ebdc2cd_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_62e80ebdc2cd_11 i e
set_option maxRecDepth 2048 in
example : tests check_62e80ebdc2cd_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十六条（节选）　倡导下列文明行为：（一）邻里之间和谐相处、互敬互助，友善处理矛盾纠纷；（二）节约水、电、气等公共资源；（三）减少或者不使用一次性塑料制品，节约使用办公用品；（四）优先选择步行、骑行、乘坐公共交通工具等出行方式；（五）珍惜粮食，践行“光盘行动”，使用公筷公勺；（六）文明节俭操办婚丧嫁娶、喜庆祭祀等事宜，不搞封建迷信活动，不使用礼炮车；（七）乘坐公共交通工具时，主动为老弱病残孕及怀抱婴儿等需要帮助的乘客让座；（八）其他倡导的文明行为。
按项核对政策支持
-/
def check_67b52c40a270_16 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["邻里之间和谐相处、互敬互助，友善处理矛盾纠纷", "节约水、电、气等公共资源", "减少或者不使用一次性塑料制品，节约使用办公用品", "优先选择步行、骑行、乘坐公共交通工具等出行方式", "珍惜粮食，践行“光盘行动”，使用公筷公勺", "文明节俭操办婚丧嫁娶、喜庆祭祀等事宜，不搞封建迷信活动，不使用礼炮车", "乘坐公共交通工具时，主动为老弱病残孕及怀抱婴儿等需要帮助的乘客让座", "其他倡导的文明行为"]⟩
theorem rule_67b52c40a270_16 (i : Nat) (e : Evidence) :
    review check_67b52c40a270_16 i e = positive check_67b52c40a270_16.mode ↔
    e.scope check_67b52c40a270_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67b52c40a270_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67b52c40a270_16 i e
example : tests check_67b52c40a270_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
