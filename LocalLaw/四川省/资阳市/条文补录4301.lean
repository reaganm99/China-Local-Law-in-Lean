import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第四十七条（节选）　因国家组织重大活动的需要，市人民政府可以决定在部分区域采取下列应急措施：（一）对涉及大气污染物排放工序的企业采取停产或者限产措施；（二）限制部分机动车行驶、限制部分非道路移动机械使用、停止部分建设工序施工等临时管控措施；（三）国家、省人民政府规定的其他应急措施。
逐项权限核对
-/
def check_575e05332953_47 : Rule := ⟨.option, "因国家组织重大活动的需要，市人民政府可以决定在部分区域采取下列应急措施：", ["对涉及大气污染物排放工序的企业采取停产或者限产措施", "限制部分机动车行驶、限制部分非道路移动机械使用、停止部分建设工序施工等临时管控措施", "国家、省人民政府规定的其他应急措施"]⟩
theorem rule_575e05332953_47 (e : Evidence) (k : Nat) (s : String) (h : check_575e05332953_47.items[k]? = some s) :
    (review check_575e05332953_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_575e05332953_47 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_575e05332953_47 e k s h, applicable check_575e05332953_47 e k s h⟩
example : probes check_575e05332953_47 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十条（节选）　公民应当践行文明礼仪、维护公共秩序，遵守下列行为规范：（一）衣着得体、语言文明，不大声喧哗、不争吵谩骂；（二）等候服务依次排队，不插队、不拥挤；（三）乘坐公共交通工具，有序上下，主动为老、弱、病、残、孕等需要帮助的人让座，不干扰驾驶员安全驾驶；（四）不损坏市政设施、公益广告，不践踏草坪，不攀折花木；（五）在图书馆、实体书店、电影院等场馆内保持安静；（六）观看演出、赛事、展览及参加其他群众性活动时服从现场管理；（七）开展广场健身、露天演唱等活动时，合理选择时间、场地，控制音量，不干扰他人正常生活；（八）携犬出户束绳牵引，主动避让行人，及时清理排泄物，不携犬进入禁止进入的场所；（九）其他应当遵守的公共秩序文明行为规范。
逐项履行核对
-/
def check_8467c397cbfe_10 : Rule := ⟨.duty, "公民应当践行文明礼仪、维护公共秩序，遵守下列行为规范：", ["衣着得体、语言文明，不大声喧哗、不争吵谩骂", "等候服务依次排队，不插队、不拥挤", "乘坐公共交通工具，有序上下，主动为老、弱、病、残、孕等需要帮助的人让座，不干扰驾驶员安全驾驶", "不损坏市政设施、公益广告，不践踏草坪，不攀折花木", "在图书馆、实体书店、电影院等场馆内保持安静", "观看演出、赛事、展览及参加其他群众性活动时服从现场管理", "开展广场健身、露天演唱等活动时，合理选择时间、场地，控制音量，不干扰他人正常生活", "携犬出户束绳牵引，主动避让行人，及时清理排泄物，不携犬进入禁止进入的场所", "其他应当遵守的公共秩序文明行为规范"]⟩
theorem rule_8467c397cbfe_10 (e : Evidence) (k : Nat) (s : String) (h : check_8467c397cbfe_10.items[k]? = some s) :
    (review check_8467c397cbfe_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8467c397cbfe_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8467c397cbfe_10 e k s h, applicable check_8467c397cbfe_10 e k s h⟩
example : probes check_8467c397cbfe_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十二条（节选）　公民应当文明出行，遵守下列行为规范：（一）行人不闯红灯，不跨越交通隔离设施；（二）驾驶非机动车不闯红灯、不逆行，不违反规定在机动车道行驶；（三）驾驶机动车经过人行横道应当礼让行人，低速通过积水路段，主动避让执行紧急任务的警车、消防车、救护车、工程救险车等特种车辆和校车；（四）驾乘人员不向车窗外抛物、吐痰；（五）机动车、非机动车应当规范有序停放在停车泊位内；（六）其他应当遵守的交通文明行为规范。
逐项履行核对
-/
def check_8467c397cbfe_12 : Rule := ⟨.duty, "公民应当文明出行，遵守下列行为规范：", ["行人不闯红灯，不跨越交通隔离设施", "驾驶非机动车不闯红灯、不逆行，不违反规定在机动车道行驶", "驾驶机动车经过人行横道应当礼让行人，低速通过积水路段，主动避让执行紧急任务的警车、消防车、救护车、工程救险车等特种车辆和校车", "驾乘人员不向车窗外抛物、吐痰", "机动车、非机动车应当规范有序停放在停车泊位内", "其他应当遵守的交通文明行为规范"]⟩
theorem rule_8467c397cbfe_12 (e : Evidence) (k : Nat) (s : String) (h : check_8467c397cbfe_12.items[k]? = some s) :
    (review check_8467c397cbfe_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8467c397cbfe_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8467c397cbfe_12 e k s h, applicable check_8467c397cbfe_12 e k s h⟩
example : probes check_8467c397cbfe_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十三条（节选）　公民应当维护小区环境秩序，遵守下列行为规范：（一）不从建（构）筑物内向外抛掷物品，不在窗台、阳台上放置有安全隐患的物品；（二）不占用、阻塞消防通道；（三）不违法搭建，不私拉乱接电线、网线、气管、水管等；（四）不在楼道、绿地等公共区域堆放杂物；（五）不在公共绿地种植瓜果蔬菜等农作物，不在居民小区违反规定饲养家禽家畜；（六）进行房屋装修，应当控制噪声、粉尘以及施工时间，按照规定堆放、处置装修垃圾；（七）其他应当遵守的小区文明行为规范。
逐项履行核对
-/
def check_8467c397cbfe_13 : Rule := ⟨.duty, "公民应当维护小区环境秩序，遵守下列行为规范：", ["不从建（构）筑物内向外抛掷物品，不在窗台、阳台上放置有安全隐患的物品", "不占用、阻塞消防通道", "不违法搭建，不私拉乱接电线、网线、气管、水管等", "不在楼道、绿地等公共区域堆放杂物", "不在公共绿地种植瓜果蔬菜等农作物，不在居民小区违反规定饲养家禽家畜", "进行房屋装修，应当控制噪声、粉尘以及施工时间，按照规定堆放、处置装修垃圾", "其他应当遵守的小区文明行为规范"]⟩
theorem rule_8467c397cbfe_13 (e : Evidence) (k : Nat) (s : String) (h : check_8467c397cbfe_13.items[k]? = some s) :
    (review check_8467c397cbfe_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8467c397cbfe_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8467c397cbfe_13 e k s h, applicable check_8467c397cbfe_13 e k s h⟩
example : probes check_8467c397cbfe_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十五条（节选）　公民应当重视家庭文明建设，注重家教、家训，培育和传承良好家风，遵守下列行为规范：（一）孝敬父母，尊敬长辈，关心照料老年人；（二）关心爱护未成年人，教育引导其养成文明行为习惯；（三）夫妻平等，相互扶持，互敬互爱；（四）移风易俗，文明祭扫，文明节俭操办婚丧喜庆事宜；（五）邻里之间互谦互让，和睦相处；（六）其他应当遵守的家庭文明行为规范。
逐项履行核对
-/
def check_8467c397cbfe_15 : Rule := ⟨.duty, "公民应当重视家庭文明建设，注重家教、家训，培育和传承良好家风，遵守下列行为规范：", ["孝敬父母，尊敬长辈，关心照料老年人", "关心爱护未成年人，教育引导其养成文明行为习惯", "夫妻平等，相互扶持，互敬互爱", "移风易俗，文明祭扫，文明节俭操办婚丧喜庆事宜", "邻里之间互谦互让，和睦相处", "其他应当遵守的家庭文明行为规范"]⟩
theorem rule_8467c397cbfe_15 (e : Evidence) (k : Nat) (s : String) (h : check_8467c397cbfe_15.items[k]? = some s) :
    (review check_8467c397cbfe_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8467c397cbfe_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8467c397cbfe_15 e k s h, applicable check_8467c397cbfe_15 e k s h⟩
example : probes check_8467c397cbfe_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
