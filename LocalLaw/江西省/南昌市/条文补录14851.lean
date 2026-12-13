import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十八条（节选）　市、县（区）人民政府应当确定联合审验的主办部门，
正向行为及其限定核对
-/
def check_f9422a839238_28 : Rule :=
  ⟨"市、县（区）人民政府", .duty, none, "确定", "联合审验的主办部门"⟩
theorem rule_f9422a839238_28 (e : Evidence) :
    review check_f9422a839238_28 e = .fulfilled ∨ review check_f9422a839238_28 e = .exercised ∨
      review check_f9422a839238_28 e = .prohibited ↔ occurred check_f9422a839238_28 e :=
  event_iff check_f9422a839238_28 e
example : tests check_f9422a839238_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十三条（节选）　经批准后，市交通运输主管部门应当通知经营者，
正向行为及其限定核对
-/
def check_abe2e8cb0423_23 : Rule :=
  ⟨"经批准后，市交通运输主管部门", .duty, none, "通知", "经营者"⟩
theorem rule_abe2e8cb0423_23 (e : Evidence) :
    review check_abe2e8cb0423_23 e = .fulfilled ∨ review check_abe2e8cb0423_23 e = .exercised ∨
      review check_abe2e8cb0423_23 e = .prohibited ↔ occurred check_abe2e8cb0423_23 e :=
  event_iff check_abe2e8cb0423_23 e
example : tests check_abe2e8cb0423_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第三十二条（节选）　经营者应当接受乘客的监督和受理乘客的投诉，
正向行为及其限定核对
-/
def check_abe2e8cb0423_32 : Rule :=
  ⟨"经营者", .duty, none, "接受", "乘客的监督和受理乘客的投诉"⟩
theorem rule_abe2e8cb0423_32 (e : Evidence) :
    review check_abe2e8cb0423_32 e = .fulfilled ∨ review check_abe2e8cb0423_32 e = .exercised ∨
      review check_abe2e8cb0423_32 e = .prohibited ↔ occurred check_abe2e8cb0423_32 e :=
  event_iff check_abe2e8cb0423_32 e
example : tests check_abe2e8cb0423_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当建立安全生产例会制度，
正向行为及其限定核对
-/
def check_4731334622b0_29 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", .duty, none, "建立", "安全生产例会制度"⟩
theorem rule_4731334622b0_29 (e : Evidence) :
    review check_4731334622b0_29 e = .fulfilled ∨ review check_4731334622b0_29 e = .exercised ∨
      review check_4731334622b0_29 e = .prohibited ↔ occurred check_4731334622b0_29 e :=
  event_iff check_4731334622b0_29 e
example : tests check_4731334622b0_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第九条（节选）　市政工程设施建设应当符合市政工程设施发展规划，
正向行为及其限定核对
-/
def check_626236e74fa5_9 : Rule :=
  ⟨"市政工程设施建设", .duty, none, "符合", "市政工程设施发展规划"⟩
theorem rule_626236e74fa5_9 (e : Evidence) :
    review check_626236e74fa5_9 e = .fulfilled ∨ review check_626236e74fa5_9 e = .exercised ∨
      review check_626236e74fa5_9 e = .prohibited ↔ occurred check_626236e74fa5_9 e :=
  event_iff check_626236e74fa5_9 e
example : tests check_626236e74fa5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十八条（节选）　机动车辆进入保护区，应当服从管理机构的管理；
正向行为及其限定核对
-/
def check_69694ad9599f_18 : Rule :=
  ⟨"机动车辆进入保护区，", .duty, none, "服从", "管理机构的管理"⟩
theorem rule_69694ad9599f_18 (e : Evidence) :
    review check_69694ad9599f_18 e = .fulfilled ∨ review check_69694ad9599f_18 e = .exercised ∨
      review check_69694ad9599f_18 e = .prohibited ↔ occurred check_69694ad9599f_18 e :=
  event_iff check_69694ad9599f_18 e
example : tests check_69694ad9599f_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第十五条（节选）　禁止破坏生态环境、损害人身健康和危害劳动者生命安全的项目进入开发区。
禁止行为与对象同案核对
-/
def check_7a9ee90f8115_15 : Rule :=
  ⟨"", .ban, none, "破坏", "生态环境、损害人身健康和危害劳动者生命安全的项目进入开发区"⟩
theorem rule_7a9ee90f8115_15 (e : Evidence) :
    review check_7a9ee90f8115_15 e = .fulfilled ∨ review check_7a9ee90f8115_15 e = .exercised ∨
      review check_7a9ee90f8115_15 e = .prohibited ↔ occurred check_7a9ee90f8115_15 e :=
  event_iff check_7a9ee90f8115_15 e
example : tests check_7a9ee90f8115_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
