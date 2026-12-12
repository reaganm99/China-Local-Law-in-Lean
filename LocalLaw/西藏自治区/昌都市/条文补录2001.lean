import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十四条（节选）　城市建筑物、构筑物及其设施的容貌应当符合以下规定：（一）城市建筑物、构筑物的体量、造型、色调和风格应当按照城市总体规划要求，与周围景观相协调；（二）不得擅自改变建筑物、构筑物原设计风格、外立面结构、色调；（三）不得擅自在临街的建筑物、构筑物上张贴、安装任何装饰物及吊挂、晾晒和摆放物品；（四）建筑物、构筑物外立面应当保持外型完好、整洁美观；（五）建筑物、构筑物顶部、外走廊等应当保持整洁、无堆放物料；（六）在建筑物、构筑物外立面或者顶部安装的太阳能板、空调外机、防盗网等设施设备，应当规范设置。
清单义务适用
-/
def check_aca150766727_14 : Rule := ⟨.duty, "城市建筑物、构筑物及其设施的容貌应当符合以下规定：", ["城市建筑物、构筑物的体量、造型、色调和风格应当按照城市总体规划要求，与周围景观相协调", "不得擅自改变建筑物、构筑物原设计风格、外立面结构、色调", "不得擅自在临街的建筑物、构筑物上张贴、安装任何装饰物及吊挂、晾晒和摆放物品", "建筑物、构筑物外立面应当保持外型完好、整洁美观", "建筑物、构筑物顶部、外走廊等应当保持整洁、无堆放物料", "在建筑物、构筑物外立面或者顶部安装的太阳能板、空调外机、防盗网等设施设备，应当规范设置"]⟩
theorem rule_aca150766727_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_aca150766727_14.items[k]? = some s) (a : eligible e s) :
    review check_aca150766727_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aca150766727_14 e k s h a
example : tests check_aca150766727_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第二十一条（节选）　设置户外广告设施应当符合以下规定：（一）符合城市总体规划，与城市区域规划功能相适应，合理布局，规范设置；（二）保持户外广告设施的安全、牢固、完好、整洁，并与周围环境相协调，符合市容标准的要求；（三）霓虹灯、电子显示屏（牌）、灯箱等载体应当保持显示完整。
清单义务适用
-/
def check_aca150766727_21 : Rule := ⟨.duty, "设置户外广告设施应当符合以下规定：", ["符合城市总体规划，与城市区域规划功能相适应，合理布局，规范设置", "保持户外广告设施的安全、牢固、完好、整洁，并与周围环境相协调，符合市容标准的要求", "霓虹灯、电子显示屏（牌）、灯箱等载体应当保持显示完整"]⟩
theorem rule_aca150766727_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_aca150766727_21.items[k]? = some s) (a : eligible e s) :
    review check_aca150766727_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aca150766727_21 e k s h a
example : tests check_aca150766727_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
