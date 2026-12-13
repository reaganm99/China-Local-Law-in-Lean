import Std

/- 《邵阳市社区戒毒社区康复条例》
邵阳市人民代表大会常务委员会 · 索引公布日 2025-12-21，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市社区戒毒社区康复条例»

/- 原文
第一条　为了规范社区戒毒和社区康复工作，帮助社区戒毒社区康复人员戒除毒瘾、恢复健康、融入社会，维护社会秩序，根据《中华人民共和国禁毒法》、国务院《戒毒条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的两项规范对象。本条例旨在规范社区戒毒和社区康复工作。 -/
def coversBothPrograms (communityDetox communityRehabilitation : Bool) : Bool :=
  communityDetox && communityRehabilitation

theorem coversBothProgramsNeedsCommunityRehabilitation (communityDetox : Bool) :
    coversBothPrograms communityDetox false = false := by
  cases communityDetox <;> rfl

example : coversBothPrograms true true = true := by decide
example : coversBothPrograms true false = false := by decide

/- 原文
第三条　市、县（市、区）人民政府负责组织、协调、指导和督促辖区内的社区戒毒社区康复工作，将社区戒毒社区康复工作纳入国民经济和社会发展规划，根据实际需要安排工作经费，并列入本级财政预算予以保障。
市、县（市、区）人民政府应当围绕社区戒毒社区康复工作的组织保障、戒毒治疗、康复指导、救助服务等建立工作综合评估体系，促进社区戒毒社区康复工作健康发展。
公安机关应当按照自身职责，依法责令社区戒毒、社区康复；对社区戒毒社区康复人员进行登记、管控和吸毒检测；配合相关部门监督管理辖区内的戒毒医疗机构、戒毒药物维持治疗机构和社会力量依法开办的公益性戒毒康复场所；指导和支持辖区内的社区戒毒社区康复工作。
教育、民政、司法、财政、人力资源和社会保障、住房和城乡建设、农业农村、卫生健康、市场监督管理、医疗保障等主管部门应当按照各自职责，将社区戒毒社区康复相关工作纳入本单位整体工作规划，依法落实社区戒毒社区康复人员戒毒治疗、康复指导、就业安置、救助服务等工作。
工会、共青团、妇联、残联、红十字会等群团组织，应当结合各自职责，协助开展社区戒毒社区康复相关工作。
-/

/- 市、县级政府工作经费保障。根据实际需要安排工作经费，并列入本级财政预算。 -/
def workFundingSecured (fundsArrangedAsNeeded includedInBudget : Bool) : Bool :=
  fundsArrangedAsNeeded && includedInBudget

theorem workFundingSecuredNeedsIncludedInBudget (fundsArrangedAsNeeded : Bool) :
    workFundingSecured fundsArrangedAsNeeded false = false := by
  cases fundsArrangedAsNeeded <;> rfl

example : workFundingSecured true true = true := by decide
example : workFundingSecured true false = false := by decide

/- 原文
第七条　社区戒毒社区康复人员在执行期间因户籍地、居住地发生变化需要变更执行地的，本人可以向原执行地公安机关提出书面申请。对符合变更条件的，由原执行地公安机关作出变更执行地决定，并将变更社区戒毒社区康复执行地决定通知社区戒毒社区康复人员、原执行地乡（镇）人民政府、街道办事处。原执行地乡（镇）人民政府、街道办事处应当函告变更后执行地乡（镇）人民政府、街道办事处，变更后执行地乡（镇）人民政府、街道办事处应当予以接收，并落实管控措施。
-/

/- 向原执行地公安机关提出申请。执行期间因户籍地或居住地变化需要变更执行地的，由本人书面申请。 -/
def changeApplicationMeetsForm (relocationRequiresChange writtenByApplicant : Bool) : Bool :=
  relocationRequiresChange && writtenByApplicant

theorem changeApplicationMeetsFormNeedsWrittenByApplicant (relocationRequiresChange : Bool) :
    changeApplicationMeetsForm relocationRequiresChange false = false := by
  cases relocationRequiresChange <;> rfl

example : changeApplicationMeetsForm true true = true := by decide
example : changeApplicationMeetsForm true false = false := by decide

/- 原文
第八条　社区戒毒社区康复人员需要临时离开执行地所在县级行政区域不满三日的，应当口头向执行地社区戒毒社区康复工作小组报告。
社区戒毒社区康复人员需要临时离开执行地所在县级行政区域三日以上不满三个月，且不需要变更执行地的，须向执行地乡（镇）人民政府、街道办事处书面报告。经同意离开的，由执行地公安机关委托临时外出居住地公安机关负责落实临时管控措施。
社区戒毒社区康复人员需要离开执行地所在县级行政区域三个月以上，但不符合变更执行地条件的，须向执行地乡（镇）人民政府、街道办事处书面报告。经同意离开的，执行地乡（镇）人民政府、街道办事处可以委托外出居住地乡（镇）人民政府、街道办事处代为执行社区戒毒社区康复服务管理各项措施。
-/

/- 临时外出不足三日的口头报告。临时离开执行地所在县级行政区域不足三日，应向工作小组口头报告。 -/
def oralReportRequired (leavesCounty : Bool) (days : Nat) : Bool :=
  leavesCounty && decide (days < 3)

