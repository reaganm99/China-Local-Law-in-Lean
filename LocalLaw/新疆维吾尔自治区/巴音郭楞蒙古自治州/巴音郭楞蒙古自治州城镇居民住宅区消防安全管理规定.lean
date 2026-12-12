import Std

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2024-10-17，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定»

/- 原文
第四条　居民住宅区应当保持消防车通道畅通，停车位不能满足停车需求的，可以依法采取改建、扩建等方式增加停车位。因客观条件无法增加停车位的，县（市）人民政府应当就近组织建设公共停车场，公安机关会同住房和城乡建设等部门可以根据道路条件设置道路潮汐停车位。
-/

/- 停车位增设及公共停车场建设部分。停车位不足时依据能否增设确定适用路径 -/
def mustOrganizeNearbyPublicParking (shortage objectivelyBlocked : Bool) : Bool :=
  shortage && objectivelyBlocked

theorem publicParkingDutyIfExpansionImpossible (shortage objectivelyBlocked : Bool) :
    mustOrganizeNearbyPublicParking shortage objectivelyBlocked = true ↔
      shortage = true ∧ objectivelyBlocked = true := by
  cases shortage <;> cases objectivelyBlocked <;> simp [mustOrganizeNearbyPublicParking]

example : mustOrganizeNearbyPublicParking true true = true := by decide
example : mustOrganizeNearbyPublicParking true false = false := by decide

/- 原文
第六条　依法需要应急使用住宅专项维修资金对共用消防设施进行维修、更新、改造的，业主大会、业主委员会、物业服务人或者居（村）民委员会应当自收到消防救援机构出具的整改通知书后三个工作日内，向县（市）住房和城乡建设部门提出使用申请。
县（市）住房和城乡建设部门应当简化住宅专项维修资金应急使用程序，自收到申请后五个工作日内予以审核处理。
-/

/- 住宅专项维修资金申请及审核时限。申请方自收到整改通知书后3个工作日内申请，审核部门自收到申请后5个工作日内处理 -/
def fundingDeadlinesMet (applicationWorkdays reviewWorkdays : Nat) : Prop :=
  applicationWorkdays ≤ 3 ∧ reviewWorkdays ≤ 5

theorem fundingDeadlinesIncludeThirdAndFifthWorkdays (applicationWorkdays reviewWorkdays : Nat) :
    fundingDeadlinesMet applicationWorkdays reviewWorkdays ↔
      applicationWorkdays < 4 ∧ reviewWorkdays < 6 := by
  unfold fundingDeadlinesMet
  omega

example : fundingDeadlinesMet 3 5 := by unfold fundingDeadlinesMet; decide
example : ¬ fundingDeadlinesMet 4 5 := by unfold fundingDeadlinesMet; decide
example : ¬ fundingDeadlinesMet 3 6 := by unfold fundingDeadlinesMet; decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定»
