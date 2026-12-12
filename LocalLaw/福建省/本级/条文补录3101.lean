import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十八条（节选）　公民、法人和其他组织可以查阅企业公示信息，
可选办理方式
-/
def check_8238a70eabf2_48 : Rule := ⟨"公民、法人和其他组织", none, none, .method, "查阅", "企业公示信息"⟩
theorem rule_8238a70eabf2_48 (e : Evidence) (c : Claim) :
    review check_8238a70eabf2_48 e c = .supported ↔ supported check_8238a70eabf2_48 e c :=
  supported_iff check_8238a70eabf2_48 e c
example : tests check_8238a70eabf2_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第二十六条（节选）　未经专利权人许可实施其专利，引起侵权纠纷的，当事人可以协商解决；
可选办理方式
-/
def check_cb3d125c8f0f_26 : Rule := ⟨"未经专利权人许可实施其专利，引起侵权纠纷的，当事人", none, none, .method, "协商", "解决"⟩
theorem rule_cb3d125c8f0f_26 (e : Evidence) (c : Claim) :
    review check_cb3d125c8f0f_26 e c = .supported ↔ supported check_cb3d125c8f0f_26 e c :=
  supported_iff check_cb3d125c8f0f_26 e c
example : tests check_cb3d125c8f0f_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第十二条（节选）　简单的人事争议案件，人事争议仲裁委员会可以指定一名仲裁员处理。
可选委托、授权及邀请
-/
def check_5182caef76ce_12 : Rule := ⟨"简单的人事争议案件，人事争议仲裁委员会", none, none, .entrust, "指定", "一名仲裁员处理"⟩
theorem rule_5182caef76ce_12 (e : Evidence) (c : Claim) :
    review check_5182caef76ce_12 e c = .supported ↔ supported check_5182caef76ce_12 e c :=
  supported_iff check_5182caef76ce_12 e c
example : tests check_5182caef76ce_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第二十五条（节选）　承办单位对于内容相同或者相近的代表建议、批评和意见，可以合并办理，
可选办理方式
-/
def check_99fcf72dac5d_25 : Rule := ⟨"承办单位对于内容相同或者相近的代表建议、批评和意见，", none, none, .method, "合并", "办理"⟩
theorem rule_99fcf72dac5d_25 (e : Evidence) (c : Claim) :
    review check_99fcf72dac5d_25 e c = .supported ↔ supported check_99fcf72dac5d_25 e c :=
  supported_iff check_99fcf72dac5d_25 e c
example : tests check_99fcf72dac5d_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第十三条（节选）　列入省人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a8dc95d80edd_13 : Rule := ⟨"列入省人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a8dc95d80edd_13 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_13 e c = .supported ↔ supported check_a8dc95d80edd_13 e c :=
  supported_iff check_a8dc95d80edd_13 e c
example : tests check_a8dc95d80edd_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a8dc95d80edd_15 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a8dc95d80edd_15 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_15 e c = .supported ↔ supported check_a8dc95d80edd_15 e c :=
  supported_iff check_a8dc95d80edd_15 e c
example : tests check_a8dc95d80edd_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十二条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_a8dc95d80edd_22 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_a8dc95d80edd_22 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_22 e c = .supported ↔ supported check_a8dc95d80edd_22 e c :=
  supported_iff check_a8dc95d80edd_22 e c
example : tests check_a8dc95d80edd_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第三十二条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_a8dc95d80edd_32 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_a8dc95d80edd_32 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_32 e c = .supported ↔ supported check_a8dc95d80edd_32 e c :=
  supported_iff check_a8dc95d80edd_32 e c
example : tests check_a8dc95d80edd_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第三十三条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a8dc95d80edd_33 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a8dc95d80edd_33 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_33 e c = .supported ↔ supported check_a8dc95d80edd_33 e c :=
  supported_iff check_a8dc95d80edd_33 e c
example : tests check_a8dc95d80edd_33 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第四十七条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省级地方性法规的部分规定。
可选决策程序
-/
def check_a8dc95d80edd_47 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省级地方性法规的部分规定"⟩
theorem rule_a8dc95d80edd_47 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_47 e c = .supported ↔ supported check_a8dc95d80edd_47 e c :=
  supported_iff check_a8dc95d80edd_47 e c
example : tests check_a8dc95d80edd_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第十二条（节选）　主任会议讨论的重要问题和决定的事项，经常务委员会主任或者主持会议的副主任同意，可以发布新闻。
可选办理方式
-/
def check_08620a7be872_12 : Rule := ⟨"主任会议讨论的重要问题和决定的事项，经常务委员会主任或者主持会议的副主任同意，", none, none, .method, "发布", "新闻"⟩
theorem rule_08620a7be872_12 (e : Evidence) (c : Claim) :
    review check_08620a7be872_12 e c = .supported ↔ supported check_08620a7be872_12 e c :=
  supported_iff check_08620a7be872_12 e c
