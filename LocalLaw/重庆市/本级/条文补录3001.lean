import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二十七条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_2469a33f4d6e_27 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_2469a33f4d6e_27 (e : Evidence) :
    review check_2469a33f4d6e_27 e = .unmet ↔ deficient check_2469a33f4d6e_27 e :=
  gap_iff check_2469a33f4d6e_27 e
example : tests check_2469a33f4d6e_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第三十一条（节选）　人力资源服务机构接受用人单位委托招聘人员，双方应当签订协议。
签署事项核对
-/
def check_36aa6ed1d30c_31 : Rule := ⟨"人力资源服务机构接受用人单位委托招聘人员，双方", .sign, none, "签订", "协议", []⟩
theorem rule_36aa6ed1d30c_31 (e : Evidence) :
    review check_36aa6ed1d30c_31 e = .unmet ↔ deficient check_36aa6ed1d30c_31 e :=
  gap_iff check_36aa6ed1d30c_31 e
example : tests check_36aa6ed1d30c_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十三条（节选）　提请常委会审议的议案，提议案人一般在会议举行的二十日前提出，应当同时提出议案文本和说明。
文书及材料核对
-/
def check_e4757f3902c2_23 : Rule := ⟨"提请常委会审议的议案，提议案人一般在会议举行的二十日前提出，", .submit, some "同时", "提出", "议案文本和说明", []⟩
theorem rule_e4757f3902c2_23 (e : Evidence) :
    review check_e4757f3902c2_23 e = .unmet ↔ deficient check_e4757f3902c2_23 e :=
  gap_iff check_e4757f3902c2_23 e
example : tests check_e4757f3902c2_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十五条（节选）　对列入常委会会议议程的议案，提议案人、有关的专门委员会、常委会工作机构、办事机构应当提供相关的资料。
文书及材料核对
-/
def check_e4757f3902c2_25 : Rule := ⟨"对列入常委会会议议程的议案，提议案人、有关的专门委员会、常委会工作机构、办事机构", .submit, none, "提供", "相关的资料", []⟩
theorem rule_e4757f3902c2_25 (e : Evidence) :
    review check_e4757f3902c2_25 e = .unmet ↔ deficient check_e4757f3902c2_25 e :=
  gap_iff check_e4757f3902c2_25 e
example : tests check_e4757f3902c2_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三十八条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_e4757f3902c2_38 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_e4757f3902c2_38 (e : Evidence) :
    review check_e4757f3902c2_38 e = .unmet ↔ deficient check_e4757f3902c2_38 e :=
  gap_iff check_e4757f3902c2_38 e
example : tests check_e4757f3902c2_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十四条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_d51fe30272d4_54 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_d51fe30272d4_54 (e : Evidence) :
    review check_d51fe30272d4_54 e = .unmet ↔ deficient check_d51fe30272d4_54 e :=
  gap_iff check_d51fe30272d4_54 e
example : tests check_d51fe30272d4_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十九条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_d51fe30272d4_59 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_d51fe30272d4_59 (e : Evidence) :
    review check_d51fe30272d4_59 e = .unmet ↔ deficient check_d51fe30272d4_59 e :=
  gap_iff check_d51fe30272d4_59 e
example : tests check_d51fe30272d4_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四十四条（节选）　市、区县（自治县）人民政府向本级人民代表大会及其常务委员会所作的政府工作报告、国民经济和社会发展中长期规划或年度计划报告，应当包括开放工作情况。
明确事项核对
-/
def check_6021afe05ab6_44 : Rule := ⟨"市、区县（自治县）人民政府向本级人民代表大会及其常务委员会所作的政府工作报告、国民经济和社会发展中长期规划或年度计划报告，", .specify, none, "包括", "开放工作情况", []⟩
theorem rule_6021afe05ab6_44 (e : Evidence) :
    review check_6021afe05ab6_44 e = .unmet ↔ deficient check_6021afe05ab6_44 e :=
  gap_iff check_6021afe05ab6_44 e
