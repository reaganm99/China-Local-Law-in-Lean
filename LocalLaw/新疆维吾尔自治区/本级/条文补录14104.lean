import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十九条（节选）　县级以上人民政府发展改革、交通运输、商务等部门应当推进交通基础设施建设，
推进职责核对
-/
def check_a23cba3fdac8_39 : Rule := ⟨"县级以上人民政府发展改革、交通运输、商务等部门", .promotion, "推进", "交通基础设施建设"⟩
theorem rule_a23cba3fdac8_39 (e : Evidence) :
    review check_a23cba3fdac8_39 e = .met ↔ fulfilled check_a23cba3fdac8_39 e :=
  met_iff check_a23cba3fdac8_39 e
example : tests check_a23cba3fdac8_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十六条（节选）　县级以上人民政府及有关部门应当支持经营主体发展对外贸易，
支持职责核对
-/
def check_a23cba3fdac8_46 : Rule := ⟨"县级以上人民政府及有关部门", .assistance, "支持", "经营主体发展对外贸易"⟩
theorem rule_a23cba3fdac8_46 (e : Evidence) :
    review check_a23cba3fdac8_46 e = .met ↔ fulfilled check_a23cba3fdac8_46 e :=
  met_iff check_a23cba3fdac8_46 e
example : tests check_a23cba3fdac8_46 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十六条（节选）　卫生计生部门应当组织开展去极端化宣传教育，
组织开展职责核对
-/
def check_5d58f533b518_26 : Rule := ⟨"卫生计生部门", .combined, "组织开展", "去极端化宣传教育"⟩
theorem rule_5d58f533b518_26 (e : Evidence) :
    review check_5d58f533b518_26 e = .met ↔ fulfilled check_5d58f533b518_26 e :=
  met_iff check_5d58f533b518_26 e
example : tests check_5d58f533b518_26 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十六条（节选）　县级以上人民政府应当组织有关部门统筹推进安全生产信息化、智能化建设，
组织职责核对
-/
def check_f852ae56985f_36 : Rule := ⟨"县级以上人民政府", .coordination, "组织", "有关部门统筹推进安全生产信息化、智能化建设"⟩
theorem rule_f852ae56985f_36 (e : Evidence) :
    review check_f852ae56985f_36 e = .met ↔ fulfilled check_f852ae56985f_36 e :=
  met_iff check_f852ae56985f_36 e
example : tests check_f852ae56985f_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第七条（节选）　县级以上国家安全领导机构应当加强人才队伍建设，
加强工作力度核对
-/
def check_3eae60db6476_7 : Rule := ⟨"县级以上国家安全领导机构", .strengthen, "加强", "人才队伍建设"⟩
theorem rule_3eae60db6476_7 (e : Evidence) :
    review check_3eae60db6476_7 e = .met ↔ fulfilled check_3eae60db6476_7 e :=
  met_iff check_3eae60db6476_7 e
example : tests check_3eae60db6476_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十六条（节选）　县级以上人民政府自然资源主管部门应当加强对地理信息安全的监督管理，
加强工作力度核对
-/
def check_4b95d4548d2d_36 : Rule := ⟨"县级以上人民政府自然资源主管部门", .strengthen, "加强", "对地理信息安全的监督管理"⟩
theorem rule_4b95d4548d2d_36 (e : Evidence) :
    review check_4b95d4548d2d_36 e = .met ↔ fulfilled check_4b95d4548d2d_36 e :=
  met_iff check_4b95d4548d2d_36 e
example : tests check_4b95d4548d2d_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十一条（节选）　家庭、学校、社会应当协同帮助未成年人增强网上信息识别和自我防范意识，
协同职责核对
-/
def check_fc88c3d63b66_21 : Rule := ⟨"家庭、学校、社会", .coordination, "协同", "帮助未成年人增强网上信息识别和自我防范意识"⟩
theorem rule_fc88c3d63b66_21 (e : Evidence) :
    review check_fc88c3d63b66_21 e = .met ↔ fulfilled check_fc88c3d63b66_21 e :=
  met_iff check_fc88c3d63b66_21 e