example : tests check_08620a7be872_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第八条（节选）　必要时，可以委托有关机构进行调查或者检验、检测并出具报告。
可选委托、授权及邀请
-/
def check_7567bd1001b7_8 : Rule := ⟨"必要时，", some "必要时", none, .entrust, "委托", "有关机构进行调查或者检验、检测并出具报告"⟩
theorem rule_7567bd1001b7_8 (e : Evidence) (c : Claim) :
    review check_7567bd1001b7_8 e c = .supported ↔ supported check_7567bd1001b7_8 e c :=
  supported_iff check_7567bd1001b7_8 e c
example : tests check_7567bd1001b7_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第六条（节选）　有特殊需要的时候，可以临时召集会议。
可选议事与提交程序
-/
def check_4a0f2003a56d_6 : Rule := ⟨"有特殊需要的时候，", none, some "临时", .convene, "召集", "会议"⟩
theorem rule_4a0f2003a56d_6 (e : Evidence) (c : Claim) :
    review check_4a0f2003a56d_6 e c = .supported ↔ supported check_4a0f2003a56d_6 e c :=
  supported_iff check_4a0f2003a56d_6 e c
example : tests check_4a0f2003a56d_6 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_4a0f2003a56d_10 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_4a0f2003a56d_10 (e : Evidence) (c : Claim) :
    review check_4a0f2003a56d_10 e c = .supported ↔ supported check_4a0f2003a56d_10 e c :=
  supported_iff check_4a0f2003a56d_10 e c
example : tests check_4a0f2003a56d_10 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十一条（节选）　常务委员会举行会议，可以邀请公民旁听。
可选委托、授权及邀请
-/
def check_4a0f2003a56d_11 : Rule := ⟨"常务委员会举行会议，", none, none, .entrust, "邀请", "公民旁听"⟩
theorem rule_4a0f2003a56d_11 (e : Evidence) (c : Claim) :
    review check_4a0f2003a56d_11 e c = .supported ↔ supported check_4a0f2003a56d_11 e c :=
  supported_iff check_4a0f2003a56d_11 e c
example : tests check_4a0f2003a56d_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十四条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_4a0f2003a56d_24 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_4a0f2003a56d_24 (e : Evidence) (c : Claim) :
    review check_4a0f2003a56d_24 e c = .supported ↔ supported check_4a0f2003a56d_24 e c :=
  supported_iff check_4a0f2003a56d_24 e c
example : tests check_4a0f2003a56d_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第十二条（节选）　常务委员会主任会议根据各代表团提出的意见，可以提出调整意见，
可选申请及提议
-/
def check_5c39907991c8_12 : Rule := ⟨"常务委员会主任会议根据各代表团提出的意见，", none, none, .request, "提出", "调整意见"⟩
theorem rule_5c39907991c8_12 (e : Evidence) (c : Claim) :
    review check_5c39907991c8_12 e c = .supported ↔ supported check_5c39907991c8_12 e c :=
  supported_iff check_5c39907991c8_12 e c
example : tests check_5c39907991c8_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十九条（节选）　专门委员会审议议案，涉及专门性问题时，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_5c39907991c8_29 : Rule := ⟨"专门委员会审议议案，涉及专门性问题时，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_5c39907991c8_29 (e : Evidence) (c : Claim) :
    review check_5c39907991c8_29 e c = .supported ↔ supported check_5c39907991c8_29 e c :=
  supported_iff check_5c39907991c8_29 e c
example : tests check_5c39907991c8_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第二十六条（节选）　集体合同期限届满前九十日内，企业职工一方与企业均可以提出续订或者重订的书面要求；
可选申请及提议
-/
def check_4f4d54f4ee91_26 : Rule := ⟨"集体合同期限届满前九十日内，企业职工一方与企业均", none, none, .request, "提出", "续订或者重订的书面要求"⟩
theorem rule_4f4d54f4ee91_26 (e : Evidence) (c : Claim) :
    review check_4f4d54f4ee91_26 e c = .supported ↔ supported check_4f4d54f4ee91_26 e c :=
  supported_iff check_4f4d54f4ee91_26 e c
example : tests check_4f4d54f4ee91_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十九条（节选）　经国务院有关部门或者省人民政府批准，县级以上地方人民政府可以设立台湾农民创业园和闽台现代农业合作示范区。
可选组织及规划
-/
def check_ef0f175013c2_19 : Rule := ⟨"经国务院有关部门或者省人民政府批准，县级以上地方人民政府", none, none, .organization, "设立", "台湾农民创业园和闽台现代农业合作示范区"⟩
theorem rule_ef0f175013c2_19 (e : Evidence) (c : Claim) :
    review check_ef0f175013c2_19 e c = .supported ↔ supported check_ef0f175013c2_19 e c :=
  supported_iff check_ef0f175013c2_19 e c
example : tests check_ef0f175013c2_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十条（节选）　在本省的华侨，可以依法申请成立社会团体并开展活动。
可选申请及提议
-/
def check_adcfa1acd905_10 : Rule := ⟨"在本省的华侨，", none, some "依法", .request, "申请", "成立社会团体并开展活动"⟩
theorem rule_adcfa1acd905_10 (e : Evidence) (c : Claim) :
    review check_adcfa1acd905_10 e c = .supported ↔ supported check_adcfa1acd905_10 e c :=
  supported_iff check_adcfa1acd905_10 e c
