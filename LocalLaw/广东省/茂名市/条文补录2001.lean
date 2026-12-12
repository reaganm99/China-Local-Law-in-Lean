import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第十一条（节选）　剧本娱乐经营场所的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：（一）在营业期间安排员工值班，设置游玩场景全覆盖的二十四小时可视监控系统，监控值班区不得设置在游玩场景区域；（二）每局剧本娱乐活动开始前告知参与者消防安全风险、注意事项和紧急情况下的安全疏散路线；（三）每局剧本娱乐活动结束后进行一次防火巡查，营业结束后对重点部位进行全面检查并切断非必要电源；（四）国家、省和本市规定的其他消防安全责任。
清单义务适用
-/
def check_070dc95d1ae0_11 : Rule := ⟨.duty, "剧本娱乐经营场所的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：", ["在营业期间安排员工值班，设置游玩场景全覆盖的二十四小时可视监控系统，监控值班区不得设置在游玩场景区域", "每局剧本娱乐活动开始前告知参与者消防安全风险、注意事项和紧急情况下的安全疏散路线", "每局剧本娱乐活动结束后进行一次防火巡查，营业结束后对重点部位进行全面检查并切断非必要电源", "国家、省和本市规定的其他消防安全责任"]⟩
theorem rule_070dc95d1ae0_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_070dc95d1ae0_11.items[k]? = some s) (a : eligible e s) :
    review check_070dc95d1ae0_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_070dc95d1ae0_11 e k s h a
example : tests check_070dc95d1ae0_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第十二条（节选）　点播影院的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：（一）在营业期间安排员工值班，在火灾发生时立即组织人员疏散；（二）在影厅设置声光报警装置，在观影开始前播放火灾风险防范、安全疏散等提示；（三）在观影结束后对影厅进行防火检查，并建立检查台账；（四）国家、省和本市规定的其他消防安全责任。
清单义务适用
-/
def check_070dc95d1ae0_12 : Rule := ⟨.duty, "点播影院的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：", ["在营业期间安排员工值班，在火灾发生时立即组织人员疏散", "在影厅设置声光报警装置，在观影开始前播放火灾风险防范、安全疏散等提示", "在观影结束后对影厅进行防火检查，并建立检查台账", "国家、省和本市规定的其他消防安全责任"]⟩
theorem rule_070dc95d1ae0_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_070dc95d1ae0_12.items[k]? = some s) (a : eligible e s) :
    review check_070dc95d1ae0_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_070dc95d1ae0_12 e k s h a
example : tests check_070dc95d1ae0_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第十三条（节选）　产后康养服务机构、医养结合服务机构的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：（一）确定巡查的人员、内容、部位和频次，进行每日防火巡查，加强夜间巡查；（二）每月至少开展一次防火检查，并做好检查记录；（三）在灭火和应急疏散预案中明确火灾发生时保护产妇、婴幼儿、老人、患者等人员的责任人及相应措施，每半年至少组织一次消防演练；（四）对员工进行上岗前消防安全培训，每半年至少开展一次消防安全培训和消防演练；（五）国家、省和本市规定的其他消防安全责任。
清单义务适用
-/
def check_070dc95d1ae0_13 : Rule := ⟨.duty, "产后康养服务机构、医养结合服务机构的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：", ["确定巡查的人员、内容、部位和频次，进行每日防火巡查，加强夜间巡查", "每月至少开展一次防火检查，并做好检查记录", "在灭火和应急疏散预案中明确火灾发生时保护产妇、婴幼儿、老人、患者等人员的责任人及相应措施，每半年至少组织一次消防演练", "对员工进行上岗前消防安全培训，每半年至少开展一次消防安全培训和消防演练", "国家、省和本市规定的其他消防安全责任"]⟩
theorem rule_070dc95d1ae0_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_070dc95d1ae0_13.items[k]? = some s) (a : eligible e s) :
    review check_070dc95d1ae0_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_070dc95d1ae0_13 e k s h a
example : tests check_070dc95d1ae0_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第十四条（节选）　校外托管机构、校外培训机构的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：（一）托管机构的托管人数应当与场所的疏散能力相适应；（二）对员工进行上岗前消防安全培训，每季度对全体员工至少开展一次消防安全培训；（三）对学生入托或者开班前至少开展一次消防安全教育培训；（四）每季度至少开展一次消防演练；（五）国家、省和本市规定的其他消防安全责任。
清单义务适用
-/
def check_070dc95d1ae0_14 : Rule := ⟨.duty, "校外托管机构、校外培训机构的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：", ["托管机构的托管人数应当与场所的疏散能力相适应", "对员工进行上岗前消防安全培训，每季度对全体员工至少开展一次消防安全培训", "对学生入托或者开班前至少开展一次消防安全教育培训", "每季度至少开展一次消防演练", "国家、省和本市规定的其他消防安全责任"]⟩
theorem rule_070dc95d1ae0_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_070dc95d1ae0_14.items[k]? = some s) (a : eligible e s) :
    review check_070dc95d1ae0_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_070dc95d1ae0_14 e k s h a
