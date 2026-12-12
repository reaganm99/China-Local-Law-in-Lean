import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第九条（节选）　户外广告设置专项规划应当明确以下内容：（一）户外广告设置的总体布局和控制原则；（二）户外广告设置的设施载体安全、道路交通安全、消防安全等安全要求；（三）户外广告设置的节能、生态环境保护要求；（四）其他需要纳入户外广告设置专项规划的内容。
清单义务适用
-/
def check_5385b59c8073_9 : Rule := ⟨.duty, "户外广告设置专项规划应当明确以下内容：", ["户外广告设置的总体布局和控制原则", "户外广告设置的设施载体安全、道路交通安全、消防安全等安全要求", "户外广告设置的节能、生态环境保护要求", "其他需要纳入户外广告设置专项规划的内容"]⟩
theorem rule_5385b59c8073_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_5385b59c8073_9.items[k]? = some s) (a : eligible e s) :
    review check_5385b59c8073_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5385b59c8073_9 e k s h a
example : tests check_5385b59c8073_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第十三条（节选）　设置人应当向大型户外广告设施所在地县（区）城市管理部门提交下列材料：（一）设置申请表；（二）营业执照或者其他合法有效的主体资格证明；（三）载体所有权人书面同意证明；（四）彩色效果图、施工图、设施与载体位置关系图以及施工组织方案说明书；（五）安全措施承诺书；（六）法律、法规规定的其他材料。
清单义务适用
-/
def check_5385b59c8073_13 : Rule := ⟨.duty, "设置人应当向大型户外广告设施所在地县（区）城市管理部门提交下列材料：", ["设置申请表", "营业执照或者其他合法有效的主体资格证明", "载体所有权人书面同意证明", "彩色效果图、施工图、设施与载体位置关系图以及施工组织方案说明书", "安全措施承诺书", "法律、法规规定的其他材料"]⟩
theorem rule_5385b59c8073_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_5385b59c8073_13.items[k]? = some s) (a : eligible e s) :
    review check_5385b59c8073_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5385b59c8073_13 e k s h a
example : tests check_5385b59c8073_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第十七条（节选）　生活垃圾分类投放应当符合以下规定：（一）可回收物投放至可回收物收集容器或者交予可回收物回收经营者或服务点；（二）餐厨垃圾应当投放至餐厨垃圾专用收集容器，厨余垃圾和废弃蔬菜、瓜果等应当滤出水分后再投放至厨余垃圾收集容器，不得混入贝壳类、木竹类、废餐具、泡沫制品、饮料瓶罐等不利于后期处理的杂质；（三）有害垃圾应当在采取防止破损或者渗漏的措施后投放至有害垃圾收集容器或者交给有资质的有害垃圾处理企业；（四）其他垃圾按照有关规定投放至其他垃圾收集容器。
清单义务适用
-/
def check_cbaa54626751_17 : Rule := ⟨.duty, "生活垃圾分类投放应当符合以下规定：", ["可回收物投放至可回收物收集容器或者交予可回收物回收经营者或服务点", "餐厨垃圾应当投放至餐厨垃圾专用收集容器，厨余垃圾和废弃蔬菜、瓜果等应当滤出水分后再投放至厨余垃圾收集容器，不得混入贝壳类、木竹类、废餐具、泡沫制品、饮料瓶罐等不利于后期处理的杂质", "有害垃圾应当在采取防止破损或者渗漏的措施后投放至有害垃圾收集容器或者交给有资质的有害垃圾处理企业", "其他垃圾按照有关规定投放至其他垃圾收集容器"]⟩
theorem rule_cbaa54626751_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_cbaa54626751_17.items[k]? = some s) (a : eligible e s) :
    review check_cbaa54626751_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cbaa54626751_17 e k s h a
example : tests check_cbaa54626751_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
