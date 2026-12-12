import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文节选
第十三条（节选）　县级以上人民政府城市管理行政执法部门应当设立举报电话，建立举报平台，受理举报。
县级以上职责
-/
def check_9e62fb888857_13 : Rule := ⟨.countyUp, "县级以上人民政府城市管理行政执法部门", "设立举报电话，建立举报平台，受理举报", false⟩
theorem rule_9e62fb888857_13 (xs : List Entry) :
    review check_9e62fb888857_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e62fb888857_13 x :=
  witness _ _
example : tests check_9e62fb888857_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第五十四条（节选）　县级以上人民政府应当支持科技型中小企业购买创新服务、开展技术合作，推进科学技术资源开放共享。
县级以上职责
-/
def check_ffcac9ec235b_54 : Rule := ⟨.countyUp, "县级以上人民政府", "支持科技型中小企业购买创新服务、开展技术合作，推进科学技术资源开放共享", false⟩
theorem rule_ffcac9ec235b_54 (xs : List Entry) :
    review check_ffcac9ec235b_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffcac9ec235b_54 x :=
  witness _ _
example : tests check_ffcac9ec235b_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第六十条（节选）　县级以上人民政府及其科学技术行政部门、相关行业主管部门应当加强科研诚信建设，完善对科研失信行为的预防、调查、处理机制和信用修复机制。
县级以上职责
-/
def check_ffcac9ec235b_60 : Rule := ⟨.countyUp, "县级以上人民政府及其科学技术行政部门、相关行业主管部门", "加强科研诚信建设，完善对科研失信行为的预防、调查、处理机制和信用修复机制", false⟩
theorem rule_ffcac9ec235b_60 (xs : List Entry) :
    review check_ffcac9ec235b_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffcac9ec235b_60 x :=
  witness _ _
example : tests check_ffcac9ec235b_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当确定专人负责突发事件应对日常工作。
乡镇和街道职责
-/
def check_3b529a425401_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定专人负责突发事件应对日常工作", false⟩
theorem rule_3b529a425401_7 (xs : List Entry) :
    review check_3b529a425401_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b529a425401_7 x :=
  witness _ _
example : tests check_3b529a425401_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第二十九条（节选）　县级以上人民政府、专项应急指挥机构应当成立应急管理专家组，建立健全应急决策咨询制度。
县级以上职责
-/
def check_3b529a425401_29 : Rule := ⟨.countyUp, "县级以上人民政府、专项应急指挥机构", "成立应急管理专家组，建立健全应急决策咨询制度", false⟩
theorem rule_3b529a425401_29 (xs : List Entry) :
    review check_3b529a425401_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b529a425401_29 x :=
  witness _ _
example : tests check_3b529a425401_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第三十九条（节选）　任何单位和个人不得编造、传播有关突发事件事态发展或者应对工作的虚假信息。
普遍禁止
-/
def check_3b529a425401_39 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关突发事件事态发展或者应对工作的虚假信息", true⟩
theorem rule_3b529a425401_39 (xs : List Entry) :
    review check_3b529a425401_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b529a425401_39 x :=
  witness _ _
example : tests check_3b529a425401_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第三十二条（节选）　任何单位和个人不得编造、散布虚假的粮食安全信息。
普遍禁止
-/
def check_1921ee1cca1e_32 : Rule := ⟨.publicActors, "任何单位和个人", "编造、散布虚假的粮食安全信息", true⟩
theorem rule_1921ee1cca1e_32 (xs : List Entry) :
    review check_1921ee1cca1e_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1921ee1cca1e_32 x :=
  witness _ _
example : tests check_1921ee1cca1e_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第四十四条（节选）　县级以上人民政府农业农村、粮食和储备主管部门应当依照国家和省有关规定建立粮食生产经营者信用档案，记录日常监督检查结果和违法行为查处等信息，依法实施守信激励和失信惩戒。
县级以上职责
-/
def check_1921ee1cca1e_44 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、粮食和储备主管部门", "依照国家和省有关规定建立粮食生产经营者信用档案，记录日常监督检查结果和违法行为查处等信息，依法实施守信激励和失信惩戒", false⟩
theorem rule_1921ee1cca1e_44 (xs : List Entry) :
    review check_1921ee1cca1e_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1921ee1cca1e_44 x :=
  witness _ _
example : tests check_1921ee1cca1e_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第九条（节选）　县级以上人民政府应当对在保护利用红色文化遗址工作中做出突出贡献的单位、个人给予表彰和奖励。
县级以上职责
-/
def check_22c37e5f6dd7_9 : Rule := ⟨.countyUp, "县级以上人民政府", "对在保护利用红色文化遗址工作中做出突出贡献的单位、个人给予表彰和奖励", false⟩
theorem rule_22c37e5f6dd7_9 (xs : List Entry) :
    review check_22c37e5f6dd7_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c37e5f6dd7_9 x :=
  witness _ _
