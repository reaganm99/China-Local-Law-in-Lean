import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第九条（节选）　举行听证会，听证机构应当确定二至五名主持人，
正向行为及其限定核对
-/
def check_4c4d338f2d56_9 : Rule :=
  ⟨"举行听证会，听证机构", .duty, none, "确定", "二至五名主持人"⟩
theorem rule_4c4d338f2d56_9 (e : Evidence) :
    review check_4c4d338f2d56_9 e = .fulfilled ∨ review check_4c4d338f2d56_9 e = .exercised ∨
      review check_4c4d338f2d56_9 e = .prohibited ↔ occurred check_4c4d338f2d56_9 e :=
  event_iff check_4c4d338f2d56_9 e
example : tests check_4c4d338f2d56_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第二十六条（节选）　代表依法执行职务，其所在单位应当给予时间保证和提供便利条件，
正向行为及其限定核对
-/
def check_a6ad4f9b4303_26 : Rule :=
  ⟨"代表依法执行职务，其所在单位", .duty, none, "给予", "时间保证和提供便利条件"⟩
theorem rule_a6ad4f9b4303_26 (e : Evidence) :
    review check_a6ad4f9b4303_26 e = .fulfilled ∨ review check_a6ad4f9b4303_26 e = .exercised ∨
      review check_a6ad4f9b4303_26 e = .prohibited ↔ occurred check_a6ad4f9b4303_26 e :=
  event_iff check_a6ad4f9b4303_26 e
example : tests check_a6ad4f9b4303_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第十五条（节选）　建设保障性住房应当符合循环经济的要求，
正向行为及其限定核对
-/
def check_7257f4aa1490_15 : Rule :=
  ⟨"建设保障性住房", .duty, none, "符合", "循环经济的要求"⟩
theorem rule_7257f4aa1490_15 (e : Evidence) :
    review check_7257f4aa1490_15 e = .fulfilled ∨ review check_7257f4aa1490_15 e = .exercised ∨
      review check_7257f4aa1490_15 e = .prohibited ↔ occurred check_7257f4aa1490_15 e :=
  event_iff check_7257f4aa1490_15 e
example : tests check_7257f4aa1490_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第五十二条（节选）　监管部门行使监督管理职责，不得妨碍经营者正常的生产经营活动，
禁止行为与对象同案核对
-/
def check_0549520b35d8_52 : Rule :=
  ⟨"监管部门行使监督管理职责，", .ban, none, "妨碍", "经营者正常的生产经营活动"⟩
theorem rule_0549520b35d8_52 (e : Evidence) :
    review check_0549520b35d8_52 e = .fulfilled ∨ review check_0549520b35d8_52 e = .exercised ∨
      review check_0549520b35d8_52 e = .prohibited ↔ occurred check_0549520b35d8_52 e :=
  event_iff check_0549520b35d8_52 e
example : tests check_0549520b35d8_52 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四条（节选）　制定法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_eed50226ea34_4 : Rule :=
  ⟨"制定法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_eed50226ea34_4 (e : Evidence) :
    review check_eed50226ea34_4 e = .fulfilled ∨ review check_eed50226ea34_4 e = .exercised ∨
      review check_eed50226ea34_4 e = .prohibited ↔ occurred check_eed50226ea34_4 e :=
  event_iff check_eed50226ea34_4 e
example : tests check_eed50226ea34_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五条（节选）　制定法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_eed50226ea34_5 : Rule :=
  ⟨"制定法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_eed50226ea34_5 (e : Evidence) :
    review check_eed50226ea34_5 e = .fulfilled ∨ review check_eed50226ea34_5 e = .exercised ∨
      review check_eed50226ea34_5 e = .prohibited ↔ occurred check_eed50226ea34_5 e :=
  event_iff check_eed50226ea34_5 e
example : tests check_eed50226ea34_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八条（节选）　制定法规应当适应改革需要，
正向行为及其限定核对
-/
def check_eed50226ea34_8 : Rule :=
  ⟨"制定法规", .duty, none, "适应", "改革需要"⟩
theorem rule_eed50226ea34_8 (e : Evidence) :
    review check_eed50226ea34_8 e = .fulfilled ∨ review check_eed50226ea34_8 e = .exercised ∨
      review check_eed50226ea34_8 e = .prohibited ↔ occurred check_eed50226ea34_8 e :=
  event_iff check_eed50226ea34_8 e