example : tests check_6021afe05ab6_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第十四条（节选）　实施旧城改造、新区建设以及新建、改建、扩建机场、火车站、轨道交通车站、长途汽车站、客运港口、居住小区、文化体育（场）馆、公园、学校、医院、大型商业区、工业园区等项目时，应当明确公共汽车客运服务设施建设单位，
明确事项核对
-/
def check_e8bbcef12b25_14 : Rule := ⟨"实施旧城改造、新区建设以及新建、改建、扩建机场、火车站、轨道交通车站、长途汽车站、客运港口、居住小区、文化体育（场）馆、公园、学校、医院、大型商业区、工业园区等项目时，", .specify, none, "明确", "公共汽车客运服务设施建设单位", []⟩
theorem rule_e8bbcef12b25_14 (e : Evidence) :
    review check_e8bbcef12b25_14 e = .unmet ↔ deficient check_e8bbcef12b25_14 e :=
  gap_iff check_e8bbcef12b25_14 e
example : tests check_e8bbcef12b25_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第二十三条（节选）　保护范围应当包括历史城区和其他需要保护、控制的区域。
明确事项核对
-/
def check_ddf2fb5a196c_23 : Rule := ⟨"保护范围", .specify, none, "包括", "历史城区和其他需要保护、控制的区域", []⟩
theorem rule_ddf2fb5a196c_23 (e : Evidence) :
    review check_ddf2fb5a196c_23 e = .unmet ↔ deficient check_ddf2fb5a196c_23 e :=
  gap_iff check_ddf2fb5a196c_23 e
example : tests check_ddf2fb5a196c_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五十二条（节选）　申请土地房屋抵押权转移登记，应当提供记载抵押权的不动产登记证明、主债权发生转移的证明材料。
文书及材料核对
-/
def check_093e81c0475a_52 : Rule := ⟨"申请土地房屋抵押权转移登记，", .submit, none, "提供", "记载抵押权的不动产登记证明、主债权发生转移的证明材料", []⟩
theorem rule_093e81c0475a_52 (e : Evidence) :
    review check_093e81c0475a_52 e = .unmet ↔ deficient check_093e81c0475a_52 e :=
  gap_iff check_093e81c0475a_52 e
example : tests check_093e81c0475a_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十一条（节选）　登记机构依职权进行注销登记的，应当发布注销公告，
公示材料内容核对
-/
def check_093e81c0475a_91 : Rule := ⟨"登记机构依职权进行注销登记的，", .publish, none, "发布", "注销公告", []⟩
theorem rule_093e81c0475a_91 (e : Evidence) :
    review check_093e81c0475a_91 e = .unmet ↔ deficient check_093e81c0475a_91 e :=
  gap_iff check_093e81c0475a_91 e
example : tests check_093e81c0475a_91 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五十五条（节选）　报请批准自治条例和单行条例，自治县人民代表大会常务委员会应当提交书面报告、自治条例和单行条例文本及其说明和必要的参阅资料。
文书及材料核对
-/
def check_6e1533977beb_55 : Rule := ⟨"报请批准自治条例和单行条例，自治县人民代表大会常务委员会", .submit, none, "提交", "书面报告、自治条例和单行条例文本及其说明和必要的参阅资料", []⟩
theorem rule_6e1533977beb_55 (e : Evidence) :
    review check_6e1533977beb_55 e = .unmet ↔ deficient check_6e1533977beb_55 e :=
  gap_iff check_6e1533977beb_55 e
example : tests check_6e1533977beb_55 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六十条（节选）　法规的公告应当载明制定机关、通过时间和施行时间；
明示记载内容核对
-/
def check_6e1533977beb_60 : Rule := ⟨"法规的公告", .record, none, "载明", "制定机关、通过时间和施行时间", []⟩
theorem rule_6e1533977beb_60 (e : Evidence) :
    review check_6e1533977beb_60 e = .unmet ↔ deficient check_6e1533977beb_60 e :=
  gap_iff check_6e1533977beb_60 e
example : tests check_6e1533977beb_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第八条（节选）　城市管线专项规划总体规划层次应当明确重大管线需求和布局，
明确事项核对
-/
def check_7b5d1b11c9b6_8 : Rule := ⟨"城市管线专项规划总体规划层次", .specify, none, "明确", "重大管线需求和布局", []⟩
theorem rule_7b5d1b11c9b6_8 (e : Evidence) :
    review check_7b5d1b11c9b6_8 e = .unmet ↔ deficient check_7b5d1b11c9b6_8 e :=
  gap_iff check_7b5d1b11c9b6_8 e
