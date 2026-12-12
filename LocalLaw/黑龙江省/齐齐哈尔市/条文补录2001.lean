import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第三十九条（节选）　历史建筑的修缮方案应当包括以下内容：（一）历史建筑修缮申请书；（二）设计、施工单位资质证书；（三）全套施工图纸和修缮后的效果图；（四）施工方案；（五）历史建筑保护管理机关认为需要提供的其他材料。
清单义务适用
-/
def check_7677cf8e5ebb_39 : Rule := ⟨.duty, "历史建筑的修缮方案应当包括以下内容：", ["历史建筑修缮申请书", "设计、施工单位资质证书", "全套施工图纸和修缮后的效果图", "施工方案", "历史建筑保护管理机关认为需要提供的其他材料"]⟩
theorem rule_7677cf8e5ebb_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_7677cf8e5ebb_39.items[k]? = some s) (a : eligible e s) :
    review check_7677cf8e5ebb_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7677cf8e5ebb_39 e k s h a
example : tests check_7677cf8e5ebb_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三十三条（节选）　规划条件应当包括以下内容：（一）地块的使用性质、位置、范围和面积；（二）建筑密度、建筑高度、容积率、绿地率；（三）建筑退让，出入口方位，停车泊位；（四）应当配置的基础设施和公共服务设施的内容、位置和规模，以及地下空间开发利用等规划要求；（五）拟建建筑风格、色彩等有关规划指导要素。
清单义务适用
-/
def check_50564963874a_33 : Rule := ⟨.duty, "规划条件应当包括以下内容：", ["地块的使用性质、位置、范围和面积", "建筑密度、建筑高度、容积率、绿地率", "建筑退让，出入口方位，停车泊位", "应当配置的基础设施和公共服务设施的内容、位置和规模，以及地下空间开发利用等规划要求", "拟建建筑风格、色彩等有关规划指导要素"]⟩
theorem rule_50564963874a_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_50564963874a_33.items[k]? = some s) (a : eligible e s) :
    review check_50564963874a_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_50564963874a_33 e k s h a
example : tests check_50564963874a_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第十二条（节选）　市、县（市）区人民政府及有关部门应当实施以下促进与保障措施：（一）鼓励用人单位在同等条件下优先招录、聘用道德模范、见义勇为等先进人物；（二）组织面向公众的急救知识培训；（三）推动依法设立各类志愿服务组织，支持志愿服务运营管理，完善志愿服务组织和志愿者的注册、记录评价以及保障激励制度；（四）文明行为促进与保障的其他措施。
清单义务适用
-/
def check_5234542de907_12 : Rule := ⟨.duty, "市、县（市）区人民政府及有关部门应当实施以下促进与保障措施：", ["鼓励用人单位在同等条件下优先招录、聘用道德模范、见义勇为等先进人物", "组织面向公众的急救知识培训", "推动依法设立各类志愿服务组织，支持志愿服务运营管理，完善志愿服务组织和志愿者的注册、记录评价以及保障激励制度", "文明行为促进与保障的其他措施"]⟩
theorem rule_5234542de907_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_5234542de907_12.items[k]? = some s) (a : eligible e s) :
    review check_5234542de907_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5234542de907_12 e k s h a
example : tests check_5234542de907_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
