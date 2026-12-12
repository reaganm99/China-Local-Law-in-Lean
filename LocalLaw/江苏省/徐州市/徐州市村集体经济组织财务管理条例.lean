import Std

/- 《徐州市村集体经济组织财务管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市村集体经济组织财务管理条例»

/- 原文
第七条　监事会成员的任免，应当由村集体经济组织成员大会（以下简称成员大会）或者经选举产生的村集体经济组织成员代表会议（以下简称成员代表会议）以无记名投票的方式表决确定。
监事会的负责人由监事会成员推荐产生。
-/

/- 监事会成员任免。成员大会或经选举产生的成员代表会议须以无记名投票表决确定成员任免 -/
inductive SupervisoryVoteBody where
  | members
  | representatives (elected : Bool)

def supervisoryVoteConforms (body : SupervisoryVoteBody) (secretBallot : Bool) : Bool :=
  match body with
  | .members => secretBallot
  | .representatives elected => elected && secretBallot

theorem representativesVoteRequiresElection (secretBallot : Bool) :
    supervisoryVoteConforms (.representatives false) secretBallot = false := rfl

example : supervisoryVoteConforms (.representatives true) true = true := rfl
example : supervisoryVoteConforms .members false = false := rfl

/- 原文
第十八条　村集体经济组织应当建立集体资产登记、保管、使用、处置等制度，实行台账管理、定期盘点，做到账账、账据、账实相符。固定资产应当按照规定提取折旧费，用于固定资产的购建更新。
固定资产、产品物资的变卖和报废处理，除法律、法规另有规定外，应当经成员大会或者成员代表会议讨论决定。
-/

/- 固定资产和产品物资变卖、报废。法律法规无另行规定时，须由成员大会或者成员代表会议讨论决定 -/
def disposalDecisionConforms (otherLegalRule membersDecided representativesDecided : Bool) :
    Bool :=
  otherLegalRule || membersDecided || representativesDecided

theorem disposalRequiresRepresentativeDecision (representativesDecided : Bool) :
    disposalDecisionConforms false false representativesDecided = true ↔
      representativesDecided = true := Iff.rfl

example : disposalDecisionConforms false true false = true := rfl
example : disposalDecisionConforms false false false = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市村集体经济组织财务管理条例»
