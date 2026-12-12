import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第十七条（节选）　公民应当爱护公共环境，遵守下列行为规范：（一）遵守垃圾分类要求，不随地丢弃、堆放、焚烧垃圾或者倾倒污水污物；（二）不随地吐痰、便溺；（三）不在禁止吸烟场所吸烟；（四）不损毁公共设施，不在建筑物、构筑物、林木以及其他设施上涂写、刻划或者擅自张贴宣传物品；（五）不从建筑物、构筑物或者车辆向外抛掷物品；（六）进行营销宣传、广场舞、露天表演等活动时，合理选择时间、场地，控制音量；（七）爱护公共环境的其他行为。
逐项履行核对
-/
def check_614c6c0a2801_17 : Rule := ⟨.duty, "公民应当爱护公共环境，遵守下列行为规范：", ["遵守垃圾分类要求，不随地丢弃、堆放、焚烧垃圾或者倾倒污水污物", "不随地吐痰、便溺", "不在禁止吸烟场所吸烟", "不损毁公共设施，不在建筑物、构筑物、林木以及其他设施上涂写、刻划或者擅自张贴宣传物品", "不从建筑物、构筑物或者车辆向外抛掷物品", "进行营销宣传、广场舞、露天表演等活动时，合理选择时间、场地，控制音量", "爱护公共环境的其他行为"]⟩
theorem rule_614c6c0a2801_17 (e : Evidence) (k : Nat) (s : String) (h : check_614c6c0a2801_17.items[k]? = some s) :
    (review check_614c6c0a2801_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_614c6c0a2801_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_614c6c0a2801_17 e k s h, applicable check_614c6c0a2801_17 e k s h⟩
example : probes check_614c6c0a2801_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第十九条（节选）　公民应当维护公共交通秩序，遵守下列行为规范：（一）文明驾驶，礼让行人，按照交通信号规则通行，规范使用远光灯，驾驶时不以手持方式使用手机；（二）主动让行警车、消防车、救护车、工程救险车和其他执行紧急任务的车辆；（三）保持车辆整洁卫生，不违规改装车辆，非机动车不加装遮阳伞、雨棚等妨碍安全行车的装置；（四）不乱停乱放车辆；（五）行人通过有交通信号灯、人行横道的路口，或者在有过街设施的路段横过道路时，走人行横道或者过街设施、按照交通信号灯规则通行，不跨越道路隔离设施；（六）文明乘坐公共交通工具，不干扰正常驾驶，主动为老弱病残孕幼等特殊人群让座；（七）维护公共交通秩序的其他行为。
逐项履行核对
-/
def check_614c6c0a2801_19 : Rule := ⟨.duty, "公民应当维护公共交通秩序，遵守下列行为规范：", ["文明驾驶，礼让行人，按照交通信号规则通行，规范使用远光灯，驾驶时不以手持方式使用手机", "主动让行警车、消防车、救护车、工程救险车和其他执行紧急任务的车辆", "保持车辆整洁卫生，不违规改装车辆，非机动车不加装遮阳伞、雨棚等妨碍安全行车的装置", "不乱停乱放车辆", "行人通过有交通信号灯、人行横道的路口，或者在有过街设施的路段横过道路时，走人行横道或者过街设施、按照交通信号灯规则通行，不跨越道路隔离设施", "文明乘坐公共交通工具，不干扰正常驾驶，主动为老弱病残孕幼等特殊人群让座", "维护公共交通秩序的其他行为"]⟩
theorem rule_614c6c0a2801_19 (e : Evidence) (k : Nat) (s : String) (h : check_614c6c0a2801_19.items[k]? = some s) :
    (review check_614c6c0a2801_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_614c6c0a2801_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_614c6c0a2801_19 e k s h, applicable check_614c6c0a2801_19 e k s h⟩
example : probes check_614c6c0a2801_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第二十一条（节选）　居民应当维护社区文明，遵守下列行为规范：（一）不私搭乱建，损坏或者擅自变动房屋承重结构、主体结构；（二）不占用消防通道，不侵占公共绿地、物业共用部位、共用设施设备或者在建筑物的屋顶、楼道等公共空间安装、堆放、吊挂私人物品；（三）不私拉乱接电源，不在楼道、楼梯间泊车充电；（四）不在城市建成区饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜；（五）配合物业管理，不干扰他人正常生活和休息；（六）积极参加社区公共事务和公益活动；（七）维护社区文明的其他行为。
逐项履行核对
-/
def check_614c6c0a2801_21 : Rule := ⟨.duty, "居民应当维护社区文明，遵守下列行为规范：", ["不私搭乱建，损坏或者擅自变动房屋承重结构、主体结构", "不占用消防通道，不侵占公共绿地、物业共用部位、共用设施设备或者在建筑物的屋顶、楼道等公共空间安装、堆放、吊挂私人物品", "不私拉乱接电源，不在楼道、楼梯间泊车充电", "不在城市建成区饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜", "配合物业管理，不干扰他人正常生活和休息", "积极参加社区公共事务和公益活动", "维护社区文明的其他行为"]⟩
theorem rule_614c6c0a2801_21 (e : Evidence) (k : Nat) (s : String) (h : check_614c6c0a2801_21.items[k]? = some s) :
    (review check_614c6c0a2801_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_614c6c0a2801_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_614c6c0a2801_21 e k s h, applicable check_614c6c0a2801_21 e k s h⟩
example : probes check_614c6c0a2801_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第二十三条（节选）　公民应当文明餐饮，遵守下列行为规范：（一）餐前餐后洗手；（二）聚餐采用分餐方式或者使用公筷公勺；（三）不浪费食物；（四）革除滥食野生动物陋习；（五）文明餐饮的其他行为。
逐项履行核对
-/
def check_614c6c0a2801_23 : Rule := ⟨.duty, "公民应当文明餐饮，遵守下列行为规范：", ["餐前餐后洗手", "聚餐采用分餐方式或者使用公筷公勺", "不浪费食物", "革除滥食野生动物陋习", "文明餐饮的其他行为"]⟩
theorem rule_614c6c0a2801_23 (e : Evidence) (k : Nat) (s : String) (h : check_614c6c0a2801_23.items[k]? = some s) :
    (review check_614c6c0a2801_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_614c6c0a2801_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_614c6c0a2801_23 e k s h, applicable check_614c6c0a2801_23 e k s h⟩
example : probes check_614c6c0a2801_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第二十五条（节选）　公民应当文明旅游，遵守下列行为规范：（一）尊重当地风俗习惯、文化传统、宗教习俗；（二）爱护文物古迹、自然风貌、旅游设施；（三）自觉遵守景区、景点管理制度，服从工作人员引导和管理；（四）文明旅游的其他行为。
逐项履行核对
-/
def check_614c6c0a2801_25 : Rule := ⟨.duty, "公民应当文明旅游，遵守下列行为规范：", ["尊重当地风俗习惯、文化传统、宗教习俗", "爱护文物古迹、自然风貌、旅游设施", "自觉遵守景区、景点管理制度，服从工作人员引导和管理", "文明旅游的其他行为"]⟩
theorem rule_614c6c0a2801_25 (e : Evidence) (k : Nat) (s : String) (h : check_614c6c0a2801_25.items[k]? = some s) :
    (review check_614c6c0a2801_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_614c6c0a2801_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_614c6c0a2801_25 e k s h, applicable check_614c6c0a2801_25 e k s h⟩
example : probes check_614c6c0a2801_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第十一条（节选）　禁止对电动自行车实施下列改装、拼装、加装行为：（一）拆除或者改变电动自行车限速装置；（二）改变电动机、蓄电池组等影响车辆安全性能的部件；（三）拼装电动自行车或者将无动力装置的自行车加装动力装置；（四）加装车篷、车厢等影响行驶安全的装置；（五）法律法规禁止的其他行为。
逐项禁令核对
-/
def check_9c7c73fd3ca0_11 : Rule := ⟨.prohibition, "禁止对电动自行车实施下列改装、拼装、加装行为：", ["拆除或者改变电动自行车限速装置", "改变电动机、蓄电池组等影响车辆安全性能的部件", "拼装电动自行车或者将无动力装置的自行车加装动力装置", "加装车篷、车厢等影响行驶安全的装置", "法律法规禁止的其他行为"]⟩
theorem rule_9c7c73fd3ca0_11 (e : Evidence) (k : Nat) (s : String) (h : check_9c7c73fd3ca0_11.items[k]? = some s) :
    (review check_9c7c73fd3ca0_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9c7c73fd3ca0_11 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9c7c73fd3ca0_11 e k s h, applicable check_9c7c73fd3ca0_11 e k s h⟩
example : probes check_9c7c73fd3ca0_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第二十三条（节选）　市、县级人民政府应当建立违法建设治理联席会议制度，负责协调和处理下列工作：（一）指导、协调解决违法建设治理过程中的疑难问题，提出查处意见；（二）指导、协调集中清拆行动和存在较大执法困难的违法建设联合强制拆除行动；（三）指导、协调对社会影响较大的违法建设信访案件的协同处置；（四）指导、协调解决违法建设查处工作的其他重要事项。
逐项履行核对
-/
def check_dbf9364c4ded_23 : Rule := ⟨.duty, "市、县级人民政府应当建立违法建设治理联席会议制度，负责协调和处理下列工作：", ["指导、协调解决违法建设治理过程中的疑难问题，提出查处意见", "指导、协调集中清拆行动和存在较大执法困难的违法建设联合强制拆除行动", "指导、协调对社会影响较大的违法建设信访案件的协同处置", "指导、协调解决违法建设查处工作的其他重要事项"]⟩
theorem rule_dbf9364c4ded_23 (e : Evidence) (k : Nat) (s : String) (h : check_dbf9364c4ded_23.items[k]? = some s) :
    (review check_dbf9364c4ded_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dbf9364c4ded_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_dbf9364c4ded_23 e k s h, applicable check_dbf9364c4ded_23 e k s h⟩
example : probes check_dbf9364c4ded_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
