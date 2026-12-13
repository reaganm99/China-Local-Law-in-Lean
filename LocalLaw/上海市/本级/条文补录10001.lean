import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第十六条（节选）　市人民代表大会常务委员会办公厅、市人民政府办公厅等应当于市人民代表大会闭会后一个月内组织召开代表建议、批评和意见办理工作会议，对办理工作进行部署。
义务限定核对·时间地点或场合
-/
def check_51bcb0cf8e0a_16 : Rule :=
  ⟨"市人民代表大会常务委员会办公厅、市人民政府办公厅等应当", .occasion, "于市人民代表大会闭会后一个月内组织召开代表建议、批评和意见办理工作会议，对办理工作进行部署"⟩
theorem rule_51bcb0cf8e0a_16 (e : Evidence) :
    (review check_51bcb0cf8e0a_16 e = .matched ↔
      e.scope check_51bcb0cf8e0a_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_51bcb0cf8e0a_16.conduct = .yes ∧ e.qualification check_51bcb0cf8e0a_16.aspect check_51bcb0cf8e0a_16.conduct = .yes) ∧
    (review check_51bcb0cf8e0a_16 e = .wrongQualification ↔
      e.scope check_51bcb0cf8e0a_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_51bcb0cf8e0a_16.conduct = .yes ∧ e.qualification check_51bcb0cf8e0a_16.aspect check_51bcb0cf8e0a_16.conduct = .no) :=
  outcomes check_51bcb0cf8e0a_16 e
example : tests check_51bcb0cf8e0a_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第八条（节选）　代表议案一般应当在市人民代表大会会议期间提出。
义务限定核对·时间地点或场合
-/
def check_8b14ba6289a5_8 : Rule :=
  ⟨"代表议案一般应当", .occasion, "在市人民代表大会会议期间提出"⟩
theorem rule_8b14ba6289a5_8 (e : Evidence) :
    (review check_8b14ba6289a5_8 e = .matched ↔
      e.scope check_8b14ba6289a5_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_8b14ba6289a5_8.conduct = .yes ∧ e.qualification check_8b14ba6289a5_8.aspect check_8b14ba6289a5_8.conduct = .yes) ∧
    (review check_8b14ba6289a5_8 e = .wrongQualification ↔
      e.scope check_8b14ba6289a5_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_8b14ba6289a5_8.conduct = .yes ∧ e.qualification check_8b14ba6289a5_8.aspect check_8b14ba6289a5_8.conduct = .no) :=
  outcomes check_8b14ba6289a5_8 e
example : tests check_8b14ba6289a5_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第四条（节选）　市人民代表大会各专门委员会组成人员的人选，必须在市人民代表大会代表中提名。
义务限定核对·时间地点或场合
-/
def check_01c31fa0278a_4 : Rule :=
  ⟨"市人民代表大会各专门委员会组成人员的人选，必须", .occasion, "在市人民代表大会代表中提名"⟩
theorem rule_01c31fa0278a_4 (e : Evidence) :
    (review check_01c31fa0278a_4 e = .matched ↔
      e.scope check_01c31fa0278a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_01c31fa0278a_4.conduct = .yes ∧ e.qualification check_01c31fa0278a_4.aspect check_01c31fa0278a_4.conduct = .yes) ∧
    (review check_01c31fa0278a_4 e = .wrongQualification ↔
      e.scope check_01c31fa0278a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_01c31fa0278a_4.conduct = .yes ∧ e.qualification check_01c31fa0278a_4.aspect check_01c31fa0278a_4.conduct = .no) :=
  outcomes check_01c31fa0278a_4 e
example : tests check_01c31fa0278a_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二条（节选）　本市行政区域内的企业、事业单位、个体工商户以及其他组织和个人从事与价格行为有关的活动，必须遵守本条例。
义务限定核对·依据或标准
-/
def check_af5ba4684db7_2 : Rule :=
  ⟨"本市行政区域内的企业、事业单位、个体工商户以及其他组织和个人从事与价格行为有关的活动，必须", .basis, "遵守本条例"⟩
