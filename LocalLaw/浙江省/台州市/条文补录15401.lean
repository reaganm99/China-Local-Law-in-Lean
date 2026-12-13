import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十七条（节选）　既有建筑在符合规划、确保安全的前提下，可以按照下列情形依法进行用途转换：（一）老旧小区既有公共服务设施配套用房，可以根据实际需求用于养老、托育、医疗、文化、体育、教育等公共用途；（二）既有公共管理和公共服务类建筑用途可以相互转换，既有商业类和服务业类建筑用途可以相互转换；（三）既有居住类建筑增（扩）建部分可以用于住房成套化改造、建设保障性租赁住房、完善公共服务设施和基础设施等。
连续编号分项核对·列举事项的分项归属
-/
def check_4464008d9449_27 : Rule :=
  ⟨"既有建筑在符合规划、确保安全的前提下，可以按照下列情形依法进行用途转换：", .candidate, ["老旧小区既有公共服务设施配套用房，可以根据实际需求用于养老、托育、医疗、文化、体育、教育等公共用途", "既有公共管理和公共服务类建筑用途可以相互转换，既有商业类和服务业类建筑用途可以相互转换", "既有居住类建筑增（扩）建部分可以用于住房成套化改造、建设保障性租赁住房、完善公共服务设施和基础设施等"]⟩
theorem rule_4464008d9449_27 (e : Evidence) :
    confirmed check_4464008d9449_27 e = true ↔ e.sameCase = true ∧ e.common check_4464008d9449_27.head = .yes ∧
      (∃ s ∈ check_4464008d9449_27.items, matched check_4464008d9449_27 e s = true) ∧
      (requiresAll check_4464008d9449_27.mode = true → ∀ s ∈ check_4464008d9449_27.items, accounted check_4464008d9449_27 e s = true) :=
  confirmed_iff check_4464008d9449_27 e
set_option maxRecDepth 4096 in
example : tests check_4464008d9449_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十七条（节选）　卫生健康部门应当完善基层医疗卫生服务网络，指导并督促基层医疗卫生机构为居家老年人提供下列服务：（一）建立个人健康档案，开展慢性病管理、健康咨询、疾病预防、心理健康等公共卫生服务，开展自救和自我保健等健康指导；（二）落实家庭医生签约服务制度，为签约老年人提供常见病、多发病诊治和慢性病管理服务，为行动不便确有需要的老年人提供上门巡诊、家庭病床、远程医疗、转诊预约等服务，家庭医生名单应当向村（社区）公布并及时更新；（三）为老年人提供优先就诊和转诊服务；（四）与有需要的居家养老服务机构签约合作，为老年人提供医疗服务；（五）提高康复、护理床位占比。
连续编号分项核对·列举事项的分项归属
-/
def check_173307afd12c_27 : Rule :=
  ⟨"卫生健康部门应当完善基层医疗卫生服务网络，指导并督促基层医疗卫生机构为居家老年人提供下列服务：", .candidate, ["建立个人健康档案，开展慢性病管理、健康咨询、疾病预防、心理健康等公共卫生服务，开展自救和自我保健等健康指导", "落实家庭医生签约服务制度，为签约老年人提供常见病、多发病诊治和慢性病管理服务，为行动不便确有需要的老年人提供上门巡诊、家庭病床、远程医疗、转诊预约等服务，家庭医生名单应当向村（社区）公布并及时更新", "为老年人提供优先就诊和转诊服务", "与有需要的居家养老服务机构签约合作，为老年人提供医疗服务", "提高康复、护理床位占比"]⟩
theorem rule_173307afd12c_27 (e : Evidence) :
    confirmed check_173307afd12c_27 e = true ↔ e.sameCase = true ∧ e.common check_173307afd12c_27.head = .yes ∧
      (∃ s ∈ check_173307afd12c_27.items, matched check_173307afd12c_27 e s = true) ∧
      (requiresAll check_173307afd12c_27.mode = true → ∀ s ∈ check_173307afd12c_27.items, accounted check_173307afd12c_27 e s = true) :=
  confirmed_iff check_173307afd12c_27 e
set_option maxRecDepth 4096 in
example : tests check_173307afd12c_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
