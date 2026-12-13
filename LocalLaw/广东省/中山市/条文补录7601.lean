import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第五十一条（节选）　有关国家机关制定、修改与市场主体生产经营活动密切相关的地方性法规、政府规章、行政规范性文件和其他政策措施，应当充分听取市场主体、工商业联合会、企业联合会或者相关行业协会商会的意见。
正向行为及其限定核对
-/
def check_29b4573f3cc0_51 : Rule :=
  ⟨"有关国家机关制定、修改与市场主体生产经营活动密切相关的地方性法规、政府规章、行政规范性文件和其他政策措施，", .duty, (some "充分"), "听取", "市场主体、工商业联合会、企业联合会或者相关行业协会商会的意见"⟩
theorem rule_29b4573f3cc0_51 (e : Evidence) :
    review check_29b4573f3cc0_51 e = .fulfilled ∨ review check_29b4573f3cc0_51 e = .exercised ∨
      review check_29b4573f3cc0_51 e = .prohibited ↔ occurred check_29b4573f3cc0_51 e :=
  event_iff check_29b4573f3cc0_51 e
example : tests check_29b4573f3cc0_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第十二条（节选）　供水设施建设应当使用符合有关标准和卫生规范的材料、设备，
正向行为及其限定核对
-/
def check_16538e860a12_12 : Rule :=
  ⟨"供水设施建设", .duty, none, "使用", "符合有关标准和卫生规范的材料、设备"⟩
theorem rule_16538e860a12_12 (e : Evidence) :
    review check_16538e860a12_12 e = .fulfilled ∨ review check_16538e860a12_12 e = .exercised ∨
      review check_16538e860a12_12 e = .prohibited ↔ occurred check_16538e860a12_12 e :=
  event_iff check_16538e860a12_12 e
example : tests check_16538e860a12_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第二十二条（节选）　共享出行工具的所有人应当加强共享出行工具的日常管理，
正向行为及其限定核对
-/
def check_1efbe0267573_22 : Rule :=
  ⟨"共享出行工具的所有人", .duty, none, "加强", "共享出行工具的日常管理"⟩
theorem rule_1efbe0267573_22 (e : Evidence) :
    review check_1efbe0267573_22 e = .fulfilled ∨ review check_1efbe0267573_22 e = .exercised ∨
      review check_1efbe0267573_22 e = .prohibited ↔ occurred check_1efbe0267573_22 e :=
  event_iff check_1efbe0267573_22 e
example : tests check_1efbe0267573_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
