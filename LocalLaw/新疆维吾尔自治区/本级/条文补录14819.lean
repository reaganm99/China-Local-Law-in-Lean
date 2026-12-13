import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十九条（节选）　农业机械销售者应当执行进货检查验收制度，
正向行为及其限定核对
-/
def check_1feeab2ab626_19 : Rule :=
  ⟨"农业机械销售者", .duty, none, "执行", "进货检查验收制度"⟩
theorem rule_1feeab2ab626_19 (e : Evidence) :
    review check_1feeab2ab626_19 e = .fulfilled ∨ review check_1feeab2ab626_19 e = .exercised ∨
      review check_1feeab2ab626_19 e = .prohibited ↔ occurred check_1feeab2ab626_19 e :=
  event_iff check_1feeab2ab626_19 e
example : tests check_1feeab2ab626_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十九条（节选）　在新居住地取得承包地的，其土地承包经营权应当登记在现承包户；
正向行为及其限定核对
-/
def check_1a0bd231b1a7_29 : Rule :=
  ⟨"在新居住地取得承包地的，其土地承包经营权", .duty, none, "登记", "在现承包户"⟩
theorem rule_1a0bd231b1a7_29 (e : Evidence) :
    review check_1a0bd231b1a7_29 e = .fulfilled ∨ review check_1a0bd231b1a7_29 e = .exercised ∨
      review check_1a0bd231b1a7_29 e = .prohibited ↔ occurred check_1a0bd231b1a7_29 e :=
  event_iff check_1a0bd231b1a7_29 e
example : tests check_1a0bd231b1a7_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十九条（节选）　馆藏一级文物和其他易损易坏的珍贵文物，应当设立专库或者专柜，
正向行为及其限定核对
-/
def check_65f87b0c8753_29 : Rule :=
  ⟨"馆藏一级文物和其他易损易坏的珍贵文物，", .duty, none, "设立", "专库或者专柜"⟩
theorem rule_65f87b0c8753_29 (e : Evidence) :
    review check_65f87b0c8753_29 e = .fulfilled ∨ review check_65f87b0c8753_29 e = .exercised ∨
      review check_65f87b0c8753_29 e = .prohibited ↔ occurred check_65f87b0c8753_29 e :=
  event_iff check_65f87b0c8753_29 e
example : tests check_65f87b0c8753_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
