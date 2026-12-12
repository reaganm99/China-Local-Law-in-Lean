import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十五条（节选）　政务信息应当在合肥市政府信息公开网公开，同时应当采取以下一种或者几种方式公开：（一）政府公报、政务专刊；（二）政务通报会、新闻发布会；（三）政府网站、政务信息平台；（四）报刊、广播、电视等新闻媒体；（五）其他便于公众及时知晓的形式。
清单义务适用
-/
def check_ff2f8f34ec24_15 : Rule := ⟨.duty, "政务信息应当在合肥市政府信息公开网公开，同时应当采取以下一种或者几种方式公开：", ["政府公报、政务专刊", "政务通报会、新闻发布会", "政府网站、政务信息平台", "报刊、广播、电视等新闻媒体", "其他便于公众及时知晓的形式"]⟩
theorem rule_ff2f8f34ec24_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_ff2f8f34ec24_15.items[k]? = some s) (a : eligible e s) :
    review check_ff2f8f34ec24_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ff2f8f34ec24_15 e k s h a
example : tests check_ff2f8f34ec24_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第六条（节选）　县（市）区物业管理部门负责辖区内住宅小区物业管理活动的监督管理，并应当做好下列工作：（一）负责物业管理区域的划分；（二）指导街道办事处、乡镇人民政府依法开展相关工作；（三）监督、管理建筑物及其附属设施的维修资金；（四）指导、监督业主大会和业主委员会依法履行职责；（五）采集、核查物业服务企业信用信息，建立相关物业管理档案；（六）组织开展相关工作人员培训；（七）调处矛盾纠纷；（八）法律、法规规定的其他工作。
清单义务适用
-/
def check_acefd529c497_6 : Rule := ⟨.duty, "县（市）区物业管理部门负责辖区内住宅小区物业管理活动的监督管理，并应当做好下列工作：", ["负责物业管理区域的划分", "指导街道办事处、乡镇人民政府依法开展相关工作", "监督、管理建筑物及其附属设施的维修资金", "指导、监督业主大会和业主委员会依法履行职责", "采集、核查物业服务企业信用信息，建立相关物业管理档案", "组织开展相关工作人员培训", "调处矛盾纠纷", "法律、法规规定的其他工作"]⟩
theorem rule_acefd529c497_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_acefd529c497_6.items[k]? = some s) (a : eligible e s) :
    review check_acefd529c497_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_acefd529c497_6 e k s h a
example : tests check_acefd529c497_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第七条（节选）　街道办事处、乡镇人民政府应当落实属地管理责任，协调、监督辖区内住宅小区物业管理活动，并应当做好下列工作：（一）组织、指导、协调业主大会的成立和业主委员会的选举、换届；（二）指导监督业主大会和业主委员会依法履行职责；（三）指导监督物业管理项目的移交和接管；（四）指导监督物业服务企业依法履行义务；（五）组织召集物业管理联席会议，调处矛盾纠纷；（六）法律、法规规定的其他工作。
清单义务适用
-/
def check_acefd529c497_7 : Rule := ⟨.duty, "街道办事处、乡镇人民政府应当落实属地管理责任，协调、监督辖区内住宅小区物业管理活动，并应当做好下列工作：", ["组织、指导、协调业主大会的成立和业主委员会的选举、换届", "指导监督业主大会和业主委员会依法履行职责", "指导监督物业管理项目的移交和接管", "指导监督物业服务企业依法履行义务", "组织召集物业管理联席会议，调处矛盾纠纷", "法律、法规规定的其他工作"]⟩
theorem rule_acefd529c497_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_acefd529c497_7.items[k]? = some s) (a : eligible e s) :
    review check_acefd529c497_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_acefd529c497_7 e k s h a
