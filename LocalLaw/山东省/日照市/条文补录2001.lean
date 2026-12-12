import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第十三条（节选）　生活垃圾分类投放管理责任人应当履行下列职责：（一）建立生活垃圾分类投放日常管理制度，公示生活垃圾的投放时间、地点和投放要求；（二）在责任范围内指导、监督单位和个人进行生活垃圾分类；（三）按照相关规定设置生活垃圾分类收集容器，并保持收集容器完好和整洁。
清单义务适用
-/
def check_39147acbc030_13 : Rule := ⟨.duty, "生活垃圾分类投放管理责任人应当履行下列职责：", ["建立生活垃圾分类投放日常管理制度，公示生活垃圾的投放时间、地点和投放要求", "在责任范围内指导、监督单位和个人进行生活垃圾分类", "按照相关规定设置生活垃圾分类收集容器，并保持收集容器完好和整洁"]⟩
theorem rule_39147acbc030_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_39147acbc030_13.items[k]? = some s) (a : eligible e s) :
    review check_39147acbc030_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_39147acbc030_13 e k s h a
example : tests check_39147acbc030_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