example : tests check_7b5d1b11c9b6_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第四条（节选）　房地产交易应当签订书面合同。
签署事项核对
-/
def check_5ac1555f3637_4 : Rule := ⟨"房地产交易", .sign, none, "签订", "书面合同", []⟩
theorem rule_5ac1555f3637_4 (e : Evidence) :
    review check_5ac1555f3637_4 e = .unmet ↔ deficient check_5ac1555f3637_4 e :=
  gap_iff check_5ac1555f3637_4 e
example : tests check_5ac1555f3637_4 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十一条（节选）　质询案应当写明质询的对象、问题、内容和要求。
明示记载内容核对
-/
def check_a75e051f3c19_21 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、问题、内容和要求", []⟩
theorem rule_a75e051f3c19_21 (e : Evidence) :
    review check_a75e051f3c19_21 e = .unmet ↔ deficient check_a75e051f3c19_21 e :=
  gap_iff check_a75e051f3c19_21 e
example : tests check_a75e051f3c19_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十四条（节选）　提议应当写明调查的对象、问题、内容和要求，
明示记载内容核对
-/
def check_a75e051f3c19_24 : Rule := ⟨"提议", .record, none, "写明", "调查的对象、问题、内容和要求", []⟩
theorem rule_a75e051f3c19_24 (e : Evidence) :
    review check_a75e051f3c19_24 e = .unmet ↔ deficient check_a75e051f3c19_24 e :=
  gap_iff check_a75e051f3c19_24 e
example : tests check_a75e051f3c19_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十九条（节选）　人民政府有关部门应当提供财政经济工作情况的信息材料和相关说明，
文书及材料核对
-/
def check_5da8a2c44507_29 : Rule := ⟨"人民政府有关部门", .submit, none, "提供", "财政经济工作情况的信息材料和相关说明", []⟩
theorem rule_5da8a2c44507_29 (e : Evidence) :
    review check_5da8a2c44507_29 e = .unmet ↔ deficient check_5da8a2c44507_29 e :=
  gap_iff check_5da8a2c44507_29 e
example : tests check_5da8a2c44507_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十四条（节选）　不能当场答复的，应当说明原因，
说明与告知内容核对
-/
def check_5da8a2c44507_44 : Rule := ⟨"不能当场答复的，", .explain, none, "说明", "原因", []⟩
theorem rule_5da8a2c44507_44 (e : Evidence) :
    review check_5da8a2c44507_44 e = .unmet ↔ deficient check_5da8a2c44507_44 e :=
  gap_iff check_5da8a2c44507_44 e
example : tests check_5da8a2c44507_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十五条（节选）　不能当场答复的，应当说明原因，
说明与告知内容核对
-/
def check_5da8a2c44507_45 : Rule := ⟨"不能当场答复的，", .explain, none, "说明", "原因", []⟩
theorem rule_5da8a2c44507_45 (e : Evidence) :
    review check_5da8a2c44507_45 e = .unmet ↔ deficient check_5da8a2c44507_45 e :=
  gap_iff check_5da8a2c44507_45 e
example : tests check_5da8a2c44507_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十四条（节选）　人民法院审理行政赔偿案件，赔偿请求人和赔偿义务机关对自己提出的主张，应当提供证据。
文书及材料核对
-/
def check_c9128369c006_34 : Rule := ⟨"人民法院审理行政赔偿案件，赔偿请求人和赔偿义务机关对自己提出的主张，", .submit, none, "提供", "证据", []⟩
theorem rule_c9128369c006_34 (e : Evidence) :
    review check_c9128369c006_34 e = .unmet ↔ deficient check_c9128369c006_34 e :=
  gap_iff check_c9128369c006_34 e
example : tests check_c9128369c006_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第五十五条（节选）　有关机关应当作出相应的处分决定。
文书及材料核对
-/
def check_c9128369c006_55 : Rule := ⟨"有关机关", .submit, none, "作出", "相应的处分决定", []⟩
theorem rule_c9128369c006_55 (e : Evidence) :
    review check_c9128369c006_55 e = .unmet ↔ deficient check_c9128369c006_55 e :=
  gap_iff check_c9128369c006_55 e
