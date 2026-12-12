import Std

/- 《天津市实施宪法宣誓制度办法》
天津市人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-03-29
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
-/

namespace LocalLaw.«天津市».«天津市实施宪法宣誓制度办法»

/- 原文
第九条　宣誓仪式根据情况，可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。
宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
举行宣誓仪式，在场人员应当肃立，举止庄重，奏唱中华人民共和国国歌。
负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对具体事项作出规定。
-/

/- 第一款集体宣誓。集体宣誓须由一人领誓，领誓人与其他宣誓人分别依规定完成动作和诵读 -/
def collectiveOathCheck (leaders : Nat)
    (leaderLeftOnConstitution leaderRightFist leaderRecites
      othersInOrder othersRightFist othersRepeat : Bool) : Bool :=
  (leaders == 1) && leaderLeftOnConstitution && leaderRightFist && leaderRecites &&
    othersInOrder && othersRightFist && othersRepeat

theorem twoLeadersFail :
    collectiveOathCheck 2 true true true true true true = false := by decide

example : collectiveOathCheck 1 true true true true true true = true := by decide
example : collectiveOathCheck 1 true true true true true false = false := by decide

end LocalLaw.«天津市».«天津市实施宪法宣誓制度办法»
