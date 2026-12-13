import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十二条（节选）　物业管理区域内禁止下列行为:(一)擅自变动房屋建筑主体和承重结构;(二)擅自搭建建筑物、构筑物;
按引导语核对前两项禁止事项
-/
def check_cde8c0d8a177_32 : Rule :=
  ⟨"物业管理区域内禁止下列行为", .ban, "擅自变动房屋建筑主体和承重结构", "擅自搭建建筑物、构筑物"⟩
theorem rule_cde8c0d8a177_32 (e : Evidence) (i : Position) :
    review check_cde8c0d8a177_32 e i = .prohibited ↔
    e.applies check_cde8c0d8a177_32 i (words check_cde8c0d8a177_32 i) = .yes ∧
    e.fact check_cde8c0d8a177_32 i (words check_cde8c0d8a177_32 i) = .yes :=
  positive_iff check_cde8c0d8a177_32 e i
example : tests check_cde8c0d8a177_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十九条（节选）　政府有关行政主管部门应当履行的职责：（一）住房和城乡建设行政主管部门应当加强对物业服务人日常经营活动和物业服务质量的监管，协调处理物业管理重大矛盾纠纷；建立物业服务人信用评价机制和服务项目考核制度，对物业服务人进行信用评价和服务项目考核，信用评价和服务项目考核结果应当向社会公开；负责监督查处物业服务人采取停止供电、供水、供热、供燃气等方式催交物业费或者降低服务标准的行为。（二）城市管理综合行政执法部门应当加强物业管理区域内私搭乱建、违规占用和毁坏绿地、擅自伐移树木，随意弃置垃圾、排放污水、乱堆杂物的监督管理，查处在建筑物、构筑物上悬挂、张贴小广告等违法违规行为。
按引导语核对前两项义务
-/
def check_cde8c0d8a177_39 : Rule :=
  ⟨"政府有关行政主管部门应当履行的职责", .must, "住房和城乡建设行政主管部门应当加强对物业服务人日常经营活动和物业服务质量的监管，协调处理物业管理重大矛盾纠纷；建立物业服务人信用评价机制和服务项目考核制度，对物业服务人进行信用评价和服务项目考核，信用评价和服务项目考核结果应当向社会公开；负责监督查处物业服务人采取停止供电、供水、供热、供燃气等方式催交物业费或者降低服务标准的行为", "城市管理综合行政执法部门应当加强物业管理区域内私搭乱建、违规占用和毁坏绿地、擅自伐移树木，随意弃置垃圾、排放污水、乱堆杂物的监督管理，查处在建筑物、构筑物上悬挂、张贴小广告等违法违规行为"⟩
theorem rule_cde8c0d8a177_39 (e : Evidence) (i : Position) :
    review check_cde8c0d8a177_39 e i = .fulfilled ↔
    e.applies check_cde8c0d8a177_39 i (words check_cde8c0d8a177_39 i) = .yes ∧
    e.fact check_cde8c0d8a177_39 i (words check_cde8c0d8a177_39 i) = .yes :=
  positive_iff check_cde8c0d8a177_39 e i
example : tests check_cde8c0d8a177_39 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第十四条（节选）　居家养老服务主要包括以下内容：（一）为老年人提供生活照料、日间托养、餐饮配送、保洁、助浴、辅助出行、代缴代购等家政服务；（二）为老年人提供健康体检、家庭病床、医疗康复和护理等医疗卫生服务；
按引导语核对前两项的归属
-/
def check_20d0fb88607a_14 : Rule :=
  ⟨"居家养老服务主要包括以下内容", .member, "为老年人提供生活照料、日间托养、餐饮配送、保洁、助浴、辅助出行、代缴代购等家政服务", "为老年人提供健康体检、家庭病床、医疗康复和护理等医疗卫生服务"⟩
theorem rule_20d0fb88607a_14 (e : Evidence) (i : Position) :
    review check_20d0fb88607a_14 e i = .listed ↔
    e.applies check_20d0fb88607a_14 i (words check_20d0fb88607a_14 i) = .yes ∧
    e.fact check_20d0fb88607a_14 i (words check_20d0fb88607a_14 i) = .yes :=
  positive_iff check_20d0fb88607a_14 e i
example : tests check_20d0fb88607a_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第七条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）着装整洁得体，言行举止文明；（二）等候服务依次排队，乘坐交通工具先下后上；
按引导语核对前两项义务
-/
def check_f63ef00251ed_7 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定", .must, "着装整洁得体，言行举止文明", "等候服务依次排队，乘坐交通工具先下后上"⟩
theorem rule_f63ef00251ed_7 (e : Evidence) (i : Position) :
    review check_f63ef00251ed_7 e i = .fulfilled ↔
    e.applies check_f63ef00251ed_7 i (words check_f63ef00251ed_7 i) = .yes ∧
    e.fact check_f63ef00251ed_7 i (words check_f63ef00251ed_7 i) = .yes :=
  positive_iff check_f63ef00251ed_7 e i