theorem rule_af5ba4684db7_2 (e : Evidence) :
    (review check_af5ba4684db7_2 e = .matched ↔
      e.scope check_af5ba4684db7_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_af5ba4684db7_2.conduct = .yes ∧ e.qualification check_af5ba4684db7_2.aspect check_af5ba4684db7_2.conduct = .yes) ∧
    (review check_af5ba4684db7_2 e = .wrongQualification ↔
      e.scope check_af5ba4684db7_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_af5ba4684db7_2.conduct = .yes ∧ e.qualification check_af5ba4684db7_2.aspect check_af5ba4684db7_2.conduct = .no) :=
  outcomes check_af5ba4684db7_2 e
example : tests check_af5ba4684db7_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十条（节选）　政府定价或者政府指导价应当依据国家或者上级人民政府制定的年度价格总水平控制目标，经济和社会发展的需要，社会或者行业平均成本，参照市场供求状况制定。
义务限定核对·依据或标准
-/
def check_af5ba4684db7_10 : Rule :=
  ⟨"政府定价或者政府指导价应当", .basis, "依据国家或者上级人民政府制定的年度价格总水平控制目标，经济和社会发展的需要，社会或者行业平均成本，参照市场供求状况制定"⟩
theorem rule_af5ba4684db7_10 (e : Evidence) :
    (review check_af5ba4684db7_10 e = .matched ↔
      e.scope check_af5ba4684db7_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_af5ba4684db7_10.conduct = .yes ∧ e.qualification check_af5ba4684db7_10.aspect check_af5ba4684db7_10.conduct = .yes) ∧
    (review check_af5ba4684db7_10 e = .wrongQualification ↔
      e.scope check_af5ba4684db7_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_af5ba4684db7_10.conduct = .yes ∧ e.qualification check_af5ba4684db7_10.aspect check_af5ba4684db7_10.conduct = .no) :=
  outcomes check_af5ba4684db7_10 e
example : tests check_af5ba4684db7_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十一条（节选）　市人民政府以及市财政局、市物价局应当根据实际情况的变化，取消不适宜的收费项目或者调整收费标准。
义务限定核对·依据或标准
-/
def check_af5ba4684db7_11 : Rule :=
  ⟨"市人民政府以及市财政局、市物价局应当", .basis, "根据实际情况的变化，取消不适宜的收费项目或者调整收费标准"⟩
theorem rule_af5ba4684db7_11 (e : Evidence) :
    (review check_af5ba4684db7_11 e = .matched ↔
      e.scope check_af5ba4684db7_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_af5ba4684db7_11.conduct = .yes ∧ e.qualification check_af5ba4684db7_11.aspect check_af5ba4684db7_11.conduct = .yes) ∧
    (review check_af5ba4684db7_11 e = .wrongQualification ↔
      e.scope check_af5ba4684db7_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_af5ba4684db7_11.conduct = .yes ∧ e.qualification check_af5ba4684db7_11.aspect check_af5ba4684db7_11.conduct = .no) :=
  outcomes check_af5ba4684db7_11 e
example : tests check_af5ba4684db7_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十二条（节选）　市共享服务平台应当向管理单位和用户提供大型科学仪器设施共享的信息查询、需求发布、服务推介、预约使用、技术培训等服务。
义务限定核对·接收方
-/
def check_3530722c2e52_12 : Rule :=
  ⟨"市共享服务平台应当", .recipient, "向管理单位和用户提供大型科学仪器设施共享的信息查询、需求发布、服务推介、预约使用、技术培训等服务"⟩
theorem rule_3530722c2e52_12 (e : Evidence) :
    (review check_3530722c2e52_12 e = .matched ↔
      e.scope check_3530722c2e52_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_3530722c2e52_12.conduct = .yes ∧ e.qualification check_3530722c2e52_12.aspect check_3530722c2e52_12.conduct = .yes) ∧
    (review check_3530722c2e52_12 e = .wrongQualification ↔
      e.scope check_3530722c2e52_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_3530722c2e52_12.conduct = .yes ∧ e.qualification check_3530722c2e52_12.aspect check_3530722c2e52_12.conduct = .no) :=
  outcomes check_3530722c2e52_12 e
example : tests check_3530722c2e52_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十七条（节选）　商务区管委会应当对标国际先进水平，按照智慧虹桥、绿色低碳、产城融合、风貌品质等要求，制定与之相适应的建设和管理规范。
义务限定核对·所涉对象
-/
def check_303415c401bf_17 : Rule :=
  ⟨"商务区管委会应当", .target, "对标国际先进水平，按照智慧虹桥、绿色低碳、产城融合、风貌品质等要求，制定与之相适应的建设和管理规范"⟩
