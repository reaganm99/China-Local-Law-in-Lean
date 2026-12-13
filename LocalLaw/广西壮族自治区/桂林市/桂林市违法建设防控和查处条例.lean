import Std

/- 《桂林市违法建设防控和查处条例》
桂林市人民代表大会常务委员会 · 索引公布日 2020-04-21，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市违法建设防控和查处条例»

/- 原文
第三条　本条例所称违法建设，是指违反国土空间规划或者城乡规划管理有关法律法规规定的下列情形：
（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
（三）未经批准进行临时建设或者未按照批准内容进行临时建设的；
（四）临时建筑物、构筑物超过批准期限不拆除的。
违法建筑物、构筑物持续存在的，属于违法建设。
依照建设规划管理规定无需领取相关许可证的不属于违法建设。
-/

/- 建设工程规划许可证情形。违反规划管理规定且依法应领证的建设工程，未领证或未按许可证规定建设时属于所选违法建设情形 -/
def violatesProjectPermitRule
    (violatesPlanningLaw permitRequired permitObtained compliesWithPermit : Bool) : Bool :=
  violatesPlanningLaw && permitRequired && (!permitObtained || !compliesWithPermit)

theorem exemptConstructionIsOutsidePermitCase
    (violatesPlanningLaw permitObtained compliesWithPermit : Bool) :
    violatesProjectPermitRule violatesPlanningLaw false permitObtained compliesWithPermit = false := by
  cases violatesPlanningLaw <;> rfl

example : violatesProjectPermitRule true true false false = true := rfl
example : violatesProjectPermitRule true false false false = false := rfl

/- 原文
第六条　下列部门和单位，应当依法履行以下违法建设防控和查处的联动职责：
（一）城乡规划主管部门对建筑物、构筑物是否在城乡规划区范围内、是否取得建设工程规划许可证或者是否按照建设工程规划许可证实施建设进行核实；
（二）建设行政主管部门对未取得建设工程规划许可证的建设项目不得核发施工许可证，对违法建设不得进行建设工程竣工验收备案；
（三）水行政主管部门依据职权，查处在河道管理范围内建设妨碍行洪的建筑物、构筑物；
（四）不动产登记行政主管部门对违法建设不予办理不动产所有权首次登记或者变更、转移、抵押登记；
（五）市场监督管理、公安、消防、安全生产监督管理、生态环境保护、人防、气象、地震、文化、体育、卫生健康、教育等行政主管部门，发现申请人注册的住所和经营场所属于违法建设的，不得核发有关证照；
（六）发展改革、教育、卫生健康、农业、林业、水产畜牧兽医等行政主管部门在审批农业建设项目专项扶持资金时，发现项目建设所在地地块未取得城乡规划许可的，不得批准核发扶持资金；
（七）公安机关依照法定职责协助查处违法建设，及时制止以暴力、威胁或者其他方法阻碍执行公务的违法行为，必要时依法实行交通管制、现场管制，对严重破坏治安秩序的违法行为人，依照《中华人民共和国治安管理处罚法》的规定实施处罚。
-/

/- 建设行政主管部门的施工许可联动职责。建设项目未取得建设工程规划许可证时，不得核发施工许可证 -/
def constructionPermitBarred (isConstructionProject hasPlanningPermit : Bool) : Bool :=
  isConstructionProject && !hasPlanningPermit

theorem missingPlanningPermitBarsIssuance :
    constructionPermitBarred true false = true := rfl

example : constructionPermitBarred true false = true := rfl
example : constructionPermitBarred true true = false := rfl

/- 原文
第十一条　城乡规划主管部门对正在搭建、开挖的违法建设，应当责令违法建设当事人停止建设、限期拆除或者回填;当事人拒不停止建设、逾期不拆除或者回填的，违法建设所在地市、县级人民政府可以责成有关部门依法采取查封施工现场、强制拆除或者回填等措施，并可以扣押违法建设施工工具和材料。
-/

/- 正在搭建或开挖的违法建设的初步处理。城乡规划主管部门应责令停止建设并限期拆除或者回填 -/
def initialOrderRequired (illegalConstruction ongoingBuilding ongoingExcavation : Bool) : Bool :=
  illegalConstruction && (ongoingBuilding || ongoingExcavation)

theorem ongoingIllegalExcavationRequiresOrder :
    initialOrderRequired true false true = true := rfl

example : initialOrderRequired true true false = true := rfl
example : initialOrderRequired true false false = false := rfl

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市违法建设防控和查处条例»