example : tests check_eed50226ea34_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第三十二条（节选）　法规草案内容与本市其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_eed50226ea34_32 : Rule :=
  ⟨"法规草案内容与本市其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_eed50226ea34_32 (e : Evidence) :
    review check_eed50226ea34_32 e = .fulfilled ∨ review check_eed50226ea34_32 e = .exercised ∨
      review check_eed50226ea34_32 e = .prohibited ↔ occurred check_eed50226ea34_32 e :=
  event_iff check_eed50226ea34_32 e
example : tests check_eed50226ea34_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第十二条（节选）　人民调解委员会以及调解工作室、调解小组在调解场所应当使用统一的名称和标识。
正向行为及其限定核对
-/
def check_121760d8b423_12 : Rule :=
  ⟨"人民调解委员会以及调解工作室、调解小组在调解场所", .duty, none, "使用", "统一的名称和标识"⟩
theorem rule_121760d8b423_12 (e : Evidence) :
    review check_121760d8b423_12 e = .fulfilled ∨ review check_121760d8b423_12 e = .exercised ∨
      review check_121760d8b423_12 e = .prohibited ↔ occurred check_121760d8b423_12 e :=
  event_iff check_121760d8b423_12 e
example : tests check_121760d8b423_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十六条（节选）　人民检察院对严重侵害职工权益的案件，可以支持受侵害的职工依法提起诉讼。
可选行为及其限定核对
-/
def check_9e380eab44db_46 : Rule :=
  ⟨"人民检察院对严重侵害职工权益的案件，", .option, none, "支持", "受侵害的职工依法提起诉讼"⟩
theorem rule_9e380eab44db_46 (e : Evidence) :
    review check_9e380eab44db_46 e = .fulfilled ∨ review check_9e380eab44db_46 e = .exercised ∨
      review check_9e380eab44db_46 e = .prohibited ↔ occurred check_9e380eab44db_46 e :=
  event_iff check_9e380eab44db_46 e
example : tests check_9e380eab44db_46 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十七条（节选）　各级工会应当自觉接受会员和职工的监督，
正向行为及其限定核对
-/
def check_9e380eab44db_47 : Rule :=
  ⟨"各级工会", .duty, (some "自觉"), "接受", "会员和职工的监督"⟩
theorem rule_9e380eab44db_47 (e : Evidence) :
    review check_9e380eab44db_47 e = .fulfilled ∨ review check_9e380eab44db_47 e = .exercised ∨
      review check_9e380eab44db_47 e = .prohibited ↔ occurred check_9e380eab44db_47 e :=
  event_iff check_9e380eab44db_47 e
example : tests check_9e380eab44db_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第十六条（节选）　建筑工程的门、窗、墙板等非承重构件应当使用预制构配件。
正向行为及其限定核对
-/
def check_520bbccb31f3_16 : Rule :=
  ⟨"建筑工程的门、窗、墙板等非承重构件", .duty, none, "使用", "预制构配件"⟩
theorem rule_520bbccb31f3_16 (e : Evidence) :
    review check_520bbccb31f3_16 e = .fulfilled ∨ review check_520bbccb31f3_16 e = .exercised ∨
      review check_520bbccb31f3_16 e = .prohibited ↔ occurred check_520bbccb31f3_16 e :=
  event_iff check_520bbccb31f3_16 e
example : tests check_520bbccb31f3_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第七条（节选）　转岗和新上岗的船员应当进行熟悉培训。
正向行为及其限定核对
-/
def check_160e86615b3c_7 : Rule :=
  ⟨"转岗和新上岗的船员", .duty, none, "进行", "熟悉培训"⟩
theorem rule_160e86615b3c_7 (e : Evidence) :
    review check_160e86615b3c_7 e = .fulfilled ∨ review check_160e86615b3c_7 e = .exercised ∨
      review check_160e86615b3c_7 e = .prohibited ↔ occurred check_160e86615b3c_7 e :=
  event_iff check_160e86615b3c_7 e
example : tests check_160e86615b3c_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第四十条（节选）　码头应当具备船舶安全作业和靠、离泊条件，
正向行为及其限定核对
-/
def check_160e86615b3c_40 : Rule :=
  ⟨"码头", .duty, none, "具备", "船舶安全作业和靠、离泊条件"⟩
