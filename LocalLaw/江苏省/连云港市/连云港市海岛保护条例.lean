import Std

/- 《连云港市海岛保护条例》
连云港市人民代表大会常务委员会 · 索引公布日 2019-08-02，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市海岛保护条例»

/- 原文
第十八条　未经批准利用的无居民海岛，应当维持现状；禁止采石、挖海砂、采伐林木以及进行生产、建设、旅游等活动。
严格限制在无居民海岛采集生物和非生物样本；因教学、科学研究确需采集的，应当报经海岛所在县级以上地方人民政府海洋行政主管部门批准。
开发利用主体在使用或者开发利用无居民海岛的过程中，未经批准不得严重改变海岛的自然地形、地貌。
-/

/- 第一款所列活动的禁止条件。无居民且未经批准利用的海岛禁止开展第一款所列活动 -/
def listedActivityProhibited (uninhabited approvedForUse listedActivity : Bool) : Bool :=
  uninhabited && !approvedForUse && listedActivity

theorem unapprovedListedActivityProhibited (approvedForUse : Bool) :
    listedActivityProhibited true approvedForUse true = !approvedForUse := by
  cases approvedForUse <;> rfl

example : listedActivityProhibited true false true = true := rfl
example : listedActivityProhibited true true true = false := rfl
example : listedActivityProhibited false false true = false := rfl

/- 原文
第二十条　开发利用秦山岛、竹岛等全国海岛保护规划确定的可利用无居民海岛，应当遵守无居民海岛保护和利用规划，按照批准文件或者无居民海岛使用合同的规定进行开发建设。开发利用产生的污水、废水经处理排放后，周边海域水质不得低于国家规定的水质标准。
在竹岛蛇类的主要栖息地、繁殖地设立腹蛇保护区，定期对蝮蛇数量和生存状况进行监测，严格保护蝮蛇栖息环境。
-/

/- 第一款所涉海岛开发建设条件。开发建设须遵守保护利用规划，并符合批准文件或使用合同规定 -/
def developmentConstructionConforms
    (followsProtectionUsePlan followsApproval followsUseContract : Bool) : Bool :=
  followsProtectionUsePlan && (followsApproval || followsUseContract)

theorem developmentPlanRequired (followsProtectionUsePlan followsApproval : Bool) :
    developmentConstructionConforms followsProtectionUsePlan followsApproval true =
      followsProtectionUsePlan := by
  cases followsProtectionUsePlan <;> cases followsApproval <;> rfl

example : developmentConstructionConforms true false true = true := rfl
example : developmentConstructionConforms false false true = false := rfl
example : developmentConstructionConforms true false false = false := rfl

end LocalLaw.«江苏省».«连云港市».«连云港市海岛保护条例»
