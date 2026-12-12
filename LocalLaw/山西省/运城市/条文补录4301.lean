import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十二条（节选）　公民应当维护公共场所秩序，遵守下列文明行为规范：（一）言行举止文明，保持合理社交距离；（二）着装整洁得体，不赤膊；（三）等候服务时遵守秩序，依次排队；（四）使用电梯先出后进，上下楼梯靠右侧通行；（五）在公共场所和公共交通工具内不大声喧哗，控制手机和其他电子设备音量；（六）在博物馆、纪念馆、体育馆、影剧院等场馆遵守观赏礼仪，服从现场管理；（七）观看体育比赛、文艺演出、节日庆典时，尊重运动员、教练员、裁判员、演职人员和其他观众，遵守场馆秩序，爱护场馆设施；（八）不从建筑物、构筑物、车辆内向外抛撒物品；（九）不在公共区域内擅自设置地桩、地锁或者其他障碍物；（十）其他维护公共场所秩序的文明行为规范。
逐项履行核对
-/
def check_731e89f3927c_12 : Rule := ⟨.duty, "公民应当维护公共场所秩序，遵守下列文明行为规范：", ["言行举止文明，保持合理社交距离", "着装整洁得体，不赤膊", "等候服务时遵守秩序，依次排队", "使用电梯先出后进，上下楼梯靠右侧通行", "在公共场所和公共交通工具内不大声喧哗，控制手机和其他电子设备音量", "在博物馆、纪念馆、体育馆、影剧院等场馆遵守观赏礼仪，服从现场管理", "观看体育比赛、文艺演出、节日庆典时，尊重运动员、教练员、裁判员、演职人员和其他观众，遵守场馆秩序，爱护场馆设施", "不从建筑物、构筑物、车辆内向外抛撒物品", "不在公共区域内擅自设置地桩、地锁或者其他障碍物", "其他维护公共场所秩序的文明行为规范"]⟩
theorem rule_731e89f3927c_12 (e : Evidence) (k : Nat) (s : String) (h : check_731e89f3927c_12.items[k]? = some s) :
    (review check_731e89f3927c_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_731e89f3927c_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_731e89f3927c_12 e k s h, applicable check_731e89f3927c_12 e k s h⟩
example : probes check_731e89f3927c_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十四条（节选）　公民应当维护社区和谐，遵守下列文明行为规范：（一）不占用公用设施，不在公共区域堆放杂物、私搭乱建；（二）不占用公共绿地种植瓜果蔬菜；（三）不在阳台外、窗外、屋顶、平台等空间悬挂、堆放有碍市容或者可能危及他人安全的物品；（四）饲养犬只应当遵守《运城市养犬管理规定》，饲养其他宠物应当采取必要的安全、卫生措施，避免影响他人正常生活；（五）在指定位置有序停放自行车、电动车和其他车辆；（六）在指定位置为电动车充电，不私拉电线；（七）开展广场舞、露天表演等健身娱乐活动，应当合理选择场地，控制时间和音量，避免干扰他人；（八）进行房屋装修，应当控制噪声、粉尘，合理安排施工时间，避免影响小区环境和他人生活；（九）采取有效措施控制家庭室内活动噪声，避免干扰他人正常生活；（十）其他维护社区和谐的文明行为规范。
逐项履行核对
-/
def check_731e89f3927c_14 : Rule := ⟨.duty, "公民应当维护社区和谐，遵守下列文明行为规范：", ["不占用公用设施，不在公共区域堆放杂物、私搭乱建", "不占用公共绿地种植瓜果蔬菜", "不在阳台外、窗外、屋顶、平台等空间悬挂、堆放有碍市容或者可能危及他人安全的物品", "饲养犬只应当遵守《运城市养犬管理规定》，饲养其他宠物应当采取必要的安全、卫生措施，避免影响他人正常生活", "在指定位置有序停放自行车、电动车和其他车辆", "在指定位置为电动车充电，不私拉电线", "开展广场舞、露天表演等健身娱乐活动，应当合理选择场地，控制时间和音量，避免干扰他人", "进行房屋装修，应当控制噪声、粉尘，合理安排施工时间，避免影响小区环境和他人生活", "采取有效措施控制家庭室内活动噪声，避免干扰他人正常生活", "其他维护社区和谐的文明行为规范"]⟩
theorem rule_731e89f3927c_14 (e : Evidence) (k : Nat) (s : String) (h : check_731e89f3927c_14.items[k]? = some s) :
    (review check_731e89f3927c_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_731e89f3927c_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_731e89f3927c_14 e k s h, applicable check_731e89f3927c_14 e k s h⟩
example : probes check_731e89f3927c_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十五条（节选）　公民应当文明旅游，遵守下列文明行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）保护英雄烈士纪念设施，不从事有损纪念英雄烈士环境和氛围的活动；（三）爱护文物古迹，不在文物古迹上刻划、涂污、张贴，不攀爬、触摸文物，拍照摄像遵守规定；（四）遵守秩序，服从管理，爱护景区景点公共设施；（五）其他文明旅游的行为规范。
逐项履行核对
-/
def check_731e89f3927c_15 : Rule := ⟨.duty, "公民应当文明旅游，遵守下列文明行为规范：", ["尊重当地风俗习惯、文化传统和宗教信仰", "保护英雄烈士纪念设施，不从事有损纪念英雄烈士环境和氛围的活动", "爱护文物古迹，不在文物古迹上刻划、涂污、张贴，不攀爬、触摸文物，拍照摄像遵守规定", "遵守秩序，服从管理，爱护景区景点公共设施", "其他文明旅游的行为规范"]⟩
theorem rule_731e89f3927c_15 (e : Evidence) (k : Nat) (s : String) (h : check_731e89f3927c_15.items[k]? = some s) :
    (review check_731e89f3927c_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_731e89f3927c_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_731e89f3927c_15 e k s h, applicable check_731e89f3927c_15 e k s h⟩
example : probes check_731e89f3927c_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十六条（节选）　公民应当维护网络文明，遵守下列文明行为规范：（一）文明使用网络，诚信友好交流；（二）抵制网络谣言和虚假、低级庸俗、封建迷信等不良信息，不造谣、不信谣、不传谣；（三）不侵害他人名誉、隐私、知识产权和其他合法权益，拒绝网络暴力；（四）其他维护网络文明的行为规范。
逐项履行核对
-/
def check_731e89f3927c_16 : Rule := ⟨.duty, "公民应当维护网络文明，遵守下列文明行为规范：", ["文明使用网络，诚信友好交流", "抵制网络谣言和虚假、低级庸俗、封建迷信等不良信息，不造谣、不信谣、不传谣", "不侵害他人名誉、隐私、知识产权和其他合法权益，拒绝网络暴力", "其他维护网络文明的行为规范"]⟩
theorem rule_731e89f3927c_16 (e : Evidence) (k : Nat) (s : String) (h : check_731e89f3927c_16.items[k]? = some s) :
    (review check_731e89f3927c_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_731e89f3927c_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_731e89f3927c_16 e k s h, applicable check_731e89f3927c_16 e k s h⟩
example : probes check_731e89f3927c_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