example : tests check_c9128369c006_55 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第十八条（节选）　医疗保健机构依据母婴保健法及本办法的规定进行的医学检查，应当出具医学检查意见。
文书及材料核对
-/
def check_e957d3c4857e_18 : Rule := ⟨"医疗保健机构依据母婴保健法及本办法的规定进行的医学检查，", .submit, none, "出具", "医学检查意见", []⟩
theorem rule_e957d3c4857e_18 (e : Evidence) :
    review check_e957d3c4857e_18 e = .unmet ↔ deficient check_e957d3c4857e_18 e :=
  gap_iff check_e957d3c4857e_18 e
example : tests check_e957d3c4857e_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第六条（节选）　市人民政府与区县（自治县）人民政府，区县（自治县）人民政府与乡（镇）人民政府、街道办事处，应当签订阶段和年度移民工作目标责任书，
签署事项核对
-/
def check_540e00300e52_6 : Rule := ⟨"市人民政府与区县（自治县）人民政府，区县（自治县）人民政府与乡（镇）人民政府、街道办事处，", .sign, none, "签订", "阶段和年度移民工作目标责任书", []⟩
theorem rule_540e00300e52_6 (e : Evidence) :
    review check_540e00300e52_6 e = .unmet ↔ deficient check_540e00300e52_6 e :=
  gap_iff check_540e00300e52_6 e
example : tests check_540e00300e52_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第十五条（节选）　市、区县（自治县）人民政府应当明确开发区与行政区的关系，
明确事项核对
-/
def check_319d75fe0530_15 : Rule := ⟨"市、区县（自治县）人民政府", .specify, none, "明确", "开发区与行政区的关系", []⟩
theorem rule_319d75fe0530_15 (e : Evidence) :
    review check_319d75fe0530_15 e = .unmet ↔ deficient check_319d75fe0530_15 e :=
  gap_iff check_319d75fe0530_15 e
example : tests check_319d75fe0530_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第二十条（节选）　编制招标文件应当明确评标过程中出现相同得分情况的处理方法和程序。
明确事项核对
-/
def check_52e643524797_20 : Rule := ⟨"编制招标文件", .specify, none, "明确", "评标过程中出现相同得分情况的处理方法和程序", []⟩
theorem rule_52e643524797_20 (e : Evidence) :
    review check_52e643524797_20 e = .unmet ↔ deficient check_52e643524797_20 e :=
  gap_iff check_52e643524797_20 e
example : tests check_52e643524797_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第二十五条（节选）　以联合体形式投标的，联合体各方应当签订共同投标协议，
签署事项核对
-/
def check_52e643524797_25 : Rule := ⟨"以联合体形式投标的，联合体各方", .sign, none, "签订", "共同投标协议", []⟩
theorem rule_52e643524797_25 (e : Evidence) :
    review check_52e643524797_25 e = .unmet ↔ deficient check_52e643524797_25 e :=
  gap_iff check_52e643524797_25 e
example : tests check_52e643524797_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第三十六条（节选）　供用水双方应当依法订立供用水合同，
签署事项核对
-/
def check_c4c5ea623b58_36 : Rule := ⟨"供用水双方", .sign, some "依法", "订立", "供用水合同", []⟩
theorem rule_c4c5ea623b58_36 (e : Evidence) :
    review check_c4c5ea623b58_36 e = .unmet ↔ deficient check_c4c5ea623b58_36 e :=
  gap_iff check_c4c5ea623b58_36 e
example : tests check_c4c5ea623b58_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第十七条（节选）　团体标准、企业标准中的产品标准应当明确产品抽样方法、检验方法及判定规则。
明确事项核对
-/
def check_3439c55e06f6_17 : Rule := ⟨"团体标准、企业标准中的产品标准", .specify, none, "明确", "产品抽样方法、检验方法及判定规则", []⟩
theorem rule_3439c55e06f6_17 (e : Evidence) :
    review check_3439c55e06f6_17 e = .unmet ↔ deficient check_3439c55e06f6_17 e :=
  gap_iff check_3439c55e06f6_17 e
