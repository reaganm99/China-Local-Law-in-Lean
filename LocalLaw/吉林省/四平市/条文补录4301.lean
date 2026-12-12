import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第二十一条（节选）　禁止下列损害城市绿化的行为：（一）在树木上晾晒衣物、架设电线电缆、照明设施，围圈、攀折树木，擅自采摘花果；（二）在绿地上堆放物料、沙石，营火、烧烤，挖坑掘窑，种植农作物;（三）填封树穴，剥损树皮，破坏树木支架、护栏、根系，损坏园林建筑小品;（四）焚烧绿地、树木；（五）其他损害城市绿化的行为。
逐项禁令核对
-/
def check_3161adc50523_21 : Rule := ⟨.prohibition, "禁止下列损害城市绿化的行为：", ["在树木上晾晒衣物、架设电线电缆、照明设施，围圈、攀折树木，擅自采摘花果", "在绿地上堆放物料、沙石，营火、烧烤，挖坑掘窑，种植农作物", "填封树穴，剥损树皮，破坏树木支架、护栏、根系，损坏园林建筑小品", "焚烧绿地、树木", "其他损害城市绿化的行为"]⟩
theorem rule_3161adc50523_21 (e : Evidence) (k : Nat) (s : String) (h : check_3161adc50523_21.items[k]? = some s) :
    (review check_3161adc50523_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3161adc50523_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3161adc50523_21 e k s h, applicable check_3161adc50523_21 e k s h⟩
example : probes check_3161adc50523_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第九条（节选）　物质文化遗产保护责任人应当履行下列责任：（一）进行日常保养维护，保持物质文化遗产及其附属设施完整；（二）防火、防盗、防坍塌，防止安全事故发生；（三）发现物质文化遗产有安全隐患，及时报告并采取相应抢救保护措施；（四）发生危及物质文化遗产安全的突发事件，第一时间上报属地物质文化遗产保护主管部门，并及时采取有效抢救保护措施;（五）法律法规规定的其他保护责任。
逐项履行核对
-/
def check_acbcc32b65b7_9 : Rule := ⟨.duty, "物质文化遗产保护责任人应当履行下列责任：", ["进行日常保养维护，保持物质文化遗产及其附属设施完整", "防火、防盗、防坍塌，防止安全事故发生", "发现物质文化遗产有安全隐患，及时报告并采取相应抢救保护措施", "发生危及物质文化遗产安全的突发事件，第一时间上报属地物质文化遗产保护主管部门，并及时采取有效抢救保护措施", "法律法规规定的其他保护责任"]⟩
theorem rule_acbcc32b65b7_9 (e : Evidence) (k : Nat) (s : String) (h : check_acbcc32b65b7_9.items[k]? = some s) :
    (review check_acbcc32b65b7_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_acbcc32b65b7_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_acbcc32b65b7_9 e k s h, applicable check_acbcc32b65b7_9 e k s h⟩
example : probes check_acbcc32b65b7_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第十四条（节选）　任何组织和个人不得从事下列破坏黑土地资源和生态环境的行为：（一）盗挖、滥挖和非法买卖黑土；（二）在黑土地上擅自倾倒废水及堆放、丢弃、遗撒固体废物；（三）生产、销售和使用国家明令禁止的农业投入品；（四）使用不符合标准的灌溉用水；（五）在植物保护带内从事开垦、开发和放牧活动；（六）以建设庭院、农业设施或者农业园区等为名，违法违规占用黑土地；（七）其他法律法规规定的禁止情形。
逐项禁令核对
-/
def check_fb7463be5e37_14 : Rule := ⟨.prohibition, "任何组织和个人不得从事下列破坏黑土地资源和生态环境的行为：", ["盗挖、滥挖和非法买卖黑土", "在黑土地上擅自倾倒废水及堆放、丢弃、遗撒固体废物", "生产、销售和使用国家明令禁止的农业投入品", "使用不符合标准的灌溉用水", "在植物保护带内从事开垦、开发和放牧活动", "以建设庭院、农业设施或者农业园区等为名，违法违规占用黑土地", "其他法律法规规定的禁止情形"]⟩
theorem rule_fb7463be5e37_14 (e : Evidence) (k : Nat) (s : String) (h : check_fb7463be5e37_14.items[k]? = some s) :
    (review check_fb7463be5e37_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fb7463be5e37_14 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_fb7463be5e37_14 e k s h, applicable check_fb7463be5e37_14 e k s h⟩
example : probes check_fb7463be5e37_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第十五条（节选）　市、县（市、区）人民政府应当结合实际，组织有关部门采取下列措施促进四平玉米主食化产业发展：（一）建立全产业链信息发布制度，发布有关供求信息、价格信息、产业政策等；（二）综合运用国家及省支持政策，加大财政资金投入；（三）完善和落实品牌培育、保护、运用机制，发挥品牌示范、带动效应；（四）推动制定四平玉米主食化产业全链条相关标准；（五）强化产业链招商，培育龙头企业及专精特新中小企业，形成四平玉米主食化产业集群；（六）采取建立产业园、交易市场和组织生产经营者参加展销会、博览会、推介品鉴会等措施，推广四平玉米食品；（七）加强预冷、贮藏、保鲜等冷链物流设施建设，健全县乡村物流配送体系，鼓励大型电商平台、物流、商贸等主体发展农村电商服务网点；（八）建设四平玉米博物馆、特色小镇、主题街区、文化体验中心等，促进四平玉米主食化产业与康养、旅游、娱乐等产业深度融合。
逐项履行核对
-/
def check_6c291a16b780_15 : Rule := ⟨.duty, "市、县（市、区）人民政府应当结合实际，组织有关部门采取下列措施促进四平玉米主食化产业发展：", ["建立全产业链信息发布制度，发布有关供求信息、价格信息、产业政策等", "综合运用国家及省支持政策，加大财政资金投入", "完善和落实品牌培育、保护、运用机制，发挥品牌示范、带动效应", "推动制定四平玉米主食化产业全链条相关标准", "强化产业链招商，培育龙头企业及专精特新中小企业，形成四平玉米主食化产业集群", "采取建立产业园、交易市场和组织生产经营者参加展销会、博览会、推介品鉴会等措施，推广四平玉米食品", "加强预冷、贮藏、保鲜等冷链物流设施建设，健全县乡村物流配送体系，鼓励大型电商平台、物流、商贸等主体发展农村电商服务网点", "建设四平玉米博物馆、特色小镇、主题街区、文化体验中心等，促进四平玉米主食化产业与康养、旅游、娱乐等产业深度融合"]⟩
theorem rule_6c291a16b780_15 (e : Evidence) (k : Nat) (s : String) (h : check_6c291a16b780_15.items[k]? = some s) :
    (review check_6c291a16b780_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6c291a16b780_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6c291a16b780_15 e k s h, applicable check_6c291a16b780_15 e k s h⟩
example : probes check_6c291a16b780_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
