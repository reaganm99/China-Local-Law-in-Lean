import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四十五条（节选）　违反本条例规定，在进行工资集体协商、签订和履行工资协议过程中，企业方妨碍、阻挠工会履行职责的，市、县级市、区总工会有权责令其限期改正；逾期不改的，由工会提请同级人力资源和社会保障行政部门予以处理。
后续条件和初始情形分开核对
-/
def check_6678eb062d16_45 : Rule :=
  ⟨"违反本条例规定，在进行工资集体协商、签订和履行工资协议过程中，企业方妨碍、阻挠工会履行职责的", "市、县级市、区总工会有权责令其限期改正", "逾期不改的", "由工会提请同级人力资源和社会保障行政部门予以处理", .later⟩
theorem rule_6678eb062d16_45 (e : Evidence) :
    ((review check_6678eb062d16_45 e).1 = .refer check_6678eb062d16_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6678eb062d16_45.first = .yes) ∧
    ((review check_6678eb062d16_45 e).2 = .refer check_6678eb062d16_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6678eb062d16_45.second = .yes ∧ additional check_6678eb062d16_45 e = .yes) :=
  review_iff check_6678eb062d16_45 e
set_option maxRecDepth 4096 in
example : tests check_6678eb062d16_45 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第二十四条（节选）　工会从事劳动法律监督的人员违反本条例的规定，不依法履行职责、损害劳动者合法权益的，由同级工会或者上级工会责令改正；情节严重的，取消其工会劳动法律监督员资格，由所在单位给予处分。
程度条件与前段情形分开核对
-/
def check_1537a836cdbf_24 : Rule :=
  ⟨"工会从事劳动法律监督的人员违反本条例的规定，不依法履行职责、损害劳动者合法权益的", "由同级工会或者上级工会责令改正", "情节严重的", "取消其工会劳动法律监督员资格，由所在单位给予处分", .degree⟩
theorem rule_1537a836cdbf_24 (e : Evidence) :
    ((review check_1537a836cdbf_24 e).1 = .refer check_1537a836cdbf_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1537a836cdbf_24.first = .yes) ∧
    ((review check_1537a836cdbf_24 e).2 = .refer check_1537a836cdbf_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1537a836cdbf_24.second = .yes ∧ additional check_1537a836cdbf_24 e = .yes) :=
  review_iff check_1537a836cdbf_24 e
set_option maxRecDepth 4096 in
example : tests check_1537a836cdbf_24 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第七条（节选）　房屋所有权人下落不明或者房屋权属不清的，房屋使用人为房屋安全责任人；没有房屋使用人的，房屋管理人为房屋安全责任人。
两处明示条件及对应事项核对
-/
def check_f073d67d341c_7 : Rule :=
  ⟨"房屋所有权人下落不明或者房屋权属不清的", "房屋使用人为房屋安全责任人", "没有房屋使用人的", "房屋管理人为房屋安全责任人", .independent⟩
theorem rule_f073d67d341c_7 (e : Evidence) :
    ((review check_f073d67d341c_7 e).1 = .refer check_f073d67d341c_7.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f073d67d341c_7.first = .yes) ∧
    ((review check_f073d67d341c_7 e).2 = .refer check_f073d67d341c_7.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f073d67d341c_7.second = .yes ∧ additional check_f073d67d341c_7 e = .yes) :=
  review_iff check_f073d67d341c_7 e
set_option maxRecDepth 4096 in
example : tests check_f073d67d341c_7 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第二十三条（节选）　市、县级市、区人民政府设立的非常设机构撤销时，有主管部门的，其档案向主管部门移交；无主管部门的，其档案向同级综合档案馆移交。
两处明示条件及对应事项核对
-/
def check_494774c1e335_23 : Rule :=
  ⟨"市、县级市、区人民政府设立的非常设机构撤销时，有主管部门的", "其档案向主管部门移交", "无主管部门的", "其档案向同级综合档案馆移交", .independent⟩
theorem rule_494774c1e335_23 (e : Evidence) :
    ((review check_494774c1e335_23 e).1 = .refer check_494774c1e335_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_494774c1e335_23.first = .yes) ∧
    ((review check_494774c1e335_23 e).2 = .refer check_494774c1e335_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_494774c1e335_23.second = .yes ∧ additional check_494774c1e335_23 e = .yes) :=
  review_iff check_494774c1e335_23 e
set_option maxRecDepth 4096 in
example : tests check_494774c1e335_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第十四条（节选）　业主委员会未按照业主大会议事规则组织召开业主大会会议的，街道办事处（镇人民政府）可以督促限期召开；业主委员会不能正常开展工作的，由街道办事处（镇人民政府）组织召开业主大会临时会议对业主委员会进行调整。
两处明示条件及对应事项核对
-/
def check_0ff0fc08b1af_14 : Rule :=
  ⟨"业主委员会未按照业主大会议事规则组织召开业主大会会议的", "街道办事处（镇人民政府）可以督促限期召开", "业主委员会不能正常开展工作的", "由街道办事处（镇人民政府）组织召开业主大会临时会议对业主委员会进行调整", .independent⟩
theorem rule_0ff0fc08b1af_14 (e : Evidence) :
    ((review check_0ff0fc08b1af_14 e).1 = .refer check_0ff0fc08b1af_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0ff0fc08b1af_14.first = .yes) ∧
    ((review check_0ff0fc08b1af_14 e).2 = .refer check_0ff0fc08b1af_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0ff0fc08b1af_14.second = .yes ∧ additional check_0ff0fc08b1af_14 e = .yes) :=
  review_iff check_0ff0fc08b1af_14 e
set_option maxRecDepth 4096 in
example : tests check_0ff0fc08b1af_14 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第四十一条（节选）　物业服务企业未按照合同约定、技术标准、专业技术规范等提供物业服务被认定为失信行为的，录入物业服务企业诚信信息系统；损害业主权益的，应当承担相应法律责任。
两处明示条件及对应事项核对
-/
def check_0ff0fc08b1af_41 : Rule :=
  ⟨"物业服务企业未按照合同约定、技术标准、专业技术规范等提供物业服务被认定为失信行为的", "录入物业服务企业诚信信息系统", "损害业主权益的", "应当承担相应法律责任", .independent⟩
theorem rule_0ff0fc08b1af_41 (e : Evidence) :
    ((review check_0ff0fc08b1af_41 e).1 = .refer check_0ff0fc08b1af_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0ff0fc08b1af_41.first = .yes) ∧
    ((review check_0ff0fc08b1af_41 e).2 = .refer check_0ff0fc08b1af_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0ff0fc08b1af_41.second = .yes ∧ additional check_0ff0fc08b1af_41 e = .yes) :=
  review_iff check_0ff0fc08b1af_41 e
set_option maxRecDepth 4096 in
example : tests check_0ff0fc08b1af_41 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