theorem oralReportExcludesThreeDays (leavesCounty : Bool) :
    oralReportRequired leavesCounty 3 = false := by
  cases leavesCounty <;> rfl

example : oralReportRequired true 2 = true := by decide
example : oralReportRequired true 3 = false := by decide

/- 原文
第九条　对离开执行地需要定期接受吸毒检测的社区戒毒社区康复人员，执行地乡（镇）人民政府、街道办事处可以委托外出地公安机关或者具备检测条件的乡（镇）人民政府、街道办事处进行检测。
社区戒毒社区康复人员在外出地公安机关或者乡（镇）人民政府、街道办事处不能进行吸毒检测的，可以在具有资质的检测机构进行吸毒检测，并由检测机构将检测资质、检测现场录音录像，检测人员签字、检测机构盖章的检测报告传回执行地公安机关或者乡（镇）人民政府、街道办事处。
-/

/- 外出地检测结果报告的行政凭证。资质机构传回的检测报告须有检测人员签字和检测机构盖章。 -/
def reportHasBothAuthentications (personnelSigned institutionStamped : Bool) : Bool :=
  personnelSigned && institutionStamped

theorem reportHasBothAuthenticationsNeedsInstitutionStamped (personnelSigned : Bool) :
    reportHasBothAuthentications personnelSigned false = false := by
  cases personnelSigned <;> rfl

example : reportHasBothAuthentications true true = true := by decide
example : reportHasBothAuthentications true false = false := by decide

/- 原文
第十三条　用人单位招用工作人员的，除法律、法规和国务院决定规定社区戒毒社区康复人员不得从事的岗位外，不得歧视社区戒毒社区康复人员。
用人单位招用社区戒毒社区康复人员，签订一年以上劳动合同并按规定缴纳社会保险费的，按照有关规定依法享受社会保险补贴。
用人单位招用社区戒毒社区康复人员或者向社区戒毒社区康复工作机构进行捐赠的，经税务部门核准后，按照有关规定依法享受税收优惠政策。
用人单位依托所属培训机构或者县级以上人民政府认定的培训机构对社区戒毒社区康复人员进行培训，社区戒毒社区康复人员通过职业技能考核或鉴定取得职业资格证书的，根据培训后继续履行劳动合同情况，用人单位按照有关规定依法享受定额职业培训补贴。
-/

/- 社会保险补贴的合同期限和缴费门槛。招用社区戒毒社区康复人员的用人单位须签订一年以上合同并按规定缴纳社会保险费。 -/
def meetsInsuranceSubsidyConditions (contractMonths : Nat) (contributed : Bool) : Bool :=
  decide (12 ≤ contractMonths) && contributed

theorem subsidyNeedsContribution (contractMonths : Nat) :
    meetsInsuranceSubsidyConditions contractMonths false = false := by
  unfold meetsInsuranceSubsidyConditions
  simp

example : meetsInsuranceSubsidyConditions 12 true = true := by decide
example : meetsInsuranceSubsidyConditions 11 true = false := by decide
example : meetsInsuranceSubsidyConditions 12 false = false := by decide

/- 原文
第十四条　社区戒毒社区康复人员在社区戒毒社区康复期间，逃避或者拒绝接受吸毒检测、擅自离开执行地所在县（市、区）的，第一次和第二次均由执行地社区戒毒社区康复工作小组予以告诫，并制作告诫书交社区戒毒社区康复人员签字后装入其个人管理档案。
社区康复人员有拒绝接受社区康复、在社区康复期间逃避或者拒绝接受吸毒检测三次以上、擅自离开社区康复执行地所在县（市、区）三次以上或者累计超过三十日情形之一的，公安机关可以依法责令其接受社区戒毒。社区康复人员在社区康复期间吸食或者注射毒品的，除法律规定不适用强制隔离戒毒的人员外，由公安机关依法作出责令强制隔离戒毒的决定。
社区戒毒人员有拒绝接受社区戒毒、在社区戒毒期间吸食或者注射毒品、逃避或者拒绝接受检测三次以上、擅自离开社区戒毒执行地所在县（市、区）三次以上或者累计超过三十日、经社区戒毒后再次吸食或者注射毒品情形之一的，除法律规定不适用强制隔离戒毒的人员外，由公安机关依法作出责令强制隔离戒毒的决定。
-/

/- 擅自离开执行地所在县级行政区域的书面告诫程序。第一次和第二次由工作小组告诫，告诫书由本人签字后归入个人管理档案。 -/
def writtenWarningProcedure (unauthorizedDeparture : Bool) (occurrence : Nat) : Bool :=
  unauthorizedDeparture && decide (occurrence = 1 ∨ occurrence = 2)

theorem warningProcedureExcludesThird (unauthorizedDeparture : Bool) :
    writtenWarningProcedure unauthorizedDeparture 3 = false := by
  cases unauthorizedDeparture <;> rfl

example : writtenWarningProcedure true 2 = true := by decide
example : writtenWarningProcedure true 3 = false := by decide

end LocalLaw.«湖南省».«邵阳市».«邵阳市社区戒毒社区康复条例»
