import Std

/- 《淮北市建筑装饰装修管理条例》
淮北市人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市建筑装饰装修管理条例»

/- 原文
第十二条　从事建筑装饰装修活动，应当遵守施工安全操作规程，按照规定采取必要的安全防护和消防措施。
建筑装饰装修施工单位对供水、供电设施以及其他隐蔽工程中相关管线进行安装、改造的，应当符合有关施工技术标准和规范。
施工时应当严格按照环境保护法律、法规的有关规定，在施工现场采取措施，防止或者减少废气、废水、粉尘、振动、噪声、固体废弃物和施工照明等造成的危害和污染。
禁止在城市市区范围内十二时至十四时、十八时至次日七时，法定节假日以及县级以上人民政府规定的时间段内，进行对周围居民造成环境噪声污染的住宅装饰装修活动。其他时间进行装饰装修活动的，应当采取有效措施，防止或者减少对周围居民造成环境噪声污染。
-/

/- 第十二条第四款禁噪规定。仅记录市区污染性住宅装修的固定禁噪时段内点、法定节假日及政府规定时段，固定时段端点不在本模型中判定 -/
def ModeledNoiseProhibition
    (minute : Nat) (urban residential disturbsNeighbors holiday localRestricted : Prop) : Prop :=
  minute < 1440 ∧ urban ∧ residential ∧ disturbsNeighbors ∧
    ((720 < minute ∧ minute < 840) ∨ 1080 < minute ∨ minute < 420 ∨ holiday ∨ localRestricted)

theorem noisy_urban_home_work_prohibited_before_seven (minute : Nat)
    (urban residential disturbs holiday locallyRestricted : Prop)
    (early : minute < 420) (hUrban : urban) (hResidential : residential)
    (hNoise : disturbs) :
    ModeledNoiseProhibition minute urban residential disturbs holiday locallyRestricted :=
  ⟨Nat.lt_trans early (by decide), hUrban, hResidential, hNoise,
    Or.inr (Or.inr (Or.inl early))⟩

example : ModeledNoiseProhibition 0 True True True False False := by
  unfold ModeledNoiseProhibition
  decide
example : ModeledNoiseProhibition 900 True True True True False := by
  unfold ModeledNoiseProhibition
  decide
example : ¬ ModeledNoiseProhibition 900 True True True False False := by
  unfold ModeledNoiseProhibition
  decide
example : ¬ ModeledNoiseProhibition 760 True False True False False := by
  unfold ModeledNoiseProhibition
  decide

/- 原文
第十三条　建筑装饰装修工程施工过程中产生的废弃物和建筑垃圾应当分类处置，并按照指定的位置、方式、时间进行堆放、清运和倾倒,不得与生活垃圾混放,不得随意抛洒,不得向下水道、通风孔、消防通道等处倾倒,并保持楼梯和电梯内等公共空间清洁。
-/

/- 第十三条垃圾处置和公共空间清洁。装修废弃物处置应同时满足分类、指定地点方式时间、混放及倾倒限制和公共空间清洁要求 -/
def RenovationWasteCompliance
    (sorted designatedPlace designatedMethod designatedTime mixedWithHousehold
      scattered dumpedInProhibitedPlace commonSpacesClean : Prop) : Prop :=
  sorted ∧ designatedPlace ∧ designatedMethod ∧ designatedTime ∧
    ¬ mixedWithHousehold ∧ ¬ scattered ∧ ¬ dumpedInProhibitedPlace ∧ commonSpacesClean

theorem mixing_with_household_waste_blocks_compliance
    (sorted place method time mixed scattered dumped clean : Prop) (hMixed : mixed) :
    ¬ RenovationWasteCompliance sorted place method time mixed scattered dumped clean :=
  fun compliant => compliant.2.2.2.2.1 hMixed

example : RenovationWasteCompliance True True True True False False False True := by
  unfold RenovationWasteCompliance
  decide
example : ¬ RenovationWasteCompliance True True True True True False False True := by
  unfold RenovationWasteCompliance
  decide

/- 原文
第十五条　建筑装饰装修工程依据《建筑工程施工许可管理办法》应当办理施工许可证的，装修人应当在开工前到县（区）住房和城乡建设行政主管部门申请领取施工许可证后方可进行施工。
-/

/- 第十五条开工前的施工许可。依法须办证的工程，开工前应向县区住建主管部门申请领取施工许可证 -/
def PreconstructionPermitCompliance
    (permitRequired receivedFromCountyAgency : Prop) (receipt start : Nat) : Prop :=
  permitRequired → receivedFromCountyAgency ∧ receipt < start

theorem late_permit_fails_preconstruction_requirement
    (required properAgency : Prop) (receipt start : Nat)
    (hRequired : required) (hLate : start ≤ receipt) :
    ¬ PreconstructionPermitCompliance required properAgency receipt start :=
  fun compliant => (Nat.not_lt_of_ge hLate) (compliant hRequired).2

example : PreconstructionPermitCompliance True True 5 6 := by
  unfold PreconstructionPermitCompliance
  decide
example : ¬ PreconstructionPermitCompliance True True 6 6 := by
  unfold PreconstructionPermitCompliance
  decide
example : PreconstructionPermitCompliance False False 6 6 := by
  unfold PreconstructionPermitCompliance
  decide

end LocalLaw.«安徽省».«淮北市».«淮北市建筑装饰装修管理条例»
