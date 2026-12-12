import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第十条（节选）　公民应当维护公共交通安全，遵守下列行为规范：（一）驾驶机动车规范使用灯光、喇叭，不得随意变道、穿插、加塞，不接打电话，不得向车外抛洒物品；（二）驾驶机动车通过没有交通信号的交叉路口、行经人行横道和积水泥泞路段时，应当减速慢行，主动礼让行人；（三）驾乘摩托车、电动自行车应当佩戴安全头盔，不得违规载人、逆向行驶、酒后驾驶，不违规加装影响交通安全的设施；（四）公交车、出租车、网约车等营运车辆驾驶人应当文明待客，安全停靠，不拒载、不甩客、不欺客；（五）机动车、非机动车应当在规定地点停放，不得占用无障碍设施和应急通道，不得妨碍车辆和行人通行；（六）公共自行车等互联网租赁交通工具应当文明使用、安全骑行、规范停放；（七）行人不得跨越、倚坐道路隔离设施，不闯红灯、不乱穿马路，通过道路时不使用手持电子设备，遇机动车礼让时应当快速通过；（八）其他维护公共交通安全的行为。
逐项履行核对
-/
def check_1b3c8297760d_10 : Rule := ⟨.duty, "公民应当维护公共交通安全，遵守下列行为规范：", ["驾驶机动车规范使用灯光、喇叭，不得随意变道、穿插、加塞，不接打电话，不得向车外抛洒物品", "驾驶机动车通过没有交通信号的交叉路口、行经人行横道和积水泥泞路段时，应当减速慢行，主动礼让行人", "驾乘摩托车、电动自行车应当佩戴安全头盔，不得违规载人、逆向行驶、酒后驾驶，不违规加装影响交通安全的设施", "公交车、出租车、网约车等营运车辆驾驶人应当文明待客，安全停靠，不拒载、不甩客、不欺客", "机动车、非机动车应当在规定地点停放，不得占用无障碍设施和应急通道，不得妨碍车辆和行人通行", "公共自行车等互联网租赁交通工具应当文明使用、安全骑行、规范停放", "行人不得跨越、倚坐道路隔离设施，不闯红灯、不乱穿马路，通过道路时不使用手持电子设备，遇机动车礼让时应当快速通过", "其他维护公共交通安全的行为"]⟩
theorem rule_1b3c8297760d_10 (e : Evidence) (k : Nat) (s : String) (h : check_1b3c8297760d_10.items[k]? = some s) :
    (review check_1b3c8297760d_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1b3c8297760d_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1b3c8297760d_10 e k s h, applicable check_1b3c8297760d_10 e k s h⟩
example : probes check_1b3c8297760d_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第十一条（节选）　公民应当维护城乡社区文明，遵守下列行为规范：（一）装饰装修及室内家庭活动应当遵守相关规定，采取降噪措施，避免干扰他人正常生活；（二）不得从建筑物中抛掷物品，不在建筑物阳台外、窗外等空间悬挂或者堆放物品；（三）合理使用公共区域，不在公共空间乱搭乱建、乱堆乱放，不占用、堵塞、封闭公共楼道和消防疏散通道；（四）不得在建筑的公共门厅、疏散走道、楼梯间、安全出口停放电动车或者为电动车充电，电动车不得进入载人电梯；（五）文明祭祀，不在非指定区域焚烧、抛洒祭奠物品；（六）不违规饲养家畜家禽和宠物，携犬出户时使用束链（绳）牵引，及时清理粪便；（七）邻里之间友善相待，互帮互助，尊重他人隐私和生活方式；（八）其他维护城乡社区文明的行为。
逐项履行核对
-/
def check_1b3c8297760d_11 : Rule := ⟨.duty, "公民应当维护城乡社区文明，遵守下列行为规范：", ["装饰装修及室内家庭活动应当遵守相关规定，采取降噪措施，避免干扰他人正常生活", "不得从建筑物中抛掷物品，不在建筑物阳台外、窗外等空间悬挂或者堆放物品", "合理使用公共区域，不在公共空间乱搭乱建、乱堆乱放，不占用、堵塞、封闭公共楼道和消防疏散通道", "不得在建筑的公共门厅、疏散走道、楼梯间、安全出口停放电动车或者为电动车充电，电动车不得进入载人电梯", "文明祭祀，不在非指定区域焚烧、抛洒祭奠物品", "不违规饲养家畜家禽和宠物，携犬出户时使用束链（绳）牵引，及时清理粪便", "邻里之间友善相待，互帮互助，尊重他人隐私和生活方式", "其他维护城乡社区文明的行为"]⟩
theorem rule_1b3c8297760d_11 (e : Evidence) (k : Nat) (s : String) (h : check_1b3c8297760d_11.items[k]? = some s) :
    (review check_1b3c8297760d_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1b3c8297760d_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1b3c8297760d_11 e k s h, applicable check_1b3c8297760d_11 e k s h⟩
example : probes check_1b3c8297760d_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第十三条（节选）　公民应当维护网络空间秩序，遵守下列行为规范：（一）抵制网络谣言和不良信息，不造谣、不信谣、不传谣，不泄露他人隐私；（二）文明互动、理性表达，不在自媒体上进行低俗媚俗表演，不进行谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为；（三）其他维护网络空间秩序的行为。
逐项履行核对
-/
def check_1b3c8297760d_13 : Rule := ⟨.duty, "公民应当维护网络空间秩序，遵守下列行为规范：", ["抵制网络谣言和不良信息，不造谣、不信谣、不传谣，不泄露他人隐私", "文明互动、理性表达，不在自媒体上进行低俗媚俗表演，不进行谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为", "其他维护网络空间秩序的行为"]⟩
theorem rule_1b3c8297760d_13 (e : Evidence) (k : Nat) (s : String) (h : check_1b3c8297760d_13.items[k]? = some s) :
    (review check_1b3c8297760d_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1b3c8297760d_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1b3c8297760d_13 e k s h, applicable check_1b3c8297760d_13 e k s h⟩
example : probes check_1b3c8297760d_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
