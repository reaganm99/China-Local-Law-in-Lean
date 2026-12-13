import Std

/- 《秦皇岛市物业管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市物业管理条例»

/- 原文
第三十九条　新建物业，住宅项目的建设单位应当按照建设工程规划许可证载明的地上总建筑面积百分之零点五、最低不少于一百平方米的标准配置物业服务用房，主要用于物业服务企业开展物业服务和业主委员会日常办公。
物业服务用房配置不符合前款规定的，资源规划主管部门不予审核通过。
-/

/- 新建住宅项目的物业服务用房面积审核。以整数平方米为输入，同时检查规划许可地上总建筑面积的千分之五和一百平方米下限 -/
def serviceRoomAreaComplies (licensedAboveGround room : Nat) : Bool :=
  decide (100 ≤ room) && decide (licensedAboveGround ≤ 200 * room)

theorem serviceRoom_belowPercentage (licensedAboveGround room : Nat)
    (h : 200 * room < licensedAboveGround) :
    serviceRoomAreaComplies licensedAboveGround room = false := by
  have insufficient : ¬ licensedAboveGround ≤ 200 * room := Nat.not_le.mpr h
  simp [serviceRoomAreaComplies, insufficient]

example : serviceRoomAreaComplies 20000 100 = true := by decide
example : serviceRoomAreaComplies 20001 100 = false := by decide
example : serviceRoomAreaComplies 10000 99 = false := by decide

/- 原文
第七十九条　征求业主意见、召开业主大会、表决事项等需要全体业主周知的信息，除依据本条例规定公示或者公布外，还应当通过电子通信或者互联网等渠道告知有关业主。
-/

/- 需要全体业主周知的信息的双渠道告知。在本条例要求的公示或者公布之外，还须以电子通信、互联网等渠道告知有关业主 -/
def ownerNoticeComplies (publicized published supplementalNotice : Bool) : Bool :=
  (publicized || published) && supplementalNotice

theorem ownerNotice_publicationAloneInsufficient (publicized published : Bool) :
    ownerNoticeComplies publicized published false = false := by
  simp [ownerNoticeComplies]

example : ownerNoticeComplies false true true = true := by decide
example : ownerNoticeComplies true false false = false := by decide
example : ownerNoticeComplies false false true = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市物业管理条例»