example : tests check_adcfa1acd905_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十八条（节选）　华侨在本省从事专业技术工作，可以参加专业技术人员考试或者专业技术资格的评审，
可选议事与提交程序
-/
def check_adcfa1acd905_18 : Rule := ⟨"华侨在本省从事专业技术工作，", none, none, .convene, "参加", "专业技术人员考试或者专业技术资格的评审"⟩
theorem rule_adcfa1acd905_18 (e : Evidence) (c : Claim) :
    review check_adcfa1acd905_18 e c = .supported ↔ supported check_adcfa1acd905_18 e c :=
  supported_iff check_adcfa1acd905_18 e c
example : tests check_adcfa1acd905_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十条（节选）　达到领取基本养老金法定条件时，华侨可以按照国家规定享受相应的养老保险待遇。
可选办理方式
-/
def check_adcfa1acd905_20 : Rule := ⟨"达到领取基本养老金法定条件时，华侨", none, some "按照国家规定", .method, "享受", "相应的养老保险待遇"⟩
theorem rule_adcfa1acd905_20 (e : Evidence) (c : Claim) :
    review check_adcfa1acd905_20 e c = .supported ↔ supported check_adcfa1acd905_20 e c :=
  supported_iff check_adcfa1acd905_20 e c
example : tests check_adcfa1acd905_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第六条（节选）　旅居国外的中华人民共和国公民和台湾同胞，在县、乡两级人民代表大会代表选举期间在省内的，可以参加原籍地或者原居住地或者现居住地的选举。
可选议事与提交程序
-/
def check_27c48bbf3fdd_6 : Rule := ⟨"旅居国外的中华人民共和国公民和台湾同胞，在县、乡两级人民代表大会代表选举期间在省内的，", none, none, .convene, "参加", "原籍地或者原居住地或者现居住地的选举"⟩
theorem rule_27c48bbf3fdd_6 (e : Evidence) (c : Claim) :
    review check_27c48bbf3fdd_6 e c = .supported ↔ supported check_27c48bbf3fdd_6 e c :=
  supported_iff check_27c48bbf3fdd_6 e c
example : tests check_27c48bbf3fdd_6 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十条（节选）　人民法院在登记立案前可以进行诉讼风险告知，
可选办理方式
-/
def check_9f21feb486e4_30 : Rule := ⟨"人民法院在登记立案前", none, none, .method, "进行", "诉讼风险告知"⟩
theorem rule_9f21feb486e4_30 (e : Evidence) (c : Claim) :
    review check_9f21feb486e4_30 e c = .supported ↔ supported check_9f21feb486e4_30 e c :=
  supported_iff check_9f21feb486e4_30 e c
example : tests check_9f21feb486e4_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十一条（节选）　经当事人同意，可以邀请相关组织和个人参与和解或者调解。
可选委托、授权及邀请
-/
def check_9f21feb486e4_31 : Rule := ⟨"经当事人同意，", some "经当事人同意", none, .entrust, "邀请", "相关组织和个人参与和解或者调解"⟩
theorem rule_9f21feb486e4_31 (e : Evidence) (c : Claim) :
    review check_9f21feb486e4_31 e c = .supported ↔ supported check_9f21feb486e4_31 e c :=
  supported_iff check_9f21feb486e4_31 e c
example : tests check_9f21feb486e4_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第十条（节选）　对于国家大气环境质量标准和污染物排放标准未作规定的项目，省人民政府可以制定地方标准；
可选组织及规划
-/
def check_451fcd34a361_10 : Rule := ⟨"对于国家大气环境质量标准和污染物排放标准未作规定的项目，省人民政府", none, none, .organization, "制定", "地方标准"⟩
theorem rule_451fcd34a361_10 (e : Evidence) (c : Claim) :
    review check_451fcd34a361_10 e c = .supported ↔ supported check_451fcd34a361_10 e c :=
  supported_iff check_451fcd34a361_10 e c
example : tests check_451fcd34a361_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十五条（节选）　对产能严重过剩行业企业、大气重污染企业，可以实行差别信贷、差别水价、差别电价。
可选办理方式
-/
def check_451fcd34a361_35 : Rule := ⟨"对产能严重过剩行业企业、大气重污染企业，", none, none, .method, "实行", "差别信贷、差别水价、差别电价"⟩
theorem rule_451fcd34a361_35 (e : Evidence) (c : Claim) :
    review check_451fcd34a361_35 e c = .supported ↔ supported check_451fcd34a361_35 e c :=
  supported_iff check_451fcd34a361_35 e c
example : tests check_451fcd34a361_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四十四条（节选）　农村妇女因分户、离婚等情形，可以申请对家庭承包的土地、山林进行分割承包，
可选申请及提议
-/
def check_6b6067f62677_44 : Rule := ⟨"农村妇女因分户、离婚等情形，", none, none, .request, "申请", "对家庭承包的土地、山林进行分割承包"⟩
theorem rule_6b6067f62677_44 (e : Evidence) (c : Claim) :
    review check_6b6067f62677_44 e c = .supported ↔ supported check_6b6067f62677_44 e c :=
  supported_iff check_6b6067f62677_44 e c
