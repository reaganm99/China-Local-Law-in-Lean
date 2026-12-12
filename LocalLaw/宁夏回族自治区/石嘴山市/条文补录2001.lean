import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第十八条（节选）　城市公园管理机构应当履行下列安全责任：（一）建立健全安全管理制度，加强日常安全管理，开展安全宣传、教育和演练；（二）编制突发事件应急预案，协助有关部门做好防灾避难等应急演练，配合做好应急处置工作；（三）在游人集中场所和非游泳区、非滑冰区、非垂钓区、防火区、禁烟区等区域应当设置安全防护设施和明显的警示标识；（四）配备紧急救助用品、设备等服务设施；（五）其他应当履行的责任。
清单义务适用
-/
def check_216f9cbd1eb5_18 : Rule := ⟨.duty, "城市公园管理机构应当履行下列安全责任：", ["建立健全安全管理制度，加强日常安全管理，开展安全宣传、教育和演练", "编制突发事件应急预案，协助有关部门做好防灾避难等应急演练，配合做好应急处置工作", "在游人集中场所和非游泳区、非滑冰区、非垂钓区、防火区、禁烟区等区域应当设置安全防护设施和明显的警示标识", "配备紧急救助用品、设备等服务设施", "其他应当履行的责任"]⟩
theorem rule_216f9cbd1eb5_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_216f9cbd1eb5_18.items[k]? = some s) (a : eligible e s) :
    review check_216f9cbd1eb5_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_216f9cbd1eb5_18 e k s h a
example : tests check_216f9cbd1eb5_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第八条（节选）　餐厨垃圾收运单位应当具备以下条件：（一）具备企业法人资格；（二）具有餐厨垃圾专用收集容器；（三）具有全封闭的自动装卸车辆，有防臭味扩散、防遗撒、防滴漏功能，有行驶、装卸记录仪；（四）具有合法的道路运输经营许可证、车辆行驶证；（五）具有健全的技术、质量、安全和监测管理制度；（六）具有固定的办公及机械、设备、车辆停放场所；（七）法律、法规规定的其他条件。
清单义务适用
-/
def check_abb49b143a3f_8 : Rule := ⟨.duty, "餐厨垃圾收运单位应当具备以下条件：", ["具备企业法人资格", "具有餐厨垃圾专用收集容器", "具有全封闭的自动装卸车辆，有防臭味扩散、防遗撒、防滴漏功能，有行驶、装卸记录仪", "具有合法的道路运输经营许可证、车辆行驶证", "具有健全的技术、质量、安全和监测管理制度", "具有固定的办公及机械、设备、车辆停放场所", "法律、法规规定的其他条件"]⟩
theorem rule_abb49b143a3f_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_abb49b143a3f_8.items[k]? = some s) (a : eligible e s) :
    review check_abb49b143a3f_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_abb49b143a3f_8 e k s h a
example : tests check_abb49b143a3f_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第十条（节选）　餐厨垃圾处置单位应当具备以下条件：（一）具备企业法人资格；（二）采用的技术、工艺符合国家标准、行业标准和环境保护要求；（三）具有健全的工艺运行、设备管理、环境监测、安全生产、计量统计等方面的管理制度，能够保证设施设备持续稳定运行；（四）具有可行的废水、废气、废渣处理技术和达标排放的能力，并按规定安装使用管理信息系统等相关设施设备；（五）制定有控制污染和突发事件的预案；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_abb49b143a3f_10 : Rule := ⟨.duty, "餐厨垃圾处置单位应当具备以下条件：", ["具备企业法人资格", "采用的技术、工艺符合国家标准、行业标准和环境保护要求", "具有健全的工艺运行、设备管理、环境监测、安全生产、计量统计等方面的管理制度，能够保证设施设备持续稳定运行", "具有可行的废水、废气、废渣处理技术和达标排放的能力，并按规定安装使用管理信息系统等相关设施设备", "制定有控制污染和突发事件的预案", "法律、法规规定的其他条件"]⟩
theorem rule_abb49b143a3f_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_abb49b143a3f_10.items[k]? = some s) (a : eligible e s) :
    review check_abb49b143a3f_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_abb49b143a3f_10 e k s h a
example : tests check_abb49b143a3f_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第二十六条（节选）　筹备组负责下列工作：（一）确认并公示业主名单、业主人数、业主拥有专有部分面积；（二）确定首次业主大会会议方案；（三）拟订管理规约草案和业主大会议事规则草案；（四）确定业主委员会委员候选人产生办法和名单；（五）制定首届业主委员会选举办法；（六）首次业主大会会议的其他准备工作。
清单职责适用
-/
def check_e18d872fbe8c_26 : Rule := ⟨.responsibility, "筹备组负责下列工作：", ["确认并公示业主名单、业主人数、业主拥有专有部分面积", "确定首次业主大会会议方案", "拟订管理规约草案和业主大会议事规则草案", "确定业主委员会委员候选人产生办法和名单", "制定首届业主委员会选举办法", "首次业主大会会议的其他准备工作"]⟩
theorem rule_e18d872fbe8c_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_e18d872fbe8c_26.items[k]? = some s) (a : eligible e s) :
    review check_e18d872fbe8c_26 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_e18d872fbe8c_26 e k s h a
example : tests check_e18d872fbe8c_26 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
