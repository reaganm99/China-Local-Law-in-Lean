import Std

/- 《佛山市住宅物业管理条例》
佛山市人民代表大会 · 索引公布日 2024-08-09，施行日 2024-08-09
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市住宅物业管理条例»

/- 原文
第三条　建立健全社区（村）党组织领导下的居民委员会、村民委员会、业主、业主委员会、物业服务人协调运行机制，推进综合网格管理，将物业管理纳入基层社会治理体系。
-/

/- 协调运行机制和基层治理。社区或村党组织领导下建立协调运行机制，并将物业管理纳入基层社会治理体系。 -/
def communityGovernanceMeasures (coordinatedUnderPartyLeadership includedInGovernance : Bool) : Bool := coordinatedUnderPartyLeadership && includedInGovernance
theorem communityGovernanceMeasuresCases : communityGovernanceMeasures true true = true ∧ communityGovernanceMeasures true false = false := by decide
example : communityGovernanceMeasures true true = true := by decide
example : communityGovernanceMeasures true false = false := by decide

/- 原文
第八条　居民委员会、村民委员会协助区人民政府住房城乡建设主管部门、街道办事处、镇人民政府，做好辖区内物业管理工作，依法对设立业主大会、选举业主委员会等给予指导和协助。
-/

/- 设立和选举指导协助。居民委员会、村民委员会对设立业主大会和选举业主委员会依法给予指导与协助。 -/
def residentsCommitteeSupport (guidance assistance : Bool) : Bool := guidance && assistance
theorem residentsCommitteeSupportCases : residentsCommitteeSupport true true = true ∧ residentsCommitteeSupport true false = false := by decide
example : residentsCommitteeSupport true true = true := by decide
example : residentsCommitteeSupport true false = false := by decide

/- 原文
第十五条　首次业主大会会议未表决通过有关事项的，按照如下规定处理：
（一）选举产生业主委员会，但是未通过管理规约、业主大会议事规则的，业主委员会应当根据业主大会会议讨论情况对管理规约、业主大会议事规则进行修改，并再次组织业主大会会议进行表决；
（二）已经通过管理规约和业主大会议事规则，但未选举产生业主委员会的，街道办事处、镇人民政府应当协助召开业主大会会议，并组织选举产生业主委员会；
（三）未通过管理规约、业主大会议事规则，且未选举产生业主委员会的，街道办事处、镇人民政府应当根据业主的申请，协助召开业主大会会议，通过管理规约或业主大会议事规则，选举产生业主委员会。
经全体业主依法决定共同履行业主大会、业主委员会职责的，不受前款规定限制。
-/

/- 第一项及第二款例外。已选出委员会且规约和议事规则均未通过、全体业主未依法决定共同履职时，委员会应修改后重新组织表决。 -/
def committeeMustReviseAndReconvene (elected covenantPassed proceduresPassed jointDecision : Bool) : Bool := elected && !covenantPassed && !proceduresPassed && !jointDecision
theorem committeeMustReviseAndReconveneCases : committeeMustReviseAndReconvene true false false false = true ∧ committeeMustReviseAndReconvene true false false true = false := by decide
example : committeeMustReviseAndReconvene true false false false = true := by decide
example : committeeMustReviseAndReconvene true false false true = false := by decide

/- 原文
第三十八条　物业服务人应当按照法律法规的规定和物业服务合同的约定，制定物业管理区域安全防范应急预案，做好物业管理区域内的公共秩序维护、安全管理等工作，采取必要的安全保障措施防止从建筑物中抛掷或者坠落物品，执行政府依法实施的应急处置措施和其他管理措施，积极协助有关部门开展工作。
-/

/- 执行政府管理措施和部门协助。物业服务人执行政府依法实施的管理措施，并协助有关部门开展工作。 -/
def propertyServiceAdministrativeCooperation (lawfulMeasuresImplemented departmentsAssisted : Bool) : Bool := lawfulMeasuresImplemented && departmentsAssisted
theorem propertyServiceAdministrativeCooperationCases : propertyServiceAdministrativeCooperation true true = true ∧ propertyServiceAdministrativeCooperation true false = false := by decide
example : propertyServiceAdministrativeCooperation true true = true := by decide
example : propertyServiceAdministrativeCooperation true false = false := by decide

