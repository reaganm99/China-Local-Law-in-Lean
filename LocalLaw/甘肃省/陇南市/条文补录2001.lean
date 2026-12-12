import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第二十八条（节选）　公民应当自觉爱护城乡环境卫生，禁止实施下列影响环境卫生的行为：（一）随地吐痰、便溺，乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物；（二）在城市建筑物、设施以及树木上涂写、刻画或者未经批准张挂、张贴宣传品等；（三）在城市人民政府规定的临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品；（四）不按规定的时间、地点、方式，倾倒垃圾、粪便；（五）从建筑物、车辆、轮渡内向外倾倒、抛撒废弃物；（六）在沟渠、池塘、河流、湖泊、水库等公共区域丢弃、扬撒、倾倒、堆放垃圾和废弃物或者将废弃物扫入、排入城市雨水沟、排水沟、地下管道；（七）法律法规规定的其他影响环境卫生的行为。
清单禁止适用
-/
def check_f6fb202c9c35_28 : Rule := ⟨.prohibition, "公民应当自觉爱护城乡环境卫生，禁止实施下列影响环境卫生的行为：", ["随地吐痰、便溺，乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物", "在城市建筑物、设施以及树木上涂写、刻画或者未经批准张挂、张贴宣传品等", "在城市人民政府规定的临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品", "不按规定的时间、地点、方式，倾倒垃圾、粪便", "从建筑物、车辆、轮渡内向外倾倒、抛撒废弃物", "在沟渠、池塘、河流、湖泊、水库等公共区域丢弃、扬撒、倾倒、堆放垃圾和废弃物或者将废弃物扫入、排入城市雨水沟、排水沟、地下管道", "法律法规规定的其他影响环境卫生的行为"]⟩
theorem rule_f6fb202c9c35_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_f6fb202c9c35_28.items[k]? = some s) (a : eligible e s) :
    review check_f6fb202c9c35_28 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_f6fb202c9c35_28 e k s h a
example : tests check_f6fb202c9c35_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第三十二条（节选）　责任人应当履行以下责任：（一）建立健全责任区综合治理相关制度；（二）指定专门机构、人员负责责任区综合治理具体工作；（三）配备、完善和维护环卫等相关设施；（四）建立日常保洁队伍或者安排保洁人员，保证责任区容貌秩序、环境卫生达到有关标准。
清单义务适用
-/
def check_f6fb202c9c35_32 : Rule := ⟨.duty, "责任人应当履行以下责任：", ["建立健全责任区综合治理相关制度", "指定专门机构、人员负责责任区综合治理具体工作", "配备、完善和维护环卫等相关设施", "建立日常保洁队伍或者安排保洁人员，保证责任区容貌秩序、环境卫生达到有关标准"]⟩
theorem rule_f6fb202c9c35_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_f6fb202c9c35_32.items[k]? = some s) (a : eligible e s) :
    review check_f6fb202c9c35_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f6fb202c9c35_32 e k s h a
example : tests check_f6fb202c9c35_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第二十三条（节选）　前期物业服务人应当在前期物业服务期间履行以下职责：（一）参与工程的查验，对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业管理部门提出整改建议，协助专业管理部门督促落实；（二）就共有设施设备的安装位置、管线走向等事项向建设单位提出建议，协助开展共有设施设备的安装、调试等工作；（三）建立物业共有部分工程信息资料，建立日常管理档案；（四）根据临时管理规约、前期物业服务合同的约定，向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序；（五）配合建设单位在房屋交付时向业主提供前期物业服务合同、临时管理规约、房屋使用说明书等资料，对物业的使用、维护和管理事项向业主作出书面说明。
清单义务适用
-/
def check_7c74d41aef51_23 : Rule := ⟨.duty, "前期物业服务人应当在前期物业服务期间履行以下职责：", ["参与工程的查验，对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业管理部门提出整改建议，协助专业管理部门督促落实", "就共有设施设备的安装位置、管线走向等事项向建设单位提出建议，协助开展共有设施设备的安装、调试等工作", "建立物业共有部分工程信息资料，建立日常管理档案", "根据临时管理规约、前期物业服务合同的约定，向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序", "配合建设单位在房屋交付时向业主提供前期物业服务合同、临时管理规约、房屋使用说明书等资料，对物业的使用、维护和管理事项向业主作出书面说明"]⟩
theorem rule_7c74d41aef51_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c74d41aef51_23.items[k]? = some s) (a : eligible e s) :
    review check_7c74d41aef51_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c74d41aef51_23 e k s h a
example : tests check_7c74d41aef51_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
