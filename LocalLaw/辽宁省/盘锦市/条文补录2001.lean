import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十四条（节选）　道路与管线施工，除遵守本条例第三十三条的规定外，还应当遵守下列防尘规定：（一）施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施；（二）对已回填后的沟槽，应当采取洒水、覆盖等措施；（三）使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水。
清单义务适用
-/
def check_cd7a6bbd4b11_34 : Rule := ⟨.duty, "道路与管线施工，除遵守本条例第三十三条的规定外，还应当遵守下列防尘规定：", ["施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施", "对已回填后的沟槽，应当采取洒水、覆盖等措施", "使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水"]⟩
theorem rule_cd7a6bbd4b11_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_cd7a6bbd4b11_34.items[k]? = some s) (a : eligible e s) :
    review check_cd7a6bbd4b11_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cd7a6bbd4b11_34 e k s h a
example : tests check_cd7a6bbd4b11_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第十一条（节选）　生活垃圾分类投放人应当遵守下列分类投放规定：（一）可回收物投放至可回收物收集容器，或者交予可回收物回收经营者，其中大件垃圾应当投放至暂存场所（点），不得投放至可回收物收集容器；（二）有害垃圾投放至有害垃圾收集容器；（三）易腐垃圾投放至易腐垃圾收集容器，其中餐厨垃圾应当投放至餐厨垃圾收集容器，绿化垃圾应当投放至暂存场所（点），餐厨垃圾、绿化垃圾不得投放至易腐垃圾收集容器；（四）其他垃圾投放至其他垃圾收集容器，其中装修产生的建筑垃圾应当先装袋或者捆绑后再投放至暂存场所（点），不得投放至其他垃圾收集容器。
清单义务适用
-/
def check_89320eefb500_11 : Rule := ⟨.duty, "生活垃圾分类投放人应当遵守下列分类投放规定：", ["可回收物投放至可回收物收集容器，或者交予可回收物回收经营者，其中大件垃圾应当投放至暂存场所（点），不得投放至可回收物收集容器", "有害垃圾投放至有害垃圾收集容器", "易腐垃圾投放至易腐垃圾收集容器，其中餐厨垃圾应当投放至餐厨垃圾收集容器，绿化垃圾应当投放至暂存场所（点），餐厨垃圾、绿化垃圾不得投放至易腐垃圾收集容器", "其他垃圾投放至其他垃圾收集容器，其中装修产生的建筑垃圾应当先装袋或者捆绑后再投放至暂存场所（点），不得投放至其他垃圾收集容器"]⟩
theorem rule_89320eefb500_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_89320eefb500_11.items[k]? = some s) (a : eligible e s) :
    review check_89320eefb500_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_89320eefb500_11 e k s h a
example : tests check_89320eefb500_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第十三条（节选）　市住房和城乡建设行政主管部门应当做好下列分类投放工作：（一）适时提出生活垃圾分类标准调整方案，经市人民政府批准后实施并向社会公布；（二）制定、发布生活垃圾分类投放指南，指导生活垃圾分类投放；（三）制定生活垃圾收集容器规范，明确收集容器类别、规格、颜色、标志、设置等要求，并向社会公布；（四）公布餐厨垃圾、大件垃圾、建筑垃圾、绿化垃圾收集运输单位的名单和联系方式。
清单义务适用
-/
def check_89320eefb500_13 : Rule := ⟨.duty, "市住房和城乡建设行政主管部门应当做好下列分类投放工作：", ["适时提出生活垃圾分类标准调整方案，经市人民政府批准后实施并向社会公布", "制定、发布生活垃圾分类投放指南，指导生活垃圾分类投放", "制定生活垃圾收集容器规范，明确收集容器类别、规格、颜色、标志、设置等要求，并向社会公布", "公布餐厨垃圾、大件垃圾、建筑垃圾、绿化垃圾收集运输单位的名单和联系方式"]⟩
theorem rule_89320eefb500_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_89320eefb500_13.items[k]? = some s) (a : eligible e s) :
    review check_89320eefb500_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_89320eefb500_13 e k s h a
example : tests check_89320eefb500_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