example : tests check_acefd529c497_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第四条（节选）　市、县（市）区人民政府应当做好下列工作：（一）加强对促进民营经济发展工作的领导，完善工作机制，加强统筹协调；（二）将民营经济发展纳入国民经济和社会发展规划，建立民营经济发展公共服务和保障体系；（三）设立民营经济发展专项资金，建立民营企业纾困救助基金；（四）以培育发展战略性新兴产业为引领，实施中小企业培育工程；（五）支持民营企业开展技术改造，推动企业实施高端制造、智能制造、绿色制造、精品制造、服务型制造，实现规模以上民营制造业企业技术改造全覆盖；（六）落实减税降费政策，降低企业成本，减轻企业负担；（七）实行政府采购首购制度，优化审批服务，支持民营企业创新发展；（八）支持民营企业加强管理人才队伍建设，引进人才、培训人才；（九）营造公平竞争环境，建立政府与民营经济组织长效沟通机制、企业服务机制，为民营企业实行精准服务。
清单义务适用
-/
def check_a9054735f30c_4 : Rule := ⟨.duty, "市、县（市）区人民政府应当做好下列工作：", ["加强对促进民营经济发展工作的领导，完善工作机制，加强统筹协调", "将民营经济发展纳入国民经济和社会发展规划，建立民营经济发展公共服务和保障体系", "设立民营经济发展专项资金，建立民营企业纾困救助基金", "以培育发展战略性新兴产业为引领，实施中小企业培育工程", "支持民营企业开展技术改造，推动企业实施高端制造、智能制造、绿色制造、精品制造、服务型制造，实现规模以上民营制造业企业技术改造全覆盖", "落实减税降费政策，降低企业成本，减轻企业负担", "实行政府采购首购制度，优化审批服务，支持民营企业创新发展", "支持民营企业加强管理人才队伍建设，引进人才、培训人才", "营造公平竞争环境，建立政府与民营经济组织长效沟通机制、企业服务机制，为民营企业实行精准服务"]⟩
theorem rule_a9054735f30c_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9054735f30c_4.items[k]? = some s) (a : eligible e s) :
    review check_a9054735f30c_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a9054735f30c_4 e k s h a
example : tests check_a9054735f30c_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第七条（节选）　居民委员会、村民委员会、业主委员会、物业服务企业应当做好下列工作：（一）开展依法养犬、文明养犬、防治狂犬病的宣传教育；（二）收集有关养犬的信息；（三）就本区域内养犬管理有关事项制定公约并监督执行；（四）劝阻违法养犬行为，调解因养犬引起的纠纷；（五）将犬只伤害人的有关信息在居民住宅区公示栏予以公示；（六）劝阻或者调解无效的，应当及时向有关部门报告。
清单义务适用
-/
def check_0ed234e1bec3_7 : Rule := ⟨.duty, "居民委员会、村民委员会、业主委员会、物业服务企业应当做好下列工作：", ["开展依法养犬、文明养犬、防治狂犬病的宣传教育", "收集有关养犬的信息", "就本区域内养犬管理有关事项制定公约并监督执行", "劝阻违法养犬行为，调解因养犬引起的纠纷", "将犬只伤害人的有关信息在居民住宅区公示栏予以公示", "劝阻或者调解无效的，应当及时向有关部门报告"]⟩
theorem rule_0ed234e1bec3_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_0ed234e1bec3_7.items[k]? = some s) (a : eligible e s) :
    review check_0ed234e1bec3_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0ed234e1bec3_7 e k s h a
example : tests check_0ed234e1bec3_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第二十七条（节选）　用人单位应当向劳动行政主管部门报送下列信息：（一）单位基本情况；（二）劳动者名册；（三）订立、解除、终止劳动合同情况；（四）岗位空缺情况；（五）工资发放情况；（六）缴纳社会保险费用情况；（七）使用劳务派遣用工情况；（八）劳动用工的其他信息。
清单义务适用
-/
def check_6b6e6808be09_27 : Rule := ⟨.duty, "用人单位应当向劳动行政主管部门报送下列信息：", ["单位基本情况", "劳动者名册", "订立、解除、终止劳动合同情况", "岗位空缺情况", "工资发放情况", "缴纳社会保险费用情况", "使用劳务派遣用工情况", "劳动用工的其他信息"]⟩
theorem rule_6b6e6808be09_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b6e6808be09_27.items[k]? = some s) (a : eligible e s) :
    review check_6b6e6808be09_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6b6e6808be09_27 e k s h a
example : tests check_6b6e6808be09_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十条（节选）　建设工程施工单位应当做好下列工作：（一）核实既有地下管线现状资料，按照施工方案和既有地下管线保护协议施工，依附于道路建设的，还应当按照道路建设单位安排的工期进行施工；（二）发现未查明的地下管线，应当立即停止施工，采取相应保护措施，并报告建设单位；（三）损坏既有地下管线的，应当立即停止施工，采取应急保护措施，并报告建设单位和管线单位；（四）配合做好地下管线相关测量工作；（五）其他依法应当做好的工作。
清单义务适用
-/
def check_7e4dea7042cf_20 : Rule := ⟨.duty, "建设工程施工单位应当做好下列工作：", ["核实既有地下管线现状资料，按照施工方案和既有地下管线保护协议施工，依附于道路建设的，还应当按照道路建设单位安排的工期进行施工", "发现未查明的地下管线，应当立即停止施工，采取相应保护措施，并报告建设单位", "损坏既有地下管线的，应当立即停止施工，采取应急保护措施，并报告建设单位和管线单位", "配合做好地下管线相关测量工作", "其他依法应当做好的工作"]⟩
theorem rule_7e4dea7042cf_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e4dea7042cf_20.items[k]? = some s) (a : eligible e s) :
    review check_7e4dea7042cf_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e4dea7042cf_20 e k s h a
