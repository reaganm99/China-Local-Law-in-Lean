import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第十五条（节选）　集中交易市场的开办者、柜台出租者和展销会举办者，应当审查入场经营者的营业执照、经营资质、资格等证明文件，
正向行为及其限定核对
-/
def check_0dd2d8b7571c_15 : Rule :=
  ⟨"集中交易市场的开办者、柜台出租者和展销会举办者，", .duty, none, "审查", "入场经营者的营业执照、经营资质、资格等证明文件"⟩
theorem rule_0dd2d8b7571c_15 (e : Evidence) :
    review check_0dd2d8b7571c_15 e = .fulfilled ∨ review check_0dd2d8b7571c_15 e = .exercised ∨
      review check_0dd2d8b7571c_15 e = .prohibited ↔ occurred check_0dd2d8b7571c_15 e :=
  event_iff check_0dd2d8b7571c_15 e
example : tests check_0dd2d8b7571c_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十一条（节选）　监护人应当履行监护职责，
正向行为及其限定核对
-/
def check_9d665c54bbbc_41 : Rule :=
  ⟨"监护人", .duty, none, "履行", "监护职责"⟩
theorem rule_9d665c54bbbc_41 (e : Evidence) :
    review check_9d665c54bbbc_41 e = .fulfilled ∨ review check_9d665c54bbbc_41 e = .exercised ∨
      review check_9d665c54bbbc_41 e = .prohibited ↔ occurred check_9d665c54bbbc_41 e :=
  event_iff check_9d665c54bbbc_41 e
example : tests check_9d665c54bbbc_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十二条（节选）　申请人身安全保护令应当提交书面申请，
正向行为及其限定核对
-/
def check_dc0456dfb0b0_32 : Rule :=
  ⟨"申请人身安全保护令", .duty, none, "提交", "书面申请"⟩
theorem rule_dc0456dfb0b0_32 (e : Evidence) :
    review check_dc0456dfb0b0_32 e = .fulfilled ∨ review check_dc0456dfb0b0_32 e = .exercised ∨
      review check_dc0456dfb0b0_32 e = .prohibited ↔ occurred check_dc0456dfb0b0_32 e :=
  event_iff check_dc0456dfb0b0_32 e
example : tests check_dc0456dfb0b0_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第七条（节选）　国家或者本市确定应当使用社会保障卡的公共服务领域，
正向行为及其限定核对
-/
def check_c0ee4c4494de_7 : Rule :=
  ⟨"国家或者本市确定", .duty, none, "使用", "社会保障卡的公共服务领域"⟩
theorem rule_c0ee4c4494de_7 (e : Evidence) :
    review check_c0ee4c4494de_7 e = .fulfilled ∨ review check_c0ee4c4494de_7 e = .exercised ∨
      review check_c0ee4c4494de_7 e = .prohibited ↔ occurred check_c0ee4c4494de_7 e :=
  event_iff check_c0ee4c4494de_7 e
example : tests check_c0ee4c4494de_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
