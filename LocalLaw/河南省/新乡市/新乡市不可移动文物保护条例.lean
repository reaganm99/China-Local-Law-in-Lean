import Std

/- 《新乡市不可移动文物保护条例》
新乡市人民代表大会常务委员会 · 索引公布日 2021-12-27，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市不可移动文物保护条例»

/- 原文
第四条　不可移动文物保护工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循政府主导、属地管理、分级负责、社会参与的原则。
-/

/- 政府主导和属地管理原则。不可移动文物保护遵循政府主导、属地管理等原则 -/
def heritageGovernancePrinciplesApplies (governmentLed territorialManagement : Bool) : Bool :=
  governmentLed && territorialManagement

theorem heritageGovernancePrinciples (territorialManagement : Bool) : heritageGovernancePrinciplesApplies true territorialManagement = territorialManagement := rfl

example : heritageGovernancePrinciplesApplies true true = true := by decide
example : heritageGovernancePrinciplesApplies false true = false := by decide

/- 原文
第七条　市、县（市、区）文物行政主管部门对本行政区域内的不可移动文物保护实施监督管理。
发展改革、民族宗教、公安、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、消防救援等有关部门和机构，按照各自职责共同做好不可移动文物保护工作。
-/

/- 属地文物监督管理。市或县级文物行政主管部门在本行政区域内实施监督管理 -/
def heritageOversightApplies (heritageAuthority withinJurisdiction : Bool) : Bool :=
  heritageAuthority && withinJurisdiction

theorem heritageOversight (withinJurisdiction : Bool) : heritageOversightApplies true withinJurisdiction = withinJurisdiction := rfl

example : heritageOversightApplies true true = true := by decide
example : heritageOversightApplies false true = false := by decide

/- 原文
第十四条　不可移动文物保护管理责任人有权依法利用不可移动文物、享有相关收益，并遵守下列规定：
（一）负责不可移动文物的安全管理、修缮、保养；
（二）不得改变不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等；
（三）不得损毁或者擅自改建、添建、拆除与不可移动文物相关的建筑物以及其他设施；
（四）不得擅自改变国有不可移动文物的用途；
（五）不得过度开发经营、拆真建假；
（六）发生或者可能发生危及不可移动文物安全险情时，及时采取保护措施，并立即向所在地文物行政主管部门报告；
（七）法律、法规的其他规定。
-/

/- 险情报告义务。不可移动文物实际发生或可能发生安全险情时，保护管理责任人立即向属地文物行政主管部门报告 -/
def heritageDangerReportingApplies (responsibleManager actualOrPossibleDanger : Bool) : Bool :=
  responsibleManager && actualOrPossibleDanger

theorem heritageDangerReporting (actualOrPossibleDanger : Bool) : heritageDangerReportingApplies true actualOrPossibleDanger = actualOrPossibleDanger := rfl

example : heritageDangerReportingApplies true true = true := by decide
example : heritageDangerReportingApplies false true = false := by decide

/- 原文
第十七条　市、县（市、区）人民政府应当对下列不可移动文物实行重点保护，具体保护措施由文物行政主管部门制定并公布：
（一）共城城址、琉璃阁遗址、孟庄遗址、沙门城址等古遗址；
（二）潞简王墓、山彪战国墓地等古墓葬；
（三）百泉、比干庙、白云寺、望京楼、新乡文庙、原武城隍庙、玲珑塔、天王寺善济塔、广唐寺塔、大觉寺万寿塔、同盟山武王庙、夏家院民居、学堂岗圣庙等古建筑；
（四）香泉寺石窟、西明寺造像碑、陀罗尼经幢、大观圣作之碑等石窟寺和石刻；
（五）河朔图书馆旧址、太行军区第七军分区司令部旧址、延浚汲淇四县边抗日办事处旧址、中共平原省委旧址、徐氏家祠、博济惠民医院旧址、华新纱厂旧址等近代现代重要史迹；
（六）大运河永济渠新乡段、赵长城遗址等线性文化遗产；
（七）其他需要重点保护的不可移动文物。
-/