example : tests check_6b6067f62677_44 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十条（节选）　学校安全事故的损害赔偿，当事人可以协商解决，
可选办理方式
-/
def check_b5496b09eb24_50 : Rule := ⟨"学校安全事故的损害赔偿，当事人", none, none, .method, "协商", "解决"⟩
theorem rule_b5496b09eb24_50 (e : Evidence) (c : Claim) :
    review check_b5496b09eb24_50 e c = .supported ↔ supported check_b5496b09eb24_50 e c :=
  supported_iff check_b5496b09eb24_50 e c
example : tests check_b5496b09eb24_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十九条（节选）　宗教团体、宗教院校、宗教活动场所和宗教教职人员依法开展的公益慈善活动，可以依法享受相关扶持和优惠政策。
可选办理方式
-/
def check_ac423f2b220e_49 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所和宗教教职人员依法开展的公益慈善活动，", none, some "依法", .method, "享受", "相关扶持和优惠政策"⟩
theorem rule_ac423f2b220e_49 (e : Evidence) (c : Claim) :
    review check_ac423f2b220e_49 e c = .supported ↔ supported check_ac423f2b220e_49 e c :=
  supported_iff check_ac423f2b220e_49 e c
example : tests check_ac423f2b220e_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第二十二条（节选）　事业单位根据需要，经批准可以设置总会计师。
可选组织及规划
-/
def check_f07590512103_22 : Rule := ⟨"事业单位根据需要，经批准", none, none, .organization, "设置", "总会计师"⟩
theorem rule_f07590512103_22 (e : Evidence) (c : Claim) :
    review check_f07590512103_22 e c = .supported ↔ supported check_f07590512103_22 e c :=
  supported_iff check_f07590512103_22 e c
example : tests check_f07590512103_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十一条（节选）　台湾同胞投资企业根据生产经营需要，经批准可以依法设立保税工厂、保税仓库、出口监管仓库。
可选组织及规划
-/
def check_c72ec35c080a_11 : Rule := ⟨"台湾同胞投资企业根据生产经营需要，经批准", none, some "依法", .organization, "设立", "保税工厂、保税仓库、出口监管仓库"⟩
theorem rule_c72ec35c080a_11 (e : Evidence) (c : Claim) :
    review check_c72ec35c080a_11 e c = .supported ↔ supported check_c72ec35c080a_11 e c :=
  supported_iff check_c72ec35c080a_11 e c
example : tests check_c72ec35c080a_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十七条（节选）　台湾同胞投资者个人和台湾同胞投资企业中的台湾同胞职工，可以参加单位所在地的城镇职工社会保险，
可选议事与提交程序
-/
def check_c72ec35c080a_17 : Rule := ⟨"台湾同胞投资者个人和台湾同胞投资企业中的台湾同胞职工，", none, none, .convene, "参加", "单位所在地的城镇职工社会保险"⟩
theorem rule_c72ec35c080a_17 (e : Evidence) (c : Claim) :
    review check_c72ec35c080a_17 e c = .supported ↔ supported check_c72ec35c080a_17 e c :=
  supported_iff check_c72ec35c080a_17 e c
example : tests check_c72ec35c080a_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第二十八条（节选）　政府职能部门及其工作人员履行职责不当，造成台湾同胞投资者经济损失的，台湾同胞投资者可以依法要求赔偿。
可选申请及提议
-/
def check_c72ec35c080a_28 : Rule := ⟨"政府职能部门及其工作人员履行职责不当，造成台湾同胞投资者经济损失的，台湾同胞投资者", none, some "依法", .request, "要求", "赔偿"⟩
theorem rule_c72ec35c080a_28 (e : Evidence) (c : Claim) :
    review check_c72ec35c080a_28 e c = .supported ↔ supported check_c72ec35c080a_28 e c :=
  supported_iff check_c72ec35c080a_28 e c
example : tests check_c72ec35c080a_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第十三条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织本级人民代表大会常务委员会组成人员和本级人大代表，
可选组织及规划
-/
def check_0b08bedcdc43_13 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人民代表大会常务委员会组成人员和本级人大代表"⟩
theorem rule_0b08bedcdc43_13 (e : Evidence) (c : Claim) :
    review check_0b08bedcdc43_13 e c = .supported ↔ supported check_0b08bedcdc43_13 e c :=
  supported_iff check_0b08bedcdc43_13 e c
example : tests check_0b08bedcdc43_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第二十八条（节选）　常务委员会每年可以选择关系改革发展稳定大局和群众切身利益、社会普遍关注的重大资金使用问题，
可选办理方式
-/
def check_0b08bedcdc43_28 : Rule := ⟨"常务委员会每年", none, none, .method, "选择", "关系改革发展稳定大局和群众切身利益、社会普遍关注的重大资金使用问题"⟩
theorem rule_0b08bedcdc43_28 (e : Evidence) (c : Claim) :
    review check_0b08bedcdc43_28 e c = .supported ↔ supported check_0b08bedcdc43_28 e c :=
  supported_iff check_0b08bedcdc43_28 e c
