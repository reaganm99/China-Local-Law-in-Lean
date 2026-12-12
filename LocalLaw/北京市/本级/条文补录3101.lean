import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十九条（节选）　涉外仲裁案件，根据当事人约定或者仲裁地确定的仲裁程序适用法的规定，仲裁庭依当事人申请可以作出采取财产保全、证据保全、行为保全等措施的决定；
可选决策程序
-/
def check_fa5052356a3c_19 : Rule := ⟨"涉外仲裁案件，根据当事人约定或者仲裁地确定的仲裁程序适用法的规定，仲裁庭依当事人申请", none, none, .decision, "作出", "采取财产保全、证据保全、行为保全等措施的决定"⟩
theorem rule_fa5052356a3c_19 (e : Evidence) (c : Claim) :
    review check_fa5052356a3c_19 e c = .supported ↔ supported check_fa5052356a3c_19 e c :=
  supported_iff check_fa5052356a3c_19 e c
example : tests check_fa5052356a3c_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第十九条（节选）　乡、民族乡、镇人民代表大会举行会议时，主席团和本级人民政府可以提出属于本级人民代表大会职权范围内的议案，
可选申请及提议
-/
def check_e99c62bae113_19 : Rule := ⟨"乡、民族乡、镇人民代表大会举行会议时，主席团和本级人民政府", none, none, .request, "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_e99c62bae113_19 (e : Evidence) (c : Claim) :
    review check_e99c62bae113_19 e c = .supported ↔ supported check_e99c62bae113_19 e c :=
  supported_iff check_e99c62bae113_19 e c
example : tests check_e99c62bae113_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二十六条（节选）　乡、民族乡、镇人民代表大会举行会议时，本级人民政府领导人员列席会议，本行政区域内选出的区人民代表大会代表可以列席会议。
可选议事与提交程序
-/
def check_e99c62bae113_26 : Rule := ⟨"乡、民族乡、镇人民代表大会举行会议时，本级人民政府领导人员列席会议，本行政区域内选出的区人民代表大会代表", none, none, .convene, "列席", "会议"⟩
theorem rule_e99c62bae113_26 (e : Evidence) (c : Claim) :
    review check_e99c62bae113_26 e c = .supported ↔ supported check_e99c62bae113_26 e c :=
  supported_iff check_e99c62bae113_26 e c
example : tests check_e99c62bae113_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第三十九条（节选）　乡、民族乡、镇人民代表大会主席或者副主席，根据工作需要，可以列席本级人民政府的会议。
可选议事与提交程序
-/
def check_e99c62bae113_39 : Rule := ⟨"乡、民族乡、镇人民代表大会主席或者副主席，根据工作需要，", some "根据工作需要", none, .convene, "列席", "本级人民政府的会议"⟩
theorem rule_e99c62bae113_39 (e : Evidence) (c : Claim) :
    review check_e99c62bae113_39 e c = .supported ↔ supported check_e99c62bae113_39 e c :=
  supported_iff check_e99c62bae113_39 e c
example : tests check_e99c62bae113_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第二十四条（节选）　独生子女伤残、死亡的，其父母可以按照本市规定领取特别扶助金。
可选办理方式
-/
def check_5640cfd8d364_24 : Rule := ⟨"独生子女伤残、死亡的，其父母", none, some "按照本市规定", .method, "领取", "特别扶助金"⟩
theorem rule_5640cfd8d364_24 (e : Evidence) (c : Claim) :
    review check_5640cfd8d364_24 e c = .supported ↔ supported check_5640cfd8d364_24 e c :=
  supported_iff check_5640cfd8d364_24 e c
example : tests check_5640cfd8d364_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十八条（节选）　采用无记名按表决器方式进行表决，如果遇到表决器系统无法使用的情况，可以采用举手或者其他方式进行表决。
可选办理方式
-/
def check_95b0e28bf0f0_18 : Rule := ⟨"采用无记名按表决器方式进行表决，如果遇到表决器系统无法使用的情况，", none, none, .method, "采用", "举手或者其他方式进行表决"⟩
theorem rule_95b0e28bf0f0_18 (e : Evidence) (c : Claim) :
    review check_95b0e28bf0f0_18 e c = .supported ↔ supported check_95b0e28bf0f0_18 e c :=
  supported_iff check_95b0e28bf0f0_18 e c
example : tests check_95b0e28bf0f0_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十八条（节选）　主任会议可以决定将报告交有关的专门委员会审议或者常务委员会有关工作机构研究，
可选决策程序
-/
def check_69b9fa6a7fff_28 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将报告交有关的专门委员会审议或者常务委员会有关工作机构研究"⟩
theorem rule_69b9fa6a7fff_28 (e : Evidence) (c : Claim) :
    review check_69b9fa6a7fff_28 e c = .supported ↔ supported check_69b9fa6a7fff_28 e c :=
  supported_iff check_69b9fa6a7fff_28 e c