/- 制定公布保护措施。文物行政主管部门制定并公布列举类重点文物的具体保护措施 -/
def priorityHeritageMeasuresApplies (heritageAuthority priorityHeritage : Bool) : Bool :=
  heritageAuthority && priorityHeritage

theorem priorityHeritageMeasures (priorityHeritage : Bool) : priorityHeritageMeasuresApplies true priorityHeritage = priorityHeritage := rfl

example : priorityHeritageMeasuresApplies true true = true := by decide
example : priorityHeritageMeasuresApplies false true = false := by decide

/- 原文
第十九条　在文物保护单位的保护范围内禁止下列行为:
（一）攀爬、踩踏、刻划、涂污、损坏文物；
（二）损毁或者擅自移动文物保护单位标志；
（三）损坏文物保护设施；
（四）开山、采石、挖砂、取土、毁林开荒、擅自开挖沟渠；
（五）生产、存放和使用易燃易爆、放射性、腐蚀性物品；
（六）新建人造景点或者与文物保护无关的建筑物、构筑物，建设污染文物保护单位及其环境的设施；
（七）随意倾倒、抛撒、堆放生活垃圾、建筑垃圾等固体废物；
（八）其他可能影响文物保护单位安全及其环境的行为。
-/

/- 保护范围内的固体废物禁令。文物保护单位保护范围内不得随意倾倒、抛撒、堆放固体废物 -/
def heritageWasteProhibitionApplies (withinProtectedArea indiscriminateSolidWasteDisposal : Bool) : Bool :=
  withinProtectedArea && indiscriminateSolidWasteDisposal

theorem heritageWasteProhibition (indiscriminateSolidWasteDisposal : Bool) : heritageWasteProhibitionApplies true indiscriminateSolidWasteDisposal = indiscriminateSolidWasteDisposal := rfl

example : heritageWasteProhibitionApplies true true = true := by decide
example : heritageWasteProhibitionApplies false true = false := by decide

/- 原文
第三十条　市、县（市、区）人民政府应当鼓励、支持公民、法人和其他组织通过以下方式依法合理利用不可移动文物：
（一）开办博物馆、图书馆、纪念馆等；
（二）开办民间工艺品、文物经营场所；
（三）开办文化创意产业基地；
（四）建设文化遗址公园；
（五）设立教育基地，开展红色教育、研学教育等活动；
（六）开展旅游业、传统手工业等经营活动；
（七）其他有利于不可移动文物保护和价值传播的方式。
-/

/- 依法合理利用的政府支持。开办博物馆等属于市县政府对依法合理利用不可移动文物予以鼓励支持的方式 -/
def heritageMuseumSupportApplies (lawfulReasonableUse museumEstablishment : Bool) : Bool :=
  lawfulReasonableUse && museumEstablishment

theorem heritageMuseumSupport (museumEstablishment : Bool) : heritageMuseumSupportApplies true museumEstablishment = museumEstablishment := rfl

example : heritageMuseumSupportApplies true true = true := by decide
example : heritageMuseumSupportApplies false true = false := by decide

/- 原文
第三十五条　新乡市平原城乡一体化示范区管理委员会根据新乡市人民政府授权，依照本条例做好不可移动文物保护工作。
-/

/- 平原示范区的文物保护职责。示范区管委会根据新乡市人民政府授权开展保护工作 -/
def delegatedHeritageProtectionApplies (demonstrationZoneCommittee cityAuthorization : Bool) : Bool :=
  demonstrationZoneCommittee && cityAuthorization

theorem delegatedHeritageProtection (cityAuthorization : Bool) : delegatedHeritageProtectionApplies true cityAuthorization = cityAuthorization := rfl

example : delegatedHeritageProtectionApplies true true = true := by decide
example : delegatedHeritageProtectionApplies false true = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市不可移动文物保护条例»