example : tests check_22c37e5f6dd7_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第十九条（节选）　县级以上人民政府统计机构应当建立统计资料存储备份机制，防止统计资料毁损和灭失，保障统计信息安全。
县级以上职责
-/
def check_53e5fc70fc1e_19 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "建立统计资料存储备份机制，防止统计资料毁损和灭失，保障统计信息安全", false⟩
theorem rule_53e5fc70fc1e_19 (xs : List Entry) :
    review check_53e5fc70fc1e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53e5fc70fc1e_19 x :=
  witness _ _
example : tests check_53e5fc70fc1e_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第二十一条（节选）　县级以上人民政府统计机构应当建立健全统计资料定期依法公布制度，及时为社会提供查询服务。
县级以上职责
-/
def check_53e5fc70fc1e_21 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "建立健全统计资料定期依法公布制度，及时为社会提供查询服务", false⟩
theorem rule_53e5fc70fc1e_21 (xs : List Entry) :
    review check_53e5fc70fc1e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53e5fc70fc1e_21 x :=
  witness _ _
example : tests check_53e5fc70fc1e_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第二十八条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当建立健全统计工作责任制，防范和惩治统计造假、弄虚作假，保障统计数据质量。
县级以上职责
-/
def check_53e5fc70fc1e_28 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "建立健全统计工作责任制，防范和惩治统计造假、弄虚作假，保障统计数据质量", false⟩
theorem rule_53e5fc70fc1e_28 (xs : List Entry) :
    review check_53e5fc70fc1e_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53e5fc70fc1e_28 x :=
  witness _ _
example : tests check_53e5fc70fc1e_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第十一条（节选）　县级以上人民政府发展改革、审批服务管理部门应当将绿色建筑建设指标纳入项目评估和审查范围。
县级以上职责
-/
def check_604cbc00275b_11 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、审批服务管理部门", "将绿色建筑建设指标纳入项目评估和审查范围", false⟩
theorem rule_604cbc00275b_11 (xs : List Entry) :
    review check_604cbc00275b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_604cbc00275b_11 x :=
  witness _ _
example : tests check_604cbc00275b_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合做好节水工作，村（居）民委员会引导村民、居民节约用水。
乡镇和街道职责
-/
def check_5aade6f0fe33_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好节水工作，村（居）民委员会引导村民、居民节约用水", false⟩
theorem rule_5aade6f0fe33_5 (xs : List Entry) :
    review check_5aade6f0fe33_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5aade6f0fe33_5 x :=
  witness _ _
example : tests check_5aade6f0fe33_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第十九条（节选）　县级以上人民政府应当指导、协调本级行政执法机关的行政检查活动，避免重复检查和多头检查。
县级以上职责
-/
def check_c7eb78371378_19 : Rule := ⟨.countyUp, "县级以上人民政府", "指导、协调本级行政执法机关的行政检查活动，避免重复检查和多头检查", false⟩
theorem rule_c7eb78371378_19 (xs : List Entry) :
    review check_c7eb78371378_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7eb78371378_19 x :=
  witness _ _
example : tests check_c7eb78371378_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十一条（节选）　任何单位和个人不得伪造、盗用、倒卖计量检定印、证。
普遍禁止
-/
def check_e2127be64680_11 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、盗用、倒卖计量检定印、证", true⟩
theorem rule_e2127be64680_11 (xs : List Entry) :
    review check_e2127be64680_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2127be64680_11 x :=
  witness _ _
example : tests check_e2127be64680_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第七条（节选）　任何组织和个人不得利用通信设施危害国家安全、社会公共利益和他人合法权益。
普遍禁止
-/
def check_c877cf91a0ca_7 : Rule := ⟨.publicActors, "任何组织和个人", "利用通信设施危害国家安全、社会公共利益和他人合法权益", true⟩
theorem rule_c877cf91a0ca_7 (xs : List Entry) :
    review check_c877cf91a0ca_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c877cf91a0ca_7 x :=
  witness _ _
example : tests check_c877cf91a0ca_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十七条（节选）　任何单位和个人不得向社会散布地震预测意见、地震预报意见。
普遍禁止
-/
def check_b45f786b6136_17 : Rule := ⟨.publicActors, "任何单位和个人", "向社会散布地震预测意见、地震预报意见", true⟩
theorem rule_b45f786b6136_17 (xs : List Entry) :
    review check_b45f786b6136_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b45f786b6136_17 x :=
  witness _ _
example : tests check_b45f786b6136_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第四十条（节选）　任何单位和个人不得截留、挪用地震救灾资金和物资。
普遍禁止
-/
def check_b45f786b6136_40 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用地震救灾资金和物资", true⟩
theorem rule_b45f786b6136_40 (xs : List Entry) :
    review check_b45f786b6136_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b45f786b6136_40 x :=
  witness _ _
example : tests check_b45f786b6136_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_44f8e6b58630_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好非物质文化遗产保护工作", false⟩
theorem rule_44f8e6b58630_5 (xs : List Entry) :
    review check_44f8e6b58630_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44f8e6b58630_5 x :=
  witness _ _