example : tests check_69b9fa6a7fff_28 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第五条（节选）　必要时，主任会议可以决定将有关专题调查研究报告提请常务委员会审议。
可选决策程序
-/
def check_c1a93b6a9d2c_5 : Rule := ⟨"必要时，主任会议", some "必要时", none, .decision, "决定", "将有关专题调查研究报告提请常务委员会审议"⟩
theorem rule_c1a93b6a9d2c_5 (e : Evidence) (c : Claim) :
    review check_c1a93b6a9d2c_5 e c = .supported ↔ supported check_c1a93b6a9d2c_5 e c :=
  supported_iff check_c1a93b6a9d2c_5 e c
example : tests check_c1a93b6a9d2c_5 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十四条（节选）　市人民代表大会在必要的时候，可以举行秘密会议。
可选议事与提交程序
-/
def check_0c0e9e376f6f_24 : Rule := ⟨"市人民代表大会在必要的时候，", none, none, .convene, "举行", "秘密会议"⟩
theorem rule_0c0e9e376f6f_24 (e : Evidence) (c : Claim) :
    review check_0c0e9e376f6f_24 e c = .supported ↔ supported check_0c0e9e376f6f_24 e c :=
  supported_iff check_0c0e9e376f6f_24 e c
example : tests check_0c0e9e376f6f_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十七条（节选）　专门委员会审议的时候，可以邀请提案人列席会议、发表意见。
可选委托、授权及邀请
-/
def check_0c0e9e376f6f_27 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议、发表意见"⟩
theorem rule_0c0e9e376f6f_27 (e : Evidence) (c : Claim) :
    review check_0c0e9e376f6f_27 e c = .supported ↔ supported check_0c0e9e376f6f_27 e c :=
  supported_iff check_0c0e9e376f6f_27 e c
example : tests check_0c0e9e376f6f_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十一条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的时候，可以邀请有关方面的代表和专家列席会议、发表意见。
可选委托、授权及邀请
-/
def check_0c0e9e376f6f_31 : Rule := ⟨"专门委员会审议议案和有关报告，涉及专门性问题的时候，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议、发表意见"⟩
theorem rule_0c0e9e376f6f_31 (e : Evidence) (c : Claim) :
    review check_0c0e9e376f6f_31 e c = .supported ↔ supported check_0c0e9e376f6f_31 e c :=
  supported_iff check_0c0e9e376f6f_31 e c
example : tests check_0c0e9e376f6f_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十六条（节选）　市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市高级人民法院、市人民检察院向会议提出工作报告，经各代表团审议后，会议可以作出相应的决议。
可选决策程序
-/
def check_0c0e9e376f6f_36 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市高级人民法院、市人民检察院向会议提出工作报告，经各代表团审议后，会议", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_0c0e9e376f6f_36 (e : Evidence) (c : Claim) :
    review check_0c0e9e376f6f_36 e c = .supported ↔ supported check_0c0e9e376f6f_36 e c :=
  supported_iff check_0c0e9e376f6f_36 e c
example : tests check_0c0e9e376f6f_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十条（节选）　市和区、县人民政府根据需要经批准可以组织防空警报试鸣，
可选组织及规划
-/
def check_233cc09763ac_30 : Rule := ⟨"市和区、县人民政府根据需要经批准", none, none, .organization, "组织", "防空警报试鸣"⟩
theorem rule_233cc09763ac_30 (e : Evidence) (c : Claim) :
    review check_233cc09763ac_30 e c = .supported ↔ supported check_233cc09763ac_30 e c :=
  supported_iff check_233cc09763ac_30 e c
example : tests check_233cc09763ac_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第五十五条（节选）　经营主体在申请设立登记时，可以一并提出相关行政许可申请，
可选申请及提议
-/
def check_00d0640f5c72_55 : Rule := ⟨"经营主体在申请设立登记时，", none, some "一并", .request, "提出", "相关行政许可申请"⟩
theorem rule_00d0640f5c72_55 (e : Evidence) (c : Claim) :
    review check_00d0640f5c72_55 e c = .supported ↔ supported check_00d0640f5c72_55 e c :=
  supported_iff check_00d0640f5c72_55 e c
