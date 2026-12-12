import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第十七条（节选）　单位、个人在新村聚居点房屋使用过程中，不得有以下行为：（一）擅自变动房屋建筑主体结构；（二）擅自改变房屋建筑外观风貌；（三）擅自加层和在楼顶、阳台、露台和房前屋后搭设偏棚、廊架等设施。
清单禁止适用
-/
def check_4242d7f52e37_17 : Rule := ⟨.prohibition, "单位、个人在新村聚居点房屋使用过程中，不得有以下行为：", ["擅自变动房屋建筑主体结构", "擅自改变房屋建筑外观风貌", "擅自加层和在楼顶、阳台、露台和房前屋后搭设偏棚、廊架等设施"]⟩
theorem rule_4242d7f52e37_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_4242d7f52e37_17.items[k]? = some s) (a : eligible e s) :
    review check_4242d7f52e37_17 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_4242d7f52e37_17 e k s h a
example : tests check_4242d7f52e37_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第九条（节选）　基地内农业生产主体应当实施下列基地保护行为：（一）按照国家绿色（有机）农产品的有关标准和技术规程进行生产，如实做好农事记录；（二）协助维护基础设施、配套设备和基地标识牌；（三）保护基地生态环境，主动清除污染物，无法清除的，向主管部门报告；（四）法律法规规定的其他义务。
清单义务适用
-/
def check_93b4615cd526_9 : Rule := ⟨.duty, "基地内农业生产主体应当实施下列基地保护行为：", ["按照国家绿色（有机）农产品的有关标准和技术规程进行生产，如实做好农事记录", "协助维护基础设施、配套设备和基地标识牌", "保护基地生态环境，主动清除污染物，无法清除的，向主管部门报告", "法律法规规定的其他义务"]⟩
theorem rule_93b4615cd526_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_93b4615cd526_9.items[k]? = some s) (a : eligible e s) :
    review check_93b4615cd526_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_93b4615cd526_9 e k s h a
example : tests check_93b4615cd526_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第十条（节选）　市、县（区）人民政府应当加强下列蒙顶山茶文化资源的保护、发展和利用：（一）史料记载的蒙顶山开创人工植茶的相关遗址、遗迹和代表性实物；（二）史料记载的蒙顶山茶作为贡茶的相关遗址、遗迹和代表性实物；（三）茶马古道等与茶叶交易相关的遗址、遗迹和代表性实物；（四）蒙顶山茶传统制作技艺；（五）具有蒙顶山茶特色的采制、品鉴等方面的茶艺、茶道；（六）其他具有特色的茶文化资源。
清单义务适用
-/
def check_38cd5cd7c107_10 : Rule := ⟨.duty, "市、县（区）人民政府应当加强下列蒙顶山茶文化资源的保护、发展和利用：", ["史料记载的蒙顶山开创人工植茶的相关遗址、遗迹和代表性实物", "史料记载的蒙顶山茶作为贡茶的相关遗址、遗迹和代表性实物", "茶马古道等与茶叶交易相关的遗址、遗迹和代表性实物", "蒙顶山茶传统制作技艺", "具有蒙顶山茶特色的采制、品鉴等方面的茶艺、茶道", "其他具有特色的茶文化资源"]⟩
theorem rule_38cd5cd7c107_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_38cd5cd7c107_10.items[k]? = some s) (a : eligible e s) :
    review check_38cd5cd7c107_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_38cd5cd7c107_10 e k s h a
example : tests check_38cd5cd7c107_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
