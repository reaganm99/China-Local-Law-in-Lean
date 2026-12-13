import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十九条（节选）　生态环境主管部门、交通运输主管部门应当加强对机动车和非道路移动机械排放检验机构、维修单位的监督管理，
正向行为及其限定核对
-/
def check_d63706766b0d_19 : Rule :=
  ⟨"生态环境主管部门、交通运输主管部门", .duty, none, "加强", "对机动车和非道路移动机械排放检验机构、维修单位的监督管理"⟩
theorem rule_d63706766b0d_19 (e : Evidence) :
    review check_d63706766b0d_19 e = .fulfilled ∨ review check_d63706766b0d_19 e = .exercised ∨
      review check_d63706766b0d_19 e = .prohibited ↔ occurred check_d63706766b0d_19 e :=
  event_iff check_d63706766b0d_19 e
example : tests check_d63706766b0d_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第二十二条（节选）　在河湖管理范围内进行航运、输水、调水，不得妨碍行洪和危害水工程安全，
禁止行为与对象同案核对
-/
def check_dca7a61bd553_22 : Rule :=
  ⟨"在河湖管理范围内进行航运、输水、调水，", .ban, none, "妨碍", "行洪和危害水工程安全"⟩
theorem rule_dca7a61bd553_22 (e : Evidence) :
    review check_dca7a61bd553_22 e = .fulfilled ∨ review check_dca7a61bd553_22 e = .exercised ∨
      review check_dca7a61bd553_22 e = .prohibited ↔ occurred check_dca7a61bd553_22 e :=
  event_iff check_dca7a61bd553_22 e
example : tests check_dca7a61bd553_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第十四条（节选）　新建、改建或者扩建城市道路，应当优化道路资源配置，
正向行为及其限定核对
-/
def check_ba19949f90c4_14 : Rule :=
  ⟨"新建、改建或者扩建城市道路，", .duty, none, "优化", "道路资源配置"⟩
theorem rule_ba19949f90c4_14 (e : Evidence) :
    review check_ba19949f90c4_14 e = .fulfilled ∨ review check_ba19949f90c4_14 e = .exercised ∨
      review check_ba19949f90c4_14 e = .prohibited ↔ occurred check_ba19949f90c4_14 e :=
  event_iff check_ba19949f90c4_14 e
example : tests check_ba19949f90c4_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