example : tests check_7e4dea7042cf_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第三十九条（节选）　地下管线工程竣工验收备案前，地下管线建设单位应当向市、县（市）城乡建设行政主管部门报送下列资料：（一）地下管线工程项目准备阶段文件、监理文件、施工文件、竣工验收文件和竣工图；（二）符合地下管线综合管理信息系统入库要求的地下管线测量资料；（三）电子文件、工程照片、录像等其他资料。
清单义务适用
-/
def check_7e4dea7042cf_39 : Rule := ⟨.duty, "地下管线工程竣工验收备案前，地下管线建设单位应当向市、县（市）城乡建设行政主管部门报送下列资料：", ["地下管线工程项目准备阶段文件、监理文件、施工文件、竣工验收文件和竣工图", "符合地下管线综合管理信息系统入库要求的地下管线测量资料", "电子文件、工程照片、录像等其他资料"]⟩
theorem rule_7e4dea7042cf_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e4dea7042cf_39.items[k]? = some s) (a : eligible e s) :
    review check_7e4dea7042cf_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e4dea7042cf_39 e k s h a
example : tests check_7e4dea7042cf_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十八条（节选）　地下综合管廊运营管理单位应当做好下列工作：（一）建立地下综合管廊安全管理制度；（二）养护和维修地下综合管廊，定期检测、评估；（三）及时消除安全隐患；（四）配合和协助入廊管线单位施工、巡查、养护和维修；（五）制定应急预案并定期组织演练；（六）法律、法规规定的其他工作。
清单义务适用
-/
def check_b6de4ce093af_18 : Rule := ⟨.duty, "地下综合管廊运营管理单位应当做好下列工作：", ["建立地下综合管廊安全管理制度", "养护和维修地下综合管廊，定期检测、评估", "及时消除安全隐患", "配合和协助入廊管线单位施工、巡查、养护和维修", "制定应急预案并定期组织演练", "法律、法规规定的其他工作"]⟩
theorem rule_b6de4ce093af_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_b6de4ce093af_18.items[k]? = some s) (a : eligible e s) :
    review check_b6de4ce093af_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b6de4ce093af_18 e k s h a
example : tests check_b6de4ce093af_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十九条（节选）　入廊管线单位应当做好下列工作：（一）建立管线安全管理制度；（二）对管线进行巡查、维护；（三）在地下综合管廊内从事明火等存在安全隐患作业的，应当制定符合消防安全的施工方案，并征得地下综合管廊运营管理单位同意；（四）制定应急预案，配合地下综合管廊运营管理单位开展应急演练；（五）法律、法规规定的其他工作。
清单义务适用
-/
def check_b6de4ce093af_19 : Rule := ⟨.duty, "入廊管线单位应当做好下列工作：", ["建立管线安全管理制度", "对管线进行巡查、维护", "在地下综合管廊内从事明火等存在安全隐患作业的，应当制定符合消防安全的施工方案，并征得地下综合管廊运营管理单位同意", "制定应急预案，配合地下综合管廊运营管理单位开展应急演练", "法律、法规规定的其他工作"]⟩
theorem rule_b6de4ce093af_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_b6de4ce093af_19.items[k]? = some s) (a : eligible e s) :
    review check_b6de4ce093af_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b6de4ce093af_19 e k s h a
example : tests check_b6de4ce093af_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第七条（节选）　市、县（市）区人民政府应当做好下列工作：（一）将居家养老服务工作纳入国民经济和社会发展规划；（二）统筹协调居家养老服务工作，明确各有关部门的职责、任务，完善工作机制，并纳入年度目标责任制考核；（三）建立与老年人口增长和经济社会发展水平相适应的居家养老财政保障机制；（四）将居家养老基本公共服务纳入政府购买服务指导性目录；（五）完善与居家养老有关的基本养老保险、基本医疗保险、最低生活保障等社会保障制度；（六）统筹规划、按标准配置居家养老服务设施；（七）培育养老服务产业，完善扶持政策，引导、鼓励企业事业单位和其他组织开展居家养老服务；（八）建立为老年人服务公益性岗位补贴制度；（九）支持建设乡镇、街道、行政村、社区老年学校；（十）支持建立职业化、专业化居家养老服务队伍。
清单义务适用
-/
def check_de787ca0874e_7 : Rule := ⟨.duty, "市、县（市）区人民政府应当做好下列工作：", ["将居家养老服务工作纳入国民经济和社会发展规划", "统筹协调居家养老服务工作，明确各有关部门的职责、任务，完善工作机制，并纳入年度目标责任制考核", "建立与老年人口增长和经济社会发展水平相适应的居家养老财政保障机制", "将居家养老基本公共服务纳入政府购买服务指导性目录", "完善与居家养老有关的基本养老保险、基本医疗保险、最低生活保障等社会保障制度", "统筹规划、按标准配置居家养老服务设施", "培育养老服务产业，完善扶持政策，引导、鼓励企业事业单位和其他组织开展居家养老服务", "建立为老年人服务公益性岗位补贴制度", "支持建设乡镇、街道、行政村、社区老年学校", "支持建立职业化、专业化居家养老服务队伍"]⟩
theorem rule_de787ca0874e_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_de787ca0874e_7.items[k]? = some s) (a : eligible e s) :
    review check_de787ca0874e_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de787ca0874e_7 e k s h a
