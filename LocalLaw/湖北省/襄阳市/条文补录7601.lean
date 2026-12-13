import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第九条（节选）　临时建筑以及施工现场临时搭建的办公、居住用房应当采用周转式活动房，
正向行为及其限定核对
-/
def check_98cb4917326c_9 : Rule :=
  ⟨"临时建筑以及施工现场临时搭建的办公、居住用房", .duty, none, "采用", "周转式活动房"⟩
theorem rule_98cb4917326c_9 (e : Evidence) :
    review check_98cb4917326c_9 e = .fulfilled ∨ review check_98cb4917326c_9 e = .exercised ∨
      review check_98cb4917326c_9 e = .prohibited ↔ occurred check_98cb4917326c_9 e :=
  event_iff check_98cb4917326c_9 e
example : tests check_98cb4917326c_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第十条（节选）　单位和个人应当依法履行生活垃圾产生者的责任，
正向行为及其限定核对
-/
def check_c79171b821f6_10 : Rule :=
  ⟨"单位和个人", .duty, (some "依法"), "履行", "生活垃圾产生者的责任"⟩
theorem rule_c79171b821f6_10 (e : Evidence) :
    review check_c79171b821f6_10 e = .fulfilled ∨ review check_c79171b821f6_10 e = .exercised ∨
      review check_c79171b821f6_10 e = .prohibited ↔ occurred check_c79171b821f6_10 e :=
  event_iff check_c79171b821f6_10 e
example : tests check_c79171b821f6_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第二十六条（节选）　市、县（市、区）人民政府及开发区管委会应当加强对现有生活垃圾处理设施的清理整治，
正向行为及其限定核对
-/
def check_c79171b821f6_26 : Rule :=
  ⟨"市、县（市、区）人民政府及开发区管委会", .duty, none, "加强", "对现有生活垃圾处理设施的清理整治"⟩
theorem rule_c79171b821f6_26 (e : Evidence) :
    review check_c79171b821f6_26 e = .fulfilled ∨ review check_c79171b821f6_26 e = .exercised ∨
      review check_c79171b821f6_26 e = .prohibited ↔ occurred check_c79171b821f6_26 e :=
  event_iff check_c79171b821f6_26 e
example : tests check_c79171b821f6_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第十四条（节选）　流域内各类水利工程管理者应当严格执行经批准的调度规程或者方案、调度运用计划和调度指令。
正向行为及其限定核对
-/
def check_44290cc1c61a_14 : Rule :=
  ⟨"流域内各类水利工程管理者", .duty, (some "严格"), "执行", "经批准的调度规程或者方案、调度运用计划和调度指令"⟩
theorem rule_44290cc1c61a_14 (e : Evidence) :
    review check_44290cc1c61a_14 e = .fulfilled ∨ review check_44290cc1c61a_14 e = .exercised ∨
      review check_44290cc1c61a_14 e = .prohibited ↔ occurred check_44290cc1c61a_14 e :=
  event_iff check_44290cc1c61a_14 e
example : tests check_44290cc1c61a_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第七条（节选）　海绵城市规划和建设应当尊重自然地形地貌和天然水系，
正向行为及其限定核对
-/
def check_bc82e1c760da_7 : Rule :=
  ⟨"海绵城市规划和建设", .duty, none, "尊重", "自然地形地貌和天然水系"⟩
theorem rule_bc82e1c760da_7 (e : Evidence) :
    review check_bc82e1c760da_7 e = .fulfilled ∨ review check_bc82e1c760da_7 e = .exercised ∨
      review check_bc82e1c760da_7 e = .prohibited ↔ occurred check_bc82e1c760da_7 e :=
  event_iff check_bc82e1c760da_7 e
example : tests check_bc82e1c760da_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第十七条（节选）　禁止驾驶未经登记的电动自行车上道路行驶。
禁止行为与对象同案核对
-/
def check_21b60e3b6c96_17 : Rule :=
  ⟨"", .ban, none, "驾驶", "未经登记的电动自行车上道路行驶"⟩
theorem rule_21b60e3b6c96_17 (e : Evidence) :
    review check_21b60e3b6c96_17 e = .fulfilled ∨ review check_21b60e3b6c96_17 e = .exercised ∨
      review check_21b60e3b6c96_17 e = .prohibited ↔ occurred check_21b60e3b6c96_17 e :=
  event_iff check_21b60e3b6c96_17 e
example : tests check_21b60e3b6c96_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
