import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第六十五条（节选）　执法部门在执法过程中，可以依法采取以下措施：（一）进入现场进行检查、勘查（验），要求相关单位和个人说明情况，提供有关资料；（二）以查阅、调阅、复制、拍摄等方法获取、保全证据材料和物品；（三）在证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可以先行登记保存；（四）法律、法规规定的其他措施。
清单许可适用
-/
def check_76429ab315e3_65 : Rule := ⟨.option, "执法部门在执法过程中，可以依法采取以下措施：", ["进入现场进行检查、勘查（验），要求相关单位和个人说明情况，提供有关资料", "以查阅、调阅、复制、拍摄等方法获取、保全证据材料和物品", "在证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可以先行登记保存", "法律、法规规定的其他措施"]⟩
theorem rule_76429ab315e3_65 (e : Evidence) (k : Nat) (s : String)
    (h : check_76429ab315e3_65.items[k]? = some s) (a : eligible e s) :
    review check_76429ab315e3_65 e (k+1) = resolve .option (e.acted s) :=
  applicable check_76429ab315e3_65 e k s h a
example : tests check_76429ab315e3_65 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第六条（节选）　市人民政府住房城乡建设主管部门负责全市物业管理活动的指导和监督管理工作，履行下列职责：（一）制定物业管理、建筑物及其附属设施的维修资金管理制度并组织实施；（二）制定物业服务行业规范；（三）负责智慧物业服务平台的建设、运行和维护；（四）统筹、协调全市物业管理培训与宣传工作；（五）组织开展物业服务人和项目负责人信用评价；（六）法律、法规规定的其他职责。
清单职责适用
-/
def check_f64256987074_6 : Rule := ⟨.responsibility, "市人民政府住房城乡建设主管部门负责全市物业管理活动的指导和监督管理工作，履行下列职责：", ["制定物业管理、建筑物及其附属设施的维修资金管理制度并组织实施", "制定物业服务行业规范", "负责智慧物业服务平台的建设、运行和维护", "统筹、协调全市物业管理培训与宣传工作", "组织开展物业服务人和项目负责人信用评价", "法律、法规规定的其他职责"]⟩
theorem rule_f64256987074_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_f64256987074_6.items[k]? = some s) (a : eligible e s) :
    review check_f64256987074_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_f64256987074_6 e k s h a
example : tests check_f64256987074_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