theorem rule_303415c401bf_17 (e : Evidence) :
    (review check_303415c401bf_17 e = .matched ↔
      e.scope check_303415c401bf_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_303415c401bf_17.conduct = .yes ∧ e.qualification check_303415c401bf_17.aspect check_303415c401bf_17.conduct = .yes) ∧
    (review check_303415c401bf_17 e = .wrongQualification ↔
      e.scope check_303415c401bf_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_303415c401bf_17.conduct = .yes ∧ e.qualification check_303415c401bf_17.aspect check_303415c401bf_17.conduct = .no) :=
  outcomes check_303415c401bf_17 e
example : tests check_303415c401bf_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十五条（节选）　商务区管委会应当根据国家和本市部署，配合做好进口博览会招展、招商以及虹桥国际经济论坛筹办等工作，充分发挥进口博览会的国际采购、投资促进、人文交流、开放合作平台作用。
义务限定核对·依据或标准
-/
def check_303415c401bf_25 : Rule :=
  ⟨"商务区管委会应当", .basis, "根据国家和本市部署，配合做好进口博览会招展、招商以及虹桥国际经济论坛筹办等工作，充分发挥进口博览会的国际采购、投资促进、人文交流、开放合作平台作用"⟩
theorem rule_303415c401bf_25 (e : Evidence) :
    (review check_303415c401bf_25 e = .matched ↔
      e.scope check_303415c401bf_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_303415c401bf_25.conduct = .yes ∧ e.qualification check_303415c401bf_25.aspect check_303415c401bf_25.conduct = .yes) ∧
    (review check_303415c401bf_25 e = .wrongQualification ↔
      e.scope check_303415c401bf_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_303415c401bf_25.conduct = .yes ∧ e.qualification check_303415c401bf_25.aspect check_303415c401bf_25.conduct = .no) :=
  outcomes check_303415c401bf_25 e
example : tests check_303415c401bf_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第十二条（节选）　市、区气象主管机构所属气象台站应当在港口、航道等区域加密布设气象探测设施，推进消雾等人工影响天气作业的技术研发和应用，为邮轮进出港提供专业气象服务。
义务限定核对·时间地点或场合
-/
def check_233745c2c5d5_12 : Rule :=
  ⟨"市、区气象主管机构所属气象台站应当", .occasion, "在港口、航道等区域加密布设气象探测设施，推进消雾等人工影响天气作业的技术研发和应用，为邮轮进出港提供专业气象服务"⟩
theorem rule_233745c2c5d5_12 (e : Evidence) :
    (review check_233745c2c5d5_12 e = .matched ↔
      e.scope check_233745c2c5d5_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_233745c2c5d5_12.conduct = .yes ∧ e.qualification check_233745c2c5d5_12.aspect check_233745c2c5d5_12.conduct = .yes) ∧
    (review check_233745c2c5d5_12 e = .wrongQualification ↔
      e.scope check_233745c2c5d5_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_233745c2c5d5_12.conduct = .yes ∧ e.qualification check_233745c2c5d5_12.aspect check_233745c2c5d5_12.conduct = .no) :=
  outcomes check_233745c2c5d5_12 e
example : tests check_233745c2c5d5_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十八条（节选）　代表候选人应当在选民名单公布后按照选区提名产生。
义务限定核对·时间地点或场合
-/
def check_c4eb1675a11e_28 : Rule :=
  ⟨"代表候选人应当", .occasion, "在选民名单公布后按照选区提名产生"⟩
theorem rule_c4eb1675a11e_28 (e : Evidence) :
    (review check_c4eb1675a11e_28 e = .matched ↔
      e.scope check_c4eb1675a11e_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4eb1675a11e_28.conduct = .yes ∧ e.qualification check_c4eb1675a11e_28.aspect check_c4eb1675a11e_28.conduct = .yes) ∧
    (review check_c4eb1675a11e_28 e = .wrongQualification ↔
      e.scope check_c4eb1675a11e_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4eb1675a11e_28.conduct = .yes ∧ e.qualification check_c4eb1675a11e_28.aspect check_c4eb1675a11e_28.conduct = .no) :=
  outcomes check_c4eb1675a11e_28 e