example : tests check_f63ef00251ed_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第八条（节选）　公民应当维护公共环境卫生，自觉遵守下列规定：（一）爱护公共环境，不随地吐痰、便溺，不乱扔果皮、纸屑、烟头、口香糖等废弃物，不随意倾倒、抛洒、堆放或者焚烧生活垃圾；（二）维护公共场所和公共设施整洁，不随意涂写、刻划、张贴，不随意悬挂、发放广告传单，不采摘花果、攀折树枝、损坏绿地；
按引导语核对前两项义务
-/
def check_f63ef00251ed_8 : Rule :=
  ⟨"公民应当维护公共环境卫生，自觉遵守下列规定", .must, "爱护公共环境，不随地吐痰、便溺，不乱扔果皮、纸屑、烟头、口香糖等废弃物，不随意倾倒、抛洒、堆放或者焚烧生活垃圾", "维护公共场所和公共设施整洁，不随意涂写、刻划、张贴，不随意悬挂、发放广告传单，不采摘花果、攀折树枝、损坏绿地"⟩
theorem rule_f63ef00251ed_8 (e : Evidence) (i : Position) :
    review check_f63ef00251ed_8 e i = .fulfilled ↔
    e.applies check_f63ef00251ed_8 i (words check_f63ef00251ed_8 i) = .yes ∧
    e.fact check_f63ef00251ed_8 i (words check_f63ef00251ed_8 i) = .yes :=
  positive_iff check_f63ef00251ed_8 e i
example : tests check_f63ef00251ed_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第十二条（节选）　各级林长应当履行下列职责：（一）市级总林长应当贯彻落实国家、省关于生态文明建设的决策部署，负责组织领导全市林草资源保护发展工作，对全市各级林长制建立和实施进行总督导，协调解决林草资源保护发展重大问题。市级副总林长负责协助总林长工作，组织制定林草资源保护发展规划计划，落实保护发展林草资源目标责任制，强化统筹治理，推动制度建设，完善责任机制。市级林长负责组织协调解决责任区域内林草资源保护发展重点难点问题，督办破坏林草资源重大案件处置，督促责任区域依法全面保护林草资源，完成保护发展林草资源目标任务，督导检查林长制实施情况。（二）县级总林长、副总林长负责在辖区内贯彻落实国家、省、市关于生态文明建设的决策部署，组织完成林草资源保护发展任务，协调解决具体问题，建立林草资源源头管理组织体系，对辖区内林草资源保护发展负总责。县级林长负责督导责任区域林草资源保护发展任务，做好林草资源保护工作，督办破坏林草资源违法案件处置。
按引导语核对前两项义务
-/
def check_b1d9a93b99b6_12 : Rule :=
  ⟨"各级林长应当履行下列职责", .must, "市级总林长应当贯彻落实国家、省关于生态文明建设的决策部署，负责组织领导全市林草资源保护发展工作，对全市各级林长制建立和实施进行总督导，协调解决林草资源保护发展重大问题。市级副总林长负责协助总林长工作，组织制定林草资源保护发展规划计划，落实保护发展林草资源目标责任制，强化统筹治理，推动制度建设，完善责任机制。市级林长负责组织协调解决责任区域内林草资源保护发展重点难点问题，督办破坏林草资源重大案件处置，督促责任区域依法全面保护林草资源，完成保护发展林草资源目标任务，督导检查林长制实施情况", "县级总林长、副总林长负责在辖区内贯彻落实国家、省、市关于生态文明建设的决策部署，组织完成林草资源保护发展任务，协调解决具体问题，建立林草资源源头管理组织体系，对辖区内林草资源保护发展负总责。县级林长负责督导责任区域林草资源保护发展任务，做好林草资源保护工作，督办破坏林草资源违法案件处置"⟩
theorem rule_b1d9a93b99b6_12 (e : Evidence) (i : Position) :
    review check_b1d9a93b99b6_12 e i = .fulfilled ↔
    e.applies check_b1d9a93b99b6_12 i (words check_b1d9a93b99b6_12 i) = .yes ∧
    e.fact check_b1d9a93b99b6_12 i (words check_b1d9a93b99b6_12 i) = .yes :=
  positive_iff check_b1d9a93b99b6_12 e i
example : tests check_b1d9a93b99b6_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第十四条（节选）　各级河湖长应当履行下列职责：（一）各级总河湖长对本行政区域内河湖管理保护负总责。对河湖水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作进行安排部署，组织协调河湖执法监管和联防联控，督导检查本级河湖长、下级总河湖长以及相关责任部门履行职责。（二）乡镇以上河湖长对责任河湖管理保护工作负直接责任，负责检查督导下级河湖长和相关责任部门履行职责，依法组织对河湖违法侵占、采砂、堆放、倾倒、建设、排污等突出问题进行清理整治，协调处置涉河湖突发问题。
按引导语核对前两项义务
-/
def check_b1d9a93b99b6_14 : Rule :=
  ⟨"各级河湖长应当履行下列职责", .must, "各级总河湖长对本行政区域内河湖管理保护负总责。对河湖水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作进行安排部署，组织协调河湖执法监管和联防联控，督导检查本级河湖长、下级总河湖长以及相关责任部门履行职责", "乡镇以上河湖长对责任河湖管理保护工作负直接责任，负责检查督导下级河湖长和相关责任部门履行职责，依法组织对河湖违法侵占、采砂、堆放、倾倒、建设、排污等突出问题进行清理整治，协调处置涉河湖突发问题"⟩
theorem rule_b1d9a93b99b6_14 (e : Evidence) (i : Position) :
    review check_b1d9a93b99b6_14 e i = .fulfilled ↔
    e.applies check_b1d9a93b99b6_14 i (words check_b1d9a93b99b6_14 i) = .yes ∧
    e.fact check_b1d9a93b99b6_14 i (words check_b1d9a93b99b6_14 i) = .yes :=
  positive_iff check_b1d9a93b99b6_14 e i
example : tests check_b1d9a93b99b6_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
