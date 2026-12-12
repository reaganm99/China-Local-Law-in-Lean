import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第八条（节选）　市、县（市、区）人民政府文化行政主管部门、体育行政主管部门依据本级人民政府规定的职责，负责本行政区域内公共文化体育设施的监督管理工作，承担下列职责：（一）对公共文化体育设施的开放、服务和管理情况进行监督管理；（二）确定公共文化体育设施管理人并督促管理人严格履行管理职责；（三）查处破坏公共文化体育设施、妨碍公共文化体育设施管理和运行的行为；（四）法律法规规定的其他职责。
清单职责适用
-/
def check_95eacf9f6f5d_8 : Rule := ⟨.responsibility, "市、县（市、区）人民政府文化行政主管部门、体育行政主管部门依据本级人民政府规定的职责，负责本行政区域内公共文化体育设施的监督管理工作，承担下列职责：", ["对公共文化体育设施的开放、服务和管理情况进行监督管理", "确定公共文化体育设施管理人并督促管理人严格履行管理职责", "查处破坏公共文化体育设施、妨碍公共文化体育设施管理和运行的行为", "法律法规规定的其他职责"]⟩
theorem rule_95eacf9f6f5d_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_95eacf9f6f5d_8.items[k]? = some s) (a : eligible e s) :
    review check_95eacf9f6f5d_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_95eacf9f6f5d_8 e k s h a
example : tests check_95eacf9f6f5d_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处负责本辖区公共文化体育设施的管理工作，承担下列职责：（一）配合上级人民政府及其有关部门对辖区的公共文化体育设施进行管理；（二）负责乡镇（街道）综合文化站的日常运行管理；（三）为辖区公共文化体育设施的运行提供保障；（四）对公共文化体育设施的开放、服务等情况进行管理；（五）法律法规或者县级以上人民政府规定的其他职责。
清单职责适用
-/
def check_95eacf9f6f5d_9 : Rule := ⟨.responsibility, "乡（镇）人民政府、街道办事处负责本辖区公共文化体育设施的管理工作，承担下列职责：", ["配合上级人民政府及其有关部门对辖区的公共文化体育设施进行管理", "负责乡镇（街道）综合文化站的日常运行管理", "为辖区公共文化体育设施的运行提供保障", "对公共文化体育设施的开放、服务等情况进行管理", "法律法规或者县级以上人民政府规定的其他职责"]⟩
theorem rule_95eacf9f6f5d_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_95eacf9f6f5d_9.items[k]? = some s) (a : eligible e s) :
    review check_95eacf9f6f5d_9 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_95eacf9f6f5d_9 e k s h a
example : tests check_95eacf9f6f5d_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第二十条（节选）　农贸市场开办者应当履行下列市容和环境卫生管理义务：（一）设置符合标准的垃圾分类收集容器、公共厕所等环境卫生设施，督促场内经营者按照要求进行垃圾分类，落实环境卫生管理制度；（二）配备保洁人员及时全面清扫场地，保持农贸市场环境整洁卫生；（三）保持市场内通道通畅，督促场内经营者在店（摊）范围内经营、整齐堆放物品，清除擅自悬挂、张贴的广告；（四）经营水产品的摊台应当设置排水设施，配置废弃物围挡和隔渣过滤设备；（五）法律、法规规定的其他义务。
清单义务适用
-/
def check_114f15131365_20 : Rule := ⟨.duty, "农贸市场开办者应当履行下列市容和环境卫生管理义务：", ["设置符合标准的垃圾分类收集容器、公共厕所等环境卫生设施，督促场内经营者按照要求进行垃圾分类，落实环境卫生管理制度", "配备保洁人员及时全面清扫场地，保持农贸市场环境整洁卫生", "保持市场内通道通畅，督促场内经营者在店（摊）范围内经营、整齐堆放物品，清除擅自悬挂、张贴的广告", "经营水产品的摊台应当设置排水设施，配置废弃物围挡和隔渣过滤设备", "法律、法规规定的其他义务"]⟩
theorem rule_114f15131365_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_114f15131365_20.items[k]? = some s) (a : eligible e s) :
    review check_114f15131365_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_114f15131365_20 e k s h a
example : tests check_114f15131365_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
