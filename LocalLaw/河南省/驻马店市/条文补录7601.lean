import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第九条（节选）　新建、改建、扩建城市公共供水工程应当符合城市供水专项规划和城市供水工程年度建设计划，
正向行为及其限定核对
-/
def check_065526bfbc6a_9 : Rule :=
  ⟨"新建、改建、扩建城市公共供水工程", .duty, none, "符合", "城市供水专项规划和城市供水工程年度建设计划"⟩
theorem rule_065526bfbc6a_9 (e : Evidence) :
    review check_065526bfbc6a_9 e = .fulfilled ∨ review check_065526bfbc6a_9 e = .exercised ∨
      review check_065526bfbc6a_9 e = .prohibited ↔ occurred check_065526bfbc6a_9 e :=
  event_iff check_065526bfbc6a_9 e
example : tests check_065526bfbc6a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二十二条（节选）　矿产资源开采、加工企业应当采用减尘工艺、技术和设备，
正向行为及其限定核对
-/
def check_814908832c88_22 : Rule :=
  ⟨"矿产资源开采、加工企业", .duty, none, "采用", "减尘工艺、技术和设备"⟩
theorem rule_814908832c88_22 (e : Evidence) :
    review check_814908832c88_22 e = .fulfilled ∨ review check_814908832c88_22 e = .exercised ∨
      review check_814908832c88_22 e = .prohibited ↔ occurred check_814908832c88_22 e :=
  event_iff check_814908832c88_22 e
example : tests check_814908832c88_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第十八条（节选）　城市道路养护、维修专用车辆应当使用统一标志；
正向行为及其限定核对
-/
def check_6bfc63f50cca_18 : Rule :=
  ⟨"城市道路养护、维修专用车辆", .duty, none, "使用", "统一标志"⟩
theorem rule_6bfc63f50cca_18 (e : Evidence) :
    review check_6bfc63f50cca_18 e = .fulfilled ∨ review check_6bfc63f50cca_18 e = .exercised ∨
      review check_6bfc63f50cca_18 e = .prohibited ↔ occurred check_6bfc63f50cca_18 e :=
  event_iff check_6bfc63f50cca_18 e
example : tests check_6bfc63f50cca_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第三条（节选）　文明行为促进工作应当实行法治与德治相结合，
正向行为及其限定核对
-/
def check_106b3a7d4343_3 : Rule :=
  ⟨"文明行为促进工作", .duty, none, "实行", "法治与德治相结合"⟩
theorem rule_106b3a7d4343_3 (e : Evidence) :
    review check_106b3a7d4343_3 e = .fulfilled ∨ review check_106b3a7d4343_3 e = .exercised ∨
      review check_106b3a7d4343_3 e = .prohibited ↔ occurred check_106b3a7d4343_3 e :=
  event_iff check_106b3a7d4343_3 e
example : tests check_106b3a7d4343_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第二十五条（节选）　电梯使用单位、维护保养单位应当服从电梯信息监管平台的调度。
正向行为及其限定核对
-/
def check_a070b3695fb3_25 : Rule :=
  ⟨"电梯使用单位、维护保养单位", .duty, none, "服从", "电梯信息监管平台的调度"⟩
theorem rule_a070b3695fb3_25 (e : Evidence) :
    review check_a070b3695fb3_25 e = .fulfilled ∨ review check_a070b3695fb3_25 e = .exercised ∨
      review check_a070b3695fb3_25 e = .prohibited ↔ occurred check_a070b3695fb3_25 e :=
  event_iff check_a070b3695fb3_25 e
example : tests check_a070b3695fb3_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第十一条（节选）　准保护区的水质应当保证二级保护区的水质能满足规定的标准。
正向行为及其限定核对
-/
def check_21aab0de83b8_11 : Rule :=
  ⟨"准保护区的水质", .duty, none, "保证", "二级保护区的水质能满足规定的标准"⟩
theorem rule_21aab0de83b8_11 (e : Evidence) :
    review check_21aab0de83b8_11 e = .fulfilled ∨ review check_21aab0de83b8_11 e = .exercised ∨
      review check_21aab0de83b8_11 e = .prohibited ↔ occurred check_21aab0de83b8_11 e :=
  event_iff check_21aab0de83b8_11 e
example : tests check_21aab0de83b8_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
