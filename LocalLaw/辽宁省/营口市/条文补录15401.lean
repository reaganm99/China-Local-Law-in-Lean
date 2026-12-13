import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第十九条（节选）　市、县（市）区人民政府应当制定措施，支持各类金融机构做好下列工作：（一）设立绿色通道，提高贷款效率；（二）推广针对民营经济组织的信贷产品，增加信贷投入，创新金融服务，完善授信制度，开展信贷保证保险业务；（三）扩大对民营经济组织信用贷款规模，为信用状况良好的民营经济组织提供信用融资支持；（四）对暂时遇到流动性困难，但市场前景好、经营诚信、具备技术和竞争力的民营经济组织，不随意抽贷、断贷，对信用状况良好的民营经济组织办理续贷手续；（五）将法律法规不禁止、产权归属清晰的各类不动产、动产、知识产权和其他财产权利作为贷款抵质押物为民营经济组织提供融资，降低民营经济组织融资成本；（六）平等对待民营经济组织和国有企业，同等条件下在客户准入、授权管理、业务流程、信贷审查审批、贷后管理等方面保持一致。
连续编号分项核对·列举事项的分项归属
-/
def check_f29c50d73e8b_19 : Rule :=
  ⟨"市、县（市）区人民政府应当制定措施，支持各类金融机构做好下列工作：", .candidate, ["设立绿色通道，提高贷款效率", "推广针对民营经济组织的信贷产品，增加信贷投入，创新金融服务，完善授信制度，开展信贷保证保险业务", "扩大对民营经济组织信用贷款规模，为信用状况良好的民营经济组织提供信用融资支持", "对暂时遇到流动性困难，但市场前景好、经营诚信、具备技术和竞争力的民营经济组织，不随意抽贷、断贷，对信用状况良好的民营经济组织办理续贷手续", "将法律法规不禁止、产权归属清晰的各类不动产、动产、知识产权和其他财产权利作为贷款抵质押物为民营经济组织提供融资，降低民营经济组织融资成本", "平等对待民营经济组织和国有企业，同等条件下在客户准入、授权管理、业务流程、信贷审查审批、贷后管理等方面保持一致"]⟩
theorem rule_f29c50d73e8b_19 (e : Evidence) :
    confirmed check_f29c50d73e8b_19 e = true ↔ e.sameCase = true ∧ e.common check_f29c50d73e8b_19.head = .yes ∧
      (∃ s ∈ check_f29c50d73e8b_19.items, matched check_f29c50d73e8b_19 e s = true) ∧
      (requiresAll check_f29c50d73e8b_19.mode = true → ∀ s ∈ check_f29c50d73e8b_19.items, accounted check_f29c50d73e8b_19 e s = true) :=
  confirmed_iff check_f29c50d73e8b_19 e
set_option maxRecDepth 4096 in
example : tests check_f29c50d73e8b_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第三十九条（节选）　卫生健康主管部门应当支持各类医疗机构为辖区常住老年人提供下列服务：（一）建立老年人健康档案，提供相关健康服务；（二）开展家庭医生签约服务；（三）为符合家庭病床建床标准的老年人提供家庭病床巡诊、上门护理、远程医疗会诊等延伸性医疗服务和康复保健服务。
连续编号分项核对·列举事项的分项归属
-/
def check_55da72512b7b_39 : Rule :=
  ⟨"卫生健康主管部门应当支持各类医疗机构为辖区常住老年人提供下列服务：", .candidate, ["建立老年人健康档案，提供相关健康服务", "开展家庭医生签约服务", "为符合家庭病床建床标准的老年人提供家庭病床巡诊、上门护理、远程医疗会诊等延伸性医疗服务和康复保健服务"]⟩
theorem rule_55da72512b7b_39 (e : Evidence) :
    confirmed check_55da72512b7b_39 e = true ↔ e.sameCase = true ∧ e.common check_55da72512b7b_39.head = .yes ∧
      (∃ s ∈ check_55da72512b7b_39.items, matched check_55da72512b7b_39 e s = true) ∧
      (requiresAll check_55da72512b7b_39.mode = true → ∀ s ∈ check_55da72512b7b_39.items, accounted check_55da72512b7b_39 e s = true) :=
  confirmed_iff check_55da72512b7b_39 e
set_option maxRecDepth 4096 in
example : tests check_55da72512b7b_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十七条（节选）　物业服务人及其工作人员有下列行为的，应当按照有关规定录入物业服务人信用档案：（一）在物业项目招标投标活动中提供虚假信息，骗取中标的；（二）物业服务合同依法解除后拒不撤出物业服务区域，撤出时未按照规定办理交接手续、未按照规定移交资料，造成物业服务混乱的；（三）未按照规定和合同约定履行安全监管义务，导致物业服务区域内发生重大安全事故的；（四）泄露业主信息的；（五）承接物业未进行查验的；（六）擅自提高物业服务收费标准的；（七）擅自处分属于业主共有部分的经营收益的；（八）未按规定在物业管理区域内公示有关物业服务信息的；（九）对业主、业主委员会委员进行恐吓、威胁或者打击报复的；（十）通过中断供水、供电、供气、供热或者利用门禁、电梯控制系统限制业主出入等方式损害业主合法权益的；（十一）对物业管理区域内的违法行为不及时劝阻、制止，报告有关部门的；（十二）未履行物业服务合同约定，减少物业服务内容、降低物业服务质量和标准的；（十三）法律、法规规定侵害业主合法权益的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_c3e7ee6c0924_57 : Rule :=
  ⟨"物业服务人及其工作人员有下列行为的，应当按照有关规定录入物业服务人信用档案：", .candidate, ["在物业项目招标投标活动中提供虚假信息，骗取中标的", "物业服务合同依法解除后拒不撤出物业服务区域，撤出时未按照规定办理交接手续、未按照规定移交资料，造成物业服务混乱的", "未按照规定和合同约定履行安全监管义务，导致物业服务区域内发生重大安全事故的", "泄露业主信息的", "承接物业未进行查验的", "擅自提高物业服务收费标准的", "擅自处分属于业主共有部分的经营收益的", "未按规定在物业管理区域内公示有关物业服务信息的", "对业主、业主委员会委员进行恐吓、威胁或者打击报复的", "通过中断供水、供电、供气、供热或者利用门禁、电梯控制系统限制业主出入等方式损害业主合法权益的", "对物业管理区域内的违法行为不及时劝阻、制止，报告有关部门的", "未履行物业服务合同约定，减少物业服务内容、降低物业服务质量和标准的", "法律、法规规定侵害业主合法权益的其他情形"]⟩
theorem rule_c3e7ee6c0924_57 (e : Evidence) :
    confirmed check_c3e7ee6c0924_57 e = true ↔ e.sameCase = true ∧ e.common check_c3e7ee6c0924_57.head = .yes ∧
      (∃ s ∈ check_c3e7ee6c0924_57.items, matched check_c3e7ee6c0924_57 e s = true) ∧
      (requiresAll check_c3e7ee6c0924_57.mode = true → ∀ s ∈ check_c3e7ee6c0924_57.items, accounted check_c3e7ee6c0924_57 e s = true) :=
  confirmed_iff check_c3e7ee6c0924_57 e
set_option maxRecDepth 4096 in
example : tests check_c3e7ee6c0924_57 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
