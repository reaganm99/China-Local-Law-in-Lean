import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第十四条（节选）　山体保护专项规划应当明确下列内容：（一）山体保护名录；（二）保护范围及界线；（三）分级保护范围及措施；（四）规划图纸；（五）法定图则；（六）修复治理措施。
清单义务适用
-/
def check_351d3dfb8959_14 : Rule := ⟨.duty, "山体保护专项规划应当明确下列内容：", ["山体保护名录", "保护范围及界线", "分级保护范围及措施", "规划图纸", "法定图则", "修复治理措施"]⟩
theorem rule_351d3dfb8959_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_351d3dfb8959_14.items[k]? = some s) (a : eligible e s) :
    review check_351d3dfb8959_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_351d3dfb8959_14 e k s h a
example : tests check_351d3dfb8959_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二十九条（节选）　泸州历史城区保护规划应当重点明确下列保护内容：（一）忠山-钟鼓楼、报恩塔-长江和大北门-报恩塔的古代城市传统空间主轴线；（二）大河街、大北街、忠孝路、忠义路、仁和路、花园路、新马路、珠子街和兴隆街等传统地名及其街巷格局；（三）凝光门、仁和、会津、三圣、大小北街和枇杷沟等古城垣遗址；（四）营沟头片区窖池群及酿酒作坊、定记作坊、龙泉井及井碑等白酒历史文化遗产；（五）报恩塔、联一公司大楼、朱家山东华诗社、钟鼓楼和川南人民图书馆等文物古迹；（六）其他需要保护的历史文化遗产。
清单义务适用
-/
def check_05671ee0ffd9_29 : Rule := ⟨.duty, "泸州历史城区保护规划应当重点明确下列保护内容：", ["忠山-钟鼓楼、报恩塔-长江和大北门-报恩塔的古代城市传统空间主轴线", "大河街、大北街、忠孝路、忠义路、仁和路、花园路、新马路、珠子街和兴隆街等传统地名及其街巷格局", "凝光门、仁和、会津、三圣、大小北街和枇杷沟等古城垣遗址", "营沟头片区窖池群及酿酒作坊、定记作坊、龙泉井及井碑等白酒历史文化遗产", "报恩塔、联一公司大楼、朱家山东华诗社、钟鼓楼和川南人民图书馆等文物古迹", "其他需要保护的历史文化遗产"]⟩
theorem rule_05671ee0ffd9_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_05671ee0ffd9_29.items[k]? = some s) (a : eligible e s) :
    review check_05671ee0ffd9_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_05671ee0ffd9_29 e k s h a
example : tests check_05671ee0ffd9_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第十四条（节选）　管理责任人应当履行下列职责：（一）建立生活垃圾分类投放日常管理制度，公示不同种类生活垃圾的投放时间、地点、方式等，指定大件生活垃圾存放点或者提供处理的联系方式；（二）按照生活垃圾分类设施设备配置规范设置分类投放点，配置分类收集容器，维护各类投放点、收集点（站）和容器完好、整洁；（三）开展生活垃圾分类知识宣传，张贴宣传分类标准、指南、方法的图文资料；（四）合理配备生活垃圾分类督导员，指导、监督生活垃圾定点分类投放；（五）负责生活垃圾分类交运。
清单义务适用
-/
def check_9ddc0d9a03f8_14 : Rule := ⟨.duty, "管理责任人应当履行下列职责：", ["建立生活垃圾分类投放日常管理制度，公示不同种类生活垃圾的投放时间、地点、方式等，指定大件生活垃圾存放点或者提供处理的联系方式", "按照生活垃圾分类设施设备配置规范设置分类投放点，配置分类收集容器，维护各类投放点、收集点（站）和容器完好、整洁", "开展生活垃圾分类知识宣传，张贴宣传分类标准、指南、方法的图文资料", "合理配备生活垃圾分类督导员，指导、监督生活垃圾定点分类投放", "负责生活垃圾分类交运"]⟩
theorem rule_9ddc0d9a03f8_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ddc0d9a03f8_14.items[k]? = some s) (a : eligible e s) :
    review check_9ddc0d9a03f8_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ddc0d9a03f8_14 e k s h a
example : tests check_9ddc0d9a03f8_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二十五条（节选）　技艺代表人享有以下权利：（一）开展传授、展示技艺、文艺创作和学术研究等活动；（二）依法向他人提供其掌握的知识、技艺以及有关原始资料文献、实物和场所等，并获得相应报酬；（三）申请获得项目保护经费或者技艺代表人补助；（四）传承和创新白酒传统酿造技艺，提出白酒历史文化遗产保护和发展工作的意见及建议；（五）参加培训、对外交流等活动；（六）其他依法享有的权利。
清单权利适用
-/
def check_98c468a8704c_25 : Rule := ⟨.right, "技艺代表人享有以下权利：", ["开展传授、展示技艺、文艺创作和学术研究等活动", "依法向他人提供其掌握的知识、技艺以及有关原始资料文献、实物和场所等，并获得相应报酬", "申请获得项目保护经费或者技艺代表人补助", "传承和创新白酒传统酿造技艺，提出白酒历史文化遗产保护和发展工作的意见及建议", "参加培训、对外交流等活动", "其他依法享有的权利"]⟩
theorem rule_98c468a8704c_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_98c468a8704c_25.items[k]? = some s) (a : eligible e s) :
    review check_98c468a8704c_25 e (k+1) = resolve .right (e.acted s) :=
  applicable check_98c468a8704c_25 e k s h a
example : tests check_98c468a8704c_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二十六条（节选）　技艺代表人应当履行以下义务：（一）采取收徒、办学等方式，开展传承活动，培养后继人才；（二）开展传承、传播活动不得损害所在单位的合法权益；（三）配合文化主管部门以及有关部门进行白酒历史文化遗产调查工作；（四）按照文化主管部门的要求开展传承活动、报告技艺传承情况；（五）参加白酒历史文化公益性宣传推广、交流研讨和展示表演等活动；（六）其他依法应当履行的义务。
清单义务适用
-/
def check_98c468a8704c_26 : Rule := ⟨.duty, "技艺代表人应当履行以下义务：", ["采取收徒、办学等方式，开展传承活动，培养后继人才", "开展传承、传播活动不得损害所在单位的合法权益", "配合文化主管部门以及有关部门进行白酒历史文化遗产调查工作", "按照文化主管部门的要求开展传承活动、报告技艺传承情况", "参加白酒历史文化公益性宣传推广、交流研讨和展示表演等活动", "其他依法应当履行的义务"]⟩
theorem rule_98c468a8704c_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_98c468a8704c_26.items[k]? = some s) (a : eligible e s) :
    review check_98c468a8704c_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_98c468a8704c_26 e k s h a
example : tests check_98c468a8704c_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
