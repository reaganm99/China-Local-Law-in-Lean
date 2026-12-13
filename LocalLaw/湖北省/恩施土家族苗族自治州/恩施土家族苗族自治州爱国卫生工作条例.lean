import Std

/- 《恩施土家族苗族自治州爱国卫生工作条例》
恩施土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州爱国卫生工作条例»

/- 原文
第十二条　各级人民政府应当组织开展无烟环境建设，国家机关、企业事业单位和其他组织应当积极参与无烟环境建设。
公共场所控制吸烟。在公共交通工具、电梯轿厢内以及法律、法规、规章规定的禁止吸烟的其他场所禁止吸烟。
禁止吸烟场所的经营者、管理者，应当在醒目位置设置禁止吸烟标识，不得在禁止吸烟场所摆放吸烟器具。
-/

/- 第二、三款，禁烟场所经营或管理义务。公共交通工具、电梯轿厢及另有规定的禁烟场所，其经营者和管理者须在醒目位置设置禁烟标识，并且不得在场所内摆放吸烟器具。 -/
inductive SmokingVenue where
  | publicTransport | elevatorCar | otherProhibited | other
  deriving DecidableEq

def smokingVenueDutiesMet (venue : SmokingVenue)
    (conspicuousSign smokingImplementsPresent : Bool) : Bool :=
  match venue with
  | .other => true
  | .publicTransport | .elevatorCar | .otherProhibited =>
      conspicuousSign && !smokingImplementsPresent

theorem ElevatorSignDoesNotSufficeWithSmokingImplements :
    smokingVenueDutiesMet .elevatorCar true true = false := rfl

example : smokingVenueDutiesMet .publicTransport true false = true := rfl
example : smokingVenueDutiesMet .otherProhibited false false = false := rfl

/- 原文
第二十八条　国家机关、企业事业单位、村（居）民委员会和其他组织应当建立卫生管理制度，确定爱国卫生工作责任人，并接受爱卫会的监督检查。
爱卫会应当组织开展多种形式的爱国卫生运动，定期检查或者随机抽查成员单位及辖区内的单位和个人开展爱国卫生工作的情况，公开通报检查结果，并将年度检查结果报同级人民政府。
爱卫会可以聘请志愿者担任爱国卫生监督员，开展爱国卫生监督。爱国卫生监督员进行监督时，应当佩戴标志或者出示证件。
-/

/- 第三款，爱国卫生监督员履职。爱国卫生监督员进行监督时，佩戴标志或者出示证件，两项满足其一即可。 -/
def supervisorIdentificationMet
    (conductingSupervision wearingBadge showingCredential : Bool) : Bool :=
  !conductingSupervision || wearingBadge || showingCredential

theorem CredentialSufficesWithoutBadge :
    supervisorIdentificationMet true false true = true := rfl

example : supervisorIdentificationMet true true false = true := rfl
example : supervisorIdentificationMet true false false = false := rfl

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州爱国卫生工作条例»


/- 《恩施土家族苗族自治州爱国卫生工作条例》
恩施土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州爱国卫生工作条例».Extra8

/- 原文
第八条　在发生传染病疫情、突发公共卫生事件和自然灾害时，州、县（市）爱卫会应当组织动员有关单位和群众参加爱国卫生活动。
-/

/- 突发情形下爱卫会的组织动员职责。发生任一列明情形时，州、县（市）爱卫会须组织动员有关单位和群众参加爱国卫生活动。 -/
inductive CommitteeLevel where
  | prefecture | countyOrCity | other

def mobilizationDuty (level : CommitteeLevel) (epidemic publicHealthEmergency disaster : Bool) : Bool :=
  match level with
  | .prefecture | .countyOrCity => epidemic || publicHealthEmergency || disaster
  | .other => false

theorem disaster_triggers_county_mobilization :
    mobilizationDuty .countyOrCity false false true = true := rfl

example : mobilizationDuty .prefecture false true false = true := rfl
example : mobilizationDuty .prefecture false false false = false := rfl

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州爱国卫生工作条例».Extra8