example : tests check_de787ca0874e_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当做好下列工作：（一）通过配备养老服务工作人员或者政府购买服务等方式，加强居家养老服务工作；（二）指导居民委员会、村民委员会开展居家养老服务；（三）督促本区域内的各类养老服务机构、医疗卫生机构、志愿服务组织、企业事业单位以及其他组织依法开展居家养老服务工作；（四）配合有关部门建立居家养老服务网络；（五）建设、运营、维护居家养老服务设施；（六）开展其他居家养老服务。
清单义务适用
-/
def check_de787ca0874e_8 : Rule := ⟨.duty, "乡镇人民政府、街道办事处应当做好下列工作：", ["通过配备养老服务工作人员或者政府购买服务等方式，加强居家养老服务工作", "指导居民委员会、村民委员会开展居家养老服务", "督促本区域内的各类养老服务机构、医疗卫生机构、志愿服务组织、企业事业单位以及其他组织依法开展居家养老服务工作", "配合有关部门建立居家养老服务网络", "建设、运营、维护居家养老服务设施", "开展其他居家养老服务"]⟩
theorem rule_de787ca0874e_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_de787ca0874e_8.items[k]? = some s) (a : eligible e s) :
    review check_de787ca0874e_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de787ca0874e_8 e k s h a
example : tests check_de787ca0874e_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第九条（节选）　市、县（市）区民政行政主管部门负责本行政区域居家养老服务的指导、监督、管理，并应当做好下列工作：（一）制定居家养老服务行业的有关制度，指导和督促有关部门、社会组织依法做好居家养老服务工作；（二）建立居家养老服务评估制度、居家养老服务机构等级评定制度，并纳入社会诚信建设体系；（三）确定老年人服务需求类型、照料护理等级和养老服务补贴标准以及居家养老服务机构享受的有关优惠待遇；（四）加强居家养老服务宣传，倡导良好家风，营造尊老、爱老、助老的社会氛围。
清单义务适用
-/
def check_de787ca0874e_9 : Rule := ⟨.duty, "市、县（市）区民政行政主管部门负责本行政区域居家养老服务的指导、监督、管理，并应当做好下列工作：", ["制定居家养老服务行业的有关制度，指导和督促有关部门、社会组织依法做好居家养老服务工作", "建立居家养老服务评估制度、居家养老服务机构等级评定制度，并纳入社会诚信建设体系", "确定老年人服务需求类型、照料护理等级和养老服务补贴标准以及居家养老服务机构享受的有关优惠待遇", "加强居家养老服务宣传，倡导良好家风，营造尊老、爱老、助老的社会氛围"]⟩
theorem rule_de787ca0874e_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_de787ca0874e_9.items[k]? = some s) (a : eligible e s) :
    review check_de787ca0874e_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de787ca0874e_9 e k s h a
example : tests check_de787ca0874e_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十一条（节选）　市、县（市）区医疗保障部门应当做好下列工作：（一）建立基本医疗用药保险报销工作机制，将居家发生符合规定的医疗费用纳入基本医疗保险保障范围；（二）将符合条件的养老机构设置的医疗卫生机构，按照规定纳入基本医疗保险定点范围；（三）逐步实施长期护理保险制度，为符合条件老年人提供基本护理和生活照料。
清单义务适用
-/
def check_de787ca0874e_11 : Rule := ⟨.duty, "市、县（市）区医疗保障部门应当做好下列工作：", ["建立基本医疗用药保险报销工作机制，将居家发生符合规定的医疗费用纳入基本医疗保险保障范围", "将符合条件的养老机构设置的医疗卫生机构，按照规定纳入基本医疗保险定点范围", "逐步实施长期护理保险制度，为符合条件老年人提供基本护理和生活照料"]⟩
theorem rule_de787ca0874e_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_de787ca0874e_11.items[k]? = some s) (a : eligible e s) :
    review check_de787ca0874e_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de787ca0874e_11 e k s h a
