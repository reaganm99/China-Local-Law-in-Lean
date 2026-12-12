import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十八条（节选）　城建档案馆（室）应当做好下列工作：（一）建立健全城建档案的管理和利用制度；（二）按照技术标准和规范，对接收的档案进行登记、分类，科学排列、编制检索工具；（三）依法确定城建档案的密级和保管期限；（四）做好档案的保管、保护工作，确保其完好无损；（五）积极开展城建档案利用工作，开发档案信息资源，依照国家法律、法规的规定，向社会提供服务。
清单义务适用
-/
def check_a064dd8dea17_18 : Rule := ⟨.duty, "城建档案馆（室）应当做好下列工作：", ["建立健全城建档案的管理和利用制度", "按照技术标准和规范，对接收的档案进行登记、分类，科学排列、编制检索工具", "依法确定城建档案的密级和保管期限", "做好档案的保管、保护工作，确保其完好无损", "积极开展城建档案利用工作，开发档案信息资源，依照国家法律、法规的规定，向社会提供服务"]⟩
theorem rule_a064dd8dea17_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_a064dd8dea17_18.items[k]? = some s) (a : eligible e s) :
    review check_a064dd8dea17_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a064dd8dea17_18 e k s h a
example : tests check_a064dd8dea17_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第二十条（节选）　商品房现售，应当符合以下条件：（一）现售商品房的房地产开发企业应当具有企业法人营业执照和房地产开发企业资质证书；（二）取得土地使用权证书或者使用土地的批准文件、建设工程规划许可证和施工许可证；（三）已通过竣工验收；（四）有资质的房屋面积测绘机构出具的商品房面积测绘成果报告书；（五）供水、供电、供热、燃气、通讯等配套基础设施具备交付使用条件，其他配套基础设施和公共设施具备交付使用条件或者已确定施工进度和交付日期。
清单义务适用
-/
def check_9fb75a0608cc_20 : Rule := ⟨.duty, "商品房现售，应当符合以下条件：", ["现售商品房的房地产开发企业应当具有企业法人营业执照和房地产开发企业资质证书", "取得土地使用权证书或者使用土地的批准文件、建设工程规划许可证和施工许可证", "已通过竣工验收", "有资质的房屋面积测绘机构出具的商品房面积测绘成果报告书", "供水、供电、供热、燃气、通讯等配套基础设施具备交付使用条件，其他配套基础设施和公共设施具备交付使用条件或者已确定施工进度和交付日期"]⟩
theorem rule_9fb75a0608cc_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_9fb75a0608cc_20.items[k]? = some s) (a : eligible e s) :
    review check_9fb75a0608cc_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9fb75a0608cc_20 e k s h a
example : tests check_9fb75a0608cc_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第六十一条（节选）　市物业管理行政主管部门履行下列职责：（一）制定本市物业管理相关政策并组织实施；（二）指导和监督县（区）物业管理行政主管部门开展物业管理的监督管理工作；（三）建立健全业主委员会、物业管理委员会、物业服务人培训制度；（四）制定临时管理规约、管理规约、业主大会议事规则、物业服务合同等示范文本和相关标准；（五）建立全市统一的物业管理信用信息、业主电子共同决策、接受与处理业主投诉等信息系统；（六）指导行业协会制定和实施自律性规范；（七）法律、法规规定的其他监督管理职责。
清单职责适用
-/
def check_0e50ab69a8e7_61 : Rule := ⟨.responsibility, "市物业管理行政主管部门履行下列职责：", ["制定本市物业管理相关政策并组织实施", "指导和监督县（区）物业管理行政主管部门开展物业管理的监督管理工作", "建立健全业主委员会、物业管理委员会、物业服务人培训制度", "制定临时管理规约、管理规约、业主大会议事规则、物业服务合同等示范文本和相关标准", "建立全市统一的物业管理信用信息、业主电子共同决策、接受与处理业主投诉等信息系统", "指导行业协会制定和实施自律性规范", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_0e50ab69a8e7_61 (e : Evidence) (k : Nat) (s : String)
    (h : check_0e50ab69a8e7_61.items[k]? = some s) (a : eligible e s) :
    review check_0e50ab69a8e7_61 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_0e50ab69a8e7_61 e k s h a
example : tests check_0e50ab69a8e7_61 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第十三条（节选）　餐厨垃圾产生单位，应当遵守以下规定：（一）设置符合标准的餐厨垃圾收集容器；（二）餐厨垃圾实施单独收集、存放，并按照环境保护的有关规定，设置油水分离器或者隔油池等污染防治设施；（三）收集容器、设施应当保持完好、封闭、整洁，并保持周边环境的干净整洁；（四）在规定的时间内交由符合本条例规定的餐厨垃圾收集、运输服务企业运输。
清单义务适用
-/
def check_d4c7f8dc6bba_13 : Rule := ⟨.duty, "餐厨垃圾产生单位，应当遵守以下规定：", ["设置符合标准的餐厨垃圾收集容器", "餐厨垃圾实施单独收集、存放，并按照环境保护的有关规定，设置油水分离器或者隔油池等污染防治设施", "收集容器、设施应当保持完好、封闭、整洁，并保持周边环境的干净整洁", "在规定的时间内交由符合本条例规定的餐厨垃圾收集、运输服务企业运输"]⟩
theorem rule_d4c7f8dc6bba_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4c7f8dc6bba_13.items[k]? = some s) (a : eligible e s) :
    review check_d4c7f8dc6bba_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d4c7f8dc6bba_13 e k s h a
