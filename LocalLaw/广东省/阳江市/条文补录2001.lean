import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第十四条（节选）　村民委员会是本村生活垃圾分类投放管理的责任人，应当履行下列管理责任：（一）建立责任区生活垃圾分类投放日常管理制度，并公告不同类别的生活垃圾的投放时间、地点、方式等；（二）保持责任区收集容器卫生整洁、正常使用；（三）开展生活垃圾分类知识宣传，指导生活垃圾投放人分类投放；（四）监督责任区生活垃圾分类投放，制止混合已分类投放的生活垃圾的行为；（五）履行法律、法规规定的其他义务。
清单义务适用
-/
def check_aa080c3b1eb4_14 : Rule := ⟨.duty, "村民委员会是本村生活垃圾分类投放管理的责任人，应当履行下列管理责任：", ["建立责任区生活垃圾分类投放日常管理制度，并公告不同类别的生活垃圾的投放时间、地点、方式等", "保持责任区收集容器卫生整洁、正常使用", "开展生活垃圾分类知识宣传，指导生活垃圾投放人分类投放", "监督责任区生活垃圾分类投放，制止混合已分类投放的生活垃圾的行为", "履行法律、法规规定的其他义务"]⟩
theorem rule_aa080c3b1eb4_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa080c3b1eb4_14.items[k]? = some s) (a : eligible e s) :
    review check_aa080c3b1eb4_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aa080c3b1eb4_14 e k s h a
example : tests check_aa080c3b1eb4_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第十九条（节选）　道路和管线铺设施工单位在施工时，应当采取以下扬尘污染防治措施：（一）实施路面切割、破碎和使用风钻挖掘地面、清扫施工现场等作业时，采取洒水、喷雾等措施；（二）路面开挖后未及时回填、硬化的，应当采取铺装、遮盖等措施；（三）以分段开挖、分段回填方式施工的，对已回填的沟槽采取覆盖、洒水等措施。
清单义务适用
-/
def check_d72094e7abe1_19 : Rule := ⟨.duty, "道路和管线铺设施工单位在施工时，应当采取以下扬尘污染防治措施：", ["实施路面切割、破碎和使用风钻挖掘地面、清扫施工现场等作业时，采取洒水、喷雾等措施", "路面开挖后未及时回填、硬化的，应当采取铺装、遮盖等措施", "以分段开挖、分段回填方式施工的，对已回填的沟槽采取覆盖、洒水等措施"]⟩
theorem rule_d72094e7abe1_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_d72094e7abe1_19.items[k]? = some s) (a : eligible e s) :
    review check_d72094e7abe1_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d72094e7abe1_19 e k s h a
example : tests check_d72094e7abe1_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第二十四条（节选）　矿产资源开采、加工、矿山环境治理项目等应当采取下列扬尘污染防治措施：（一）露天开采、加工矿产资源采取洒水、喷淋、集中开采、绿化等措施；（二）矿山企业对采矿场、排岩场等场地的运输道路进行铺装，并及时清扫、洒水；（三）排岩优先采取外围排岩、及时绿化的作业方式，作业时采取洒水、喷淋等措施；（四）尾矿区、排岩场采取设置围挡、覆盖防尘网（布）、复绿等措施，防治扬尘污染；（五）法律、法规规定的其他措施。
清单义务适用
-/
def check_d72094e7abe1_24 : Rule := ⟨.duty, "矿产资源开采、加工、矿山环境治理项目等应当采取下列扬尘污染防治措施：", ["露天开采、加工矿产资源采取洒水、喷淋、集中开采、绿化等措施", "矿山企业对采矿场、排岩场等场地的运输道路进行铺装，并及时清扫、洒水", "排岩优先采取外围排岩、及时绿化的作业方式，作业时采取洒水、喷淋等措施", "尾矿区、排岩场采取设置围挡、覆盖防尘网（布）、复绿等措施，防治扬尘污染", "法律、法规规定的其他措施"]⟩
theorem rule_d72094e7abe1_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_d72094e7abe1_24.items[k]? = some s) (a : eligible e s) :
    review check_d72094e7abe1_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d72094e7abe1_24 e k s h a
example : tests check_d72094e7abe1_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