example : tests check_44f8e6b58630_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十三条（节选）　县级以上人民政府应当按照决议、决定的要求，将执行决议、决定的情况向本级人民代表大会常务委员会报告。
县级以上职责
-/
def check_b4b156ea0d40_23 : Rule := ⟨.countyUp, "县级以上人民政府", "按照决议、决定的要求，将执行决议、决定的情况向本级人民代表大会常务委员会报告", false⟩
theorem rule_b4b156ea0d40_23 (xs : List Entry) :
    review check_b4b156ea0d40_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4b156ea0d40_23 x :=
  witness _ _
example : tests check_b4b156ea0d40_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第三十八条（节选）　县级以上人民政府审计部门应当向本级人民代表大会有关专门委员会和常务委员会有关工作机构报告上一年度预算执行和其他财政收支的审计工作情况。
县级以上职责
-/
def check_b4b156ea0d40_38 : Rule := ⟨.countyUp, "县级以上人民政府审计部门", "向本级人民代表大会有关专门委员会和常务委员会有关工作机构报告上一年度预算执行和其他财政收支的审计工作情况", false⟩
theorem rule_b4b156ea0d40_38 (xs : List Entry) :
    review check_b4b156ea0d40_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4b156ea0d40_38 x :=
  witness _ _
example : tests check_b4b156ea0d40_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第二十一条（节选）　县级以上人民政府市场监督管理部门或者商务主管部门应当设立举报电话、举报平台，受理举报。
县级以上职责
-/
def check_d1ab33cc2c2b_21 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门或者商务主管部门", "设立举报电话、举报平台，受理举报", false⟩
theorem rule_d1ab33cc2c2b_21 (xs : List Entry) :
    review check_d1ab33cc2c2b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1ab33cc2c2b_21 x :=
  witness _ _
example : tests check_d1ab33cc2c2b_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第三十五条（节选）　县级以上人民政府教育、人力资源和社会保障部门应当建立健全适用于专门学校教师职称评审、岗位聘用、奖励激励的相关机制，完善绩效考核制度，工资薪酬予以倾斜。
县级以上职责
-/
def check_e2e5ce352c7f_35 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源和社会保障部门", "建立健全适用于专门学校教师职称评审、岗位聘用、奖励激励的相关机制，完善绩效考核制度，工资薪酬予以倾斜", false⟩
theorem rule_e2e5ce352c7f_35 (xs : List Entry) :
    review check_e2e5ce352c7f_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2e5ce352c7f_35 x :=
  witness _ _
example : tests check_e2e5ce352c7f_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第四十九条（节选）　乡镇人民政府、街道办事处应当依托辖区内的未成年人保护工作站，为预防未成年人犯罪开展接访、照料、协调、教育等提供条件。
乡镇和街道职责
-/
def check_e2e5ce352c7f_49 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依托辖区内的未成年人保护工作站，为预防未成年人犯罪开展接访、照料、协调、教育等提供条件", false⟩
theorem rule_e2e5ce352c7f_49 (xs : List Entry) :
    review check_e2e5ce352c7f_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2e5ce352c7f_49 x :=
  witness _ _
example : tests check_e2e5ce352c7f_49 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当在村（居）民委员会聘用食品安全监督员，协助有关部门开展食品安全监督管理工作。
乡镇和街道职责
-/
def check_e87f9fb5337d_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在村（居）民委员会聘用食品安全监督员，协助有关部门开展食品安全监督管理工作", false⟩
theorem rule_e87f9fb5337d_6 (xs : List Entry) :
    review check_e87f9fb5337d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e87f9fb5337d_6 x :=
  witness _ _
example : tests check_e87f9fb5337d_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三十二条（节选）　任何单位和个人不得擅自设置高速公路标志、标线。
普遍禁止
-/
def check_bc3d1024eb4a_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置高速公路标志、标线", true⟩
theorem rule_bc3d1024eb4a_32 (xs : List Entry) :
    review check_bc3d1024eb4a_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc3d1024eb4a_32 x :=
  witness _ _
example : tests check_bc3d1024eb4a_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第四十四条（节选）　县级以上人民政府、省人民政府交通运输、公安等部门应当制定高速公路突发事件应急预案，定期开展应急演练，提高处置突发事件综合能力。
县级以上职责
-/
def check_bc3d1024eb4a_44 : Rule := ⟨.countyUp, "县级以上人民政府、省人民政府交通运输、公安等部门", "制定高速公路突发事件应急预案，定期开展应急演练，提高处置突发事件综合能力", false⟩
theorem rule_bc3d1024eb4a_44 (xs : List Entry) :
    review check_bc3d1024eb4a_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc3d1024eb4a_44 x :=
  witness _ _
example : tests check_bc3d1024eb4a_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第四十七条（节选）　县级以上人民政府应当统筹安排资金，在城市建成区内开展排水管网雨水、污水分流源头治理以及错接混接改造。
县级以上职责
-/
def check_e0ce3311300c_47 : Rule := ⟨.countyUp, "县级以上人民政府", "统筹安排资金，在城市建成区内开展排水管网雨水、污水分流源头治理以及错接混接改造", false⟩
theorem rule_e0ce3311300c_47 (xs : List Entry) :
    review check_e0ce3311300c_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0ce3311300c_47 x :=
  witness _ _
example : tests check_e0ce3311300c_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