example : tests check_de787ca0874e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十二条（节选）　市、县（市）区人力资源和社会保障部门应当做好下列工作：（一）为长期照顾失能老年人的赡养人、扶养人或者其他人员，提供护理培训；（二）支持养老服务技能教育，将居家养老服务人员技能培训纳入城乡就业培训体系，开展职业技能培训；（三）实行从业人员等级认定制度，建立居家养老服务专业人才的评价和激励机制；（四）扩大养老保险覆盖面，逐步实现基本养老保险法定人员全覆盖，保障领取待遇人员基本生活；（五）指导居家养老服务机构遵守劳动保障相关法律、法规及规章，对居家养老服务机构的劳动用工进行监督检查。
清单义务适用
-/
def check_de787ca0874e_12 : Rule := ⟨.duty, "市、县（市）区人力资源和社会保障部门应当做好下列工作：", ["为长期照顾失能老年人的赡养人、扶养人或者其他人员，提供护理培训", "支持养老服务技能教育，将居家养老服务人员技能培训纳入城乡就业培训体系，开展职业技能培训", "实行从业人员等级认定制度，建立居家养老服务专业人才的评价和激励机制", "扩大养老保险覆盖面，逐步实现基本养老保险法定人员全覆盖，保障领取待遇人员基本生活", "指导居家养老服务机构遵守劳动保障相关法律、法规及规章，对居家养老服务机构的劳动用工进行监督检查"]⟩
theorem rule_de787ca0874e_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_de787ca0874e_12.items[k]? = some s) (a : eligible e s) :
    review check_de787ca0874e_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de787ca0874e_12 e k s h a
example : tests check_de787ca0874e_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第七条（节选）　规划预留的学校建设用地应当符合下列标准：（一）每一万人口区域内预留一所二十四个班规模的小学建设用地；（二）每二万人口区域内预留一所三十六个班规模的中学建设用地。
清单义务适用
-/
def check_86919fe9a9e0_7 : Rule := ⟨.duty, "规划预留的学校建设用地应当符合下列标准：", ["每一万人口区域内预留一所二十四个班规模的小学建设用地", "每二万人口区域内预留一所三十六个班规模的中学建设用地"]⟩
theorem rule_86919fe9a9e0_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_86919fe9a9e0_7.items[k]? = some s) (a : eligible e s) :
    review check_86919fe9a9e0_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_86919fe9a9e0_7 e k s h a
example : tests check_86919fe9a9e0_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第三十条（节选）　单位或个人从事机动车辆清洗的，应当具备下列条件并到市政管理部门办理审批手续：（一）有符合专项规划布点要求的经营场地；（二）具备污水沉淀、油污处理设施；（三）有经培训合格的从业人员；（四）有与经营规模相适应的清洗设备。
清单义务适用
-/
def check_bf2c6b460b4e_30 : Rule := ⟨.duty, "单位或个人从事机动车辆清洗的，应当具备下列条件并到市政管理部门办理审批手续：", ["有符合专项规划布点要求的经营场地", "具备污水沉淀、油污处理设施", "有经培训合格的从业人员", "有与经营规模相适应的清洗设备"]⟩
theorem rule_bf2c6b460b4e_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_bf2c6b460b4e_30.items[k]? = some s) (a : eligible e s) :
    review check_bf2c6b460b4e_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bf2c6b460b4e_30 e k s h a
example : tests check_bf2c6b460b4e_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第十三条（节选）　志愿服务组织应当做好下列工作：（一）建立志愿者注册制度，为志愿者配发标识和证件；（二）组织和指导志愿服务活动；（三）负责志愿者招募、培训、服务记录、考核、表彰等工作，发布志愿服务相关信息；（四）对志愿服务的内容进行风险评估，为志愿者参与志愿服务活动提供必要的帮助，维护其合法权益；（五）筹集、接受、使用和管理志愿服务的资金、物资；（六）开展志愿服务的宣传与交流活动；（七）志愿服务组织章程规定的其他职责。
清单义务适用
-/
def check_badc40058ed6_13 : Rule := ⟨.duty, "志愿服务组织应当做好下列工作：", ["建立志愿者注册制度，为志愿者配发标识和证件", "组织和指导志愿服务活动", "负责志愿者招募、培训、服务记录、考核、表彰等工作，发布志愿服务相关信息", "对志愿服务的内容进行风险评估，为志愿者参与志愿服务活动提供必要的帮助，维护其合法权益", "筹集、接受、使用和管理志愿服务的资金、物资", "开展志愿服务的宣传与交流活动", "志愿服务组织章程规定的其他职责"]⟩
theorem rule_badc40058ed6_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_badc40058ed6_13.items[k]? = some s) (a : eligible e s) :
    review check_badc40058ed6_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_badc40058ed6_13 e k s h a
