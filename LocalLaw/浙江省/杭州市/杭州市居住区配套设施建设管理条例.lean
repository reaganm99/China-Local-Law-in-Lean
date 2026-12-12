import Std

/- 《杭州市居住区配套设施建设管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2006-12-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市居住区配套设施建设管理条例»

/- 原文
第二十一条　在行政划拨土地上建设的配套农贸市场，所有权属于政府或者政府指定的部门，开发建设单位建成后按工程建安价结算后进行移交；在出让土地上建设的配套农贸市场，所有权属于开发建设单位，不得分割转让。农贸市场权属另有约定的，从其约定。
-/

/- 配套农贸市场的权属与处置。约定优先，无约定时根据土地取得方式确定权属及对应处置 -/
inductive MarketDisposition where
  | asAgreed | publicOwnerAndCostTransfer | developerOwnerAndNoSplit
  deriving DecidableEq

def marketDisposition (separatelyAgreed allocated : Bool) : MarketDisposition :=
  if separatelyAgreed then .asAgreed
  else if allocated then .publicOwnerAndCostTransfer
  else .developerOwnerAndNoSplit

theorem market_disposition (allocated : Bool) :
    marketDisposition true allocated = .asAgreed ∧
    marketDisposition false true = .publicOwnerAndCostTransfer := by
  simp [marketDisposition]

example : marketDisposition false false = .developerOwnerAndNoSplit := by decide
example : marketDisposition true true ≠ .publicOwnerAndCostTransfer := by decide

/- 原文
第二十二条　社区管理和服务用房的所有权属于街道办事处（乡镇人民政府），开发建设单位建成后应当无偿移交给街道办事处（乡镇人民政府），不得出租、转让或者抵押，由民政部门监督使用。
物业管理用房的所有权属于居住区全体业主。
-/

/- 社区管理和服务用房的交接和处分。建成后无偿移交街道办事处或乡镇政府，并禁止出租、转让、抵押 -/
def communityRoomCompliance
    (transferredToStreetOrTown freeOfCharge leased assigned mortgaged : Bool) : Bool :=
  transferredToStreetOrTown && freeOfCharge && !leased && !assigned && !mortgaged

theorem community_room_no_mortgage (recipient free lease assign : Bool) :
    communityRoomCompliance recipient free lease assign true = false := by
  simp [communityRoomCompliance]

example : communityRoomCompliance true true false false false = true := by decide
example : communityRoomCompliance true false false false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市居住区配套设施建设管理条例»