example : tests check_d4c7f8dc6bba_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第十七条（节选）　从事餐厨垃圾收集、运输服务企业，应当具备以下条件：（一）具备企业法人资格；（二）餐厨垃圾收集应当采用全密闭专用收集容器，并应当具有分类收集功能；（三）餐厨垃圾运输应当采用全密闭自动卸载车辆，具有防臭味扩散、防遗撒、防滴漏功能；（四）具有健全的技术、质量、安全和监测管理制度并得到有效执行；（五）具有合法的道路运输经营许可证、车辆行驶证；（六）具有固定的办公及机械、设备、车辆停放场所；（七）法律、法规和规章规定的其他条件。
清单义务适用
-/
def check_d4c7f8dc6bba_17 : Rule := ⟨.duty, "从事餐厨垃圾收集、运输服务企业，应当具备以下条件：", ["具备企业法人资格", "餐厨垃圾收集应当采用全密闭专用收集容器，并应当具有分类收集功能", "餐厨垃圾运输应当采用全密闭自动卸载车辆，具有防臭味扩散、防遗撒、防滴漏功能", "具有健全的技术、质量、安全和监测管理制度并得到有效执行", "具有合法的道路运输经营许可证、车辆行驶证", "具有固定的办公及机械、设备、车辆停放场所", "法律、法规和规章规定的其他条件"]⟩
theorem rule_d4c7f8dc6bba_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4c7f8dc6bba_17.items[k]? = some s) (a : eligible e s) :
    review check_d4c7f8dc6bba_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d4c7f8dc6bba_17 e k s h a
example : tests check_d4c7f8dc6bba_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第二十五条（节选）　从事餐厨垃圾处置服务企业应当遵守以下规定：（一）严格按照国家有关规定和技术标准，处置餐厨垃圾；（二）处置过程中产生的废水、废气、废渣等应当符合环保标准，防止二次污染；（三）按照规定的时间和要求接收餐厨垃圾；（四）按照要求配备餐厨垃圾处置设施、设备，并保证其运行良好；（五）应当在餐厨垃圾处置场（厂）设置餐厨垃圾的贮存设施，并符合国家环境标准；（六）保证餐厨垃圾处置场（厂）环境整洁；（七）按照要求配备合格的管理人员及操作人员；（八）按照要求定期进行水、气、土壤等环境影响监测，对餐厨垃圾处置设施的性能和环保指标进行检测、评价，并向市市容环境卫生主管部门报告检测、评价结果；（九）建立餐厨垃圾处置台账制度，餐厨垃圾处置台账应当每半年向市市容环境卫生主管部门报送一次。
清单义务适用
-/
def check_d4c7f8dc6bba_25 : Rule := ⟨.duty, "从事餐厨垃圾处置服务企业应当遵守以下规定：", ["严格按照国家有关规定和技术标准，处置餐厨垃圾", "处置过程中产生的废水、废气、废渣等应当符合环保标准，防止二次污染", "按照规定的时间和要求接收餐厨垃圾", "按照要求配备餐厨垃圾处置设施、设备，并保证其运行良好", "应当在餐厨垃圾处置场（厂）设置餐厨垃圾的贮存设施，并符合国家环境标准", "保证餐厨垃圾处置场（厂）环境整洁", "按照要求配备合格的管理人员及操作人员", "按照要求定期进行水、气、土壤等环境影响监测，对餐厨垃圾处置设施的性能和环保指标进行检测、评价，并向市市容环境卫生主管部门报告检测、评价结果", "建立餐厨垃圾处置台账制度，餐厨垃圾处置台账应当每半年向市市容环境卫生主管部门报送一次"]⟩
theorem rule_d4c7f8dc6bba_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4c7f8dc6bba_25.items[k]? = some s) (a : eligible e s) :
    review check_d4c7f8dc6bba_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d4c7f8dc6bba_25 e k s h a
example : tests check_d4c7f8dc6bba_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
