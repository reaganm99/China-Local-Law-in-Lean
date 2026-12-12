import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第四十七条（节选）　法规草案的说明应当包括以下内容：（一）制定或者修改法规的必要性、可行性和有关依据；（二）法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_e2036c93dbaf_47 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["制定或者修改法规的必要性、可行性和有关依据", "法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_e2036c93dbaf_47 (e : Evidence) (k : Nat) (s : String)
    (h : check_e2036c93dbaf_47.items[k]? = some s) (a : eligible e s) :
    review check_e2036c93dbaf_47 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e2036c93dbaf_47 e k s h a
example : tests check_e2036c93dbaf_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第九条（节选）　家政服务机构履行以下义务：（一）核实家政服务人员的身份信息；（二）按照规定在家政服务管理平台录入家政服务人员的身份信息、健康状况、从业经历、服务技能等信息；（三）向家政服务消费者、家政服务人员如实告知家政服务相关信息；（四）接受并协调家政服务消费者、家政服务人员的投诉；（五）法律、法规规定的其他义务。
清单义务适用
-/
def check_a77f55251856_9 : Rule := ⟨.duty, "家政服务机构履行以下义务：", ["核实家政服务人员的身份信息", "按照规定在家政服务管理平台录入家政服务人员的身份信息、健康状况、从业经历、服务技能等信息", "向家政服务消费者、家政服务人员如实告知家政服务相关信息", "接受并协调家政服务消费者、家政服务人员的投诉", "法律、法规规定的其他义务"]⟩
theorem rule_a77f55251856_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_a77f55251856_9.items[k]? = some s) (a : eligible e s) :
    review check_a77f55251856_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a77f55251856_9 e k s h a
example : tests check_a77f55251856_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第二十九条（节选）　业主委员会应当向全体业主公布下列事项：（一）业主大会议事规则、管理规约；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）物业专项维修资金的筹集、使用情况；（五）物业共用部位、共用设施设备的使用和所得收益的收支情况；（六）业主大会和业主委员会工作经费的收支情况；（七）其他应当向业主公开的事项。
清单义务适用
-/
def check_a02c5e47175c_29 : Rule := ⟨.duty, "业主委员会应当向全体业主公布下列事项：", ["业主大会议事规则、管理规约", "业主大会和业主委员会的决定", "物业服务合同", "物业专项维修资金的筹集、使用情况", "物业共用部位、共用设施设备的使用和所得收益的收支情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公开的事项"]⟩
theorem rule_a02c5e47175c_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_a02c5e47175c_29.items[k]? = some s) (a : eligible e s) :
    review check_a02c5e47175c_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a02c5e47175c_29 e k s h a
example : tests check_a02c5e47175c_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第十条（节选）　电梯生产单位应当对电梯安全性能负责，履行下列义务：（一）电梯所有权人或者其他使用管理单位依法或者按照约定提出修理、更换相关零部件要求的，应当及时予以修理、更换；（二）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，立即停止生产，主动召回，及时告知电梯使用管理单位，并向特种设备安全监督管理部门报告；（三）电梯投入使用前，向电梯使用管理单位、维护保养单位提供技术培训；（四）电梯在使用过程中发生周期性、重复性停梯等各类疑难故障的，向电梯使用管理单位、维护保养单位提供技术支持并协助排除故障；（五）法律、行政法规、省的地方性法规、规章以及安全技术规范规定的其他义务。
清单义务适用
-/
def check_66a98cf0ce13_10 : Rule := ⟨.duty, "电梯生产单位应当对电梯安全性能负责，履行下列义务：", ["电梯所有权人或者其他使用管理单位依法或者按照约定提出修理、更换相关零部件要求的，应当及时予以修理、更换", "因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，立即停止生产，主动召回，及时告知电梯使用管理单位，并向特种设备安全监督管理部门报告", "电梯投入使用前，向电梯使用管理单位、维护保养单位提供技术培训", "电梯在使用过程中发生周期性、重复性停梯等各类疑难故障的，向电梯使用管理单位、维护保养单位提供技术支持并协助排除故障", "法律、行政法规、省的地方性法规、规章以及安全技术规范规定的其他义务"]⟩
theorem rule_66a98cf0ce13_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_66a98cf0ce13_10.items[k]? = some s) (a : eligible e s) :
    review check_66a98cf0ce13_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_66a98cf0ce13_10 e k s h a
example : tests check_66a98cf0ce13_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
