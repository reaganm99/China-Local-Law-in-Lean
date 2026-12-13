import Std

/- 《内江市违法建设治理条例》
内江市人民代表大会常务委员会 · 索引公布日 2020-12-14，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
-/

namespace LocalLaw.«四川省».«内江市».«内江市违法建设治理条例»

/- 原文
第三条　本条例所称违法建设，是指违反城乡规划有关法律、法规规定的行为和建筑物、构筑物，包括下列情形：
（一）未依法取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
（二）未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
（三）未经依法批准进行临时建设或者未按照批准内容进行临时建设的；
（四）临时建（构）筑物超过批准期限不拆除的；
（五）其他违反城乡规划法律、法规规定的。
违反土地管理、消防、水利、交通运输、林业、人民防空等领域法律、法规进行建设的，由有关部门依照相关法律、法规依法查处。
-/

/- 城乡规划违法建设定义。依建设类型核对规划许可或临时批准，另计逾期未拆和其他城乡规划违法 -/
def unlawfulConstruction (requiredPermission permissionObtained followsPermission overdueRemaining otherPlanningViolation : Bool) : Bool := (requiredPermission && (!permissionObtained || !followsPermission)) || overdueRemaining || otherPlanningViolation

theorem unlawfulConstructionRule (a b c d : Bool) : unlawfulConstruction a b c true d = true := by simp [unlawfulConstruction]

example : unlawfulConstruction true false true false false = true := by decide
example : unlawfulConstruction true true true false false = false := by decide

/- 原文
第十四条　市、县（市、区）人民政府应当建立违法建设防控、查处联动机制。
下列部门和单位，应当依法履行以下违法建设防控和查处的联动职责：
（一）城市管理行政执法主管部门集中行使依法确定的规划领域行政处罚权，对违法建设依法进行查处；
（二）城乡规划主管部门负责依法审查规划设计方案，核发建设工程规划许可证、乡村建设规划许可证，加强规划实施情况的监督检查，严格建设工程放线核验和规划条件核实，依法认定违法建设；
（三）城市管理行政执法主管部门、镇人民政府应当将依法认定的违法建设及时书面告知相关主管部门和公共服务单位；
不动产登记机构不得对违法建设办理产权手续；房屋交易管理机构不得对违法建设办理交易手续；
以违法建设作为住所或者生产经营场所申请办理相关证照、登记或者备案手续的，教育、卫生健康、市场监管、文化、应急、人民防空等行政主管部门应当将违法建设情形告知申请人，及时进行风险提示，并按照有关法律、法规的规定处理；
（四）住房和城乡建设行政主管部门负责加强房地产开发、建设工程管理，对未取得建设工程规划许可证的建设项目，不予核发施工许可证，对违法建设不得进行建设工程竣工验收备案，对物业服务企业履行违法建设治理协助义务情况进行监督管理；
（五）公安机关负责及时制止、查处以暴力、威胁或者其他方式阻碍违法建设治理的违法行为，对违反治安管理行为人给予处罚；
（六）其他部门应当按照联动机制的要求，依法配合违法建设治理工作。
-/

/- 工程施工许可。没有建设工程规划许可证，不得核发施工许可证 -/
def permitBlocked (constructionProject planningPermit : Bool) : Bool := constructionProject && !planningPermit

theorem permitBlockedRule (p : Bool) : permitBlocked p true = false := by simp [permitBlocked]

example : permitBlocked true false = true := by decide
example : permitBlocked false false = false := by decide

/- 原文
第十七条　违法建设除本条例第十六条规定的情形以外，均属于无法采取改正措施消除对规划实施影响的情形。
-/

/- 改正措施的第十六条例外。违法建设不符合第十六条例外的，归为无法以改正措施消除规划影响 -/
def cannotCorrect (unlawful article16 : Bool) : Bool := unlawful && !article16

theorem cannotCorrectRule (u : Bool) : cannotCorrect u true = false := by simp [cannotCorrect]

example : cannotCorrect true false = true := by decide
example : cannotCorrect false false = false := by decide

/- 原文
第十八条　违法建设有下列情形之一的，属于不能拆除:
（一）拆除将影响合法建（构）筑物主体结构安全或相邻建（构）筑物主体结构安全，且无法采取结构安全措施的；
（二）拆除将对公共利益造成重大损害或者将损害无过错利害关系人合法权益的；
（三）现有拆除技术条件和地理环境限制无法实施拆除的；
（四）其他法律、法规规定不能拆除的。
不能拆除的违法建设，由市、县（市、区）人民政府组织有关部门、专家或第三方机构进行论证，论证的结果和理由应当公开、公示。
不能拆除的违法建设，由城市管理行政主管部门没收实物或者违法收入。没收的实物或者违法收入由城市管理行政主管部门会同同级财政等部门依法处置。
-/

/- 不能拆除的分类。结构风险不能化解、公共利益重大损害、侵害无过错人权益、客观不可实施或其他法定事由均可触发 -/
def removalBarred (structuralRisk safeguardsPossible publicHarm innocentPartyHarm infeasible otherLaw : Bool) : Bool := (structuralRisk && !safeguardsPossible) || publicHarm || innocentPartyHarm || infeasible || otherLaw

theorem removalBarredRule (a b c d e : Bool) : removalBarred a b c true d e = true := by simp [removalBarred]

example : removalBarred true false false false false false = true := by decide
example : removalBarred true true false false false false = false := by decide

/- 原文
第二十六条　违反本条例规定，城市管理行政执法主管部门、镇人民政府及其工作人员滥用职权、徇私舞弊、玩忽职守的，由所在单位或者有关机关对直接责任人员依法给予处理。
住房和城乡建设、自然资源规划、市场监管、教育、卫生健康、文化、应急、人民防空等部门、公安机关和不动产登记机构、房屋交易管理机构及其工作人员违反本条例规定的，由所在单位或者有关机关对直接负责的主要人员和其他直接责任人依法给予处理。
-/

/- 城管执法和镇政府失职等情形的责任。城管执法主管部门或镇政府及其工作人员有列明滥权、舞弊或失职行为的，依法处理直接责任人员 -/
def disciplineTriggered (covered misuse favoritism neglect directlyResponsible : Bool) : Bool := covered && (misuse || favoritism || neglect) && directlyResponsible

theorem disciplineTriggeredRule (a b : Bool) : disciplineTriggered true a b true true = true := by simp [disciplineTriggered]

example : disciplineTriggered true false true false true = true := by decide
example : disciplineTriggered true false true false false = false := by decide

/- 原文
第二十九条　市人民政府根据实际情况制定本条例的实施办法。
-/

/- 实施办法制定。实施办法由市政府根据实际情况制定 -/
def implementationMeasures (municipalGovernment basedOnLocalFacts : Bool) : Bool := municipalGovernment && basedOnLocalFacts

theorem implementationMeasuresRule (g : Bool) : implementationMeasures g false = false := by simp [implementationMeasures]

example : implementationMeasures true true = true := by decide
example : implementationMeasures true false = false := by decide

end LocalLaw.«四川省».«内江市».«内江市违法建设治理条例»
