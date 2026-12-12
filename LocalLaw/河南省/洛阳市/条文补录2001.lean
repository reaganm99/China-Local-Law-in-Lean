import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第七条（节选）　县（市、区）人民政府履行以下职责：（一）组织协调政府有关部门做好本行政区域内县乡公路养护管理和路政管理工作；（二）筹措养护资金，监督养护资金的使用；（三）组织公路整修和受灾公路抢修工作。
清单职责适用
-/
def check_488d2070ba75_7 : Rule := ⟨.responsibility, "县（市、区）人民政府履行以下职责：", ["组织协调政府有关部门做好本行政区域内县乡公路养护管理和路政管理工作", "筹措养护资金，监督养护资金的使用", "组织公路整修和受灾公路抢修工作"]⟩
theorem rule_488d2070ba75_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_488d2070ba75_7.items[k]? = some s) (a : eligible e s) :
    review check_488d2070ba75_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_488d2070ba75_7 e k s h a
example : tests check_488d2070ba75_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第八条（节选）　乡（镇）人民政府履行以下职责：（一）组织本行政区域内乡道的养护管理，协助做好县道养护管理工作；（二）落实乡道养护资金；（三）做好受灾公路抢修和修复工作；（四）协助做好公路路政管理工作。
清单职责适用
-/
def check_488d2070ba75_8 : Rule := ⟨.responsibility, "乡（镇）人民政府履行以下职责：", ["组织本行政区域内乡道的养护管理，协助做好县道养护管理工作", "落实乡道养护资金", "做好受灾公路抢修和修复工作", "协助做好公路路政管理工作"]⟩
theorem rule_488d2070ba75_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_488d2070ba75_8.items[k]? = some s) (a : eligible e s) :
    review check_488d2070ba75_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_488d2070ba75_8 e k s h a
example : tests check_488d2070ba75_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第九条（节选）　市交通行政主管部门或其委托的县乡公路管理机构履行以下职责：（一）编制全市县乡公路养护发展规划，拟定年度养护计划；（二）指导县乡公路养护工作；（三）组织技术交流和专业技术培训，推广先进技术和经验；（四）组织审批中修、大修、改建工程技术方案，监督检查养护工程实施及其质量并组织验收；（五）管理、调配市级养护资金，监督养护资金的使用；（六）负责县乡公路路政管理工作；（七）做好县乡公路养护管理的其他工作。
清单职责适用
-/
def check_488d2070ba75_9 : Rule := ⟨.responsibility, "市交通行政主管部门或其委托的县乡公路管理机构履行以下职责：", ["编制全市县乡公路养护发展规划，拟定年度养护计划", "指导县乡公路养护工作", "组织技术交流和专业技术培训，推广先进技术和经验", "组织审批中修、大修、改建工程技术方案，监督检查养护工程实施及其质量并组织验收", "管理、调配市级养护资金，监督养护资金的使用", "负责县乡公路路政管理工作", "做好县乡公路养护管理的其他工作"]⟩
theorem rule_488d2070ba75_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_488d2070ba75_9.items[k]? = some s) (a : eligible e s) :
    review check_488d2070ba75_9 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_488d2070ba75_9 e k s h a
example : tests check_488d2070ba75_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十条（节选）　县（市、区）交通行政主管部门或其委托的县乡公路管理机构履行以下职责：（一）做好县道日常养护管理工作，组织实施中修、大修、改建工程，保证工程质量；（二）落实养护计划，确保养护工程资金专款专用；（三）监督指导乡道养护工作；（四）做好县乡公路路政管理工作；（五）做好县乡公路养护管理的其他工作。
清单职责适用
-/
def check_488d2070ba75_10 : Rule := ⟨.responsibility, "县（市、区）交通行政主管部门或其委托的县乡公路管理机构履行以下职责：", ["做好县道日常养护管理工作，组织实施中修、大修、改建工程，保证工程质量", "落实养护计划，确保养护工程资金专款专用", "监督指导乡道养护工作", "做好县乡公路路政管理工作", "做好县乡公路养护管理的其他工作"]⟩
theorem rule_488d2070ba75_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_488d2070ba75_10.items[k]? = some s) (a : eligible e s) :
    review check_488d2070ba75_10 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_488d2070ba75_10 e k s h a
example : tests check_488d2070ba75_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三十六条（节选）　排放油烟污染物的餐饮服务业经营者和单位食堂应当遵守以下规定：（一）应当按照规定安装油烟净化等污染防治设施并保持正常使用，或者采取其他有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染；（二）设置餐饮业专用烟道，专用烟道排放口朝向避开环境敏感目标；（三）禁止利用下水管道排放油烟污染物。
清单义务适用
-/
def check_93b9ec6be6c3_36 : Rule := ⟨.duty, "排放油烟污染物的餐饮服务业经营者和单位食堂应当遵守以下规定：", ["应当按照规定安装油烟净化等污染防治设施并保持正常使用，或者采取其他有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染", "设置餐饮业专用烟道，专用烟道排放口朝向避开环境敏感目标", "禁止利用下水管道排放油烟污染物"]⟩
theorem rule_93b9ec6be6c3_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_93b9ec6be6c3_36.items[k]? = some s) (a : eligible e s) :
    review check_93b9ec6be6c3_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_93b9ec6be6c3_36 e k s h a
example : tests check_93b9ec6be6c3_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第十一条（节选）　社会团体承担下列义务：（一）遵守宪法、法律、法规和国家政策；（二）不得危害国家统一、安全和民族团结；（三）不得损害国家利益、社会公共利益及其他组织和公民的合法权益；（四）按照其章程的规定开展活动；（五）向业务主管单位和登记管理机关报告本社团的重大事项；（六）法律、法规规定的其他义务。
清单义务适用
-/
def check_9c37f08165b3_11 : Rule := ⟨.duty, "社会团体承担下列义务：", ["遵守宪法、法律、法规和国家政策", "不得危害国家统一、安全和民族团结", "不得损害国家利益、社会公共利益及其他组织和公民的合法权益", "按照其章程的规定开展活动", "向业务主管单位和登记管理机关报告本社团的重大事项", "法律、法规规定的其他义务"]⟩
theorem rule_9c37f08165b3_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_9c37f08165b3_11.items[k]? = some s) (a : eligible e s) :
    review check_9c37f08165b3_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9c37f08165b3_11 e k s h a
example : tests check_9c37f08165b3_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