/- 原文
第三十九条　物业服务人在物业服务活动中，不得有下列行为：
（一）将一个物业管理区域内的全部物业管理业务整体转让；
（二）挪用、擅自使用或者诱导业主挪用、滥用住宅专项维修资金；
（三）擅自改变物业服务用房用途；
（四）擅自改变物业管理区域内按照规划建设的共有部位和共用设施设备用途；
（五）不按规定将依法收取的公共电信设施占用场地使用费，以及利用公共场地、共用部位、共用设施设备开展经营性活动的收益等列入公共收益；
（六）将应当由物业服务人或者他人承担的用水、用电、用气等费用列入业主公摊费用；
（七）以签订虚假合同的方式出租物业共用部位、共用设施设备；
（八）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益；
（九）擅自利用公共场地、共用部位、共用设施设备进行经营；超出物业服务合同约定占用业主共有停车位。
（十）物业服务合同终止时，不按规定办理查验设施设备、移交资料财物、退出物业管理区域；
（十一）与物业管理招标人或者其他物业管理投标人相互串通，以不正当手段谋取中标；
（十二）指定业主购买特定商品或者服务，指定装修物料搬运队伍；
（十三）发现业主实施违法建设或者违反管理规约的行为，不制止、不报告；
（十四）限制通讯、有线电视等单位实施网络接入或者改造；
（十五）无正当理由拒绝供水、供电、供气等公共经营企业员工开展安全检查、抢修、维修等活动；
（十六）其他损害业主权益，影响住宅小区环境等行为。
-/

/- 第一项整体转让。物业服务人不得整体转让一个物业管理区域内的全部物业管理业务。 -/
def wholeTransferBanComplies (transferredAsWhole allAreaBusiness : Bool) : Bool := !(transferredAsWhole && allAreaBusiness)
theorem wholeTransferBanCompliesCases : wholeTransferBanComplies false true = true ∧ wholeTransferBanComplies true true = false := by decide
example : wholeTransferBanComplies false true = true := by decide
example : wholeTransferBanComplies true true = false := by decide

/- 原文
第四十六条　共用物业设施设备的维修、更新、改造和养护，除依法或者根据物业服务合同应当由建设单位或者物业服务人承担外，其费用按照下列规定划分：
（一）物业管理区域内共用设施设备由全体业主按照拥有的物业专有部分面积占比共同承担；
（二）单幢房屋共用设施设备由该幢房屋的业主按照拥有的专有部分房屋面积占比共同承担；
（三）属于人为损坏的，由损坏者负责恢复原状，造成损失的依法承担赔偿责任。
-/

/- 第一项费用分摊。排除建设单位或物业服务人依法或依约承担及人为损坏情形后，区域共有设施费用由区域内业主按专有面积占比分担。 -/
def commonAreaExpenseShare (totalExpense ownerArea totalExclusiveArea assessedShare : Nat) : Bool :=
  totalExclusiveArea > 0 && ownerArea ≤ totalExclusiveArea &&
  assessedShare * totalExclusiveArea == totalExpense * ownerArea
theorem commonAreaExpenseShareCases : commonAreaExpenseShare 100 20 50 40 = true ∧ commonAreaExpenseShare 100 20 50 41 = false := by decide
example : commonAreaExpenseShare 100 20 50 40 = true := by decide
example : commonAreaExpenseShare 100 20 50 41 = false := by decide

/- 原文
第七十一条　违反本条例第四十二条第一款有关规定，不再续聘的物业服务人不退出物业管理区域的，由市、区人民政府住房城乡建设主管部门责令限期退出；逾期拒不退出的，按照下列规定予以处罚：
（一）强行提供物业服务并向业主收取物业服务费用的，责令退还已收取的物业服务费用，限期退出物业管理区域，并处五万元以上十万元以下罚款；
（二）拒绝办理交接的，责令改正，拒不改正的处五万元以上十万元以下罚款。
-/

/- 第一项罚款幅度。逾期拒不退出且强行提供服务并向业主收费的，罚款金额介于五万元至十万元，包含两端。 -/
def forcedServiceFineInRange (fine : Nat) : Bool := 50000 ≤ fine && fine ≤ 100000
theorem forcedServiceFineInRangeCases : forcedServiceFineInRange 100000 = true ∧ forcedServiceFineInRange 100001 = false := by decide
example : forcedServiceFineInRange 100000 = true := by decide
example : forcedServiceFineInRange 100001 = false := by decide

/- 原文
第七十六条　本条例所称物业管理区域显著位置，包括但不限于物业管理区域出入口、楼宇出入口、公告栏、公共建筑物的立面、物业管理区域内道路的两侧、物业服务中心、公共休闲区域等位置。
-/

/- 明列的显著位置。物业管理区域或楼宇出入口、公告栏等明列位置可以作为显著位置。 -/
def expresslyListedNoticeLocation (areaEntrance buildingEntrance noticeBoard publicFacade roadSide serviceCenter recreationArea : Bool) : Bool := areaEntrance || buildingEntrance || noticeBoard || publicFacade || roadSide || serviceCenter || recreationArea
theorem expresslyListedNoticeLocationCases : expresslyListedNoticeLocation false false true false false false false = true ∧ expresslyListedNoticeLocation false false false false false false false = false := by decide
example : expresslyListedNoticeLocation false false true false false false false = true := by decide
example : expresslyListedNoticeLocation false false false false false false false = false := by decide

end LocalLaw.«广东省».«佛山市».«佛山市住宅物业管理条例»
