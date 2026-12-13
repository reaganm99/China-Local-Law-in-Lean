import Std

/- 《贺州市违法建设防控和查处条例》
贺州市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市违法建设防控和查处条例»

/- 原文
第三条　本条例所称违法建设，是指违反国土空间规划或者城乡规划管理有关法律法规规定的下列情形：
（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
（三）未经批准进行临时建设、未按照批准内容进行临时建设或者临时建（构）筑物超过批准的使用期限不拆除的。
-/

/- 违法建设认定。违反规划管理规定且属于工程许可、乡村许可或临时建设的列举情形 -/
def unlawfulConstruction (violatesPlanning constructionPermitDefect ruralPermitDefect temporaryUnapproved temporaryDeviates temporaryRetainedBeyondTerm : Bool) : Bool :=
  violatesPlanning && (constructionPermitDefect || ruralPermitDefect || temporaryUnapproved || temporaryDeviates || temporaryRetainedBeyondTerm)

theorem unapprovedTemporaryConstructionWithinDefinition (construction rural deviates retained : Bool) : unlawfulConstruction true construction rural true deviates retained = true := by
  simp [unlawfulConstruction]

example : unlawfulConstruction true false false false false true = true := by decide
example : unlawfulConstruction true false false false false false = false := by decide

/- 原文
第八条　下列部门和单位，应当依法履行违法建设防控和查处的协助职责：
（一）自然资源部门对建筑物、构筑物是否在城乡规划区范围内、是否取得建设工程规划许可证或者是否按照建设工程规划许可证实施建设进行核实；
（二）住房和城乡建设部门对未取得建设工程规划许可证的建设项目不得核发施工许可证，对违法建设不得进行建设工程竣工验收备案；
（三）市场监督管理、生态环境保护、文化广电和旅游、应急管理、公安等部门，对以违法建设作为注册住所或者生产经营场所申请办理相关证照、登记或者备案手续的，应当将违法建设情形告知申请人，及时进行风险提示，并按照有关法律法规的规定处理；
（四）不动产登记机构对违法建设依法不予办理不动产权属登记；
（五）公安机关依照法定职责协助查处违法建设，及时制止和依法处理以暴力、威胁或者其他方法阻碍执行公务的违法犯罪行为，必要时依法实行交通管制、现场管制。
相关部门在履行职责过程中，发现违法建设的，应当将违法建设的相关情况及时书面告知防控查处机关，由防控查处机关依法处理。
-/

/- 协助职责中的发证、备案和告知。住建部门不得为无工程规划许可证项目核发施工许可证及为违法建设办理竣工验收备案，履职发现违法建设须及时书面告知 -/
def constructionEnforcementAssistance (housingDepartment lacksPlanningPermit unlawfulConstruction foundInCourseOfDuties : Bool) : Bool × Bool × Bool :=
  (housingDepartment && lacksPlanningPermit, housingDepartment && unlawfulConstruction, foundInCourseOfDuties && unlawfulConstruction)

theorem discoveryOnDutyTriggersWrittenNotice (housing permit : Bool) : (constructionEnforcementAssistance housing permit true true).2.2 = true := by
  rfl

example : constructionEnforcementAssistance true true true true = (true, true, true) := by decide
example : constructionEnforcementAssistance true true true false = (true, true, false) := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市违法建设防控和查处条例»
