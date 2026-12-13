import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第十六条（节选）　法规草案与本市其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_4bf95396d49a_16 : Rule :=
  ⟨"法规草案与本市其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_4bf95396d49a_16 (e : Evidence) :
    review check_4bf95396d49a_16 e = .fulfilled ∨ review check_4bf95396d49a_16 e = .exercised ∨
      review check_4bf95396d49a_16 e = .prohibited ↔ occurred check_4bf95396d49a_16 e :=
  event_iff check_4bf95396d49a_16 e
example : tests check_4bf95396d49a_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二十四条（节选）　经营者应当使用国家法定计量单位和合格的计量器具。
正向行为及其限定核对
-/
def check_301cf70e3713_24 : Rule :=
  ⟨"经营者", .duty, none, "使用", "国家法定计量单位和合格的计量器具"⟩
theorem rule_301cf70e3713_24 (e : Evidence) :
    review check_301cf70e3713_24 e = .fulfilled ∨ review check_301cf70e3713_24 e = .exercised ∨
      review check_301cf70e3713_24 e = .prohibited ↔ occurred check_301cf70e3713_24 e :=
  event_iff check_301cf70e3713_24 e
example : tests check_301cf70e3713_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第三十二条（节选）　市场监督管理人员不得从事经营活动，
禁止行为与对象同案核对
-/
def check_301cf70e3713_32 : Rule :=
  ⟨"市场监督管理人员", .ban, none, "从事", "经营活动"⟩
theorem rule_301cf70e3713_32 (e : Evidence) :
    review check_301cf70e3713_32 e = .fulfilled ∨ review check_301cf70e3713_32 e = .exercised ∨
      review check_301cf70e3713_32 e = .prohibited ↔ occurred check_301cf70e3713_32 e :=
  event_iff check_301cf70e3713_32 e
example : tests check_301cf70e3713_32 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第八条（节选）　律师可以接受国家机关、社会团体的邀请或者委托，
可选行为及其限定核对
-/
def check_13467acd212a_8 : Rule :=
  ⟨"律师", .option, none, "接受", "国家机关、社会团体的邀请或者委托"⟩
theorem rule_13467acd212a_8 (e : Evidence) :
    review check_13467acd212a_8 e = .fulfilled ∨ review check_13467acd212a_8 e = .exercised ∨
      review check_13467acd212a_8 e = .prohibited ↔ occurred check_13467acd212a_8 e :=
  event_iff check_13467acd212a_8 e
example : tests check_13467acd212a_8 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十七条（节选）　律师协会应当保障律师依法执业，
正向行为及其限定核对
-/
def check_13467acd212a_27 : Rule :=
  ⟨"律师协会", .duty, none, "保障", "律师依法执业"⟩
theorem rule_13467acd212a_27 (e : Evidence) :
    review check_13467acd212a_27 e = .fulfilled ∨ review check_13467acd212a_27 e = .exercised ∨
      review check_13467acd212a_27 e = .prohibited ↔ occurred check_13467acd212a_27 e :=
  event_iff check_13467acd212a_27 e
example : tests check_13467acd212a_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第八条（节选）　在本市行政区域内居住、工作、生活、学习、旅游以及从事其他活动的单位和个人，应当维护社会公德、加强职业道德、弘扬家庭美德、提升个人品德，
正向行为及其限定核对
-/
def check_a7368e6db50d_8 : Rule :=
  ⟨"在本市行政区域内居住、工作、生活、学习、旅游以及从事其他活动的单位和个人，", .duty, none, "维护", "社会公德、加强职业道德、弘扬家庭美德、提升个人品德"⟩
theorem rule_a7368e6db50d_8 (e : Evidence) :
    review check_a7368e6db50d_8 e = .fulfilled ∨ review check_a7368e6db50d_8 e = .exercised ∨
      review check_a7368e6db50d_8 e = .prohibited ↔ occurred check_a7368e6db50d_8 e :=
  event_iff check_a7368e6db50d_8 e
example : tests check_a7368e6db50d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第四十二条（节选）　曝光不文明行为时，应当保护相关单位和个人信息，
正向行为及其限定核对
-/
def check_a7368e6db50d_42 : Rule :=
  ⟨"曝光不文明行为时，", .duty, none, "保护", "相关单位和个人信息"⟩
theorem rule_a7368e6db50d_42 (e : Evidence) :
    review check_a7368e6db50d_42 e = .fulfilled ∨ review check_a7368e6db50d_42 e = .exercised ∨
      review check_a7368e6db50d_42 e = .prohibited ↔ occurred check_a7368e6db50d_42 e :=
  event_iff check_a7368e6db50d_42 e
example : tests check_a7368e6db50d_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第二十一条（节选）　服务项目的环境保护设施必须保持正常运转，
正向行为及其限定核对
-/
def check_6fe909cd165b_21 : Rule :=
  ⟨"服务项目的环境保护设施", .duty, none, "保持", "正常运转"⟩
theorem rule_6fe909cd165b_21 (e : Evidence) :
    review check_6fe909cd165b_21 e = .fulfilled ∨ review check_6fe909cd165b_21 e = .exercised ∨
      review check_6fe909cd165b_21 e = .prohibited ↔ occurred check_6fe909cd165b_21 e :=
  event_iff check_6fe909cd165b_21 e
example : tests check_6fe909cd165b_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十六条（节选）　各单位应当保持档案工作人员的相对稳定，
正向行为及其限定核对
-/
def check_fe9a5c343e04_16 : Rule :=
  ⟨"各单位", .duty, none, "保持", "档案工作人员的相对稳定"⟩
theorem rule_fe9a5c343e04_16 (e : Evidence) :
    review check_fe9a5c343e04_16 e = .fulfilled ∨ review check_fe9a5c343e04_16 e = .exercised ∨
      review check_fe9a5c343e04_16 e = .prohibited ↔ occurred check_fe9a5c343e04_16 e :=
  event_iff check_fe9a5c343e04_16 e
example : tests check_fe9a5c343e04_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第二十一条（节选）　航道、锚地应当保持符合技术设计要求。
正向行为及其限定核对
-/
def check_3c4dcfe661fa_21 : Rule :=
  ⟨"航道、锚地", .duty, none, "保持", "符合技术设计要求"⟩
theorem rule_3c4dcfe661fa_21 (e : Evidence) :
    review check_3c4dcfe661fa_21 e = .fulfilled ∨ review check_3c4dcfe661fa_21 e = .exercised ∨
      review check_3c4dcfe661fa_21 e = .prohibited ↔ occurred check_3c4dcfe661fa_21 e :=
  event_iff check_3c4dcfe661fa_21 e
example : tests check_3c4dcfe661fa_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第三十六条（节选）　浮船坞修造作业结束后，应当进行坞内的清理和清洁，
正向行为及其限定核对
-/
def check_0624062ffdf0_36 : Rule :=
  ⟨"浮船坞修造作业结束后，", .duty, none, "进行", "坞内的清理和清洁"⟩
theorem rule_0624062ffdf0_36 (e : Evidence) :
    review check_0624062ffdf0_36 e = .fulfilled ∨ review check_0624062ffdf0_36 e = .exercised ∨
      review check_0624062ffdf0_36 e = .prohibited ↔ occurred check_0624062ffdf0_36 e :=
  event_iff check_0624062ffdf0_36 e
example : tests check_0624062ffdf0_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
