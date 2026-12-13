import Std

/- 《德州市扬尘污染防治条例》
德州市人民代表大会常务委员会 · 索引公布日 2019-02-13，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
-/

namespace LocalLaw.«山东省».«德州市».«德州市扬尘污染防治条例»

/- 原文
第三条　扬尘污染防治遵循政府主导、部门监管、公众参与、损害担责的原则，实行源头控制、防治结合、综合治理。
-/

/- 防治方式。源头控制、防治结合、综合治理依原文顺序编号 -/
def dustControlApproach (approach : Nat) : Bool := approach == 1 || approach == 2 || approach == 3
theorem dustControlApproachCase : dustControlApproach 3 = true := by rfl
example : dustControlApproach 2 = true := by decide
example : dustControlApproach 4 = false := by decide

/- 原文
第九条　市、县（市、区）人民政府其他有关部门按照下列职责分工，做好扬尘污染防治监督管理工作：
（一）住房城乡建设主管部门负责房屋建筑、市政基础设施工程以及国有土地上建（构）筑物拆除等施工扬尘污染防治的监督管理；
（二）城市管理主管部门负责城市建成区内建筑垃圾、砂石、渣土等易产生扬尘污染的物料运输和堆放，市政维修工程、国有土地上违法建（构）筑物拆除工程施工以及道路、广场等公共场所的清扫保洁、生活垃圾收集清运处理等过程中扬尘污染防治的监督管理；
（三）交通运输主管部门负责对公路及其配套工程、公路养护保洁、公路运输场站以及高速公路工程施工扬尘污染防治的监督管理；
（四）公安机关交通管理部门负责设定易产生扬尘物料运输车辆禁行、限行的区域和时间，依法查处道路交通违法行为；
（五）水利主管部门负责水利工程施工扬尘污染防治的监督管理；
（六）发展改革、自然资源、财政、商务、农业农村、人民防空等部门，按照各自职责做好扬尘污染防治的相关工作。
-/

/- 水利主管部门监督职责。水利主管部门负责水利工程施工的扬尘监管 -/
def waterWorksDustOversight (waterProject construction : Bool) : Bool := waterProject && construction
theorem waterWorksDustOversightCase : waterWorksDustOversight true true = true := by rfl
example : waterWorksDustOversight true true = true := by decide
example : waterWorksDustOversight true false = false := by decide

/- 原文
第十八条　拆除房屋或者其他建（构）筑物的施工，除采取本条例第十五条规定的相应措施外，还应当采取下列扬尘污染防治措施：
（一）拆除作业实行持续洒水或者喷淋方式进行湿法作业；
（二）人口密集区以及临街区域拆除作业应当设置防护排架并外挂密目防尘安全网；
（三）建（构）筑物拆除后，建筑垃圾应当及时清运，不能及时清运的，应当采取覆盖、洒水等防尘措施；
（四）采取爆破方式进行拆除的，爆破前应当采取内外洒水、喷淋等方式淋湿建（构）筑物，爆破后立即采取相应防尘措施。
-/

/- 拆除后建筑垃圾防尘。拆除后不能及时清运建筑垃圾时须采取防尘措施 -/
def demolitionWasteDustDuty (demolished timelyRemoval : Bool) : Bool := demolished && !timelyRemoval
theorem demolitionWasteDustDutyCase : demolitionWasteDustDuty true false = true := by rfl
example : demolitionWasteDustDuty true false = true := by decide
example : demolitionWasteDustDuty true true = false := by decide

/- 原文
第四十三条　负有扬尘污染防治监督管理职责的部门在扬尘污染防治工作中不依法履行监督管理职责的，由本级人民政府给予通报批评;对负有责任的主管人员和直接责任人员，依法给予处分。
负有扬尘污染防治监督管理职责的部门工作人员在扬尘污染防治工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分;构成犯罪的，依法追究刑事责任。
-/

/- 部门通报批评。负有监督职责的部门不依法履职，由本级人民政府通报批评 -/
def departmentCriticismRequired (hasOversightDuty lawfullyPerformed : Bool) : Bool := hasOversightDuty && !lawfullyPerformed
theorem departmentCriticismRequiredCase : departmentCriticismRequired true false = true := by rfl
example : departmentCriticismRequired true false = true := by decide
example : departmentCriticismRequired true true = false := by decide

/- 原文
第四十四条　本条例自2019年3月1日施行。
-/

/- 施行日期。以年月日的八位顺序编码表示施行日期起点 -/
def dustRegulationCommenced (date : Nat) : Bool := decide (20190301 ≤ date)
theorem dustRegulationCommencedCase : dustRegulationCommenced 20190301 = true := by rfl
example : dustRegulationCommenced 20190301 = true := by decide
example : dustRegulationCommenced 20190228 = false := by decide

end LocalLaw.«山东省».«德州市».«德州市扬尘污染防治条例»