example : tests check_3439c55e06f6_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十二条（节选）　公用企业和消费者发生消费者权益争议时，应当提供自己无责任的证据，
文书及材料核对
-/
def check_04601ef9c3f2_22 : Rule := ⟨"公用企业和消费者发生消费者权益争议时，", .submit, none, "提供", "自己无责任的证据", []⟩
theorem rule_04601ef9c3f2_22 (e : Evidence) :
    review check_04601ef9c3f2_22 e = .unmet ↔ deficient check_04601ef9c3f2_22 e :=
  gap_iff check_04601ef9c3f2_22 e
example : tests check_04601ef9c3f2_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第十四条（节选）　湿地名录应当明确湿地的名称、行政区域、地理坐标、总面积、湿地面积、湿地类型、保护方式、主要保护对象、责任主体，
明确事项核对
-/
def check_9640681e89ec_14 : Rule := ⟨"湿地名录", .specify, none, "明确", "湿地的名称、行政区域、地理坐标、总面积、湿地面积、湿地类型、保护方式、主要保护对象、责任主体", []⟩
theorem rule_9640681e89ec_14 (e : Evidence) :
    review check_9640681e89ec_14 e = .unmet ↔ deficient check_9640681e89ec_14 e :=
  gap_iff check_9640681e89ec_14 e
example : tests check_9640681e89ec_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第十三条（节选）　审定合格的新蚕品种在生产和推广使用过程中，如发现有不可克服的弱点，市家蚕品种审定委员会应当提出停止生产、供应和推广的建议，
文书及材料核对
-/
def check_bc4b0a915e8e_13 : Rule := ⟨"审定合格的新蚕品种在生产和推广使用过程中，如发现有不可克服的弱点，市家蚕品种审定委员会", .submit, none, "提出", "停止生产、供应和推广的建议", []⟩
theorem rule_bc4b0a915e8e_13 (e : Evidence) :
    review check_bc4b0a915e8e_13 e = .unmet ↔ deficient check_bc4b0a915e8e_13 e :=
  gap_iff check_bc4b0a915e8e_13 e
example : tests check_bc4b0a915e8e_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十五条（节选）　防汛抗旱规划应当包括组织体系建设、应急工程体系和设施建设、物资和技术储备、抢险队伍和服务组织建设、监测网络建设以及保障措施等主要内容。
明确事项核对
-/
def check_fc6ab9ce9327_15 : Rule := ⟨"防汛抗旱规划", .specify, none, "包括", "组织体系建设、应急工程体系和设施建设、物资和技术储备、抢险队伍和服务组织建设、监测网络建设以及保障措施等主要内容", []⟩
theorem rule_fc6ab9ce9327_15 (e : Evidence) :
    review check_fc6ab9ce9327_15 e = .unmet ↔ deficient check_fc6ab9ce9327_15 e :=
  gap_iff check_fc6ab9ce9327_15 e
example : tests check_fc6ab9ce9327_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十七条（节选）　防汛抗旱应急预案应当包括预案的执行机构、相关部门的职责、预警、洪涝干旱等级划分以及不同等级条件下的应急措施、紧急情况下的水量调度预案和保障措施等内容。
明确事项核对
-/
def check_fc6ab9ce9327_17 : Rule := ⟨"防汛抗旱应急预案", .specify, none, "包括", "预案的执行机构、相关部门的职责、预警、洪涝干旱等级划分以及不同等级条件下的应急措施、紧急情况下的水量调度预案和保障措施等内容", []⟩
theorem rule_fc6ab9ce9327_17 (e : Evidence) :
    review check_fc6ab9ce9327_17 e = .unmet ↔ deficient check_fc6ab9ce9327_17 e :=
  gap_iff check_fc6ab9ce9327_17 e
example : tests check_fc6ab9ce9327_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十三条（节选）　部门预算应当包括本部门及其所属单位预算。
明确事项核对
-/
def check_cba3fcc5f6a4_13 : Rule := ⟨"部门预算", .specify, none, "包括", "本部门及其所属单位预算", []⟩
theorem rule_cba3fcc5f6a4_13 (e : Evidence) :
    review check_cba3fcc5f6a4_13 e = .unmet ↔ deficient check_cba3fcc5f6a4_13 e :=
  gap_iff check_cba3fcc5f6a4_13 e
example : tests check_cba3fcc5f6a4_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
