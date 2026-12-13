import Std

/- 《沧州市电梯安全条例》
国家库镜像公布日 2024-12-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
从接到电梯困人故障报告起计，本条适用范围的到场时限为三十分钟。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。本条明确排除不可抗力，相关事实由外部认定。
-/

namespace LocalLaw.«河北省».«沧州市».«电梯到场时间»

/- 原文 · 第三十六条（全文）
第三十六条　除不可抗力外，电梯维护保养单位接到电梯困人故障报告后，应当在三十分钟内赶到现场实施救援，救援结束后应当及时做好记录，并对电梯进行检修，排除故障后，方可继续使用。
-/
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

def result (forceMajeure : Bool) (sec : Nat) : Option Bool :=
  if forceMajeure then none else some (decide (sec ≤ 1800))

example : result true 1801 = none ∧ result false 1801 = some false := by decide

end LocalLaw.«河北省».«沧州市».«电梯到场时间»


/- 《沧州市电梯安全条例》
沧州市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市电梯安全条例».Extra14

/- 原文
第十四条　人员密集公共场所和住宅小区的电梯应当配备视频监控设施，视频监控内容应当至少保存三个月。
-/

/- 适用场所及录像留存期限。人员密集公共场所和住宅小区的电梯适用至少三个月的留存下限。 -/
def art14RetentionShortfall
    (crowdedPublicPlace residentialCompound : Bool) (retainedMonths : Nat) : Bool :=
  (crowdedPublicPlace || residentialCompound) && decide (retainedMonths < 3)

theorem threeMonthsMeetsRetentionMinimum (crowded residential : Bool) :
    art14RetentionShortfall crowded residential 3 = false := by
  cases crowded <;> cases residential <;> rfl

example : art14RetentionShortfall false true 2 = true := rfl
example : art14RetentionShortfall true false 3 = false := rfl
example : art14RetentionShortfall false false 2 = false := rfl

/- 原文
第十五条　电梯使用单位是电梯使用安全的责任单位，其主要负责人是电梯使用安全的第一责任人，对电梯的安全工作全面负责。
-/

/- 电梯使用安全的责任分配。使用单位是责任单位，其主要负责人是第一责任人并对安全工作全面负责。 -/
inductive Art15Role where
  | useUnit | headOfUseUnit | other

def art15ResponsibleUnit : Art15Role → Bool
  | .useUnit => true
  | _ => false

def art15PrimaryResponsiblePerson : Art15Role → Bool
  | .headOfUseUnit => true
  | _ => false

theorem useUnitHeadHasPrimaryResponsibility :
    art15PrimaryResponsiblePerson .headOfUseUnit = true := rfl

example : art15ResponsibleUnit .useUnit = true := rfl
example : art15PrimaryResponsiblePerson .other = false := rfl

end LocalLaw.«河北省».«沧州市».«沧州市电梯安全条例».Extra14
