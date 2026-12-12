import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第十二条（节选）　筹备组应当做好以下工作：（一）确认业主身份、业主人数以及所拥有的专有部分面积；（二）确定首次业主大会会议召开的时间、地点、形式和内容；（三）草拟业主大会议事规则、管理规约；（四）确定首次业主大会会议表决规则；（五）制定业主委员会组成人员候选人产生办法，确定候选人名单；（六）制定业主委员会选举办法。
清单义务适用
-/
def check_1a4ffbbdf7ea_12 : Rule := ⟨.duty, "筹备组应当做好以下工作：", ["确认业主身份、业主人数以及所拥有的专有部分面积", "确定首次业主大会会议召开的时间、地点、形式和内容", "草拟业主大会议事规则、管理规约", "确定首次业主大会会议表决规则", "制定业主委员会组成人员候选人产生办法，确定候选人名单", "制定业主委员会选举办法"]⟩
theorem rule_1a4ffbbdf7ea_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_1a4ffbbdf7ea_12.items[k]? = some s) (a : eligible e s) :
    review check_1a4ffbbdf7ea_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1a4ffbbdf7ea_12 e k s h a
example : tests check_1a4ffbbdf7ea_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第五十三条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改地方性法规的必要性、可行性和有关依据；（二）地方性法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_75f964af02f9_53 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改地方性法规的必要性、可行性和有关依据", "地方性法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_75f964af02f9_53 (e : Evidence) (k : Nat) (s : String)
    (h : check_75f964af02f9_53.items[k]? = some s) (a : eligible e s) :
    review check_75f964af02f9_53 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_75f964af02f9_53 e k s h a
example : tests check_75f964af02f9_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第十条（节选）　市大运河遗产保护规划应当包括下列主要内容：（一）保护目标和原则；（二）遗产构成要素；（三）遗产综合评估；（四）保护重点和分类保护措施；（五）遗产区和缓冲区区划；（六）遗产展示、考古和综合环境整治规划以及相关规划建议；（七）保护规划分期实施方案。
清单义务适用
-/
def check_0731239c3c7e_10 : Rule := ⟨.duty, "市大运河遗产保护规划应当包括下列主要内容：", ["保护目标和原则", "遗产构成要素", "遗产综合评估", "保护重点和分类保护措施", "遗产区和缓冲区区划", "遗产展示、考古和综合环境整治规划以及相关规划建议", "保护规划分期实施方案"]⟩
theorem rule_0731239c3c7e_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_0731239c3c7e_10.items[k]? = some s) (a : eligible e s) :
    review check_0731239c3c7e_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0731239c3c7e_10 e k s h a
example : tests check_0731239c3c7e_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
