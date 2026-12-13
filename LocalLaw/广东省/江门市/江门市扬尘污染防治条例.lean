import Std

/- 《江门市扬尘污染防治条例》
江门市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
-/

namespace LocalLaw.«广东省».«江门市».«江门市扬尘污染防治条例»

/- 原文
第四条　扬尘污染防治坚持政府主导、属地管理、防治结合、公众参与、损害担责的原则。
-/

/- 防治原则。坚持政府主导、属地管理、防治结合、公众参与、损害担责。 -/
def dustControlPrinciplesRule (governmentLead territorialManagement preventionAndControl publicParticipation liabilityForHarm : Bool) : Bool :=
  governmentLead && territorialManagement && preventionAndControl && publicParticipation && liabilityForHarm

theorem dustControlPrinciples : dustControlPrinciplesRule true true true true true = true := by decide

example : dustControlPrinciplesRule true true true true true = true := by decide
example : dustControlPrinciplesRule true true true true false = false := by decide

/- 原文
第六条　生态环境主管部门对本行政区域内扬尘污染防治实施统一监督管理，协调其他相关主管部门履行管理职责，负责工业企业物料堆场（仓库）扬尘污染防治的监督管理工作。
住房城乡建设主管部门负责房屋建筑和市政基础设施工程施工活动、商品预拌混凝土和预拌砂浆生产活动、已确定建设单位的房屋建筑和市政基础设施工程建设用地等扬尘污染防治的监督管理工作。
交通运输主管部门负责公路、港口码头等交通基础设施的建设、维修、拆除等施工活动和使用裸地停车场扬尘污染防治，以及所辖公路养护清扫保洁和绿化工程、绿化作业，交通运输工程建设用地，港口码头物料堆场等扬尘污染防治的监督管理工作。
水行政主管部门负责水利工程建设和拆除等施工活动、河道管理范围内砂石堆放场、水利工程建设用地等扬尘污染防治的监督管理工作。
自然资源主管部门负责除农村村民非法占用土地所建住宅外的违法用地建（构）筑物拆除工程，矿山开采、矿山地质环境治理项目和未确定建设单位的建设用地等扬尘污染防治的监督管理工作。
城市管理综合执法主管部门负责市政公用设施维修、城市内违反城乡规划的建（构）筑物拆除、城市公共绿化作业、城市道路清扫保洁、城市生活垃圾运输以及建筑垃圾消纳场（含临时）等扬尘污染防治的监督管理工作。
农业农村主管部门负责农业生产活动排放大气污染物和秸秆等农业废弃物综合利用的监督管理工作。
公安交通管理部门负责依法查处余泥渣土、建筑垃圾等易产生扬尘物料运输车辆违反禁行、限行区域和时间通行的道路交通违法行为。
发展改革、工业和信息化、财政等其他相关主管部门根据各自职责做好扬尘污染防治的监督管理工作。
-/

/- 部分主管部门分工。工业企业物料堆场由生态环境部门监管，房屋建筑施工由住建部门监管，水利工程施工由水行政部门监管。 -/
inductive DustActivity where
  | industrialStockpile | buildingConstruction | waterWorks

inductive DustAuthority where
  | ecology | housing | water
  deriving DecidableEq

def dustAuthority : DustActivity → DustAuthority
  | .industrialStockpile => .ecology
  | .buildingConstruction => .housing
  | .waterWorks => .water

theorem dustJurisdictionAssignments :
    dustAuthority .industrialStockpile = .ecology ∧
    dustAuthority .buildingConstruction = .housing ∧
    dustAuthority .waterWorks = .water := ⟨rfl, rfl, rfl⟩

example : dustAuthority .waterWorks = .water := rfl
example : dustAuthority .industrialStockpile ≠ .housing := by decide

/- 原文
第十四条　房屋建筑和市政基础设施工程施工单位施工时，除符合本条例第十三条规定以外，还应当落实下列扬尘污染防治要求：
（一）施工工地建筑结构脚手架外侧应当设置符合标准的密目防尘网或者防尘布。
（二）对建（构）筑物、脚手架、高处平台等进行建筑垃圾清理时，应当采取洒水等扬尘污染防治措施；楼层内清扫出的建筑垃圾，应当密封清运，禁止高空抛掷、扬撒。
-/

/- 楼层内建筑垃圾清运。楼层内清扫出的建筑垃圾应当密封清运，禁止高空抛掷和扬撒。 -/
def floorWasteRemovalComplies (sealed dumpedFromHeight scattered : Bool) : Bool :=
  sealed && !dumpedFromHeight && !scattered

theorem unsealedRemovalFails (dumpedFromHeight scattered : Bool) :
    floorWasteRemovalComplies false dumpedFromHeight scattered = false := rfl

example : floorWasteRemovalComplies true false false = true := by decide
example : floorWasteRemovalComplies true true false = false := by decide

/- 原文
第十六条　道路建设项目施工单位施工时，除符合本条例第十三条规定以外，还应当落实下列扬尘污染防治要求：
（一）道路路肩、边坡等裸露地面应当根据场地使用情况，分别采取硬化、绿化或者防尘材料覆盖等扬尘污染防治措施。
（二）施工期间应当按照公安交通管理部门审批的工地现场临时交通封闭方案的要求，做好现场围蔽工作。
（三）道路、管线敷设和管网工程施工应当采取分段开挖、分段回填的方式施工。已回填的沟槽，应当采取洒水、覆盖等有效扬尘污染防治措施。
（四）实施挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水、喷雾等有效扬尘污染防治措施。
（五）使用风钻挖掘地面和清扫施工现场时，应当进行洒水降尘。
-/

/- 道路等施工的分段作业与回填后防尘。道路、管线敷设和管网工程须分段开挖、分段回填，已回填的沟槽须采取有效扬尘防治措施。 -/
def trenchWorkComplies
    (stagedExcavation stagedBackfill alreadyBackfilled dustControl : Bool) : Bool :=
  stagedExcavation && stagedBackfill && (!alreadyBackfilled || dustControl)

theorem backfilledTrenchNeedsDustControl :
    trenchWorkComplies true true true false = false := by decide

example : trenchWorkComplies true true true true = true := by decide
example : trenchWorkComplies true false false true = false := by decide

end LocalLaw.«广东省».«江门市».«江门市扬尘污染防治条例»
