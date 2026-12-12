import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第十三条（节选）　公民应当共同维护公共场所管理秩序，自觉遵守下列行为规范：（一）衣着整洁得体；（二）言行举止文明，不大声喧哗；（三）等候服务依次排队，文明礼让；（四）娱乐、健身时避免因使用高音喇叭、音响器材等影响周边正常的生产工作、学习和生活；（五）在图书馆、纪念馆、博物馆等公共场馆遵守相关制度和礼仪规范，服从现场管理，离开时不留垃圾；（六）遇到突发事件时，服从指挥，配合应急处置，有序疏散；（七）其他维护公共场所秩序的文明行为规范。
逐项履行核对
-/
def check_4a9ba984cbda_13 : Rule := ⟨.duty, "公民应当共同维护公共场所管理秩序，自觉遵守下列行为规范：", ["衣着整洁得体", "言行举止文明，不大声喧哗", "等候服务依次排队，文明礼让", "娱乐、健身时避免因使用高音喇叭、音响器材等影响周边正常的生产工作、学习和生活", "在图书馆、纪念馆、博物馆等公共场馆遵守相关制度和礼仪规范，服从现场管理，离开时不留垃圾", "遇到突发事件时，服从指挥，配合应急处置，有序疏散", "其他维护公共场所秩序的文明行为规范"]⟩
theorem rule_4a9ba984cbda_13 (e : Evidence) (k : Nat) (s : String) (h : check_4a9ba984cbda_13.items[k]? = some s) :
    (review check_4a9ba984cbda_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a9ba984cbda_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4a9ba984cbda_13 e k s h, applicable check_4a9ba984cbda_13 e k s h⟩
example : probes check_4a9ba984cbda_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第十五条（节选）　公民应当自觉遵守下列生态文明行为规范：（一）积极参加植树造林、护林防火、养绿护绿等活动；（二）不圈占、不破坏公共绿地，不在城市绿地、公园、景区等区域采摘花果；（三）其他维护生态环境的文明行为规范。
逐项履行核对
-/
def check_4a9ba984cbda_15 : Rule := ⟨.duty, "公民应当自觉遵守下列生态文明行为规范：", ["积极参加植树造林、护林防火、养绿护绿等活动", "不圈占、不破坏公共绿地，不在城市绿地、公园、景区等区域采摘花果", "其他维护生态环境的文明行为规范"]⟩
theorem rule_4a9ba984cbda_15 (e : Evidence) (k : Nat) (s : String) (h : check_4a9ba984cbda_15.items[k]? = some s) :
    (review check_4a9ba984cbda_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a9ba984cbda_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4a9ba984cbda_15 e k s h, applicable check_4a9ba984cbda_15 e k s h⟩
example : probes check_4a9ba984cbda_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第十七条（节选）　居民应当共同维护社区公共文明，自觉遵守下列行为规范：（一）不占用公用设施、公共区域；（二）参与垃圾减量，减少垃圾生成，分类投放生活垃圾；（三）不违反规定饲养宠物，不饲养家禽、家畜；（四）控制室内外活动噪声，避免干扰周围居民生活；（五）规范有序停放车辆，不占用他人车位，在指定位置充电；（六）不在阳台外、窗外、楼道、楼梯、楼顶等空间悬挂或者堆放物品；（七）其他社区文明行为规范。
逐项履行核对
-/
def check_4a9ba984cbda_17 : Rule := ⟨.duty, "居民应当共同维护社区公共文明，自觉遵守下列行为规范：", ["不占用公用设施、公共区域", "参与垃圾减量，减少垃圾生成，分类投放生活垃圾", "不违反规定饲养宠物，不饲养家禽、家畜", "控制室内外活动噪声，避免干扰周围居民生活", "规范有序停放车辆，不占用他人车位，在指定位置充电", "不在阳台外、窗外、楼道、楼梯、楼顶等空间悬挂或者堆放物品", "其他社区文明行为规范"]⟩
theorem rule_4a9ba984cbda_17 (e : Evidence) (k : Nat) (s : String) (h : check_4a9ba984cbda_17.items[k]? = some s) :
    (review check_4a9ba984cbda_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a9ba984cbda_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4a9ba984cbda_17 e k s h, applicable check_4a9ba984cbda_17 e k s h⟩
example : probes check_4a9ba984cbda_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第十八条（节选）　村民应当共同维护乡村公共文明，自觉遵守下列行为规范：（一）保持房前屋后卫生、整洁；（二）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；（三）不占用国道、省道等主要道路打场晒粮；（四）不随意堆放垃圾、粪便、土石、柴草等杂物；（五）按照规定处理污水和生活垃圾；（六）其他乡村文明行为规范。
逐项履行核对
-/
def check_4a9ba984cbda_18 : Rule := ⟨.duty, "村民应当共同维护乡村公共文明，自觉遵守下列行为规范：", ["保持房前屋后卫生、整洁", "圈养家禽家畜，保持圈舍卫生，不影响周边生活环境", "不占用国道、省道等主要道路打场晒粮", "不随意堆放垃圾、粪便、土石、柴草等杂物", "按照规定处理污水和生活垃圾", "其他乡村文明行为规范"]⟩
theorem rule_4a9ba984cbda_18 (e : Evidence) (k : Nat) (s : String) (h : check_4a9ba984cbda_18.items[k]? = some s) :
    (review check_4a9ba984cbda_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a9ba984cbda_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4a9ba984cbda_18 e k s h, applicable check_4a9ba984cbda_18 e k s h⟩
example : probes check_4a9ba984cbda_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第十九条（节选）　公民应当培育、传承和弘扬良好家风，自觉遵守下列行为规范：（一）注重文明素养培育，以身作则，以长率幼；（二）夫妻和睦，勤俭持家；（三）孝敬长辈，爱护子女；（四）邻里和睦，互帮互助；（五）其他家庭文明行为规范。
逐项履行核对
-/
def check_4a9ba984cbda_19 : Rule := ⟨.duty, "公民应当培育、传承和弘扬良好家风，自觉遵守下列行为规范：", ["注重文明素养培育，以身作则，以长率幼", "夫妻和睦，勤俭持家", "孝敬长辈，爱护子女", "邻里和睦，互帮互助", "其他家庭文明行为规范"]⟩
theorem rule_4a9ba984cbda_19 (e : Evidence) (k : Nat) (s : String) (h : check_4a9ba984cbda_19.items[k]? = some s) :
    (review check_4a9ba984cbda_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a9ba984cbda_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4a9ba984cbda_19 e k s h, applicable check_4a9ba984cbda_19 e k s h⟩
example : probes check_4a9ba984cbda_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第二十二条（节选）　公民应当推进移风易俗，自觉遵守下列婚丧嫁娶文明行为规范：（一）文明举办节庆，节俭办理婚丧事宜；（二）树立文明婚恋嫁娶观念，摈弃陈规陋习；（三）树立厚养薄葬观念，生态殡葬，环保祭祀，不妨害公共秩序；（四）殡葬时不在居民小区、城市道路等公共场所搭设灵棚、停放遗体、吹奏丧事鼓乐、抛撒冥纸；（五）祭扫时不在广场、公园、绿地、城市道路等公共场所焚烧祭品；（六）其他婚丧嫁娶文明行为规范。
逐项履行核对
-/
def check_4a9ba984cbda_22 : Rule := ⟨.duty, "公民应当推进移风易俗，自觉遵守下列婚丧嫁娶文明行为规范：", ["文明举办节庆，节俭办理婚丧事宜", "树立文明婚恋嫁娶观念，摈弃陈规陋习", "树立厚养薄葬观念，生态殡葬，环保祭祀，不妨害公共秩序", "殡葬时不在居民小区、城市道路等公共场所搭设灵棚、停放遗体、吹奏丧事鼓乐、抛撒冥纸", "祭扫时不在广场、公园、绿地、城市道路等公共场所焚烧祭品", "其他婚丧嫁娶文明行为规范"]⟩
theorem rule_4a9ba984cbda_22 (e : Evidence) (k : Nat) (s : String) (h : check_4a9ba984cbda_22.items[k]? = some s) :
    (review check_4a9ba984cbda_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a9ba984cbda_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4a9ba984cbda_22 e k s h, applicable check_4a9ba984cbda_22 e k s h⟩
example : probes check_4a9ba984cbda_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第二十四条（节选）　公民应当养成反对餐饮浪费，厉行节约的美德，自觉遵守下列行为规范：（一）倡导按照就餐人数点餐，践行光盘行动，培养节约用餐消费习惯；（二）餐饮服务企业应当在显著位置设置预防和制止餐饮浪费宣传标识，配备公筷公勺，提供半份菜、小份菜服务；（三）餐饮服务提供者不得购买、储存、加工、出售禁止食用的野生动物及其制品或者提供来料加工服务；（四）倡导家庭聚会按需点餐，打包剩饭剩菜；（五）其他文明用餐行为规范。
逐项履行核对
-/
def check_4a9ba984cbda_24 : Rule := ⟨.duty, "公民应当养成反对餐饮浪费，厉行节约的美德，自觉遵守下列行为规范：", ["倡导按照就餐人数点餐，践行光盘行动，培养节约用餐消费习惯", "餐饮服务企业应当在显著位置设置预防和制止餐饮浪费宣传标识，配备公筷公勺，提供半份菜、小份菜服务", "餐饮服务提供者不得购买、储存、加工、出售禁止食用的野生动物及其制品或者提供来料加工服务", "倡导家庭聚会按需点餐，打包剩饭剩菜", "其他文明用餐行为规范"]⟩
theorem rule_4a9ba984cbda_24 (e : Evidence) (k : Nat) (s : String) (h : check_4a9ba984cbda_24.items[k]? = some s) :
    (review check_4a9ba984cbda_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a9ba984cbda_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4a9ba984cbda_24 e k s h, applicable check_4a9ba984cbda_24 e k s h⟩
example : probes check_4a9ba984cbda_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第十六条（节选）　禁止利用智能网联汽车从事下列活动：（一）非法收集、处理、利用个人信息；（二）采集与本车辆行驶和交通安全无关的信息；（三）非法采集涉及国家安全的信息。
逐项禁令核对
-/
def check_682d85304e29_16 : Rule := ⟨.prohibition, "禁止利用智能网联汽车从事下列活动：", ["非法收集、处理、利用个人信息", "采集与本车辆行驶和交通安全无关的信息", "非法采集涉及国家安全的信息"]⟩
theorem rule_682d85304e29_16 (e : Evidence) (k : Nat) (s : String) (h : check_682d85304e29_16.items[k]? = some s) :
    (review check_682d85304e29_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_682d85304e29_16 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_682d85304e29_16 e k s h, applicable check_682d85304e29_16 e k s h⟩
example : probes check_682d85304e29_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