example : tests check_0b08bedcdc43_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第二十九条（节选）　常务委员会开展财政经济工作监督，可以组织开展专题调查研究，
可选组织及规划
-/
def check_0b08bedcdc43_29 : Rule := ⟨"常务委员会开展财政经济工作监督，", none, none, .organization, "组织开展", "专题调查研究"⟩
theorem rule_0b08bedcdc43_29 (e : Evidence) (c : Claim) :
    review check_0b08bedcdc43_29 e c = .supported ↔ supported check_0b08bedcdc43_29 e c :=
  supported_iff check_0b08bedcdc43_29 e c
example : tests check_0b08bedcdc43_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十五条（节选）　必要时，可以委托有关机构进行调查、检验、检测或者监测并出具报告。
可选委托、授权及邀请
-/
def check_0b08bedcdc43_35 : Rule := ⟨"必要时，", some "必要时", none, .entrust, "委托", "有关机构进行调查、检验、检测或者监测并出具报告"⟩
theorem rule_0b08bedcdc43_35 (e : Evidence) (c : Claim) :
    review check_0b08bedcdc43_35 e c = .supported ↔ supported check_0b08bedcdc43_35 e c :=
  supported_iff check_0b08bedcdc43_35 e c
example : tests check_0b08bedcdc43_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十七条（节选）　质询案提案人在受质询机关答复前，经主任会议同意，可以撤回质询案。
可选决策程序
-/
def check_0b08bedcdc43_47 : Rule := ⟨"质询案提案人在受质询机关答复前，经主任会议同意，", some "经主任会议同意", none, .decision, "撤回", "质询案"⟩
theorem rule_0b08bedcdc43_47 (e : Evidence) (c : Claim) :
    review check_0b08bedcdc43_47 e c = .supported ↔ supported check_0b08bedcdc43_47 e c :=
  supported_iff check_0b08bedcdc43_47 e c
example : tests check_0b08bedcdc43_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第五十九条（节选）　主任会议可以决定将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告研究处理情况、审议意见研究处理情况或者执行决议情况的报告提请常务委员会会议审议，
可选决策程序
-/
def check_0b08bedcdc43_59 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告研究处理情况、审议意见研究处理情况或者执行决议情况的报告提请常务委员会会议审议"⟩
theorem rule_0b08bedcdc43_59 (e : Evidence) (c : Claim) :
    review check_0b08bedcdc43_59 e c = .supported ↔ supported check_0b08bedcdc43_59 e c :=
  supported_iff check_0b08bedcdc43_59 e c
example : tests check_0b08bedcdc43_59 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第九条（节选）　与香港特别行政区、澳门特别行政区和台湾地区开展经济文化交流和其他交往活动，可以根据需要使用方言。
可选办理方式
-/
def check_7c0a4edf3beb_9 : Rule := ⟨"与香港特别行政区、澳门特别行政区和台湾地区开展经济文化交流和其他交往活动，", none, some "根据需要", .method, "使用", "方言"⟩
theorem rule_7c0a4edf3beb_9 (e : Evidence) (c : Claim) :
    review check_7c0a4edf3beb_9 e c = .supported ↔ supported check_7c0a4edf3beb_9 e c :=
  supported_iff check_7c0a4edf3beb_9 e c
example : tests check_7c0a4edf3beb_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第十七条（节选）　村民会议可以依法授权村民代表会议审议村民委员会的年度工作报告，
可选委托、授权及邀请
-/
def check_e013f4ca8f2e_17 : Rule := ⟨"村民会议", none, some "依法", .entrust, "授权", "村民代表会议审议村民委员会的年度工作报告"⟩
theorem rule_e013f4ca8f2e_17 (e : Evidence) (c : Claim) :
    review check_e013f4ca8f2e_17 e c = .supported ↔ supported check_e013f4ca8f2e_17 e c :=
  supported_iff check_e013f4ca8f2e_17 e c
example : tests check_e013f4ca8f2e_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第十八条（节选）　人数较多或者居住分散的村，可以设立村民代表会议，
可选组织及规划
-/
def check_e013f4ca8f2e_18 : Rule := ⟨"人数较多或者居住分散的村，", none, none, .organization, "设立", "村民代表会议"⟩
theorem rule_e013f4ca8f2e_18 (e : Evidence) (c : Claim) :
    review check_e013f4ca8f2e_18 e c = .supported ↔ supported check_e013f4ca8f2e_18 e c :=
  supported_iff check_e013f4ca8f2e_18 e c
example : tests check_e013f4ca8f2e_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四十七条（节选）　省消费者权益保护委员会提起公益诉讼，可以依法提请人民检察院支持起诉。
可选议事与提交程序
-/
def check_daa5c4dc28a9_47 : Rule := ⟨"省消费者权益保护委员会提起公益诉讼，", none, some "依法", .convene, "提请", "人民检察院支持起诉"⟩
theorem rule_daa5c4dc28a9_47 (e : Evidence) (c : Claim) :
    review check_daa5c4dc28a9_47 e c = .supported ↔ supported check_daa5c4dc28a9_47 e c :=
  supported_iff check_daa5c4dc28a9_47 e c
