import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第二十四条（节选）　再生资源回收管理部门应当为再生资源回收经营者提供下列指导和服务：（一）建立再生资源回收数字化信息系统，为再生资源回收经营者提供相关信息服务；（二）定期进行再生资源回收行业调查、行业统计；（三）其他指导和服务事项。
逐项履行核对
-/
def check_ec3a1caf3f7f_24 : Rule := ⟨.duty, "再生资源回收管理部门应当为再生资源回收经营者提供下列指导和服务：", ["建立再生资源回收数字化信息系统，为再生资源回收经营者提供相关信息服务", "定期进行再生资源回收行业调查、行业统计", "其他指导和服务事项"]⟩
theorem rule_ec3a1caf3f7f_24 (e : Evidence) (k : Nat) (s : String) (h : check_ec3a1caf3f7f_24.items[k]? = some s) :
    (review check_ec3a1caf3f7f_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ec3a1caf3f7f_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ec3a1caf3f7f_24 e k s h, applicable check_ec3a1caf3f7f_24 e k s h⟩
example : probes check_ec3a1caf3f7f_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第四十二条（节选）　县级以上人民政府水行政、生态环境等主管部门应当按照职责分工开展下列监督检查工作：（一）监督落实水资源综合规划、专业规划、水功能区域规划；（二）监督检查未经许可直接取用地下水资源的情况，处理违法行为；（三）监督检查取水单位和个人遵守取水许可证载明事项的情况，处理违反许可事项取水的违法行为；（四）监督检查入河排污口设置许可制度的执行情况，处理未经许可设置排污口和违反许可事项排污的违法行为；（五）监督检查本行政区域年度用水计划、行业用水计划和用水单位用水指标的执行情况；（六）定期对地表水、地下水的水位、水量、水质进行监测，采取相应对策，提出相关报告；（七）监督检查本行政区域内水域禁止或限制排放污染物的种类和总量的执行情况，向有关部门提出控制和调整的意见；（八）其他依法应当履行的监督检查职责。
逐项履行核对
-/
def check_c434f227a4e4_42 : Rule := ⟨.duty, "县级以上人民政府水行政、生态环境等主管部门应当按照职责分工开展下列监督检查工作：", ["监督落实水资源综合规划、专业规划、水功能区域规划", "监督检查未经许可直接取用地下水资源的情况，处理违法行为", "监督检查取水单位和个人遵守取水许可证载明事项的情况，处理违反许可事项取水的违法行为", "监督检查入河排污口设置许可制度的执行情况，处理未经许可设置排污口和违反许可事项排污的违法行为", "监督检查本行政区域年度用水计划、行业用水计划和用水单位用水指标的执行情况", "定期对地表水、地下水的水位、水量、水质进行监测，采取相应对策，提出相关报告", "监督检查本行政区域内水域禁止或限制排放污染物的种类和总量的执行情况，向有关部门提出控制和调整的意见", "其他依法应当履行的监督检查职责"]⟩
theorem rule_c434f227a4e4_42 (e : Evidence) (k : Nat) (s : String) (h : check_c434f227a4e4_42.items[k]? = some s) :
    (review check_c434f227a4e4_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c434f227a4e4_42 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c434f227a4e4_42 e k s h, applicable check_c434f227a4e4_42 e k s h⟩
example : probes check_c434f227a4e4_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第二十七条（节选）　生活垃圾分类投放管理责任人应当履行下列职责:（一）建立生活垃圾分类投放日常管理制度，并公告不同类别生活垃圾的投放时间、地点、方式等；（二）开展生活垃圾分类知识宣传，普及分类投放知识；（三）按照分类标准和实际需要设置生活垃圾分类收集点位，配备分类收集容器、设施，并保持分类收集容器、设施完好、整洁、美观，出现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设；（四）引导、监督单位和个人分类投放生活垃圾，纠正不按照分类标准投放的行为，制止混合已分类的生活垃圾的行为；（五）将分类投放的生活垃圾交由符合规定的单位分类收集、运输；（六）建立生活垃圾管理台账，记录责任范围内产生的生活垃圾的种类、数量、去向等情况，接受所在地人民政府的指导和监督；（七）法律、法规和规章规定的其他职责。
逐项履行核对
-/
def check_675c1008128c_27 : Rule := ⟨.duty, "生活垃圾分类投放管理责任人应当履行下列职责:", ["建立生活垃圾分类投放日常管理制度，并公告不同类别生活垃圾的投放时间、地点、方式等", "开展生活垃圾分类知识宣传，普及分类投放知识", "按照分类标准和实际需要设置生活垃圾分类收集点位，配备分类收集容器、设施，并保持分类收集容器、设施完好、整洁、美观，出现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设", "引导、监督单位和个人分类投放生活垃圾，纠正不按照分类标准投放的行为，制止混合已分类的生活垃圾的行为", "将分类投放的生活垃圾交由符合规定的单位分类收集、运输", "建立生活垃圾管理台账，记录责任范围内产生的生活垃圾的种类、数量、去向等情况，接受所在地人民政府的指导和监督", "法律、法规和规章规定的其他职责"]⟩
theorem rule_675c1008128c_27 (e : Evidence) (k : Nat) (s : String) (h : check_675c1008128c_27.items[k]? = some s) :
    (review check_675c1008128c_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_675c1008128c_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_675c1008128c_27 e k s h, applicable check_675c1008128c_27 e k s h⟩
example : probes check_675c1008128c_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
