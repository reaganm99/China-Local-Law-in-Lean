import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第九条（节选）　山体保护规划应当明确以下内容：（一）山体名称、位置、级别、保护边界线和功能定位；（二）山体周边建筑高度、建筑密度和退让山体保护边界线距离等控制性要求；（三）复绿治理要求；（四）保护图则；（五）其他有关事项。
清单义务适用
-/
def check_aa4f062b9e25_9 : Rule := ⟨.duty, "山体保护规划应当明确以下内容：", ["山体名称、位置、级别、保护边界线和功能定位", "山体周边建筑高度、建筑密度和退让山体保护边界线距离等控制性要求", "复绿治理要求", "保护图则", "其他有关事项"]⟩
theorem rule_aa4f062b9e25_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa4f062b9e25_9.items[k]? = some s) (a : eligible e s) :
    review check_aa4f062b9e25_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aa4f062b9e25_9 e k s h a
example : tests check_aa4f062b9e25_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第十条（节选）　县级人民政府对市、县级非物质文化遗产代表性项目，应当采取下列保护措施：（一）制定保护计划，并组织实施；（二）保护、修缮相关实物和场所；（三）举办宣传、展示、展演等活动。
清单义务适用
-/
def check_98f66b22d8a6_10 : Rule := ⟨.duty, "县级人民政府对市、县级非物质文化遗产代表性项目，应当采取下列保护措施：", ["制定保护计划，并组织实施", "保护、修缮相关实物和场所", "举办宣传、展示、展演等活动"]⟩
theorem rule_98f66b22d8a6_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_98f66b22d8a6_10.items[k]? = some s) (a : eligible e s) :
    review check_98f66b22d8a6_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_98f66b22d8a6_10 e k s h a
example : tests check_98f66b22d8a6_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第十一条（节选）　县级人民政府对省级非物质文化遗产代表性项目，除采取本条例第十条规定的保护措施外，还应当采取下列保护措施：（一）设置展示场馆或者传习场所；（二）设立传承人工作室；（三）建设活态传承体验工坊。
清单义务适用
-/
def check_98f66b22d8a6_11 : Rule := ⟨.duty, "县级人民政府对省级非物质文化遗产代表性项目，除采取本条例第十条规定的保护措施外，还应当采取下列保护措施：", ["设置展示场馆或者传习场所", "设立传承人工作室", "建设活态传承体验工坊"]⟩
theorem rule_98f66b22d8a6_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_98f66b22d8a6_11.items[k]? = some s) (a : eligible e s) :
    review check_98f66b22d8a6_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_98f66b22d8a6_11 e k s h a
example : tests check_98f66b22d8a6_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第十二条（节选）　县级人民政府对国家级非物质文化遗产代表性项目，除采取本条例第十条、第十一条规定的保护措施外，还应当采取下列保护措施：（一）补助专项经费；（二）建立专题博物馆；（三）在项目发源地建立传承基地。
清单义务适用
-/
def check_98f66b22d8a6_12 : Rule := ⟨.duty, "县级人民政府对国家级非物质文化遗产代表性项目，除采取本条例第十条、第十一条规定的保护措施外，还应当采取下列保护措施：", ["补助专项经费", "建立专题博物馆", "在项目发源地建立传承基地"]⟩
theorem rule_98f66b22d8a6_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_98f66b22d8a6_12.items[k]? = some s) (a : eligible e s) :
    review check_98f66b22d8a6_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_98f66b22d8a6_12 e k s h a
example : tests check_98f66b22d8a6_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
