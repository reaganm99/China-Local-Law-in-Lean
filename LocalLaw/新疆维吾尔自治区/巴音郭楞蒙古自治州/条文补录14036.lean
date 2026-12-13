import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二十条（节选）　自治州和库尔勒香梨产区县（市）气象部门应当加强对大风、低温、沙尘、冰雹等气象灾害的监测，
正向行为及其限定核对
-/
def check_4649d597b744_20 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）气象部门", .duty, none, "加强", "对大风、低温、沙尘、冰雹等气象灾害的监测"⟩
theorem rule_4649d597b744_20 (e : Evidence) :
    review check_4649d597b744_20 e = .fulfilled ∨ review check_4649d597b744_20 e = .exercised ∨
      review check_4649d597b744_20 e = .prohibited ↔ occurred check_4649d597b744_20 e :=
  event_iff check_4649d597b744_20 e
example : tests check_4649d597b744_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十三条（节选）　自治州人民政府和库尔勒香梨产区县（市）人民政府应当加大对库尔勒香梨产业高质量发展的投入，
正向行为及其限定核对
-/
def check_4649d597b744_33 : Rule :=
  ⟨"自治州人民政府和库尔勒香梨产区县（市）人民政府", .duty, none, "加大", "对库尔勒香梨产业高质量发展的投入"⟩
theorem rule_4649d597b744_33 (e : Evidence) :
    review check_4649d597b744_33 e = .fulfilled ∨ review check_4649d597b744_33 e = .exercised ∨
      review check_4649d597b744_33 e = .prohibited ↔ occurred check_4649d597b744_33 e :=
  event_iff check_4649d597b744_33 e
example : tests check_4649d597b744_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十七条（节选）　燃气经营者应当提高科学化、信息化、标准化管理水平，
正向行为及其限定核对
-/
def check_c0fb7ef6d5ce_27 : Rule :=
  ⟨"燃气经营者", .duty, none, "提高", "科学化、信息化、标准化管理水平"⟩
theorem rule_c0fb7ef6d5ce_27 (e : Evidence) :
    review check_c0fb7ef6d5ce_27 e = .fulfilled ∨ review check_c0fb7ef6d5ce_27 e = .exercised ∨
      review check_c0fb7ef6d5ce_27 e = .prohibited ↔ occurred check_c0fb7ef6d5ce_27 e :=
  event_iff check_c0fb7ef6d5ce_27 e
example : tests check_c0fb7ef6d5ce_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第九条（节选）　自治州人民政府和优势红枣产区县级人民政府应当加强红枣产业专业人才队伍建设，
正向行为及其限定核对
-/
def check_81d2a4ff27d0_9 : Rule :=
  ⟨"自治州人民政府和优势红枣产区县级人民政府", .duty, none, "加强", "红枣产业专业人才队伍建设"⟩
theorem rule_81d2a4ff27d0_9 (e : Evidence) :
    review check_81d2a4ff27d0_9 e = .fulfilled ∨ review check_81d2a4ff27d0_9 e = .exercised ∨
      review check_81d2a4ff27d0_9 e = .prohibited ↔ occurred check_81d2a4ff27d0_9 e :=
  event_iff check_81d2a4ff27d0_9 e
example : tests check_81d2a4ff27d0_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十三条（节选）　自治州人民政府应当支持优势红枣产区县级人民政府建设专业市场、贸易集散中心和电子交易平台，
正向行为及其限定核对
-/
def check_81d2a4ff27d0_13 : Rule :=
  ⟨"自治州人民政府", .duty, none, "支持", "优势红枣产区县级人民政府建设专业市场、贸易集散中心和电子交易平台"⟩
theorem rule_81d2a4ff27d0_13 (e : Evidence) :
    review check_81d2a4ff27d0_13 e = .fulfilled ∨ review check_81d2a4ff27d0_13 e = .exercised ∨
      review check_81d2a4ff27d0_13 e = .prohibited ↔ occurred check_81d2a4ff27d0_13 e :=
  event_iff check_81d2a4ff27d0_13 e
example : tests check_81d2a4ff27d0_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十二条（节选）　养犬人饲养犬只不得干扰他人正常生活，
禁止行为与对象同案核对
-/
def check_abde26052107_22 : Rule :=
  ⟨"养犬人饲养犬只", .ban, none, "干扰", "他人正常生活"⟩
theorem rule_abde26052107_22 (e : Evidence) :
    review check_abde26052107_22 e = .fulfilled ∨ review check_abde26052107_22 e = .exercised ∨
      review check_abde26052107_22 e = .prohibited ↔ occurred check_abde26052107_22 e :=
  event_iff check_abde26052107_22 e
example : tests check_abde26052107_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