example : tests check_00d0640f5c72_55 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第十八条（节选）　承租人申领居住证，办理积分落户、子女入学、公积金提取等公共服务事项需要提交住房租赁合同的，可以提交住房租赁合同登记备案编号，
可选议事与提交程序
-/
def check_22d355d9b812_18 : Rule := ⟨"承租人申领居住证，办理积分落户、子女入学、公积金提取等公共服务事项需要提交住房租赁合同的，", none, none, .convene, "提交", "住房租赁合同登记备案编号"⟩
theorem rule_22d355d9b812_18 (e : Evidence) (c : Claim) :
    review check_22d355d9b812_18 e c = .supported ↔ supported check_22d355d9b812_18 e c :=
  supported_iff check_22d355d9b812_18 e c
example : tests check_22d355d9b812_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第十一条（节选）　单位自职务科技成果在本单位登记后无正当理由超过一年未组织实施转化的，科技成果完成人可以自行投资实施或者与他人合作实施转化，
可选组织及规划
-/
def check_832c2986d018_11 : Rule := ⟨"单位自职务科技成果在本单位登记后无正当理由超过一年未组织实施转化的，科技成果完成人", none, some "自行", .organization, "投资", "实施或者与他人合作实施转化"⟩
theorem rule_832c2986d018_11 (e : Evidence) (c : Claim) :
    review check_832c2986d018_11 e c = .supported ↔ supported check_832c2986d018_11 e c :=
  supported_iff check_832c2986d018_11 e c
example : tests check_832c2986d018_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二十七条（节选）　信访人可以委托代理人提出信访请求。
可选委托、授权及邀请
-/
def check_dc11849470fc_27 : Rule := ⟨"信访人", none, none, .entrust, "委托", "代理人提出信访请求"⟩
theorem rule_dc11849470fc_27 (e : Evidence) (c : Claim) :
    review check_dc11849470fc_27 e c = .supported ↔ supported check_dc11849470fc_27 e c :=
  supported_iff check_dc11849470fc_27 e c
example : tests check_dc11849470fc_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第四十一条（节选）　人民政府及其工作部门对于重大、复杂、疑难的信访事项，可以依照规定程序举行听证。
可选议事与提交程序
-/
def check_dc11849470fc_41 : Rule := ⟨"人民政府及其工作部门对于重大、复杂、疑难的信访事项，", none, some "依照规定程序", .convene, "举行", "听证"⟩
theorem rule_dc11849470fc_41 (e : Evidence) (c : Claim) :
    review check_dc11849470fc_41 e c = .supported ↔ supported check_dc11849470fc_41 e c :=
  supported_iff check_dc11849470fc_41 e c
example : tests check_dc11849470fc_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第五十三条（节选）　乡道、村道的大修工程可以采取招标方式确定养护作业单位，
可选办理方式
-/
def check_45c91a7b44e6_53 : Rule := ⟨"乡道、村道的大修工程", none, none, .method, "采取", "招标方式确定养护作业单位"⟩
theorem rule_45c91a7b44e6_53 (e : Evidence) (c : Claim) :
    review check_45c91a7b44e6_53 e c = .supported ↔ supported check_45c91a7b44e6_53 e c :=
  supported_iff check_45c91a7b44e6_53 e c
example : tests check_45c91a7b44e6_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第三十条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_8d2ac0144783_30 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_8d2ac0144783_30 (e : Evidence) (c : Claim) :
    review check_8d2ac0144783_30 e c = .supported ↔ supported check_8d2ac0144783_30 e c :=
  supported_iff check_8d2ac0144783_30 e c
example : tests check_8d2ac0144783_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第三十二条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8d2ac0144783_32 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_8d2ac0144783_32 (e : Evidence) (c : Claim) :
    review check_8d2ac0144783_32 e c = .supported ↔ supported check_8d2ac0144783_32 e c :=
  supported_iff check_8d2ac0144783_32 e c
example : tests check_8d2ac0144783_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六十七条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以组织对有关地方性法规或者法规中有关规定进行立法后评估，
可选组织及规划
-/
def check_8d2ac0144783_67 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", none, none, .organization, "组织", "对有关地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_8d2ac0144783_67 (e : Evidence) (c : Claim) :
    review check_8d2ac0144783_67 e c = .supported ↔ supported check_8d2ac0144783_67 e c :=
  supported_iff check_8d2ac0144783_67 e c
example : tests check_8d2ac0144783_67 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第七十一条（节选）　重要立法项目，可以组建起草专班，
可选组织及规划
-/
def check_8d2ac0144783_71 : Rule := ⟨"重要立法项目，", none, none, .organization, "组建", "起草专班"⟩
theorem rule_8d2ac0144783_71 (e : Evidence) (c : Claim) :
    review check_8d2ac0144783_71 e c = .supported ↔ supported check_8d2ac0144783_71 e c :=
  supported_iff check_8d2ac0144783_71 e c
