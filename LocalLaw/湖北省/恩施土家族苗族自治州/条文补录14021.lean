import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十条（节选）　州、县（市）人民政府应当支持茶叶交易市场、互联网交易平台的建设，
正向行为及其限定核对
-/
def check_da81aaf6bfe0_10 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "支持", "茶叶交易市场、互联网交易平台的建设"⟩
theorem rule_da81aaf6bfe0_10 (e : Evidence) :
    review check_da81aaf6bfe0_10 e = .fulfilled ∨ review check_da81aaf6bfe0_10 e = .exercised ∨
      review check_da81aaf6bfe0_10 e = .prohibited ↔ occurred check_da81aaf6bfe0_10 e :=
  event_iff check_da81aaf6bfe0_10 e
example : tests check_da81aaf6bfe0_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十三条（节选）　州、县（市）人民政府应当支持茶产业技术研发，
正向行为及其限定核对
-/
def check_da81aaf6bfe0_13 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "支持", "茶产业技术研发"⟩
theorem rule_da81aaf6bfe0_13 (e : Evidence) :
    review check_da81aaf6bfe0_13 e = .fulfilled ∨ review check_da81aaf6bfe0_13 e = .exercised ∨
      review check_da81aaf6bfe0_13 e = .prohibited ↔ occurred check_da81aaf6bfe0_13 e :=
  event_iff check_da81aaf6bfe0_13 e
example : tests check_da81aaf6bfe0_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十三条（节选）　生态环境主管部门应当制定饮用水水源保护区和保护范围划定方案，
正向行为及其限定核对
-/
def check_ed6b243ef825_23 : Rule :=
  ⟨"生态环境主管部门", .duty, none, "制定", "饮用水水源保护区和保护范围划定方案"⟩
theorem rule_ed6b243ef825_23 (e : Evidence) :
    review check_ed6b243ef825_23 e = .fulfilled ∨ review check_ed6b243ef825_23 e = .exercised ∨
      review check_ed6b243ef825_23 e = .prohibited ↔ occurred check_ed6b243ef825_23 e :=
  event_iff check_ed6b243ef825_23 e
example : tests check_ed6b243ef825_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
