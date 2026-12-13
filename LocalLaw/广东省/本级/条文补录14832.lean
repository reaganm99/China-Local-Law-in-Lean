import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十四条（节选）　登记机关对其登记的商事主体进行检查，可以采取专项检查、公示信息抽查、书面检查、实地核查、网络监测等方式。
可选行为及其限定核对
-/
def check_9722add26f57_54 : Rule :=
  ⟨"登记机关对其登记的商事主体进行检查，", .option, none, "采取", "专项检查、公示信息抽查、书面检查、实地核查、网络监测等方式"⟩
theorem rule_9722add26f57_54 (e : Evidence) :
    review check_9722add26f57_54 e = .fulfilled ∨ review check_9722add26f57_54 e = .exercised ∨
      review check_9722add26f57_54 e = .prohibited ↔ occurred check_9722add26f57_54 e :=
  event_iff check_9722add26f57_54 e
example : tests check_9722add26f57_54 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第五十一条（节选）　各级人民政府应当鼓励残疾人参加社会保险，
正向行为及其限定核对
-/
def check_effc2d126e0f_51 : Rule :=
  ⟨"各级人民政府", .duty, none, "鼓励", "残疾人参加社会保险"⟩
theorem rule_effc2d126e0f_51 (e : Evidence) :
    review check_effc2d126e0f_51 e = .fulfilled ∨ review check_effc2d126e0f_51 e = .exercised ∨
      review check_effc2d126e0f_51 e = .prohibited ↔ occurred check_effc2d126e0f_51 e :=
  event_iff check_effc2d126e0f_51 e
example : tests check_effc2d126e0f_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十三条（节选）　学校、幼儿园、托儿所应当加强校园安全管理，
正向行为及其限定核对
-/
def check_a2efe1393b67_23 : Rule :=
  ⟨"学校、幼儿园、托儿所", .duty, none, "加强", "校园安全管理"⟩
theorem rule_a2efe1393b67_23 (e : Evidence) :
    review check_a2efe1393b67_23 e = .fulfilled ∨ review check_a2efe1393b67_23 e = .exercised ∨
      review check_a2efe1393b67_23 e = .prohibited ↔ occurred check_a2efe1393b67_23 e :=
  event_iff check_a2efe1393b67_23 e
example : tests check_a2efe1393b67_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第二十七条（节选）　从事捕捞作业的单位和个人应当遵守国家有关休渔期、禁渔区等保护渔业资源的规定和渔船作业规范；
正向行为及其限定核对
-/
def check_47305c5ca850_27 : Rule :=
  ⟨"从事捕捞作业的单位和个人", .duty, none, "遵守", "国家有关休渔期、禁渔区等保护渔业资源的规定和渔船作业规范"⟩
theorem rule_47305c5ca850_27 (e : Evidence) :
    review check_47305c5ca850_27 e = .fulfilled ∨ review check_47305c5ca850_27 e = .exercised ∨
      review check_47305c5ca850_27 e = .prohibited ↔ occurred check_47305c5ca850_27 e :=
  event_iff check_47305c5ca850_27 e
example : tests check_47305c5ca850_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
