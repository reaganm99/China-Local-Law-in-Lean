import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第三十一条（节选）　业主委员会应当向业主公开下列情况和资料：（一）业主大会议事规则、管理规约；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）专项维修资金的筹集、使用情况；（五）物业共有部分的使用和收益情况；（六）业主大会和业主委员会工作经费的收支情况；（七）其他应当向业主公开的情况和资料。
清单义务适用
-/
def check_60b93c32470a_31 : Rule := ⟨.duty, "业主委员会应当向业主公开下列情况和资料：", ["业主大会议事规则、管理规约", "业主大会和业主委员会的决定", "物业服务合同", "专项维修资金的筹集、使用情况", "物业共有部分的使用和收益情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_60b93c32470a_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_60b93c32470a_31.items[k]? = some s) (a : eligible e s) :
    review check_60b93c32470a_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_60b93c32470a_31 e k s h a
example : tests check_60b93c32470a_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第二十一条（节选）　市、县、区人民政府以及保护区和准保护区所在地乡（镇）人民政府，应当开展下列节约能源和生态保护工作：（一）普及清洁能源，推广太阳能、节能地炕等新能源技术；（二）提高植树造林中阔叶林的比例，扩大封山育林的范围；（三）在停止耕种的土地，河道范围两侧不影响行洪的裸露土地，以及其他裸露土地上，采取植树种草等恢复生态环境的措施。
清单义务适用
-/
def check_b376b9c9558a_21 : Rule := ⟨.duty, "市、县、区人民政府以及保护区和准保护区所在地乡（镇）人民政府，应当开展下列节约能源和生态保护工作：", ["普及清洁能源，推广太阳能、节能地炕等新能源技术", "提高植树造林中阔叶林的比例，扩大封山育林的范围", "在停止耕种的土地，河道范围两侧不影响行洪的裸露土地，以及其他裸露土地上，采取植树种草等恢复生态环境的措施"]⟩
theorem rule_b376b9c9558a_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_b376b9c9558a_21.items[k]? = some s) (a : eligible e s) :
    review check_b376b9c9558a_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b376b9c9558a_21 e k s h a
example : tests check_b376b9c9558a_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第十一条（节选）　新建建筑配套供热设施的设计应当达到下列要求：（一）与供热负荷相适应；（二）符合国家、省制定的建筑节能要求和供热系统节能标准；（三）实行分户控制。
清单义务适用
-/
def check_46eb281add11_11 : Rule := ⟨.duty, "新建建筑配套供热设施的设计应当达到下列要求：", ["与供热负荷相适应", "符合国家、省制定的建筑节能要求和供热系统节能标准", "实行分户控制"]⟩
theorem rule_46eb281add11_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_46eb281add11_11.items[k]? = some s) (a : eligible e s) :
    review check_46eb281add11_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46eb281add11_11 e k s h a
example : tests check_46eb281add11_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