example : tests check_c4eb1675a11e_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第三十九条（节选）　选举前应当由选民推选监票人员、计票人员。
义务限定核对·实施方
-/
def check_c4eb1675a11e_39 : Rule :=
  ⟨"选举前应当", .executor, "由选民推选监票人员、计票人员"⟩
theorem rule_c4eb1675a11e_39 (e : Evidence) :
    (review check_c4eb1675a11e_39 e = .matched ↔
      e.scope check_c4eb1675a11e_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4eb1675a11e_39.conduct = .yes ∧ e.qualification check_c4eb1675a11e_39.aspect check_c4eb1675a11e_39.conduct = .yes) ∧
    (review check_c4eb1675a11e_39 e = .wrongQualification ↔
      e.scope check_c4eb1675a11e_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4eb1675a11e_39.conduct = .yes ∧ e.qualification check_c4eb1675a11e_39.aspect check_c4eb1675a11e_39.conduct = .no) :=
  outcomes check_c4eb1675a11e_39 e
example : tests check_c4eb1675a11e_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第十七条（节选）　根据上级有关部门或者本级人民政府要求编制的，规划编制部门应当将编制方案报同级发展改革部门备案。
义务限定核对·处置对象
-/
def check_0cdb7b1f3301_17 : Rule :=
  ⟨"根据上级有关部门或者本级人民政府要求编制的，规划编制部门应当", .subjectMatter, "将编制方案报同级发展改革部门备案"⟩
theorem rule_0cdb7b1f3301_17 (e : Evidence) :
    (review check_0cdb7b1f3301_17 e = .matched ↔
      e.scope check_0cdb7b1f3301_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_0cdb7b1f3301_17.conduct = .yes ∧ e.qualification check_0cdb7b1f3301_17.aspect check_0cdb7b1f3301_17.conduct = .yes) ∧
    (review check_0cdb7b1f3301_17 e = .wrongQualification ↔
      e.scope check_0cdb7b1f3301_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_0cdb7b1f3301_17.conduct = .yes ∧ e.qualification check_0cdb7b1f3301_17.aspect check_0cdb7b1f3301_17.conduct = .no) :=
  outcomes check_0cdb7b1f3301_17 e
example : tests check_0cdb7b1f3301_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十八条（节选）　发展规划实施情况应当作为衡量各区、各部门依法履职情况的重要参考。
义务限定核对·用途限定
-/
def check_0cdb7b1f3301_38 : Rule :=
  ⟨"发展规划实施情况应当", .purpose, "作为衡量各区、各部门依法履职情况的重要参考"⟩
theorem rule_0cdb7b1f3301_38 (e : Evidence) :
    (review check_0cdb7b1f3301_38 e = .matched ↔
      e.scope check_0cdb7b1f3301_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_0cdb7b1f3301_38.conduct = .yes ∧ e.qualification check_0cdb7b1f3301_38.aspect check_0cdb7b1f3301_38.conduct = .yes) ∧
    (review check_0cdb7b1f3301_38 e = .wrongQualification ↔
      e.scope check_0cdb7b1f3301_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_0cdb7b1f3301_38.conduct = .yes ∧ e.qualification check_0cdb7b1f3301_38.aspect check_0cdb7b1f3301_38.conduct = .no) :=
  outcomes check_0cdb7b1f3301_38 e
example : tests check_0cdb7b1f3301_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三十四条（节选）　居住区名称标志应当在按规划要求完成全部建设内容前设置。
义务限定核对·时间地点或场合
-/
def check_ca0bdcdcb82c_34 : Rule :=
  ⟨"居住区名称标志应当", .occasion, "在按规划要求完成全部建设内容前设置"⟩
theorem rule_ca0bdcdcb82c_34 (e : Evidence) :
    (review check_ca0bdcdcb82c_34 e = .matched ↔
      e.scope check_ca0bdcdcb82c_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca0bdcdcb82c_34.conduct = .yes ∧ e.qualification check_ca0bdcdcb82c_34.aspect check_ca0bdcdcb82c_34.conduct = .yes) ∧
    (review check_ca0bdcdcb82c_34 e = .wrongQualification ↔
      e.scope check_ca0bdcdcb82c_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca0bdcdcb82c_34.conduct = .yes ∧ e.qualification check_ca0bdcdcb82c_34.aspect check_ca0bdcdcb82c_34.conduct = .no) :=
  outcomes check_ca0bdcdcb82c_34 e
