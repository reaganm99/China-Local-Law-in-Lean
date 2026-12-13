import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十二条（节选）　住房和城乡建设行政主管部门在装饰装修管理工作中，应当做好建筑装饰装修工程、监督检查、装饰装修企业等信息的采集、共享和管理工作。
正向行为及其限定核对
-/
def check_0ce9a52758d8_22 : Rule :=
  ⟨"住房和城乡建设行政主管部门在装饰装修管理工作中，", .duty, none, "做好", "建筑装饰装修工程、监督检查、装饰装修企业等信息的采集、共享和管理工作"⟩
theorem rule_0ce9a52758d8_22 (e : Evidence) :
    review check_0ce9a52758d8_22 e = .fulfilled ∨ review check_0ce9a52758d8_22 e = .exercised ∨
      review check_0ce9a52758d8_22 e = .prohibited ↔ occurred check_0ce9a52758d8_22 e :=
  event_iff check_0ce9a52758d8_22 e
example : tests check_0ce9a52758d8_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十八条（节选）　淮海战役红色非物质资源的保护，应当尊重其形式和内涵，
正向行为及其限定核对
-/
def check_d47625cdd606_18 : Rule :=
  ⟨"淮海战役红色非物质资源的保护，", .duty, none, "尊重", "其形式和内涵"⟩
theorem rule_d47625cdd606_18 (e : Evidence) :
    review check_d47625cdd606_18 e = .fulfilled ∨ review check_d47625cdd606_18 e = .exercised ∨
      review check_d47625cdd606_18 e = .prohibited ↔ occurred check_d47625cdd606_18 e :=
  event_iff check_d47625cdd606_18 e
example : tests check_d47625cdd606_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