example : tests check_070dc95d1ae0_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第十五条（节选）　民宿经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：（一）在客房内按照住宿人数配备手电筒、过滤式防毒面罩等器材及使用说明；（二）按照有关国家标准的规定，在使用燃气的厨房安装可燃气体探测器；（三）按照楼层、区域确定疏散引导员，负责在火灾发生时组织、引导在场人员安全疏散；（四）国家、省和本市规定的其他消防安全责任。
清单义务适用
-/
def check_070dc95d1ae0_15 : Rule := ⟨.duty, "民宿经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：", ["在客房内按照住宿人数配备手电筒、过滤式防毒面罩等器材及使用说明", "按照有关国家标准的规定，在使用燃气的厨房安装可燃气体探测器", "按照楼层、区域确定疏散引导员，负责在火灾发生时组织、引导在场人员安全疏散", "国家、省和本市规定的其他消防安全责任"]⟩
theorem rule_070dc95d1ae0_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_070dc95d1ae0_15.items[k]? = some s) (a : eligible e s) :
    review check_070dc95d1ae0_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_070dc95d1ae0_15 e k s h a
example : tests check_070dc95d1ae0_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第六条（节选）　镇人民政府负责本行政区域内村庄规划建设管理工作，履行以下职责：（一）村庄规划的组织编制、实施、修改和管理；（二）村庄建设巡查等日常监督管理；（三）村庄资源和环境保护、民俗文化保护、公共服务设施和基础设施保护；（四）建立村庄规划、村庄建设档案；（五）开展法律、法规规定的村庄规划建设管理的其他工作。
清单职责适用
-/
def check_666a5303770d_6 : Rule := ⟨.responsibility, "镇人民政府负责本行政区域内村庄规划建设管理工作，履行以下职责：", ["村庄规划的组织编制、实施、修改和管理", "村庄建设巡查等日常监督管理", "村庄资源和环境保护、民俗文化保护、公共服务设施和基础设施保护", "建立村庄规划、村庄建设档案", "开展法律、法规规定的村庄规划建设管理的其他工作"]⟩
theorem rule_666a5303770d_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_666a5303770d_6.items[k]? = some s) (a : eligible e s) :
    review check_666a5303770d_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_666a5303770d_6 e k s h a
example : tests check_666a5303770d_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十八条（节选）　产生餐厨垃圾的宾馆、饭店、餐馆以及机关、学校、医院等企事业单位应当遵守以下规定：（一）将餐厨垃圾交由具备相应资质条件的单位收集、运输、处理；（二）单独收集、存放餐厨垃圾，不得混入其他类别的生活垃圾，保持餐厨垃圾收集容器的完好和密闭，保证收集容器及周边环境的干净整洁，并配合收集、运输单位做好收集容器的清洗工作；（三）餐厨垃圾从产生起十二个小时内交给餐厨垃圾收集、运输单位进行收集、运输；（四）法律、法规规定的其他要求。
清单义务适用
-/
def check_c7d9b1925f80_18 : Rule := ⟨.duty, "产生餐厨垃圾的宾馆、饭店、餐馆以及机关、学校、医院等企事业单位应当遵守以下规定：", ["将餐厨垃圾交由具备相应资质条件的单位收集、运输、处理", "单独收集、存放餐厨垃圾，不得混入其他类别的生活垃圾，保持餐厨垃圾收集容器的完好和密闭，保证收集容器及周边环境的干净整洁，并配合收集、运输单位做好收集容器的清洗工作", "餐厨垃圾从产生起十二个小时内交给餐厨垃圾收集、运输单位进行收集、运输", "法律、法规规定的其他要求"]⟩
theorem rule_c7d9b1925f80_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7d9b1925f80_18.items[k]? = some s) (a : eligible e s) :
    review check_c7d9b1925f80_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c7d9b1925f80_18 e k s h a
example : tests check_c7d9b1925f80_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第二十四条（节选）　厨余垃圾收集、运输单位应当遵守以下规定：（一）按照协议收集、运输餐厨垃圾；（二）遵守环境卫生作业标准和规范，保持收集、运输作业区域环境整洁；（三）配备密闭厨余垃圾收集、运输车辆，保证相关功能和设备正常使用，保持车况良好、车容整洁；（四）运输过程中不得沿途丢弃、遗撒厨余垃圾以及滴漏污水；（五）法律、法规规定的其他要求。
清单义务适用
-/
def check_c7d9b1925f80_24 : Rule := ⟨.duty, "厨余垃圾收集、运输单位应当遵守以下规定：", ["按照协议收集、运输餐厨垃圾", "遵守环境卫生作业标准和规范，保持收集、运输作业区域环境整洁", "配备密闭厨余垃圾收集、运输车辆，保证相关功能和设备正常使用，保持车况良好、车容整洁", "运输过程中不得沿途丢弃、遗撒厨余垃圾以及滴漏污水", "法律、法规规定的其他要求"]⟩
theorem rule_c7d9b1925f80_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7d9b1925f80_24.items[k]? = some s) (a : eligible e s) :
    review check_c7d9b1925f80_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c7d9b1925f80_24 e k s h a