example : tests check_ca0bdcdcb82c_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第十八条（节选）　具体年度地下水开采总量应当在地面沉降防治年度计划的地下水开采方案中明确。
义务限定核对·时间地点或场合
-/
def check_655bb45f217c_18 : Rule :=
  ⟨"具体年度地下水开采总量应当", .occasion, "在地面沉降防治年度计划的地下水开采方案中明确"⟩
theorem rule_655bb45f217c_18 (e : Evidence) :
    (review check_655bb45f217c_18 e = .matched ↔
      e.scope check_655bb45f217c_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_655bb45f217c_18.conduct = .yes ∧ e.qualification check_655bb45f217c_18.aspect check_655bb45f217c_18.conduct = .yes) ∧
    (review check_655bb45f217c_18 e = .wrongQualification ↔
      e.scope check_655bb45f217c_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_655bb45f217c_18.conduct = .yes ∧ e.qualification check_655bb45f217c_18.aspect check_655bb45f217c_18.conduct = .no) :=
  outcomes check_655bb45f217c_18 e
example : tests check_655bb45f217c_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十四条（节选）　汉语文出版物、国家机关公文应当符合国家关于普通话、规范汉字、汉语拼音、标点符号、数字用法等的规范和标准。
义务限定核对·依据或标准
-/
def check_073535fbf1cb_14 : Rule :=
  ⟨"汉语文出版物、国家机关公文应当", .basis, "符合国家关于普通话、规范汉字、汉语拼音、标点符号、数字用法等的规范和标准"⟩
theorem rule_073535fbf1cb_14 (e : Evidence) :
    (review check_073535fbf1cb_14 e = .matched ↔
      e.scope check_073535fbf1cb_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_073535fbf1cb_14.conduct = .yes ∧ e.qualification check_073535fbf1cb_14.aspect check_073535fbf1cb_14.conduct = .yes) ∧
    (review check_073535fbf1cb_14 e = .wrongQualification ↔
      e.scope check_073535fbf1cb_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_073535fbf1cb_14.conduct = .yes ∧ e.qualification check_073535fbf1cb_14.aspect check_073535fbf1cb_14.conduct = .no) :=
  outcomes check_073535fbf1cb_14 e
example : tests check_073535fbf1cb_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二十条（节选）　清真食品的主辅原料，必须符合少数民族的习惯。
义务限定核对·依据或标准
-/
def check_6ff44c957235_20 : Rule :=
  ⟨"清真食品的主辅原料，必须", .basis, "符合少数民族的习惯"⟩
theorem rule_6ff44c957235_20 (e : Evidence) :
    (review check_6ff44c957235_20 e = .matched ↔
      e.scope check_6ff44c957235_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_6ff44c957235_20.conduct = .yes ∧ e.qualification check_6ff44c957235_20.aspect check_6ff44c957235_20.conduct = .yes) ∧
    (review check_6ff44c957235_20 e = .wrongQualification ↔
      e.scope check_6ff44c957235_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_6ff44c957235_20.conduct = .yes ∧ e.qualification check_6ff44c957235_20.aspect check_6ff44c957235_20.conduct = .no) :=
  outcomes check_6ff44c957235_20 e
example : tests check_6ff44c957235_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十五条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当依法依规开展与未成年人相关的服务和培训业务，并参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作，维护未成年人合法权益。
义务限定核对·依据或标准
-/
def check_c997d5bb5253_35 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当", .basis, "依法依规开展与未成年人相关的服务和培训业务，并参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作，维护未成年人合法权益"⟩
theorem rule_c997d5bb5253_35 (e : Evidence) :
    (review check_c997d5bb5253_35 e = .matched ↔
      e.scope check_c997d5bb5253_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_c997d5bb5253_35.conduct = .yes ∧ e.qualification check_c997d5bb5253_35.aspect check_c997d5bb5253_35.conduct = .yes) ∧
    (review check_c997d5bb5253_35 e = .wrongQualification ↔
      e.scope check_c997d5bb5253_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_c997d5bb5253_35.conduct = .yes ∧ e.qualification check_c997d5bb5253_35.aspect check_c997d5bb5253_35.conduct = .no) :=
  outcomes check_c997d5bb5253_35 e