example : tests check_badc40058ed6_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第七条（节选）　市、县（市）区精神文明建设工作机构负责本区域内的文明行为促进工作，应当做好下列工作：（一）制定文明行为促进工作规划和计划；（二）指导、协调、督促、检查和考核有关部门开展文明行为促进工作；（三）建立文明行为促进工作目标责任制和考评制度；（四）定期评估和通报本条例的实施情况；（五）办理对文明行为促进工作的建议、投诉；（六）依法应当做好的其他工作。
清单义务适用
-/
def check_78a127bf9176_7 : Rule := ⟨.duty, "市、县（市）区精神文明建设工作机构负责本区域内的文明行为促进工作，应当做好下列工作：", ["制定文明行为促进工作规划和计划", "指导、协调、督促、检查和考核有关部门开展文明行为促进工作", "建立文明行为促进工作目标责任制和考评制度", "定期评估和通报本条例的实施情况", "办理对文明行为促进工作的建议、投诉", "依法应当做好的其他工作"]⟩
theorem rule_78a127bf9176_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_78a127bf9176_7.items[k]? = some s) (a : eligible e s) :
    review check_78a127bf9176_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_78a127bf9176_7 e k s h a
example : tests check_78a127bf9176_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十条（节选）　公民应当遵守下列公共环境行为规范：（一）咳嗽、打喷嚏时遮掩口鼻，患有感冒或者其他呼吸道类传染性疾病时佩戴口罩或者采取其他有效遮挡、防护措施；（二）按照规定分类投放生活垃圾；（三）开展野外聚餐、宿营、垂钓等户外活动时，自行清理垃圾；（四）使用公共卫生间时，爱护设施、保持卫生、即时冲水、节约用水；（五）爱护公共场所花草树木和景观设施；（六）爱护国家交通、电力、通讯、消防、国防和市政等公共设施；（七）法律、法规中规定的其他行为规范。
清单义务适用
-/
def check_78a127bf9176_10 : Rule := ⟨.duty, "公民应当遵守下列公共环境行为规范：", ["咳嗽、打喷嚏时遮掩口鼻，患有感冒或者其他呼吸道类传染性疾病时佩戴口罩或者采取其他有效遮挡、防护措施", "按照规定分类投放生活垃圾", "开展野外聚餐、宿营、垂钓等户外活动时，自行清理垃圾", "使用公共卫生间时，爱护设施、保持卫生、即时冲水、节约用水", "爱护公共场所花草树木和景观设施", "爱护国家交通、电力、通讯、消防、国防和市政等公共设施", "法律、法规中规定的其他行为规范"]⟩
theorem rule_78a127bf9176_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_78a127bf9176_10.items[k]? = some s) (a : eligible e s) :
    review check_78a127bf9176_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_78a127bf9176_10 e k s h a
example : tests check_78a127bf9176_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十二条（节选）　公民应当遵守下列公共秩序行为规范：（一）在公共场所语言文明，轻声接打电话；（二）等候公共服务、使用公共设施、参加公共活动时，相互礼让，依次排队，上下楼梯时靠右侧行走；（三）观看电影、演出和各类比赛时，保持现场秩序和整洁，电影、演出和各类比赛结束后有序离场；（四）遵守医疗秩序，医护人员与患者相互尊重；（五）法律、法规中规定的其他行为规范。
清单义务适用
-/
def check_78a127bf9176_12 : Rule := ⟨.duty, "公民应当遵守下列公共秩序行为规范：", ["在公共场所语言文明，轻声接打电话", "等候公共服务、使用公共设施、参加公共活动时，相互礼让，依次排队，上下楼梯时靠右侧行走", "观看电影、演出和各类比赛时，保持现场秩序和整洁，电影、演出和各类比赛结束后有序离场", "遵守医疗秩序，医护人员与患者相互尊重", "法律、法规中规定的其他行为规范"]⟩
theorem rule_78a127bf9176_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_78a127bf9176_12.items[k]? = some s) (a : eligible e s) :
    review check_78a127bf9176_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_78a127bf9176_12 e k s h a
example : tests check_78a127bf9176_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十六条（节选）　公民应当遵守下列旅游行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）服从景区景点管理，不从事危害他人以及自身人身财产安全的活动；（三）爱护旅游场所的自然环境、自然景观、文物古迹和公共设施，不刻划、涂污、损毁、破坏文物古迹；（四）法律、法规中规定的其他行为规范。
清单义务适用
-/
def check_78a127bf9176_16 : Rule := ⟨.duty, "公民应当遵守下列旅游行为规范：", ["尊重当地风俗习惯、文化传统和宗教信仰", "服从景区景点管理，不从事危害他人以及自身人身财产安全的活动", "爱护旅游场所的自然环境、自然景观、文物古迹和公共设施，不刻划、涂污、损毁、破坏文物古迹", "法律、法规中规定的其他行为规范"]⟩
theorem rule_78a127bf9176_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_78a127bf9176_16.items[k]? = some s) (a : eligible e s) :
    review check_78a127bf9176_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_78a127bf9176_16 e k s h a
