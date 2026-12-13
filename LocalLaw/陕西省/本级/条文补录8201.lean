import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三十七条（节选）　村民在规划区内建设住宅需要申请宅基地的，应当先向村民小组或者村民委员会提出申请，
条件与行为同案核对
-/
def check_8cf4d2f42fa4_37 : Rule :=
  ⟨"村民在规划区内建设住宅需要申请宅基地", .condition, .duty, "先向村民小组或者村民委员会提出申请"⟩
theorem rule_8cf4d2f42fa4_37 (e : Evidence) :
    review check_8cf4d2f42fa4_37 e = present check_8cf4d2f42fa4_37.mode ↔ matched check_8cf4d2f42fa4_37 e :=
  present_iff check_8cf4d2f42fa4_37 e
example : tests check_8cf4d2f42fa4_37 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第三十五条（节选）　实行简易调解的，可以不作全程笔录，
条件与行为同案核对
-/
def check_5f75d21c9deb_35 : Rule :=
  ⟨"实行简易调解", .condition, .option, "不作全程笔录"⟩
theorem rule_5f75d21c9deb_35 (e : Evidence) :
    review check_5f75d21c9deb_35 e = present check_5f75d21c9deb_35.mode ↔ matched check_5f75d21c9deb_35 e :=
  present_iff check_5f75d21c9deb_35 e
example : tests check_5f75d21c9deb_35 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第十九条（节选）　土地使用权出让合同约定的使用年限届满，土地使用者需要继续使用土地的，应当至迟于届满前一年申请续期，
条件与行为同案核对
-/
def check_550fe6edd2e0_19 : Rule :=
  ⟨"土地使用权出让合同约定的使用年限届满，土地使用者需要继续使用土地", .condition, .duty, "至迟于届满前一年申请续期"⟩
theorem rule_550fe6edd2e0_19 (e : Evidence) :
    review check_550fe6edd2e0_19 e = present check_550fe6edd2e0_19.mode ↔ matched check_550fe6edd2e0_19 e :=
  present_iff check_550fe6edd2e0_19 e
example : tests check_550fe6edd2e0_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第五十七条（节选）　市容环境卫生行政执法人员履行职务时，应当着装整齐，
参照事件与行动次序核对
-/
def check_2e08932e9c88_57 : Rule :=
  ⟨"市容环境卫生行政执法人员履行职务", .during, .duty, "着装整齐"⟩
theorem rule_2e08932e9c88_57 (e : Evidence) :
    review check_2e08932e9c88_57 e = present check_2e08932e9c88_57.mode ↔ matched check_2e08932e9c88_57 e :=
  present_iff check_2e08932e9c88_57 e
example : tests check_2e08932e9c88_57 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十七条（节选）　自然人、法人和非法人组织认为政务数据存在错误、遗漏等情形，或者存在侵犯国家秘密、商业秘密和个人隐私等情形的，可以向政务数据处理者提出异议，
条件与行为同案核对
-/
def check_81c10b79a073_27 : Rule :=
  ⟨"自然人、法人和非法人组织认为政务数据存在错误、遗漏等情形，或者存在侵犯国家秘密、商业秘密和个人隐私等情形", .condition, .option, "向政务数据处理者提出异议"⟩
theorem rule_81c10b79a073_27 (e : Evidence) :
    review check_81c10b79a073_27 e = present check_81c10b79a073_27.mode ↔ matched check_81c10b79a073_27 e :=
  present_iff check_81c10b79a073_27 e
example : tests check_81c10b79a073_27 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十八条（节选）　质询案提案人过半数对质询答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_221747cf4789_48 : Rule :=
  ⟨"质询案提案人过半数对质询答复不满意", .condition, .option, "提出要求"⟩
theorem rule_221747cf4789_48 (e : Evidence) :
    review check_221747cf4789_48 e = present check_221747cf4789_48.mode ↔ matched check_221747cf4789_48 e :=
  present_iff check_221747cf4789_48 e
example : tests check_221747cf4789_48 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十八条（节选）　公共场所、建筑物及其他设施面向公众的用字，使用外国文字的，应当与规范汉字同时使用，
条件与行为同案核对
-/
def check_c41f018e438d_18 : Rule :=
  ⟨"公共场所、建筑物及其他设施面向公众的用字，使用外国文字", .condition, .duty, "与规范汉字同时使用"⟩
theorem rule_c41f018e438d_18 (e : Evidence) :
    review check_c41f018e438d_18 e = present check_c41f018e438d_18.mode ↔ matched check_c41f018e438d_18 e :=
  present_iff check_c41f018e438d_18 e
example : tests check_c41f018e438d_18 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第十七条（节选）　县（市、区）市场监督管理部门收到申请材料后，应当现场核查，
参照事件与行动次序核对
-/
def check_24bcf4fbd2f5_17 : Rule :=
  ⟨"县（市、区）市场监督管理部门收到申请材料", .after, .duty, "现场核查"⟩
theorem rule_24bcf4fbd2f5_17 (e : Evidence) :
    review check_24bcf4fbd2f5_17 e = present check_24bcf4fbd2f5_17.mode ↔ matched check_24bcf4fbd2f5_17 e :=
  present_iff check_24bcf4fbd2f5_17 e
example : tests check_24bcf4fbd2f5_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .fulfilled] := by rfl

end LocalLaw.Supplement