example : tests check_c997d5bb5253_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第二十三条（节选）　选举村民委员会成员的所有选票应当在选举工作结束当天及时封存，交由乡、镇人民政府保管，至少保存至下一届村民委员会选举工作结束为止。
义务限定核对·时间地点或场合
-/
def check_c9dfe2428413_23 : Rule :=
  ⟨"选举村民委员会成员的所有选票应当", .occasion, "在选举工作结束当天及时封存，交由乡、镇人民政府保管，至少保存至下一届村民委员会选举工作结束为止"⟩
theorem rule_c9dfe2428413_23 (e : Evidence) :
    (review check_c9dfe2428413_23 e = .matched ↔
      e.scope check_c9dfe2428413_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9dfe2428413_23.conduct = .yes ∧ e.qualification check_c9dfe2428413_23.aspect check_c9dfe2428413_23.conduct = .yes) ∧
    (review check_c9dfe2428413_23 e = .wrongQualification ↔
      e.scope check_c9dfe2428413_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9dfe2428413_23.conduct = .yes ∧ e.qualification check_c9dfe2428413_23.aspect check_c9dfe2428413_23.conduct = .no) :=
  outcomes check_c9dfe2428413_23 e
example : tests check_c9dfe2428413_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十七条（节选）　被特许人应当向消费者明示商业特许经营合同中明确的消费者权益保护等内容。
义务限定核对·接收方
-/
def check_f4f5dee5a30b_47 : Rule :=
  ⟨"被特许人应当", .recipient, "向消费者明示商业特许经营合同中明确的消费者权益保护等内容"⟩
theorem rule_f4f5dee5a30b_47 (e : Evidence) :
    (review check_f4f5dee5a30b_47 e = .matched ↔
      e.scope check_f4f5dee5a30b_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_f4f5dee5a30b_47.conduct = .yes ∧ e.qualification check_f4f5dee5a30b_47.aspect check_f4f5dee5a30b_47.conduct = .yes) ∧
    (review check_f4f5dee5a30b_47 e = .wrongQualification ↔
      e.scope check_f4f5dee5a30b_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_f4f5dee5a30b_47.conduct = .yes ∧ e.qualification check_f4f5dee5a30b_47.aspect check_f4f5dee5a30b_47.conduct = .no) :=
  outcomes check_f4f5dee5a30b_47 e
example : tests check_f4f5dee5a30b_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三条（节选）　科普工作应当坚持政府推动、全民参与、社会协同、开放合作的原则，坚持科学精神，尊重科学原理，因地制宜建立有效的科普供给体系，营造尊重科学、崇尚创新的社会氛围。
义务限定核对·原则要求
-/
def check_0001d21d3106_3 : Rule :=
  ⟨"科普工作应当", .principle, "坚持政府推动、全民参与、社会协同、开放合作的原则，坚持科学精神，尊重科学原理，因地制宜建立有效的科普供给体系，营造尊重科学、崇尚创新的社会氛围"⟩
theorem rule_0001d21d3106_3 (e : Evidence) :
    (review check_0001d21d3106_3 e = .matched ↔
      e.scope check_0001d21d3106_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_0001d21d3106_3.conduct = .yes ∧ e.qualification check_0001d21d3106_3.aspect check_0001d21d3106_3.conduct = .yes) ∧
    (review check_0001d21d3106_3 e = .wrongQualification ↔
      e.scope check_0001d21d3106_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_0001d21d3106_3.conduct = .yes ∧ e.qualification check_0001d21d3106_3.aspect check_0001d21d3106_3.conduct = .no) :=
  outcomes check_0001d21d3106_3 e
example : tests check_0001d21d3106_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三条（节选）　市、区、乡镇、街道红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，是党和政府在人道领域的助手和联系群众的桥梁纽带，必须坚持中国共产党的领导，依照法律、法规和中国红十字会章程，遵循国际红十字和红新月运动基本原则，独立自主开展工作。
义务限定核对·原则要求
-/
def check_ed8919f13dc8_3 : Rule :=
  ⟨"市、区、乡镇、街道红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，是党和政府在人道领域的助手和联系群众的桥梁纽带，必须", .principle, "坚持中国共产党的领导，依照法律、法规和中国红十字会章程，遵循国际红十字和红新月运动基本原则，独立自主开展工作"⟩