example : tests check_8d2ac0144783_71 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第三十二条（节选）　原籍在本市或者出国前在本市居住的旅居国外的中华人民共和国公民，选举期间在本市的，可以参加本市的选举。
可选议事与提交程序
-/
def check_ca5e1d356da0_32 : Rule := ⟨"原籍在本市或者出国前在本市居住的旅居国外的中华人民共和国公民，选举期间在本市的，", none, none, .convene, "参加", "本市的选举"⟩
theorem rule_ca5e1d356da0_32 (e : Evidence) (c : Claim) :
    review check_ca5e1d356da0_32 e c = .supported ↔ supported check_ca5e1d356da0_32 e c :=
  supported_iff check_ca5e1d356da0_32 e c
example : tests check_ca5e1d356da0_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第二十九条（节选）　司法行政部门根据需要可以委托第三方对司法鉴定机构、司法鉴定人从事司法鉴定业务情况进行评估。
可选委托、授权及邀请
-/
def check_366595abd7c7_29 : Rule := ⟨"司法行政部门根据需要", none, none, .entrust, "委托", "第三方对司法鉴定机构、司法鉴定人从事司法鉴定业务情况进行评估"⟩
theorem rule_366595abd7c7_29 (e : Evidence) (c : Claim) :
    review check_366595abd7c7_29 e c = .supported ↔ supported check_366595abd7c7_29 e c :=
  supported_iff check_366595abd7c7_29 e c
example : tests check_366595abd7c7_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第十五条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织本级人民代表大会常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_40a96db71e92_15 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人民代表大会常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_40a96db71e92_15 (e : Evidence) (c : Claim) :
    review check_40a96db71e92_15 e c = .supported ↔ supported check_40a96db71e92_15 e c :=
  supported_iff check_40a96db71e92_15 e c
example : tests check_40a96db71e92_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第二十二条（节选）　常务委员会主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_40a96db71e92_22 : Rule := ⟨"常务委员会主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_40a96db71e92_22 (e : Evidence) (c : Claim) :
    review check_40a96db71e92_22 e c = .supported ↔ supported check_40a96db71e92_22 e c :=
  supported_iff check_40a96db71e92_22 e c
example : tests check_40a96db71e92_22 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三十三条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_40a96db71e92_33 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_40a96db71e92_33 (e : Evidence) (c : Claim) :
    review check_40a96db71e92_33 e c = .supported ↔ supported check_40a96db71e92_33 e c :=
  supported_iff check_40a96db71e92_33 e c
example : tests check_40a96db71e92_33 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三十八条（节选）　执法检查组可以采取座谈会、实地检查、第三方评估、问卷调查或者抽查等方式深入了解情况，
可选办理方式
-/
def check_40a96db71e92_38 : Rule := ⟨"执法检查组", none, none, .method, "采取", "座谈会、实地检查、第三方评估、问卷调查或者抽查等方式深入了解情况"⟩
theorem rule_40a96db71e92_38 (e : Evidence) (c : Claim) :
    review check_40a96db71e92_38 e c = .supported ↔ supported check_40a96db71e92_38 e c :=
  supported_iff check_40a96db71e92_38 e c
example : tests check_40a96db71e92_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十五条（节选）　常务委员会主任会议可以决定将人民政府、监察委员会、人民法院、人民检察院对执法检查报告及审议意见研究处理情况，
可选决策程序
-/
def check_40a96db71e92_45 : Rule := ⟨"常务委员会主任会议", none, none, .decision, "决定", "将人民政府、监察委员会、人民法院、人民检察院对执法检查报告及审议意见研究处理情况"⟩
theorem rule_40a96db71e92_45 (e : Evidence) (c : Claim) :
    review check_40a96db71e92_45 e c = .supported ↔ supported check_40a96db71e92_45 e c :=
  supported_iff check_40a96db71e92_45 e c
example : tests check_40a96db71e92_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十二条（节选）　区人民政府或者实施主体在项目纳入城市更新计划后，在项目主体、招标内容和资金来源等条件基本确定的前提下，可以依法开展勘察设计招标等工作。
可选组织及规划
-/
def check_491eeed24ef3_42 : Rule := ⟨"区人民政府或者实施主体在项目纳入城市更新计划后，在项目主体、招标内容和资金来源等条件基本确定的前提下，", none, some "依法", .organization, "开展", "勘察设计招标等工作"⟩
theorem rule_491eeed24ef3_42 (e : Evidence) (c : Claim) :
    review check_491eeed24ef3_42 e c = .supported ↔ supported check_491eeed24ef3_42 e c :=
  supported_iff check_491eeed24ef3_42 e c
