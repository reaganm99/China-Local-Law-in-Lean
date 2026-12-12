import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第十四条（节选）　大型活动安全工作方案应当包含以下内容：（一）举办日期、时间、地点、人数和内容；（二）安全工作的组织系统；（三）安全工作人员的数量、岗位职责；（四）场所建筑和设施的消防安全措施；（五）车辆停放、疏导措施；（六）票证的印制、查验等管理措施；（七）现场秩序维护、人员疏导措施；（八）其他与安全工作有关的内容。
清单义务适用
-/
def check_c0a529df17ad_14 : Rule := ⟨.duty, "大型活动安全工作方案应当包含以下内容：", ["举办日期、时间、地点、人数和内容", "安全工作的组织系统", "安全工作人员的数量、岗位职责", "场所建筑和设施的消防安全措施", "车辆停放、疏导措施", "票证的印制、查验等管理措施", "现场秩序维护、人员疏导措施", "其他与安全工作有关的内容"]⟩
theorem rule_c0a529df17ad_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_c0a529df17ad_14.items[k]? = some s) (a : eligible e s) :
    review check_c0a529df17ad_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c0a529df17ad_14 e k s h a
example : tests check_c0a529df17ad_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十六条（节选）　禁止下列船舶进行装卸作业：（一）载运危险货物或者污染危害性货物的船舶，不具备适航或者适装条件的；（二）载运未经国家环境保护行政主管部门批准进口的固体废物的。
清单禁止适用
-/
def check_0624062ffdf0_26 : Rule := ⟨.prohibition, "禁止下列船舶进行装卸作业：", ["载运危险货物或者污染危害性货物的船舶，不具备适航或者适装条件的", "载运未经国家环境保护行政主管部门批准进口的固体废物的"]⟩
theorem rule_0624062ffdf0_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_0624062ffdf0_26.items[k]? = some s) (a : eligible e s) :
    review check_0624062ffdf0_26 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_0624062ffdf0_26 e k s h a
example : tests check_0624062ffdf0_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