example : tests check_daa5c4dc28a9_47 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第五十一条（节选）　消费者和经营者发生消费权益争议的，可以自行协商解决，
可选办理方式
-/
def check_daa5c4dc28a9_51 : Rule := ⟨"消费者和经营者发生消费权益争议的，", none, some "自行", .method, "协商", "解决"⟩
theorem rule_daa5c4dc28a9_51 (e : Evidence) (c : Claim) :
    review check_daa5c4dc28a9_51 e c = .supported ↔ supported check_daa5c4dc28a9_51 e c :=
  supported_iff check_daa5c4dc28a9_51 e c
example : tests check_daa5c4dc28a9_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第五十七条（节选）　消费者权益保护委员会可以建立调解消费权益争议的专家信息库，
可选组织及规划
-/
def check_daa5c4dc28a9_57 : Rule := ⟨"消费者权益保护委员会", none, none, .organization, "建立", "调解消费权益争议的专家信息库"⟩
theorem rule_daa5c4dc28a9_57 (e : Evidence) (c : Claim) :
    review check_daa5c4dc28a9_57 e c = .supported ↔ supported check_daa5c4dc28a9_57 e c :=
  supported_iff check_daa5c4dc28a9_57 e c
example : tests check_daa5c4dc28a9_57 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十条（节选）　人民警察现场负责人根据游行、示威过程中出现或者可能出现交通秩序混乱的情况，可以决定对个别路段实行交通管制。
可选决策程序
-/
def check_1f0192212018_20 : Rule := ⟨"人民警察现场负责人根据游行、示威过程中出现或者可能出现交通秩序混乱的情况，", none, none, .decision, "决定", "对个别路段实行交通管制"⟩
theorem rule_1f0192212018_20 (e : Evidence) (c : Claim) :
    review check_1f0192212018_20 e c = .supported ↔ supported check_1f0192212018_20 e c :=
  supported_iff check_1f0192212018_20 e c
example : tests check_1f0192212018_20 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第七条（节选）　居民委员会的选举经费可以给予补助，
可选办理方式
-/
def check_0e1c11fbaba7_7 : Rule := ⟨"居民委员会的选举经费", none, none, .method, "给予", "补助"⟩
theorem rule_0e1c11fbaba7_7 (e : Evidence) (c : Claim) :
    review check_0e1c11fbaba7_7 e c = .supported ↔ supported check_0e1c11fbaba7_7 e c :=
  supported_iff check_0e1c11fbaba7_7 e c
example : tests check_0e1c11fbaba7_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第二十八条（节选）　志愿服务活动组织方安排志愿者参加志愿服务活动，对志愿者个人因活动所支出的交通、通讯、食宿等费用，可以给予适当补贴。
可选办理方式
-/
def check_6a930fcade2b_28 : Rule := ⟨"志愿服务活动组织方安排志愿者参加志愿服务活动，对志愿者个人因活动所支出的交通、通讯、食宿等费用，", none, none, .method, "给予", "适当补贴"⟩
theorem rule_6a930fcade2b_28 (e : Evidence) (c : Claim) :
    review check_6a930fcade2b_28 e c = .supported ↔ supported check_6a930fcade2b_28 e c :=
  supported_iff check_6a930fcade2b_28 e c
example : tests check_6a930fcade2b_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第十六条（节选）　消费者在购买、使用房屋时，因房屋质量原因使合法权益受到损害的，可以要求经营者赔偿。
可选申请及提议
-/
def check_63ac0f9702a5_16 : Rule := ⟨"消费者在购买、使用房屋时，因房屋质量原因使合法权益受到损害的，", none, none, .request, "要求", "经营者赔偿"⟩
theorem rule_63ac0f9702a5_16 (e : Evidence) (c : Claim) :
    review check_63ac0f9702a5_16 e c = .supported ↔ supported check_63ac0f9702a5_16 e c :=
  supported_iff check_63ac0f9702a5_16 e c
example : tests check_63ac0f9702a5_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第十一条（节选）　在高等学校就学的台湾学生可以申请免修政治理论和军训课程。
可选申请及提议
-/
def check_51b8f05c8d4d_11 : Rule := ⟨"在高等学校就学的台湾学生", none, none, .request, "申请", "免修政治理论和军训课程"⟩
theorem rule_51b8f05c8d4d_11 (e : Evidence) (c : Claim) :
    review check_51b8f05c8d4d_11 e c = .supported ↔ supported check_51b8f05c8d4d_11 e c :=
  supported_iff check_51b8f05c8d4d_11 e c
example : tests check_51b8f05c8d4d_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第十八条（节选）　评标专家参加评标活动可以依法取得劳务报酬。
可选办理方式
-/
def check_e6718b0a6d5c_18 : Rule := ⟨"评标专家参加评标活动", none, some "依法", .method, "取得", "劳务报酬"⟩
theorem rule_e6718b0a6d5c_18 (e : Evidence) (c : Claim) :
    review check_e6718b0a6d5c_18 e c = .supported ↔ supported check_e6718b0a6d5c_18 e c :=
  supported_iff check_e6718b0a6d5c_18 e c
