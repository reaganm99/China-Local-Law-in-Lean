import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第二十条（节选）　公示期满无异议的，申请人应当向县、区住房和城乡建设部门提供以下申请材料：（一）施工图设计文件；（二）业主加装电梯协议；（三）有基层组织进行调解的，提供调解协议或者调解情况记录复印件；（四）法律、法规规定的其他材料。
清单义务适用
-/
def check_39a349172ede_20 : Rule := ⟨.duty, "公示期满无异议的，申请人应当向县、区住房和城乡建设部门提供以下申请材料：", ["施工图设计文件", "业主加装电梯协议", "有基层组织进行调解的，提供调解协议或者调解情况记录复印件", "法律、法规规定的其他材料"]⟩
theorem rule_39a349172ede_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_39a349172ede_20.items[k]? = some s) (a : eligible e s) :
    review check_39a349172ede_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_39a349172ede_20 e k s h a
example : tests check_39a349172ede_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第二十条（节选）　生活垃圾分类投放应当符合以下规定：（一）可回收物应当投放至可回收物收集容器或者预约再生资源回收经营者回收；（二）有害垃圾应当投放至有害垃圾收集容器，或者送至有害垃圾回收点，易碎或者含有液体的有害垃圾应当在采取防止破损或者渗漏的措施后投放；（三）厨余垃圾应当投放至厨余垃圾收集容器，不得混入废餐具、包装袋等不利于后期处理的杂质；（四）其他垃圾应当投放至其他垃圾收集容器。
清单义务适用
-/
def check_31ab88d00845_20 : Rule := ⟨.duty, "生活垃圾分类投放应当符合以下规定：", ["可回收物应当投放至可回收物收集容器或者预约再生资源回收经营者回收", "有害垃圾应当投放至有害垃圾收集容器，或者送至有害垃圾回收点，易碎或者含有液体的有害垃圾应当在采取防止破损或者渗漏的措施后投放", "厨余垃圾应当投放至厨余垃圾收集容器，不得混入废餐具、包装袋等不利于后期处理的杂质", "其他垃圾应当投放至其他垃圾收集容器"]⟩
theorem rule_31ab88d00845_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_31ab88d00845_20.items[k]? = some s) (a : eligible e s) :
    review check_31ab88d00845_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_31ab88d00845_20 e k s h a
example : tests check_31ab88d00845_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第十四条（节选）　城市管理部门和其他有关部门对餐厨垃圾投放、收集、运输、处置等实施监督检查时，可以采取以下措施：（一）进入现场开展检查；（二）查阅、复制与餐厨垃圾管理相关的文件和资料；（三）要求被检查的单位和个人就有关问题作出说明；（四）责令有关单位和个人改正违法行为。
清单许可适用
-/
def check_0a50ec50996c_14 : Rule := ⟨.option, "城市管理部门和其他有关部门对餐厨垃圾投放、收集、运输、处置等实施监督检查时，可以采取以下措施：", ["进入现场开展检查", "查阅、复制与餐厨垃圾管理相关的文件和资料", "要求被检查的单位和个人就有关问题作出说明", "责令有关单位和个人改正违法行为"]⟩
theorem rule_0a50ec50996c_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_0a50ec50996c_14.items[k]? = some s) (a : eligible e s) :
    review check_0a50ec50996c_14 e (k+1) = resolve .option (e.acted s) :=
  applicable check_0a50ec50996c_14 e k s h a
example : tests check_0a50ec50996c_14 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
