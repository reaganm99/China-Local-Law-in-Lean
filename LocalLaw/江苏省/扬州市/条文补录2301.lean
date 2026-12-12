import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第二十七条（节选）　市、县（市、区）人民政府和有关部门应当严格落实国家和省政务服务标准化、规范化、便利化的措施，编制政务服务事项标准化工作流程和办事指南并向社会公开。
并列公开核对
-/
def check_e58a39aaac9d_27 : Rule := ⟨"市、县（市、区）人民政府和有关部门", "严格落实国家和省政务服务标准化、规范化、便利化的措施，编制政务服务事项标准化工作流程和办事指南", .audience "向社会", "公开"⟩
theorem rule_e58a39aaac9d_27 (e : Evidence) :
    review check_e58a39aaac9d_27 e = .met ↔ fulfilled check_e58a39aaac9d_27 e :=
  met_iff check_e58a39aaac9d_27 e
example : tests check_e58a39aaac9d_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第三十九条（节选）　供电、供水、供气、供热、通信等公用企事业单位应当推行公开、透明的标准化服务，并提供延伸服务和一站式服务，
并列行为核对
-/
def check_e58a39aaac9d_39 : Rule := ⟨"供电、供水、供气、供热、通信等公用企事业单位", "推行公开、透明的标准化服务", .none, "提供延伸服务和一站式服务"⟩
theorem rule_e58a39aaac9d_39 (e : Evidence) :
    review check_e58a39aaac9d_39 e = .met ↔ fulfilled check_e58a39aaac9d_39 e :=
  met_iff check_e58a39aaac9d_39 e
example : tests check_e58a39aaac9d_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第四十四条（节选）　街道办事处（乡镇人民政府）应当针对老旧住宅小区的不同情况，分别制定基本物业服务实施方案，包括服务内容与标准、收费项目与标准、人员安排等，并在广泛征求业主意见后实施。
并列行为核对
-/
def check_e2d6534afc19_44 : Rule := ⟨"街道办事处（乡镇人民政府）", "针对老旧住宅小区的不同情况，分别制定基本物业服务实施方案，包括服务内容与标准、收费项目与标准、人员安排等", .none, "在广泛征求业主意见后实施"⟩
theorem rule_e2d6534afc19_44 (e : Evidence) :
    review check_e2d6534afc19_44 e = .met ↔ fulfilled check_e2d6534afc19_44 e :=
  met_iff check_e2d6534afc19_44 e
example : tests check_e2d6534afc19_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第三十三条（节选）　根据游客容量和公众需求，公园内应当合理设置座椅、园灯、厕所、垃圾箱等公共服务设施和医疗、消防等应急设施，并按照有关标准设置无障碍设施。
并列行为核对
-/
def check_8f2a63b7cb35_33 : Rule := ⟨"根据游客容量和公众需求，公园内", "合理设置座椅、园灯、厕所、垃圾箱等公共服务设施和医疗、消防等应急设施", .none, "按照有关标准设置无障碍设施"⟩
theorem rule_8f2a63b7cb35_33 (e : Evidence) :
    review check_8f2a63b7cb35_33 e = .met ↔ fulfilled check_8f2a63b7cb35_33 e :=
  met_iff check_8f2a63b7cb35_33 e
example : tests check_8f2a63b7cb35_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第二十六条（节选）　治理方案应当广泛征求意见，经本级人民政府同意后组织实施，并向社会公布。
并列公开核对
-/
def check_8833c3937c2f_26 : Rule := ⟨"治理方案", "广泛征求意见，经本级人民政府同意后组织实施", .audience "向社会", "公布"⟩
theorem rule_8833c3937c2f_26 (e : Evidence) :
    review check_8833c3937c2f_26 e = .met ↔ fulfilled check_8833c3937c2f_26 e :=
  met_iff check_8833c3937c2f_26 e
example : tests check_8833c3937c2f_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第三十一条（节选）　安全出口、疏散通道应当设置应急照明灯具，并在明显位置设置疏散指示标识。
并列行为核对
-/
def check_7479e7864e22_31 : Rule := ⟨"安全出口、疏散通道", "设置应急照明灯具", .none, "在明显位置设置疏散指示标识"⟩
theorem rule_7479e7864e22_31 (e : Evidence) :
    review check_7479e7864e22_31 e = .met ↔ fulfilled check_7479e7864e22_31 e :=
  met_iff check_7479e7864e22_31 e
example : tests check_7479e7864e22_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第七条（节选）　畜禽养殖场（小区）、畜禽养殖户是畜禽养殖污染防治责任主体，应当采取措施防止环境污染，对畜禽粪便、污水等进行资源化利用和无害化处理，并依法接受有关主管部门的监督检查。
并列依据核对
-/
def check_71acaa7a4db3_7 : Rule := ⟨"畜禽养殖场（小区）、畜禽养殖户是畜禽养殖污染防治责任主体，", "采取措施防止环境污染，对畜禽粪便、污水等进行资源化利用和无害化处理", .legalBasis "依法", "接受有关主管部门的监督检查"⟩
theorem rule_71acaa7a4db3_7 (e : Evidence) :
    review check_71acaa7a4db3_7 e = .met ↔ fulfilled check_71acaa7a4db3_7 e :=
  met_iff check_71acaa7a4db3_7 e
example : tests check_71acaa7a4db3_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