example : tests check_491eeed24ef3_42 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十一条（节选）　外商投资企业聘用的外籍和香港、澳门、台湾人才，可以按照国家规定适用经常项目下外汇业务便利化措施。
可选办理方式
-/
def check_2139762f0f55_21 : Rule := ⟨"外商投资企业聘用的外籍和香港、澳门、台湾人才，", none, some "按照国家规定", .method, "适用", "经常项目下外汇业务便利化措施"⟩
theorem rule_2139762f0f55_21 (e : Evidence) (c : Claim) :
    review check_2139762f0f55_21 e c = .supported ↔ supported check_2139762f0f55_21 e c :=
  supported_iff check_2139762f0f55_21 e c
example : tests check_2139762f0f55_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第十五条（节选）　小型、微型企业等规模较小的生产经营单位，根据本单位实际，可以制定综合性的安全生产规章制度。
可选组织及规划
-/
def check_714a6aeecc12_15 : Rule := ⟨"小型、微型企业等规模较小的生产经营单位，根据本单位实际，", none, none, .organization, "制定", "综合性的安全生产规章制度"⟩
theorem rule_714a6aeecc12_15 (e : Evidence) (c : Claim) :
    review check_714a6aeecc12_15 e c = .supported ↔ supported check_714a6aeecc12_15 e c :=
  supported_iff check_714a6aeecc12_15 e c
example : tests check_714a6aeecc12_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第二十二条（节选）　成员大会可以委托有关审计机构对本社的财务进行年度审计、专项审计和换届、离任审计。
可选委托、授权及邀请
-/
def check_964a54902e2e_22 : Rule := ⟨"成员大会", none, none, .entrust, "委托", "有关审计机构对本社的财务进行年度审计、专项审计和换届、离任审计"⟩
theorem rule_964a54902e2e_22 (e : Evidence) (c : Claim) :
    review check_964a54902e2e_22 e c = .supported ↔ supported check_964a54902e2e_22 e c :=
  supported_iff check_964a54902e2e_22 e c
example : tests check_964a54902e2e_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第四十一条（节选）　农民专业合作社可以组织成员依法开展内部资金互助服务，
可选组织及规划
-/
def check_964a54902e2e_41 : Rule := ⟨"农民专业合作社", none, none, .organization, "组织", "成员依法开展内部资金互助服务"⟩
theorem rule_964a54902e2e_41 (e : Evidence) (c : Claim) :
    review check_964a54902e2e_41 e c = .supported ↔ supported check_964a54902e2e_41 e c :=
  supported_iff check_964a54902e2e_41 e c
example : tests check_964a54902e2e_41 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第二十条（节选）　区域或者行业工会与相应的企业组织可以按照国家和本市有关规定，签订区域性或者行业性的女职工特殊保护的集体合同。
可选办理方式
-/
def check_608c67bfe4b5_20 : Rule := ⟨"区域或者行业工会与相应的企业组织", none, some "按照国家和本市有关规定", .method, "签订", "区域性或者行业性的女职工特殊保护的集体合同"⟩
theorem rule_608c67bfe4b5_20 (e : Evidence) (c : Claim) :
    review check_608c67bfe4b5_20 e c = .supported ↔ supported check_608c67bfe4b5_20 e c :=
  supported_iff check_608c67bfe4b5_20 e c
example : tests check_608c67bfe4b5_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第六条（节选）　归侨、侨眷可以依法组织其他社会团体。
可选组织及规划
-/
def check_5a30ec14cc75_6 : Rule := ⟨"归侨、侨眷", none, some "依法", .organization, "组织", "其他社会团体"⟩
theorem rule_5a30ec14cc75_6 (e : Evidence) (c : Claim) :
    review check_5a30ec14cc75_6 e c = .supported ↔ supported check_5a30ec14cc75_6 e c :=
  supported_iff check_5a30ec14cc75_6 e c
example : tests check_5a30ec14cc75_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十七条（节选）　单位和公民持有介绍信或者身份证、工作证等合法证明，可以利用综合档案馆和专门档案馆开放的档案。
可选办理方式
-/
def check_0a6927abf77a_27 : Rule := ⟨"单位和公民持有介绍信或者身份证、工作证等合法证明，", none, none, .method, "利用", "综合档案馆和专门档案馆开放的档案"⟩
theorem rule_0a6927abf77a_27 (e : Evidence) (c : Claim) :
    review check_0a6927abf77a_27 e c = .supported ↔ supported check_0a6927abf77a_27 e c :=
  supported_iff check_0a6927abf77a_27 e c
example : tests check_0a6927abf77a_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第十三条（节选）　红十字会为开展救助工作，可以进行社会募捐活动。
可选办理方式
-/
def check_660db7bdec4b_13 : Rule := ⟨"红十字会为开展救助工作，", none, none, .method, "进行", "社会募捐活动"⟩
theorem rule_660db7bdec4b_13 (e : Evidence) (c : Claim) :
    review check_660db7bdec4b_13 e c = .supported ↔ supported check_660db7bdec4b_13 e c :=
  supported_iff check_660db7bdec4b_13 e c