example : tests check_c7d9b1925f80_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第二十六条（节选）　厨余垃圾处理单位在处理服务过程中，应当遵守以下规定：（一）保证配备的厨余垃圾处理设施及设备运行良好，保持周边环境整洁；（二）按照协议的约定接收和处理厨余垃圾；（三）严格遵守环境保护的有关规定，采取措施防止厨余垃圾处理过程中产生的废水、废气、废渣、粉尘、噪声等造成二次污染，处理过程中的废渣、废水等应当形成产生和流向记录并纳入台账；（四）按照要求进行环境影响监测，定期对处理设施的性能和指标进行检测和评价，检测和评价结果应纳入台账；（五）法律、法规规定的其他要求。
清单义务适用
-/
def check_c7d9b1925f80_26 : Rule := ⟨.duty, "厨余垃圾处理单位在处理服务过程中，应当遵守以下规定：", ["保证配备的厨余垃圾处理设施及设备运行良好，保持周边环境整洁", "按照协议的约定接收和处理厨余垃圾", "严格遵守环境保护的有关规定，采取措施防止厨余垃圾处理过程中产生的废水、废气、废渣、粉尘、噪声等造成二次污染，处理过程中的废渣、废水等应当形成产生和流向记录并纳入台账", "按照要求进行环境影响监测，定期对处理设施的性能和指标进行检测和评价，检测和评价结果应纳入台账", "法律、法规规定的其他要求"]⟩
theorem rule_c7d9b1925f80_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7d9b1925f80_26.items[k]? = some s) (a : eligible e s) :
    review check_c7d9b1925f80_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c7d9b1925f80_26 e k s h a
example : tests check_c7d9b1925f80_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第九条（节选）　编制生态公园专项规划应当遵循以下原则：（一）保护优先，科学规划，可持续发展，合理利用；（二）突出生态公园特色；（三）统筹兼顾，分步开发，做好与相关规划的衔接。
清单义务适用
-/
def check_1bec510dfbeb_9 : Rule := ⟨.duty, "编制生态公园专项规划应当遵循以下原则：", ["保护优先，科学规划，可持续发展，合理利用", "突出生态公园特色", "统筹兼顾，分步开发，做好与相关规划的衔接"]⟩
theorem rule_1bec510dfbeb_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_1bec510dfbeb_9.items[k]? = some s) (a : eligible e s) :
    review check_1bec510dfbeb_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1bec510dfbeb_9 e k s h a
example : tests check_1bec510dfbeb_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第十条（节选）　生态公园专项规划应当包含以下内容：（一）生态公园的概况和评价；（二）生态公园总体布局与功能分区；（三）生态公园自然资源、生态环境、矿业遗迹、地质遗迹的保护和地质灾害防治；（四）交通设施建设；（五）景区建设；（六）公共配套设施和市政环境卫生设施建设；（七）标识系统；（八）信息化建设。
清单义务适用
-/
def check_1bec510dfbeb_10 : Rule := ⟨.duty, "生态公园专项规划应当包含以下内容：", ["生态公园的概况和评价", "生态公园总体布局与功能分区", "生态公园自然资源、生态环境、矿业遗迹、地质遗迹的保护和地质灾害防治", "交通设施建设", "景区建设", "公共配套设施和市政环境卫生设施建设", "标识系统", "信息化建设"]⟩
theorem rule_1bec510dfbeb_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_1bec510dfbeb_10.items[k]? = some s) (a : eligible e s) :
    review check_1bec510dfbeb_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1bec510dfbeb_10 e k s h a
example : tests check_1bec510dfbeb_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第十五条（节选）　在饮用水水源准保护区内，禁止下列活动：（一）新建、扩建对水体污染严重的建设项目，或者改建增加排污量的建设项目；（二）采矿、采石、采砂；（三）葬坟、掩埋动物尸体；（四）设置畜禽养殖场；（五）法律、法规禁止的其他破坏生态环境的活动。
清单禁止适用
-/
def check_a7ad57ee3bcb_15 : Rule := ⟨.prohibition, "在饮用水水源准保护区内，禁止下列活动：", ["新建、扩建对水体污染严重的建设项目，或者改建增加排污量的建设项目", "采矿、采石、采砂", "葬坟、掩埋动物尸体", "设置畜禽养殖场", "法律、法规禁止的其他破坏生态环境的活动"]⟩
theorem rule_a7ad57ee3bcb_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_a7ad57ee3bcb_15.items[k]? = some s) (a : eligible e s) :
    review check_a7ad57ee3bcb_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a7ad57ee3bcb_15 e k s h a
example : tests check_a7ad57ee3bcb_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