example : tests check_78a127bf9176_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十九条（节选）　公民应当遵守下列家庭行为规范：（一）家庭成员应当尊重、赡养老年人，分开居住的，赡养人应当经常看望或者问候老年人；（二）夫妻之间互相忠实，互相尊重，家庭成员之间互相关爱、互相帮助，维护平等、和睦、文明的家庭关系；（三）父母或者其他监护人应当履行对未成年人的监护职责和抚养义务，教育、引导未成年人遵守文明行为规范，养成文明行为习惯；（四）对家庭成员中的残疾人应当履行扶养义务，鼓励和帮助其增强自立能力；（五）法律、法规中规定的其他行为规范。
清单义务适用
-/
def check_78a127bf9176_19 : Rule := ⟨.duty, "公民应当遵守下列家庭行为规范：", ["家庭成员应当尊重、赡养老年人，分开居住的，赡养人应当经常看望或者问候老年人", "夫妻之间互相忠实，互相尊重，家庭成员之间互相关爱、互相帮助，维护平等、和睦、文明的家庭关系", "父母或者其他监护人应当履行对未成年人的监护职责和抚养义务，教育、引导未成年人遵守文明行为规范，养成文明行为习惯", "对家庭成员中的残疾人应当履行扶养义务，鼓励和帮助其增强自立能力", "法律、法规中规定的其他行为规范"]⟩
theorem rule_78a127bf9176_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_78a127bf9176_19.items[k]? = some s) (a : eligible e s) :
    review check_78a127bf9176_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_78a127bf9176_19 e k s h a
example : tests check_78a127bf9176_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十一条（节选）　公民应当遵守下列网络行为规范：（一）不利用网络诋毁、侮辱他人；（二）不编造、发布和传播虚假、低俗、淫秽、暴力、恐怖等信息；（三）不利用网络从事侵害他人隐私、知识产权和其他合法权益等活动；（四）不接纳未成年人进入上网服务营业场所；（五）法律、法规中规定的其他行为规范。
清单义务适用
-/
def check_78a127bf9176_21 : Rule := ⟨.duty, "公民应当遵守下列网络行为规范：", ["不利用网络诋毁、侮辱他人", "不编造、发布和传播虚假、低俗、淫秽、暴力、恐怖等信息", "不利用网络从事侵害他人隐私、知识产权和其他合法权益等活动", "不接纳未成年人进入上网服务营业场所", "法律、法规中规定的其他行为规范"]⟩
theorem rule_78a127bf9176_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_78a127bf9176_21.items[k]? = some s) (a : eligible e s) :
    review check_78a127bf9176_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_78a127bf9176_21 e k s h a
example : tests check_78a127bf9176_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第五条（节选）　市、县（市、区）人民政府应当做好下列工作：（一）将文物保护事业纳入本级国民经济和社会发展规划，文物保护所需经费列入本级财政预算予以保障；（二）设立文物保护委员会，研究、协调、解决文物保护工作中的重大问题。
清单义务适用
-/
def check_c88ce677dfa7_5 : Rule := ⟨.duty, "市、县（市、区）人民政府应当做好下列工作：", ["将文物保护事业纳入本级国民经济和社会发展规划，文物保护所需经费列入本级财政预算予以保障", "设立文物保护委员会，研究、协调、解决文物保护工作中的重大问题"]⟩
theorem rule_c88ce677dfa7_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_c88ce677dfa7_5.items[k]? = some s) (a : eligible e s) :
    review check_c88ce677dfa7_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c88ce677dfa7_5 e k s h a
example : tests check_c88ce677dfa7_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十八条（节选）　总河长、副总河长应当做好下列工作：（一）协调解决河道管理保护重大问题，组织对河道管理范围内突出问题进行依法整治，协调上下游、左右岸实行联合防护和管控；（二）组织辖区内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、执法监督等工作；（三）监督、检查下一级总河长、河长和有关部门履行职责情况，对目标任务完成情况进行考核和激励问责；（四）法律、法规规定的其他工作。
清单义务适用
-/
def check_537a7c9d3a5a_28 : Rule := ⟨.duty, "总河长、副总河长应当做好下列工作：", ["协调解决河道管理保护重大问题，组织对河道管理范围内突出问题进行依法整治，协调上下游、左右岸实行联合防护和管控", "组织辖区内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、执法监督等工作", "监督、检查下一级总河长、河长和有关部门履行职责情况，对目标任务完成情况进行考核和激励问责", "法律、法规规定的其他工作"]⟩
theorem rule_537a7c9d3a5a_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_537a7c9d3a5a_28.items[k]? = some s) (a : eligible e s) :
    review check_537a7c9d3a5a_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_537a7c9d3a5a_28 e k s h a
