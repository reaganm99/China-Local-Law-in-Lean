import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十七条（节选）　政府投资修建的农村污水集中处理设施可以根据本地实际，选择以下适当的运行维护方式：（一）委托所在行政村的村民委员会进行管理；（二）通过招标等方式确定符合条件的设施运行维护单位进行管理。
连续编号分项核对·列举事项的分项归属
-/
def check_fde7b61664bb_27 : Rule :=
  ⟨"政府投资修建的农村污水集中处理设施可以根据本地实际，选择以下适当的运行维护方式：", .candidate, ["委托所在行政村的村民委员会进行管理", "通过招标等方式确定符合条件的设施运行维护单位进行管理"]⟩
theorem rule_fde7b61664bb_27 (e : Evidence) :
    confirmed check_fde7b61664bb_27 e = true ↔ e.sameCase = true ∧ e.common check_fde7b61664bb_27.head = .yes ∧
      (∃ s ∈ check_fde7b61664bb_27.items, matched check_fde7b61664bb_27 e s = true) ∧
      (requiresAll check_fde7b61664bb_27.mode = true → ∀ s ∈ check_fde7b61664bb_27.items, accounted check_fde7b61664bb_27 e s = true) :=
  confirmed_iff check_fde7b61664bb_27 e
set_option maxRecDepth 4096 in
example : tests check_fde7b61664bb_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十五条（节选）　市、县级人民政府生态环境主管部门应当履行下列主要职责：（一）会同住房和城乡建设等部门做好跨县域的城市饮用水水源保护统筹协调工作，编制城市饮用水水源保护区环境保护和污染防治规划，经同级人民政府批准后组织实施；（二）会同发展和改革、自然资源和规划、水利、卫生健康、农业农村、住房和城乡建设、林业等部门组织编制城市饮用水水源保护区划定方案；（三）对城镇污水集中处理设施出水水质、水量进行监督；（四）组织对本行政区域内城市饮用水水源保护区及相关流域内的水环境质量进行监测和评估，会同住房和城乡建设、卫生健康等部门建立饮用水监测档案，实行水质、水量信息共享，并在政府网站和其他媒体上每季度向社会公布城市饮用水水源水质信息；（五）加强对水源保护区污染物排放情况的监督检查；（六）负责城市饮用水水源保护区河道及库区排污口整治；（七）加强对农药使用过程中环境保护和污染防治的技术指导；（八）会同农业农村、林业等部门制定影响或者可能影响城市饮用水水源安全的安全利用类和严格管控类农用地地块的土壤污染防治方案，并采取相应的措施；（九）法律、法规规定的其他监督管理职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_c5f5dd99b720_25 : Rule :=
  ⟨"市、县级人民政府生态环境主管部门应当履行下列主要职责：", .role, ["会同住房和城乡建设等部门做好跨县域的城市饮用水水源保护统筹协调工作，编制城市饮用水水源保护区环境保护和污染防治规划，经同级人民政府批准后组织实施", "会同发展和改革、自然资源和规划、水利、卫生健康、农业农村、住房和城乡建设、林业等部门组织编制城市饮用水水源保护区划定方案", "对城镇污水集中处理设施出水水质、水量进行监督", "组织对本行政区域内城市饮用水水源保护区及相关流域内的水环境质量进行监测和评估，会同住房和城乡建设、卫生健康等部门建立饮用水监测档案，实行水质、水量信息共享，并在政府网站和其他媒体上每季度向社会公布城市饮用水水源水质信息", "加强对水源保护区污染物排放情况的监督检查", "负责城市饮用水水源保护区河道及库区排污口整治", "加强对农药使用过程中环境保护和污染防治的技术指导", "会同农业农村、林业等部门制定影响或者可能影响城市饮用水水源安全的安全利用类和严格管控类农用地地块的土壤污染防治方案，并采取相应的措施", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_c5f5dd99b720_25 (e : Evidence) :
    confirmed check_c5f5dd99b720_25 e = true ↔ e.sameCase = true ∧ e.common check_c5f5dd99b720_25.head = .yes ∧
      (∃ s ∈ check_c5f5dd99b720_25.items, matched check_c5f5dd99b720_25 e s = true) ∧
      (requiresAll check_c5f5dd99b720_25.mode = true → ∀ s ∈ check_c5f5dd99b720_25.items, accounted check_c5f5dd99b720_25 e s = true) :=
  confirmed_iff check_c5f5dd99b720_25 e
set_option maxRecDepth 4096 in
example : tests check_c5f5dd99b720_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十七条（节选）　市、县级人民政府农业农村主管部门应当履行下列主要职责：（一）加强对城市饮用水水源保护区内种植业、畜禽养殖业、水产养殖业的监督管理；（二）指导发展绿色农业和科学施用化肥，防止化肥、农膜、畜禽粪便及废水等污染城市饮用水水源；（三）加强对农用地土壤污染防治工作的监督管理；（四）加强对农药使用的指导、服务和监督管理，防止农药污染饮用水水源；（五）推广沼气池建设，改造化粪池及农村厕所，推行废弃物的资源化、无害化处理，防止污染饮用水水源；（六）法律、法规规定的其他监督管理职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_c5f5dd99b720_27 : Rule :=
  ⟨"市、县级人民政府农业农村主管部门应当履行下列主要职责：", .role, ["加强对城市饮用水水源保护区内种植业、畜禽养殖业、水产养殖业的监督管理", "指导发展绿色农业和科学施用化肥，防止化肥、农膜、畜禽粪便及废水等污染城市饮用水水源", "加强对农用地土壤污染防治工作的监督管理", "加强对农药使用的指导、服务和监督管理，防止农药污染饮用水水源", "推广沼气池建设，改造化粪池及农村厕所，推行废弃物的资源化、无害化处理，防止污染饮用水水源", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_c5f5dd99b720_27 (e : Evidence) :
    confirmed check_c5f5dd99b720_27 e = true ↔ e.sameCase = true ∧ e.common check_c5f5dd99b720_27.head = .yes ∧
      (∃ s ∈ check_c5f5dd99b720_27.items, matched check_c5f5dd99b720_27 e s = true) ∧
      (requiresAll check_c5f5dd99b720_27.mode = true → ∀ s ∈ check_c5f5dd99b720_27.items, accounted check_c5f5dd99b720_27 e s = true) :=
  confirmed_iff check_c5f5dd99b720_27 e
set_option maxRecDepth 4096 in
example : tests check_c5f5dd99b720_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