example : tests check_e6718b0a6d5c_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第三十一条（节选）　旅行社可以参与政府采购和服务外包，
可选组织及规划
-/
def check_50df47bf24e8_31 : Rule := ⟨"旅行社", none, none, .organization, "参与", "政府采购和服务外包"⟩
theorem rule_50df47bf24e8_31 (e : Evidence) (c : Claim) :
    review check_50df47bf24e8_31 e c = .supported ↔ supported check_50df47bf24e8_31 e c :=
  supported_iff check_50df47bf24e8_31 e c
example : tests check_50df47bf24e8_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第二十八条（节选）　机关效能建设工作机构根据督查结果，可以提出整改要求或者作出效能督查建议，
可选申请及提议
-/
def check_711703063382_28 : Rule := ⟨"机关效能建设工作机构根据督查结果，", none, none, .request, "提出", "整改要求或者作出效能督查建议"⟩
theorem rule_711703063382_28 (e : Evidence) (c : Claim) :
    review check_711703063382_28 e c = .supported ↔ supported check_711703063382_28 e c :=
  supported_iff check_711703063382_28 e c
example : tests check_711703063382_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第九条（节选）　村民委员会的选举经费可以给予补助，
可选办理方式
-/
def check_ef70b5ebcc81_9 : Rule := ⟨"村民委员会的选举经费", none, none, .method, "给予", "补助"⟩
theorem rule_ef70b5ebcc81_9 (e : Evidence) (c : Claim) :
    review check_ef70b5ebcc81_9 e c = .supported ↔ supported check_ef70b5ebcc81_9 e c :=
  supported_iff check_ef70b5ebcc81_9 e c
example : tests check_ef70b5ebcc81_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第十四条（节选）　公民、法人或者其他组织可以依法设立档案服务机构，
可选组织及规划
-/
def check_e1e500a7f7be_14 : Rule := ⟨"公民、法人或者其他组织", none, some "依法", .organization, "设立", "档案服务机构"⟩
theorem rule_e1e500a7f7be_14 (e : Evidence) (c : Claim) :
    review check_e1e500a7f7be_14 e c = .supported ↔ supported check_e1e500a7f7be_14 e c :=
  supported_iff check_e1e500a7f7be_14 e c
example : tests check_e1e500a7f7be_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十八条（节选）　必要时，县级以上地方人民政府可以发布命令，
可选办理方式
-/
def check_7241dc953955_18 : Rule := ⟨"必要时，县级以上地方人民政府", some "必要时", none, .method, "发布", "命令"⟩
theorem rule_7241dc953955_18 (e : Evidence) (c : Claim) :
    review check_7241dc953955_18 e c = .supported ↔ supported check_7241dc953955_18 e c :=
  supported_iff check_7241dc953955_18 e c
example : tests check_7241dc953955_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第七条（节选）　省人民政府对国家海洋环境质量标准中未作规定的项目，可以根据本省海洋环境质量状况和经济技术条件，制定地方海洋环境质量标准。
可选组织及规划
-/
def check_827a225daf50_7 : Rule := ⟨"省人民政府对国家海洋环境质量标准中未作规定的项目，", none, some "根据本省海洋环境质量状况和经济技术条件", .organization, "制定", "地方海洋环境质量标准"⟩
theorem rule_827a225daf50_7 (e : Evidence) (c : Claim) :
    review check_827a225daf50_7 e c = .supported ↔ supported check_827a225daf50_7 e c :=
  supported_iff check_827a225daf50_7 e c
example : tests check_827a225daf50_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四十九条（节选）　省、设区的市、县级人民政府可以直接组织事故调查组进行调查，
可选组织及规划
-/
def check_ef8e53219b83_49 : Rule := ⟨"省、设区的市、县级人民政府", none, some "直接", .organization, "组织", "事故调查组进行调查"⟩
theorem rule_ef8e53219b83_49 (e : Evidence) (c : Claim) :
    review check_ef8e53219b83_49 e c = .supported ↔ supported check_ef8e53219b83_49 e c :=
  supported_iff check_ef8e53219b83_49 e c
example : tests check_ef8e53219b83_49 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二条（节选）　既往无献血不良反应、符合健康检查要求的多次献血者，自愿献血的年龄可以延长至六十周岁。
可选决策程序
-/
def check_87af5dab2e76_2 : Rule := ⟨"既往无献血不良反应、符合健康检查要求的多次献血者，自愿献血的年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_87af5dab2e76_2 (e : Evidence) (c : Claim) :
    review check_87af5dab2e76_2 e c = .supported ↔ supported check_87af5dab2e76_2 e c :=
  supported_iff check_87af5dab2e76_2 e c
example : tests check_87af5dab2e76_2 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十二条（节选）　献血者可以享有参加志愿服务活动的相关权益。
可选办理方式
-/
def check_87af5dab2e76_22 : Rule := ⟨"献血者", none, none, .method, "享有", "参加志愿服务活动的相关权益"⟩
theorem rule_87af5dab2e76_22 (e : Evidence) (c : Claim) :
    review check_87af5dab2e76_22 e c = .supported ↔ supported check_87af5dab2e76_22 e c :=
  supported_iff check_87af5dab2e76_22 e c
