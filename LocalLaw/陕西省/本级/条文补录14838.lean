import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十二条（节选）　本条例第十七条第一项、第二项、第三项规定的提示信息中有不良记录的企业，在未履行法定义务之前，行政机关或者司法机关应当采取措施限制该企业及其主要经营管理者以单位资产实施高额消费。
正向行为及其限定核对
-/
def check_dc5012fa6e24_32 : Rule :=
  ⟨"本条例第十七条第一项、第二项、第三项规定的提示信息中有不良记录的企业，在未履行法定义务之前，行政机关或者司法机关", .duty, none, "采取措施", "限制该企业及其主要经营管理者以单位资产实施高额消费"⟩
theorem rule_dc5012fa6e24_32 (e : Evidence) :
    review check_dc5012fa6e24_32 e = .fulfilled ∨ review check_dc5012fa6e24_32 e = .exercised ∨
      review check_dc5012fa6e24_32 e = .prohibited ↔ occurred check_dc5012fa6e24_32 e :=
  event_iff check_dc5012fa6e24_32 e
example : tests check_dc5012fa6e24_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