theorem rule_ed8919f13dc8_3 (e : Evidence) :
    (review check_ed8919f13dc8_3 e = .matched ↔
      e.scope check_ed8919f13dc8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_ed8919f13dc8_3.conduct = .yes ∧ e.qualification check_ed8919f13dc8_3.aspect check_ed8919f13dc8_3.conduct = .yes) ∧
    (review check_ed8919f13dc8_3 e = .wrongQualification ↔
      e.scope check_ed8919f13dc8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_ed8919f13dc8_3.conduct = .yes ∧ e.qualification check_ed8919f13dc8_3.aspect check_ed8919f13dc8_3.conduct = .no) :=
  outcomes check_ed8919f13dc8_3 e
example : tests check_ed8919f13dc8_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十二条（节选）　船舶航行、停泊和作业，以及单位、个人从事船舶修造、拆解、装卸、打捞等与水域环境有关作业活动的，排放的噪声应当符合国家规定。
义务限定核对·依据或标准
-/
def check_9a97b3fe4cc8_12 : Rule :=
  ⟨"船舶航行、停泊和作业，以及单位、个人从事船舶修造、拆解、装卸、打捞等与水域环境有关作业活动的，排放的噪声应当", .basis, "符合国家规定"⟩
theorem rule_9a97b3fe4cc8_12 (e : Evidence) :
    (review check_9a97b3fe4cc8_12 e = .matched ↔
      e.scope check_9a97b3fe4cc8_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a97b3fe4cc8_12.conduct = .yes ∧ e.qualification check_9a97b3fe4cc8_12.aspect check_9a97b3fe4cc8_12.conduct = .yes) ∧
    (review check_9a97b3fe4cc8_12 e = .wrongQualification ↔
      e.scope check_9a97b3fe4cc8_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a97b3fe4cc8_12.conduct = .yes ∧ e.qualification check_9a97b3fe4cc8_12.aspect check_9a97b3fe4cc8_12.conduct = .no) :=
  outcomes check_9a97b3fe4cc8_12 e
example : tests check_9a97b3fe4cc8_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十二条（节选）　从事船舶燃料供受和散装液体污染危害性货物装卸、过驳作业的，作业双方应当在作业前对相关防污染措施进行确认，在作业过程中严格落实防污染措施。
义务限定核对·时间地点或场合
-/
def check_9a97b3fe4cc8_32 : Rule :=
  ⟨"从事船舶燃料供受和散装液体污染危害性货物装卸、过驳作业的，作业双方应当", .occasion, "在作业前对相关防污染措施进行确认，在作业过程中严格落实防污染措施"⟩
theorem rule_9a97b3fe4cc8_32 (e : Evidence) :
    (review check_9a97b3fe4cc8_32 e = .matched ↔
      e.scope check_9a97b3fe4cc8_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a97b3fe4cc8_32.conduct = .yes ∧ e.qualification check_9a97b3fe4cc8_32.aspect check_9a97b3fe4cc8_32.conduct = .yes) ∧
    (review check_9a97b3fe4cc8_32 e = .wrongQualification ↔
      e.scope check_9a97b3fe4cc8_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a97b3fe4cc8_32.conduct = .yes ∧ e.qualification check_9a97b3fe4cc8_32.aspect check_9a97b3fe4cc8_32.conduct = .no) :=
  outcomes check_9a97b3fe4cc8_32 e
example : tests check_9a97b3fe4cc8_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第二十八条（节选）　音像制品出租、放映单位用于经营的音像制品，必须向持有音像制品经营许可证的出版、批发或者零售单位购买。
义务限定核对·接收方
-/
def check_1b77d9107148_28 : Rule :=
  ⟨"音像制品出租、放映单位用于经营的音像制品，必须", .recipient, "向持有音像制品经营许可证的出版、批发或者零售单位购买"⟩
theorem rule_1b77d9107148_28 (e : Evidence) :
    (review check_1b77d9107148_28 e = .matched ↔
      e.scope check_1b77d9107148_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_1b77d9107148_28.conduct = .yes ∧ e.qualification check_1b77d9107148_28.aspect check_1b77d9107148_28.conduct = .yes) ∧
    (review check_1b77d9107148_28 e = .wrongQualification ↔
      e.scope check_1b77d9107148_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_1b77d9107148_28.conduct = .yes ∧ e.qualification check_1b77d9107148_28.aspect check_1b77d9107148_28.conduct = .no) :=
  outcomes check_1b77d9107148_28 e
example : tests check_1b77d9107148_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