example : tests check_660db7bdec4b_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第十九条（节选）　少数民族公民较集中的地区，根据少数民族的特点和需要，经有关部门批准，可以设置民族学校和托幼园（所）。
可选组织及规划
-/
def check_3a418b23f3a3_19 : Rule := ⟨"少数民族公民较集中的地区，根据少数民族的特点和需要，经有关部门批准，", some "经有关部门批准", none, .organization, "设置", "民族学校和托幼园（所）"⟩
theorem rule_3a418b23f3a3_19 (e : Evidence) (c : Claim) :
    review check_3a418b23f3a3_19 e c = .supported ↔ supported check_3a418b23f3a3_19 e c :=
  supported_iff check_3a418b23f3a3_19 e c
example : tests check_3a418b23f3a3_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以协商解决或者通过志愿服务行业组织、人民调解组织予以调解，
可选办理方式
-/
def check_1c2eccfbe339_30 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", none, none, .method, "协商", "解决或者通过志愿服务行业组织、人民调解组织予以调解"⟩
theorem rule_1c2eccfbe339_30 (e : Evidence) (c : Claim) :
    review check_1c2eccfbe339_30 e c = .supported ↔ supported check_1c2eccfbe339_30 e c :=
  supported_iff check_1c2eccfbe339_30 e c
example : tests check_1c2eccfbe339_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第三十条（节选）　经房屋建筑使用安全责任人同意，房屋建筑使用人、受托管理的单位或者个人、利害关系人可以委托房屋安全鉴定机构进行房屋建筑安全评估、安全鉴定。
可选委托、授权及邀请
-/
def check_0358d2cfdd3e_30 : Rule := ⟨"经房屋建筑使用安全责任人同意，房屋建筑使用人、受托管理的单位或者个人、利害关系人", some "经房屋建筑使用安全责任人同意", none, .entrust, "委托", "房屋安全鉴定机构进行房屋建筑安全评估、安全鉴定"⟩
theorem rule_0358d2cfdd3e_30 (e : Evidence) (c : Claim) :
    review check_0358d2cfdd3e_30 e c = .supported ↔ supported check_0358d2cfdd3e_30 e c :=
  supported_iff check_0358d2cfdd3e_30 e c
example : tests check_0358d2cfdd3e_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二十一条（节选）　技术合同经认定登记，当事人可以按照国家和本市的规定享受优惠政策。
可选办理方式
-/
def check_c045ca4c6261_21 : Rule := ⟨"技术合同经认定登记，当事人", none, some "按照国家和本市的规定", .method, "享受", "优惠政策"⟩
theorem rule_c045ca4c6261_21 (e : Evidence) (c : Claim) :
    review check_c045ca4c6261_21 e c = .supported ↔ supported check_c045ca4c6261_21 e c :=
  supported_iff check_c045ca4c6261_21 e c
example : tests check_c045ca4c6261_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二十三条（节选）　以技术开发、技术转让、技术许可、技术咨询、技术服务为内容的技术承包和技术产权交易合同，可以根据合同内容确定合同的类型，
可选决策程序
-/
def check_c045ca4c6261_23 : Rule := ⟨"以技术开发、技术转让、技术许可、技术咨询、技术服务为内容的技术承包和技术产权交易合同，", none, some "根据合同内容", .decision, "确定", "合同的类型"⟩
theorem rule_c045ca4c6261_23 (e : Evidence) (c : Claim) :
    review check_c045ca4c6261_23 e c = .supported ↔ supported check_c045ca4c6261_23 e c :=
  supported_iff check_c045ca4c6261_23 e c
example : tests check_c045ca4c6261_23 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十五条（节选）　对不文明行为采用拍照、录音、录像等形式所做的合法记录，可以提交行政执法部门作为执法的参考。
可选议事与提交程序
-/
def check_f169fc7964b5_35 : Rule := ⟨"对不文明行为采用拍照、录音、录像等形式所做的合法记录，", none, none, .convene, "提交", "行政执法部门作为执法的参考"⟩
theorem rule_f169fc7964b5_35 (e : Evidence) (c : Claim) :
    review check_f169fc7964b5_35 e c = .supported ↔ supported check_f169fc7964b5_35 e c :=
  supported_iff check_f169fc7964b5_35 e c
