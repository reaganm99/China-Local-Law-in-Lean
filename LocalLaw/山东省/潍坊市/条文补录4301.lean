import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第十八条（节选）　列入历史文化名城保护名录的地名，应当采取下列措施加以保护利用：（一）严格限制更名；（二）运用挂牌、立碑等形式宣传、保护相关历史文化；（三）周边地理实体命名、更名时，合理派生使用；（四）已经消失不用的，在地理实体原址重建或者迁移时视情形恢复使用；（五）其他保护利用措施。
逐项履行核对
-/
def check_25ca18dd5896_18 : Rule := ⟨.duty, "列入历史文化名城保护名录的地名，应当采取下列措施加以保护利用：", ["严格限制更名", "运用挂牌、立碑等形式宣传、保护相关历史文化", "周边地理实体命名、更名时，合理派生使用", "已经消失不用的，在地理实体原址重建或者迁移时视情形恢复使用", "其他保护利用措施"]⟩
theorem rule_25ca18dd5896_18 (e : Evidence) (k : Nat) (s : String) (h : check_25ca18dd5896_18.items[k]? = some s) :
    (review check_25ca18dd5896_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_25ca18dd5896_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_25ca18dd5896_18 e k s h, applicable check_25ca18dd5896_18 e k s h⟩
example : probes check_25ca18dd5896_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第三十六条（节选）　城市绿化行政主管部门以及其他行政执法部门进行监督检查时，有权采取下列措施：（一）要求有关单位和人员提供与监督检查事项有关的文件、资料；（二）要求有关单位和人员就监督检查事项涉及的问题做出解释和说明；（三）根据需要进入现场进行勘测；（四）责令有关单位和人员停止城市绿化违法行为。
逐项权利核对
-/
def check_4dd4e4997210_36 : Rule := ⟨.right, "城市绿化行政主管部门以及其他行政执法部门进行监督检查时，有权采取下列措施：", ["要求有关单位和人员提供与监督检查事项有关的文件、资料", "要求有关单位和人员就监督检查事项涉及的问题做出解释和说明", "根据需要进入现场进行勘测", "责令有关单位和人员停止城市绿化违法行为"]⟩
theorem rule_4dd4e4997210_36 (e : Evidence) (k : Nat) (s : String) (h : check_4dd4e4997210_36.items[k]? = some s) :
    (review check_4dd4e4997210_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4dd4e4997210_36 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4dd4e4997210_36 e k s h, applicable check_4dd4e4997210_36 e k s h⟩
example : probes check_4dd4e4997210_36 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十一条（节选）　村民委员会、居民委员会应当协助开展居家和社区养老服务活动，做好下列工作：（一）掌握老年人基本信息、服务需求，协助建立老年人基本信息档案，宣传养老服务政策，提供养老服务信息；（二）组织开展适合老年人的互助养老、志愿服务、文化娱乐、体育健身等活动；（三）引导、教育村民、居民依法履行赡养、扶养义务，协助调处养老纠纷；（四）其他居家和社区养老服务相关工作。
逐项履行核对
-/
def check_00a3dc253861_11 : Rule := ⟨.duty, "村民委员会、居民委员会应当协助开展居家和社区养老服务活动，做好下列工作：", ["掌握老年人基本信息、服务需求，协助建立老年人基本信息档案，宣传养老服务政策，提供养老服务信息", "组织开展适合老年人的互助养老、志愿服务、文化娱乐、体育健身等活动", "引导、教育村民、居民依法履行赡养、扶养义务，协助调处养老纠纷", "其他居家和社区养老服务相关工作"]⟩
theorem rule_00a3dc253861_11 (e : Evidence) (k : Nat) (s : String) (h : check_00a3dc253861_11.items[k]? = some s) :
    (review check_00a3dc253861_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_00a3dc253861_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_00a3dc253861_11 e k s h, applicable check_00a3dc253861_11 e k s h⟩
example : probes check_00a3dc253861_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第二十六条（节选）　市、县（市、区）人民政府住房城乡建设、自然资源和规划、城市管理、水行政、生态环境、市场监管等部门按照各自职责对海绵城市规划建设、运行维护等情况进行监督检查时，有权采取下列措施：（一）要求被监督检查单位提供海绵城市建设的相关文件和资料；（二）进入被监督检查单位施工现场进行检查；（三）发现有影响海绵城市建设的相关问题时，责令改正；（四）要求被监督检查的单位和个人就相关情况进行说明；（五）法律法规规定的其他措施。
逐项权利核对
-/
def check_4d56495935c9_26 : Rule := ⟨.right, "市、县（市、区）人民政府住房城乡建设、自然资源和规划、城市管理、水行政、生态环境、市场监管等部门按照各自职责对海绵城市规划建设、运行维护等情况进行监督检查时，有权采取下列措施：", ["要求被监督检查单位提供海绵城市建设的相关文件和资料", "进入被监督检查单位施工现场进行检查", "发现有影响海绵城市建设的相关问题时，责令改正", "要求被监督检查的单位和个人就相关情况进行说明", "法律法规规定的其他措施"]⟩
theorem rule_4d56495935c9_26 (e : Evidence) (k : Nat) (s : String) (h : check_4d56495935c9_26.items[k]? = some s) :
    (review check_4d56495935c9_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4d56495935c9_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4d56495935c9_26 e k s h, applicable check_4d56495935c9_26 e k s h⟩
example : probes check_4d56495935c9_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第十条（节选）　上道路行驶的机动车不得有下列情形：（一）加装、改装高音喇叭或者妨碍交通安全的光电设备；（二）擅自拆除或者改装消音装置；（三）法律、法规规定的其他情形。
逐项禁令核对
-/
def check_3b38080ff161_10 : Rule := ⟨.prohibition, "上道路行驶的机动车不得有下列情形：", ["加装、改装高音喇叭或者妨碍交通安全的光电设备", "擅自拆除或者改装消音装置", "法律、法规规定的其他情形"]⟩
theorem rule_3b38080ff161_10 (e : Evidence) (k : Nat) (s : String) (h : check_3b38080ff161_10.items[k]? = some s) :
    (review check_3b38080ff161_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3b38080ff161_10 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3b38080ff161_10 e k s h, applicable check_3b38080ff161_10 e k s h⟩
example : probes check_3b38080ff161_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
