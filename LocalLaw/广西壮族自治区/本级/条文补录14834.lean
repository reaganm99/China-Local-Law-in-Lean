import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十三条（节选）　对监护人侵害未成年人合法权益或者不履行监护职责的案件，民政部门和未成年人保护委员会、学校、居民委员会、村民委员会、妇女联合会、残疾人联合会以及未成年人的近亲属，可以帮助未成年人申请法律援助或者司法救助。
可选行为及其限定核对
-/
def check_8874921c0d76_43 : Rule :=
  ⟨"对监护人侵害未成年人合法权益或者不履行监护职责的案件，民政部门和未成年人保护委员会、学校、居民委员会、村民委员会、妇女联合会、残疾人联合会以及未成年人的近亲属，", .option, none, "帮助", "未成年人申请法律援助或者司法救助"⟩
theorem rule_8874921c0d76_43 (e : Evidence) :
    review check_8874921c0d76_43 e = .fulfilled ∨ review check_8874921c0d76_43 e = .exercised ∨
      review check_8874921c0d76_43 e = .prohibited ↔ occurred check_8874921c0d76_43 e :=
  event_iff check_8874921c0d76_43 e
example : tests check_8874921c0d76_43 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二十一条（节选）　平陆运河原则上不得设置横跨航道的渡口，
禁止行为与对象同案核对
-/
def check_f953ef1d4022_21 : Rule :=
  ⟨"平陆运河原则上", .ban, none, "设置", "横跨航道的渡口"⟩
theorem rule_f953ef1d4022_21 (e : Evidence) :
    review check_f953ef1d4022_21 e = .fulfilled ∨ review check_f953ef1d4022_21 e = .exercised ∨
      review check_f953ef1d4022_21 e = .prohibited ↔ occurred check_f953ef1d4022_21 e :=
  event_iff check_f953ef1d4022_21 e
example : tests check_f953ef1d4022_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十三条（节选）　食品小作坊应当建立进货、销售台账，
正向行为及其限定核对
-/
def check_a5651f64cedf_13 : Rule :=
  ⟨"食品小作坊", .duty, none, "建立", "进货、销售台账"⟩
theorem rule_a5651f64cedf_13 (e : Evidence) :
    review check_a5651f64cedf_13 e = .fulfilled ∨ review check_a5651f64cedf_13 e = .exercised ∨
      review check_a5651f64cedf_13 e = .prohibited ↔ occurred check_a5651f64cedf_13 e :=
  event_iff check_a5651f64cedf_13 e
example : tests check_a5651f64cedf_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