example : tests check_537a7c9d3a5a_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第三十一条（节选）　市、县（市）区河长制办事机构设在本级人民政府水行政主管部门，应当做好下列工作：（一）组织实施河长制具体工作；（二）办理河长会议的日常事务；（三）落实总河长、副总河长、河长确定的事项；（四）拟订河长制管理制度并组织实施考核；（五）其他与河长制有关的事项。
清单义务适用
-/
def check_537a7c9d3a5a_31 : Rule := ⟨.duty, "市、县（市）区河长制办事机构设在本级人民政府水行政主管部门，应当做好下列工作：", ["组织实施河长制具体工作", "办理河长会议的日常事务", "落实总河长、副总河长、河长确定的事项", "拟订河长制管理制度并组织实施考核", "其他与河长制有关的事项"]⟩
theorem rule_537a7c9d3a5a_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_537a7c9d3a5a_31.items[k]? = some s) (a : eligible e s) :
    review check_537a7c9d3a5a_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_537a7c9d3a5a_31 e k s h a
example : tests check_537a7c9d3a5a_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第二十六条（节选）　互联网租赁非机动车运营企业应当做好下列工作：（一）加强日常停放、调度管理，运用现代信息技术手段规范停放，及时平衡区域潮汐时段车辆供给；（二）建立日常巡查制度，每日清理未在停放点停放车辆和损坏、废弃车辆；（三）为电动自行车配备安全头盔，并提示驾驶人佩戴；（四）法律、法规规定的其他工作。
清单义务适用
-/
def check_a761f4bb454d_26 : Rule := ⟨.duty, "互联网租赁非机动车运营企业应当做好下列工作：", ["加强日常停放、调度管理，运用现代信息技术手段规范停放，及时平衡区域潮汐时段车辆供给", "建立日常巡查制度，每日清理未在停放点停放车辆和损坏、废弃车辆", "为电动自行车配备安全头盔，并提示驾驶人佩戴", "法律、法规规定的其他工作"]⟩
theorem rule_a761f4bb454d_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_a761f4bb454d_26.items[k]? = some s) (a : eligible e s) :
    review check_a761f4bb454d_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a761f4bb454d_26 e k s h a
example : tests check_a761f4bb454d_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第三条（节选）　市、县（市）区人民政府对本辖区饮用水水源的水环境质量负责，并应当做好下列工作：（一）将饮用水水源保护纳入国民经济和社会发展规划；（二）建立饮用水水源环境保护协调机制，合理调整饮用水水源保护地区的产业结构和布局；（三）建设备用水源或者应急水源；（四）加大对饮用水水源保护的投入，重点支持饮用水水源保护项目等工作；（五）其他依法应当做好的工作。
清单义务适用
-/
def check_a377b3df02c0_3 : Rule := ⟨.duty, "市、县（市）区人民政府对本辖区饮用水水源的水环境质量负责，并应当做好下列工作：", ["将饮用水水源保护纳入国民经济和社会发展规划", "建立饮用水水源环境保护协调机制，合理调整饮用水水源保护地区的产业结构和布局", "建设备用水源或者应急水源", "加大对饮用水水源保护的投入，重点支持饮用水水源保护项目等工作", "其他依法应当做好的工作"]⟩
theorem rule_a377b3df02c0_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_a377b3df02c0_3.items[k]? = some s) (a : eligible e s) :
    review check_a377b3df02c0_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a377b3df02c0_3 e k s h a
example : tests check_a377b3df02c0_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第十九条（节选）　市生态环境主管部门应当依法做好下列工作：（一）加强对饮用水水源保护区以及相关流域、区域内污染物排放情况的监督检查；（二）建立饮用水水源水质监测信息系统，定期开展监测并发布有关饮用水水源水质的信息；（三）监督指导饮用水水源保护区农业面源污染治理；（四）饮用水水源保护区畜禽养殖污染防治的统一监督管理。
清单义务适用
-/
def check_a377b3df02c0_19 : Rule := ⟨.duty, "市生态环境主管部门应当依法做好下列工作：", ["加强对饮用水水源保护区以及相关流域、区域内污染物排放情况的监督检查", "建立饮用水水源水质监测信息系统，定期开展监测并发布有关饮用水水源水质的信息", "监督指导饮用水水源保护区农业面源污染治理", "饮用水水源保护区畜禽养殖污染防治的统一监督管理"]⟩
theorem rule_a377b3df02c0_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_a377b3df02c0_19.items[k]? = some s) (a : eligible e s) :
    review check_a377b3df02c0_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a377b3df02c0_19 e k s h a
example : tests check_a377b3df02c0_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
