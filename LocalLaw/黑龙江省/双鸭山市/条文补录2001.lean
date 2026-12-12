import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第十四条（节选）　户外广告和门面招牌管理应当达到下列要求：（一）户外广告设置符合本市户外广告设施的专项规划、控制性详细规划和设置技术规范，招牌设置符合本市设置技术规范；（二）户外广告和门面招牌标志使用的文字、商标、图案清晰、规范，广告内容合法，符合公共道德规范；（三）户外广告和门面招牌应当保持完好整洁，无破损、污迹和严重褪色等；（四）户外广告和门面招牌夜间亮化光源色彩与临近交通灯的灯光有明显区别，不影响路灯照明和交通信号灯、交通标志等设施的使用；（五）车身广告保持完好、整洁，不使用反光等影响交通视线的材料；（六）国家、省和本市户外广告和门面招牌管理的其他要求。
清单义务适用
-/
def check_b51ae05c5074_14 : Rule := ⟨.duty, "户外广告和门面招牌管理应当达到下列要求：", ["户外广告设置符合本市户外广告设施的专项规划、控制性详细规划和设置技术规范，招牌设置符合本市设置技术规范", "户外广告和门面招牌标志使用的文字、商标、图案清晰、规范，广告内容合法，符合公共道德规范", "户外广告和门面招牌应当保持完好整洁，无破损、污迹和严重褪色等", "户外广告和门面招牌夜间亮化光源色彩与临近交通灯的灯光有明显区别，不影响路灯照明和交通信号灯、交通标志等设施的使用", "车身广告保持完好、整洁，不使用反光等影响交通视线的材料", "国家、省和本市户外广告和门面招牌管理的其他要求"]⟩
theorem rule_b51ae05c5074_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_b51ae05c5074_14.items[k]? = some s) (a : eligible e s) :
    review check_b51ae05c5074_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b51ae05c5074_14 e k s h a
example : tests check_b51ae05c5074_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第二十五条（节选）　路灯照明及景观灯光管理应当达到下列要求：（一）主次干道、街巷路灯照明和经过灯光照明设施完好，开灯期间无连续断点、无频繁闪烁现象，路灯亮灯率达到98%；（二）景观灯光设置符合规划要求，与城市景观协调，节能环保，开闭时间、开启率、完好率符合相关规定；（三）同一条道路的路灯灯杆、灯具和光源的安装统一、整齐、协调；（四）国家和本市对路灯照明及夜景灯光管理的其他要求。
清单义务适用
-/
def check_b51ae05c5074_25 : Rule := ⟨.duty, "路灯照明及景观灯光管理应当达到下列要求：", ["主次干道、街巷路灯照明和经过灯光照明设施完好，开灯期间无连续断点、无频繁闪烁现象，路灯亮灯率达到98%", "景观灯光设置符合规划要求，与城市景观协调，节能环保，开闭时间、开启率、完好率符合相关规定", "同一条道路的路灯灯杆、灯具和光源的安装统一、整齐、协调", "国家和本市对路灯照明及夜景灯光管理的其他要求"]⟩
theorem rule_b51ae05c5074_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_b51ae05c5074_25.items[k]? = some s) (a : eligible e s) :
    review check_b51ae05c5074_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b51ae05c5074_25 e k s h a
example : tests check_b51ae05c5074_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第三十条（节选）　任何单位和个人在城市河道管理范围内不得从事下列活动：（一）倾倒废弃物、垃圾；（二）种植蔬菜等农作物、饲养家禽家畜；（三）擅自搭建建（构）筑物或者堆放物品、物料；（四）违规取土；（五）法律法规禁止的其他活动。
清单禁止适用
-/
def check_b51ae05c5074_30 : Rule := ⟨.prohibition, "任何单位和个人在城市河道管理范围内不得从事下列活动：", ["倾倒废弃物、垃圾", "种植蔬菜等农作物、饲养家禽家畜", "擅自搭建建（构）筑物或者堆放物品、物料", "违规取土", "法律法规禁止的其他活动"]⟩
theorem rule_b51ae05c5074_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_b51ae05c5074_30.items[k]? = some s) (a : eligible e s) :
    review check_b51ae05c5074_30 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b51ae05c5074_30 e k s h a
example : tests check_b51ae05c5074_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第二十二条（节选）　使用道路停车泊位的车辆驾驶人应当遵守下列规定：（一）在规定停放的时段内使用；（二）将车辆按顺行方向在标线内停放；（三）交通管制、突发事件和应急救援等情形发生时，应当按照处置要求立即驶离；（四）不得在泊位内清洗车辆、非意外占位维修车辆；（五）不得在停车泊位内设置地桩、地锁等障碍物，将道路停车泊位据为专用；（六）不得擅自损毁、移动、涂改道路停车泊位及其设施、标志、标线。
清单义务适用
-/
def check_f8e95ad0b481_22 : Rule := ⟨.duty, "使用道路停车泊位的车辆驾驶人应当遵守下列规定：", ["在规定停放的时段内使用", "将车辆按顺行方向在标线内停放", "交通管制、突发事件和应急救援等情形发生时，应当按照处置要求立即驶离", "不得在泊位内清洗车辆、非意外占位维修车辆", "不得在停车泊位内设置地桩、地锁等障碍物，将道路停车泊位据为专用", "不得擅自损毁、移动、涂改道路停车泊位及其设施、标志、标线"]⟩
theorem rule_f8e95ad0b481_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_f8e95ad0b481_22.items[k]? = some s) (a : eligible e s) :
    review check_f8e95ad0b481_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f8e95ad0b481_22 e k s h a
example : tests check_f8e95ad0b481_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