example : tests check_fc88c3d63b66_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十四条（节选）　县级以上人民政府及有关部门应当加强大气、水、土壤、自然生态、气象等数据资源的综合开发利用，
加强工作力度核对
-/
def check_2f1dadf24251_54 : Rule := ⟨"县级以上人民政府及有关部门", .strengthen, "加强", "大气、水、土壤、自然生态、气象等数据资源的综合开发利用"⟩
theorem rule_2f1dadf24251_54 (e : Evidence) :
    review check_2f1dadf24251_54 e = .met ↔ fulfilled check_2f1dadf24251_54 e :=
  met_iff check_2f1dadf24251_54 e
example : tests check_2f1dadf24251_54 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十二条（节选）　各级人民政府及有关部门应当推进社会诚信建设，
推进职责核对
-/
def check_e1a22fb29741_12 : Rule := ⟨"各级人民政府及有关部门", .promotion, "推进", "社会诚信建设"⟩
theorem rule_e1a22fb29741_12 (e : Evidence) :
    review check_e1a22fb29741_12 e = .met ↔ fulfilled check_e1a22fb29741_12 e :=
  met_iff check_e1a22fb29741_12 e
example : tests check_e1a22fb29741_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十三条（节选）　县级以上人民政府应当加强高标准农田建设，
加强工作力度核对
-/
def check_66cf3fe83bc4_13 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "高标准农田建设"⟩
theorem rule_66cf3fe83bc4_13 (e : Evidence) :
    review check_66cf3fe83bc4_13 e = .met ↔ fulfilled check_66cf3fe83bc4_13 e :=
  met_iff check_66cf3fe83bc4_13 e
example : tests check_66cf3fe83bc4_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十四条（节选）　通讯群组、论坛社区版块的建立者、管理者等应当加强对其成员发布信息的管理，
加强工作力度核对
-/
def check_d5b18d4c8fee_24 : Rule := ⟨"通讯群组、论坛社区版块的建立者、管理者等", .strengthen, "加强", "对其成员发布信息的管理"⟩
theorem rule_d5b18d4c8fee_24 (e : Evidence) :
    review check_d5b18d4c8fee_24 e = .met ↔ fulfilled check_d5b18d4c8fee_24 e :=
  met_iff check_d5b18d4c8fee_24 e
example : tests check_d5b18d4c8fee_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十八条（节选）　广播、电视、报刊、互联网等媒体应当加强对信息真实性的审核，
加强工作力度核对
-/
def check_d5b18d4c8fee_28 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .strengthen, "加强", "对信息真实性的审核"⟩
theorem rule_d5b18d4c8fee_28 (e : Evidence) :
    review check_d5b18d4c8fee_28 e = .met ↔ fulfilled check_d5b18d4c8fee_28 e :=
  met_iff check_d5b18d4c8fee_28 e
example : tests check_d5b18d4c8fee_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十四条（节选）　县级以上人民政府应当支持企业推行首席质量官制度，
支持职责核对
-/
def check_a65e1a4bdf0d_24 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "企业推行首席质量官制度"⟩
theorem rule_a65e1a4bdf0d_24 (e : Evidence) :
    review check_a65e1a4bdf0d_24 e = .met ↔ fulfilled check_a65e1a4bdf0d_24 e :=
  met_iff check_a65e1a4bdf0d_24 e
example : tests check_a65e1a4bdf0d_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十一条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他有关社会组织，应当协助各级人民政府及有关部门、人民检察院和人民法院做好预防未成年人犯罪工作。
协助职责核对
-/
def check_6ebf0ceac28a_11 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他有关社会组织，", .assistance, "协助", "各级人民政府及有关部门、人民检察院和人民法院做好预防未成年人犯罪工作"⟩
theorem rule_6ebf0ceac28a_11 (e : Evidence) :
    review check_6ebf0ceac28a_11 e = .met ↔ fulfilled check_6ebf0ceac28a_11 e :=
  met_iff check_6ebf0ceac28a_11 e
example : tests check_6ebf0ceac28a_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十二条（节选）　教育行政部门应当指导学校将预防未成年人犯罪教育列入教育教学计划，
指导职责核对
-/
def check_6ebf0ceac28a_22 : Rule := ⟨"教育行政部门", .assistance, "指导", "学校将预防未成年人犯罪教育列入教育教学计划"⟩
theorem rule_6ebf0ceac28a_22 (e : Evidence) :
    review check_6ebf0ceac28a_22 e = .met ↔ fulfilled check_6ebf0ceac28a_22 e :=
  met_iff check_6ebf0ceac28a_22 e
example : tests check_6ebf0ceac28a_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
