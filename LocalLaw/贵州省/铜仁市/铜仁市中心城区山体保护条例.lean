import Std

/- 《铜仁市中心城区山体保护条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市中心城区山体保护条例»

/- 原文
第三十二条　本条例一级保护山体中太乙峰包括天乙峰、笔架冲；架梁山包括人杰坡、三丘田等山丘。
本条例二级保护山体中烂泥垄包括白岩壁；长岭坡包括沙董、金盆山、冲天鼓；坞泥坳包括鸡鸣垌至登头湾等山丘。
-/

/- 保护山体所列范围。列举五处保护山体、对应保护级别及明列的组成或区间，不封闭“等山丘”的范围 -/
inductive ProtectedMountain where
  | taiyiPeak
  | jialiang
  | lannilong
  | changlingpo
  | wuniAo

inductive ProtectionLevel where
  | first
  | second
  deriving DecidableEq

inductive ListedArea where
  | tianyiPeak
  | bijiachong
  | renjiepo
  | sanqiutian
  | baiyanbi
  | shadong
  | jinpenshan
  | chongtiangu
  | jimingdongToDengtouwan
  deriving DecidableEq

def protectionLevel : ProtectedMountain → ProtectionLevel
  | .taiyiPeak | .jialiang => .first
  | .lannilong | .changlingpo | .wuniAo => .second

def expresslyListedAreas : ProtectedMountain → List ListedArea
  | .taiyiPeak => [.tianyiPeak, .bijiachong]
  | .jialiang => [.renjiepo, .sanqiutian]
  | .lannilong => [.baiyanbi]
  | .changlingpo => [.shadong, .jinpenshan, .chongtiangu]
  | .wuniAo => [.jimingdongToDengtouwan]

theorem listedHillsFollowTheirProtectionLevel :
    ListedArea.bijiachong ∈ expresslyListedAreas .taiyiPeak ∧
    protectionLevel .taiyiPeak = .first ∧
    ListedArea.jinpenshan ∈ expresslyListedAreas .changlingpo ∧
    protectionLevel .changlingpo = .second := by
  unfold expresslyListedAreas protectionLevel
  decide

example : ListedArea.jimingdongToDengtouwan ∈ expresslyListedAreas .wuniAo := by
  unfold expresslyListedAreas
  decide

example : ListedArea.baiyanbi ∉ expresslyListedAreas .changlingpo := by
  unfold expresslyListedAreas
  decide

end LocalLaw.«贵州省».«铜仁市».«铜仁市中心城区山体保护条例»