theorem rule_160e86615b3c_40 (e : Evidence) :
    review check_160e86615b3c_40 e = .fulfilled ∨ review check_160e86615b3c_40 e = .exercised ∨
      review check_160e86615b3c_40 e = .prohibited ↔ occurred check_160e86615b3c_40 e :=
  event_iff check_160e86615b3c_40 e
example : tests check_160e86615b3c_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第十八条（节选）　对屠宰畜进行盐酸克伦特罗及其他有害成分的检验、监测费用应当列入部门年度预算。
正向行为及其限定核对
-/
def check_202d958cc967_18 : Rule :=
  ⟨"对屠宰畜进行盐酸克伦特罗及其他有害成分的检验、监测费用", .duty, none, "列入", "部门年度预算"⟩
theorem rule_202d958cc967_18 (e : Evidence) :
    review check_202d958cc967_18 e = .fulfilled ∨ review check_202d958cc967_18 e = .exercised ∨
      review check_202d958cc967_18 e = .prohibited ↔ occurred check_202d958cc967_18 e :=
  event_iff check_202d958cc967_18 e
example : tests check_202d958cc967_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十六条（节选）　节约用水设施应当符合有关标准、规定、技术规范以及经审查同意的节约用水配套设施建设报告。
正向行为及其限定核对
-/
def check_cbe905faf8ac_26 : Rule :=
  ⟨"节约用水设施", .duty, none, "符合", "有关标准、规定、技术规范以及经审查同意的节约用水配套设施建设报告"⟩
theorem rule_cbe905faf8ac_26 (e : Evidence) :
    review check_cbe905faf8ac_26 e = .fulfilled ∨ review check_cbe905faf8ac_26 e = .exercised ∨
      review check_cbe905faf8ac_26 e = .prohibited ↔ occurred check_cbe905faf8ac_26 e :=
  event_iff check_cbe905faf8ac_26 e
example : tests check_cbe905faf8ac_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第四十条（节选）　园林绿化、环境卫生等市政用水以及生态景观用水应当采用先进节约用水技术，
正向行为及其限定核对
-/
def check_cbe905faf8ac_40 : Rule :=
  ⟨"园林绿化、环境卫生等市政用水以及生态景观用水", .duty, none, "采用", "先进节约用水技术"⟩
theorem rule_cbe905faf8ac_40 (e : Evidence) :
    review check_cbe905faf8ac_40 e = .fulfilled ∨ review check_cbe905faf8ac_40 e = .exercised ∨
      review check_cbe905faf8ac_40 e = .prohibited ↔ occurred check_cbe905faf8ac_40 e :=
  event_iff check_cbe905faf8ac_40 e
example : tests check_cbe905faf8ac_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三十一条（节选）　对无法自行处理和回收利用的废液，应当委托具备相应资质的企业进行处理和回收利用。
正向行为及其限定核对
-/
def check_b8df6aa54308_31 : Rule :=
  ⟨"对无法自行处理和回收利用的废液，", .duty, none, "委托", "具备相应资质的企业进行处理和回收利用"⟩
theorem rule_b8df6aa54308_31 (e : Evidence) :
    review check_b8df6aa54308_31 e = .fulfilled ∨ review check_b8df6aa54308_31 e = .exercised ∨
      review check_b8df6aa54308_31 e = .prohibited ↔ occurred check_b8df6aa54308_31 e :=
  event_iff check_b8df6aa54308_31 e
example : tests check_b8df6aa54308_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十四条（节选）　资源综合利用应当列入市、区人民政府国民经济和社会发展计划。
正向行为及其限定核对
-/
def check_b8df6aa54308_44 : Rule :=
  ⟨"资源综合利用", .duty, none, "列入", "市、区人民政府国民经济和社会发展计划"⟩
theorem rule_b8df6aa54308_44 (e : Evidence) :
    review check_b8df6aa54308_44 e = .fulfilled ∨ review check_b8df6aa54308_44 e = .exercised ∨
      review check_b8df6aa54308_44 e = .prohibited ↔ occurred check_b8df6aa54308_44 e :=
  event_iff check_b8df6aa54308_44 e
example : tests check_b8df6aa54308_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
