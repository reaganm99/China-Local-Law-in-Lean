import Std

/- 《宁夏回族自治区社会治安综合治理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 1996-12-20
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区社会治安综合治理条例»

/- 原文
第五条　自治区和地、市、县（区）及大中型企业事业单位成立社会治安综合治理委员会，委员会由有关部门负责人员组成。
县以上社会治安综合治理委员会下设办公室，负责日常工作。
-/

/- 委员会设置与日常办事机构。自治区、地、市、县（区）及大中型企事业单位须成立委员会并由有关部门负责人员组成；县以上委员会另须下设负责日常工作的办公室。 -/
def committeeAdministration
    (mustEstablish countyOrAbove established properMembers dailyOffice : Bool) : Bool :=
  (!mustEstablish || (established && properMembers)) &&
    (!countyOrAbove || dailyOffice)

theorem countyCommitteeNeedsDailyOffice (dailyOffice : Bool) :
    committeeAdministration true true true true dailyOffice = dailyOffice := by
  cases dailyOffice <;> decide

example : committeeAdministration true false true true false = true := by decide
example : committeeAdministration true true true true false = false := by decide
example : committeeAdministration true false true false true = false := by decide

/- 原文
第六条　各级人民政府应当将社会治安综合治理工作所需经费，列入财政预算。
国家机关、社会团体和企业事业单位应当安排必要的经费，用于社会治安综合治理工作。
县以上社会治安综合治理委员会应当设立奖励基金，用于奖励对维护社会治安秩序作出突出贡献的单位和个人。
-/

/- 财政预算、单位经费与基金设立。各级政府应列入财政预算，国家机关、社会团体和企事业单位应安排必要经费，县以上委员会应设立奖励基金。 -/
def fundingAdministration
    (government coveredOrganization countyCommittee budget allocation fund : Bool) : Bool :=
  (!government || budget) && (!coveredOrganization || allocation) &&
    (!countyCommittee || fund)

theorem countyFundRequiredAlongsideFunding (budget allocation fund : Bool) :
    fundingAdministration true true true budget allocation fund =
      (budget && allocation && fund) := by
  cases budget <;> cases allocation <;> cases fund <;> decide

example : fundingAdministration true true true true true true = true := by decide
example : fundingAdministration true true true true true false = false := by decide
example : fundingAdministration true true false true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区社会治安综合治理条例»