example : tests check_87af5dab2e76_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第七十二条（节选）　省人民政府可以根据本条例有关规定，制定相应的具体实施办法。
可选组织及规划
-/
def check_a6d04900bfbf_72 : Rule := ⟨"省人民政府", none, some "根据本条例有关规定", .organization, "制定", "相应的具体实施办法"⟩
theorem rule_a6d04900bfbf_72 (e : Evidence) (c : Claim) :
    review check_a6d04900bfbf_72 e c = .supported ↔ supported check_a6d04900bfbf_72 e c :=
  supported_iff check_a6d04900bfbf_72 e c
example : tests check_a6d04900bfbf_72 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十四条（节选）　省人民政府对国家环境质量标准、污染物排放标准中未作规定的项目，可以制定本省相应标准；
可选组织及规划
-/
def check_476cf185ee3b_14 : Rule := ⟨"省人民政府对国家环境质量标准、污染物排放标准中未作规定的项目，", none, none, .organization, "制定", "本省相应标准"⟩
theorem rule_476cf185ee3b_14 (e : Evidence) (c : Claim) :
    review check_476cf185ee3b_14 e c = .supported ↔ supported check_476cf185ee3b_14 e c :=
  supported_iff check_476cf185ee3b_14 e c
example : tests check_476cf185ee3b_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第二十四条（节选）　对专业性和技术性较强的知识产权案件，有关部门可以选择知识产权技术调查官对案件的技术事实与专业问题进行调查、分析，
可选办理方式
-/
def check_1a181ee11d8c_24 : Rule := ⟨"对专业性和技术性较强的知识产权案件，有关部门", none, none, .method, "选择", "知识产权技术调查官对案件的技术事实与专业问题进行调查、分析"⟩
theorem rule_1a181ee11d8c_24 (e : Evidence) (c : Claim) :
    review check_1a181ee11d8c_24 e c = .supported ↔ supported check_1a181ee11d8c_24 e c :=
  supported_iff check_1a181ee11d8c_24 e c
example : tests check_1a181ee11d8c_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第十四条（节选）　有条件的社区可以设立科普学校，
可选组织及规划
-/
def check_d253e906b541_14 : Rule := ⟨"有条件的社区", none, none, .organization, "设立", "科普学校"⟩
theorem rule_d253e906b541_14 (e : Evidence) (c : Claim) :
    review check_d253e906b541_14 e c = .supported ↔ supported check_d253e906b541_14 e c :=
  supported_iff check_d253e906b541_14 e c
example : tests check_d253e906b541_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第三十九条（节选）　科学技术人员在完成本职工作的基础上，可以利用自身科学技术研究技能为企业开展有偿服务。
可选办理方式
-/
def check_4463078aba46_39 : Rule := ⟨"科学技术人员在完成本职工作的基础上，", none, none, .method, "利用", "自身科学技术研究技能为企业开展有偿服务"⟩
theorem rule_4463078aba46_39 (e : Evidence) (c : Claim) :
    review check_4463078aba46_39 e c = .supported ↔ supported check_4463078aba46_39 e c :=
  supported_iff check_4463078aba46_39 e c
example : tests check_4463078aba46_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第十二条（节选）　县级以上地方各级国家档案馆、博物馆、图书馆、纪念馆和其他国有的收藏、研究机构（以下简称闽台关系档案保管单位）可以通过接受捐赠、购买、代存、复制等方式收集闽台关系档案。
可选办理方式
-/
def check_ed8422b99659_12 : Rule := ⟨"县级以上地方各级国家档案馆、博物馆、图书馆、纪念馆和其他国有的收藏、研究机构（以下简称闽台关系档案保管单位）", none, none, .method, "通过", "接受捐赠、购买、代存、复制等方式收集闽台关系档案"⟩
theorem rule_ed8422b99659_12 (e : Evidence) (c : Claim) :
    review check_ed8422b99659_12 e c = .supported ↔ supported check_ed8422b99659_12 e c :=
  supported_iff check_ed8422b99659_12 e c
example : tests check_ed8422b99659_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第十五条（节选）　省、设区的市人大财经委、县（市、区）人大常委会对预算草案初步方案开展初步审查工作，可以邀请常委会组成人员、人大有关专门委员会或者常委会有关工作机构负责人、本级人大代表、有关专家以及相关方代表参加。
可选委托、授权及邀请
-/
def check_d4eef2272051_15 : Rule := ⟨"省、设区的市人大财经委、县（市、区）人大常委会对预算草案初步方案开展初步审查工作，", none, none, .entrust, "邀请", "常委会组成人员、人大有关专门委员会或者常委会有关工作机构负责人、本级人大代表、有关专家以及相关方代表参加"⟩
theorem rule_d4eef2272051_15 (e : Evidence) (c : Claim) :
    review check_d4eef2272051_15 e c = .supported ↔ supported check_d4eef2272051_15 e c :=
  supported_iff check_d4eef2272051_15 e c
example : tests check_d4eef2272051_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