example : tests check_f169fc7964b5_35 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四十二条（节选）　旅游客运经营者和旅行社可以利用具有旅游客运资质的自有车辆，
可选办理方式
-/
def check_4c578a87a59e_42 : Rule := ⟨"旅游客运经营者和旅行社", none, none, .method, "利用", "具有旅游客运资质的自有车辆"⟩
theorem rule_4c578a87a59e_42 (e : Evidence) (c : Claim) :
    review check_4c578a87a59e_42 e c = .supported ↔ supported check_4c578a87a59e_42 e c :=
  supported_iff check_4c578a87a59e_42 e c
example : tests check_4c578a87a59e_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五十条（节选）　旅游者通过网络交易平台购买旅游产品或者服务，其合法权益受到损害的，可以要求销售者或者服务者赔偿。
可选申请及提议
-/
def check_4c578a87a59e_50 : Rule := ⟨"旅游者通过网络交易平台购买旅游产品或者服务，其合法权益受到损害的，", none, none, .request, "要求", "销售者或者服务者赔偿"⟩
theorem rule_4c578a87a59e_50 (e : Evidence) (c : Claim) :
    review check_4c578a87a59e_50 e c = .supported ↔ supported check_4c578a87a59e_50 e c :=
  supported_iff check_4c578a87a59e_50 e c
example : tests check_4c578a87a59e_50 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第三十条（节选）　居住小区在居民委员会、村民委员会的指导下，可以成立停车自治组织，
可选组织及规划
-/
def check_68a446d89fc1_30 : Rule := ⟨"居住小区在居民委员会、村民委员会的指导下，", none, none, .organization, "成立", "停车自治组织"⟩
theorem rule_68a446d89fc1_30 (e : Evidence) (c : Claim) :
    review check_68a446d89fc1_30 e c = .supported ↔ supported check_68a446d89fc1_30 e c :=
  supported_iff check_68a446d89fc1_30 e c
example : tests check_68a446d89fc1_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十九条（节选）　本市就涉及永定河流域的水污染物排放地方标准加强与天津市、河北省的沟通协商，对国家水污染物排放标准中未作规定的项目，可以制定地方水污染物排放标准；
可选组织及规划
-/
def check_a1d28a3cc3d7_59 : Rule := ⟨"本市就涉及永定河流域的水污染物排放地方标准加强与天津市、河北省的沟通协商，对国家水污染物排放标准中未作规定的项目，", none, none, .organization, "制定", "地方水污染物排放标准"⟩
theorem rule_a1d28a3cc3d7_59 (e : Evidence) (c : Claim) :
    review check_a1d28a3cc3d7_59 e c = .supported ↔ supported check_a1d28a3cc3d7_59 e c :=
  supported_iff check_a1d28a3cc3d7_59 e c
example : tests check_a1d28a3cc3d7_59 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二十二条（节选）　具有一定规模和景观价值，适宜开展生态展示、科普教育、生态旅游等活动的湿地，可以设立湿地公园。
可选组织及规划
-/
def check_89753a224609_22 : Rule := ⟨"具有一定规模和景观价值，适宜开展生态展示、科普教育、生态旅游等活动的湿地，", none, none, .organization, "设立", "湿地公园"⟩
theorem rule_89753a224609_22 (e : Evidence) (c : Claim) :
    review check_89753a224609_22 e c = .supported ↔ supported check_89753a224609_22 e c :=
  supported_iff check_89753a224609_22 e c
example : tests check_89753a224609_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第十五条（节选）　市人民政府为了保障公共安全的需要，可以根据燃气发展和燃气管网建设情况，制定瓶装液化石油气的替代措施，
可选组织及规划
-/
def check_5f15951357a5_15 : Rule := ⟨"市人民政府为了保障公共安全的需要，", none, some "根据燃气发展和燃气管网建设情况", .organization, "制定", "瓶装液化石油气的替代措施"⟩
theorem rule_5f15951357a5_15 (e : Evidence) (c : Claim) :
    review check_5f15951357a5_15 e c = .supported ↔ supported check_5f15951357a5_15 e c :=
  supported_iff check_5f15951357a5_15 e c
example : tests check_5f15951357a5_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第三十八条（节选）　业主大会可以委托街道办事处、乡镇人民政府或者居民委员会、村民委员会代为保管业主大会印章；
可选委托、授权及邀请
-/
def check_f6387d871123_38 : Rule := ⟨"业主大会", none, none, .entrust, "委托", "街道办事处、乡镇人民政府或者居民委员会、村民委员会代为保管业主大会印章"⟩
theorem rule_f6387d871123_38 (e : Evidence) (c : Claim) :
    review check_f6387d871123_38 e c = .supported ↔ supported check_f6387d871123_38 e c :=
  supported_iff check_f6387d871123_38 e c
example : tests check_f6387d871123_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第五十条（节选）　区人民政府可以建立农村地区生活垃圾收集运输队伍，
可选组织及规划
-/
def check_1cbc7a1b3f49_50 : Rule := ⟨"区人民政府", none, none, .organization, "建立", "农村地区生活垃圾收集运输队伍"⟩
theorem rule_1cbc7a1b3f49_50 (e : Evidence) (c : Claim) :
    review check_1cbc7a1b3f49_50 e c = .supported ↔ supported check_1cbc7a1b3f49_50 e c :=
  supported_iff check_1cbc7a1b3f49_50 e c
example : tests check_1cbc7a1b3f49_50 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第四十三条（节选）　符合国家规定条件的创新型种业企业，可以按照规定享受国家支持科技创新的研发费用税前加计扣除等税收优惠政策。
可选办理方式
-/
def check_ea7d5f1b9db0_43 : Rule := ⟨"符合国家规定条件的创新型种业企业，", none, some "按照规定", .method, "享受", "国家支持科技创新的研发费用税前加计扣除等税收优惠政策"⟩
theorem rule_ea7d5f1b9db0_43 (e : Evidence) (c : Claim) :
    review check_ea7d5f1b9db0_43 e c = .supported ↔ supported check_ea7d5f1b9db0_43 e c :=
  supported_iff check_ea7d5f1b9db0_43 e c
example : tests check_ea7d5f1b9db0_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第三十二条（节选）　本市以发展科学、教育为宗旨的基金会可以设立科普发展专项资金，
可选组织及规划
-/
def check_d02355c26278_32 : Rule := ⟨"本市以发展科学、教育为宗旨的基金会", none, none, .organization, "设立", "科普发展专项资金"⟩
theorem rule_d02355c26278_32 (e : Evidence) (c : Claim) :
    review check_d02355c26278_32 e c = .supported ↔ supported check_d02355c26278_32 e c :=
  supported_iff check_d02355c26278_32 e c
example : tests check_d02355c26278_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第三十三条（节选）　出版科技类图书、期刊，依照国家有关规定，可以享受税收优惠政策。
可选办理方式
-/
def check_d02355c26278_33 : Rule := ⟨"出版科技类图书、期刊，依照国家有关规定，", none, none, .method, "享受", "税收优惠政策"⟩
theorem rule_d02355c26278_33 (e : Evidence) (c : Claim) :
    review check_d02355c26278_33 e c = .supported ↔ supported check_d02355c26278_33 e c :=
  supported_iff check_d02355c26278_33 e c
example : tests check_d02355c26278_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四十一条（节选）　因重大或者特别重大突发事件影响正常供水的或者用水量达到日供水能力百分之九十时，经市人民政府批准，可以采取限制性用水措施。
可选办理方式
-/
def check_a06122e15e49_41 : Rule := ⟨"因重大或者特别重大突发事件影响正常供水的或者用水量达到日供水能力百分之九十时，经市人民政府批准，", some "经市人民政府批准", none, .method, "采取", "限制性用水措施"⟩
theorem rule_a06122e15e49_41 (e : Evidence) (c : Claim) :
    review check_a06122e15e49_41 e c = .supported ↔ supported check_a06122e15e49_41 e c :=
  supported_iff check_a06122e15e49_41 e c
example : tests check_a06122e15e49_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四十五条（节选）　街道办事处可以组织辖区单位、居民对辖区水、电、气、热、电信等公共服务企业的服务情况进行评价，
可选组织及规划
-/
def check_bb64a57ec8c1_45 : Rule := ⟨"街道办事处", none, none, .organization, "组织", "辖区单位、居民对辖区水、电、气、热、电信等公共服务企业的服务情况进行评价"⟩
theorem rule_bb64a57ec8c1_45 (e : Evidence) (c : Claim) :
    review check_bb64a57ec8c1_45 e c = .supported ↔ supported check_bb64a57ec8c1_45 e c :=
  supported_iff check_bb64a57ec8c1_45 e c
example : tests check_bb64a57ec8c1_45 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十六条（节选）　符合首都城市战略定位、能够促进文化融合发展的其他地区省级以上代表性项目，可以按照规定享受本市代表性项目的相关优惠政策。
可选办理方式
-/
def check_b5d83e6244aa_56 : Rule := ⟨"符合首都城市战略定位、能够促进文化融合发展的其他地区省级以上代表性项目，", none, some "按照规定", .method, "享受", "本市代表性项目的相关优惠政策"⟩
theorem rule_b5d83e6244aa_56 (e : Evidence) (c : Claim) :
    review check_b5d83e6244aa_56 e c = .supported ↔ supported check_b5d83e6244aa_56 e c :=
  supported_iff check_b5d83e6244aa_56 e c
example : tests check_b5d83e6244aa_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
