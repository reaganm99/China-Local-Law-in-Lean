import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_3fd52927ae36_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_3fd52927ae36_5 (e : Evidence) :
    review check_3fd52927ae36_5 e = .fulfilled ∨ review check_3fd52927ae36_5 e = .exercised ∨
      review check_3fd52927ae36_5 e = .prohibited ↔ occurred check_3fd52927ae36_5 e :=
  event_iff check_3fd52927ae36_5 e
example : tests check_3fd52927ae36_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第十八条（节选）　在历史风貌区内进行新建、改建或者扩建活动的，应当符合历史风貌区保护规划的要求，
正向行为及其限定核对
-/
def check_0e2108622560_18 : Rule :=
  ⟨"在历史风貌区内进行新建、改建或者扩建活动的，", .duty, none, "符合", "历史风貌区保护规划的要求"⟩
theorem rule_0e2108622560_18 (e : Evidence) :
    review check_0e2108622560_18 e = .fulfilled ∨ review check_0e2108622560_18 e = .exercised ∨
      review check_0e2108622560_18 e = .prohibited ↔ occurred check_0e2108622560_18 e :=
  event_iff check_0e2108622560_18 e
example : tests check_0e2108622560_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第四十一条（节选）　公共厕所应当设置规范标志，
正向行为及其限定核对
-/
def check_d5a316941c3b_41 : Rule :=
  ⟨"公共厕所", .duty, none, "设置", "规范标志"⟩
theorem rule_d5a316941c3b_41 (e : Evidence) :
    review check_d5a316941c3b_41 e = .fulfilled ∨ review check_d5a316941c3b_41 e = .exercised ∨
      review check_d5a316941c3b_41 e = .prohibited ↔ occurred check_d5a316941c3b_41 e :=
  event_iff check_d5a316941c3b_41 e
example : tests check_d5a316941c3b_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第十二条（节选）　在建筑外立面设置户外广告、招牌、标识或者景观照明等设施，应当符合相关规划要求和技术规范标准，
正向行为及其限定核对
-/
def check_46c3ea00d35f_12 : Rule :=
  ⟨"在建筑外立面设置户外广告、招牌、标识或者景观照明等设施，", .duty, none, "符合", "相关规划要求和技术规范标准"⟩
theorem rule_46c3ea00d35f_12 (e : Evidence) :
    review check_46c3ea00d35f_12 e = .fulfilled ∨ review check_46c3ea00d35f_12 e = .exercised ∨
      review check_46c3ea00d35f_12 e = .prohibited ↔ occurred check_46c3ea00d35f_12 e :=
  event_iff check_46c3ea00d35f_12 e
example : tests check_46c3ea00d35f_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二十二条（节选）　户外公益广告设施，统一由本级人民政府确定的管理单位发布公益广告，不得发布商业广告。
禁止行为与对象同案核对
-/
def check_4b2525276af1_22 : Rule :=
  ⟨"户外公益广告设施，统一由本级人民政府确定的管理单位发布公益广告，", .ban, none, "发布", "商业广告"⟩
theorem rule_4b2525276af1_22 (e : Evidence) :
    review check_4b2525276af1_22 e = .fulfilled ∨ review check_4b2525276af1_22 e = .exercised ∨
      review check_4b2525276af1_22 e = .prohibited ↔ occurred check_4b2525276af1_22 e :=
  event_iff check_4b2525276af1_22 e
example : tests check_4b2525276af1_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第三十二条（节选）　户外广告设施或者招牌设置人是户外广告设施或者招牌的维护管理责任人，应当加强日常维护管理，
正向行为及其限定核对
-/
def check_4b2525276af1_32 : Rule :=
  ⟨"户外广告设施或者招牌设置人是户外广告设施或者招牌的维护管理责任人，", .duty, none, "加强", "日常维护管理"⟩
theorem rule_4b2525276af1_32 (e : Evidence) :
    review check_4b2525276af1_32 e = .fulfilled ∨ review check_4b2525276af1_32 e = .exercised ∨
      review check_4b2525276af1_32 e = .prohibited ↔ occurred check_4b2525276af1_32 e :=
  event_iff check_4b2525276af1_32 e
example : tests check_4b2525276af1_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强气象灾害监测工作的协调联动，
正向行为及其限定核对
-/
def check_253c90111840_25 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, none, "加强", "气象灾害监测工作的协调联动"⟩
theorem rule_253c90111840_25 (e : Evidence) :
    review check_253c90111840_25 e = .fulfilled ∨ review check_253c90111840_25 e = .exercised ∨
      review check_253c90111840_25 e = .prohibited ↔ occurred check_253c90111840_25 e :=
  event_iff check_253c90111840_25 e
example : tests check_253c90111840_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第十三条（节选）　对已核定公布为文物保护单位的海丝史迹，应当依法设置保护标志，
正向行为及其限定核对
-/
def check_a943fb54a33d_13 : Rule :=
  ⟨"对已核定公布为文物保护单位的海丝史迹，", .duty, (some "依法"), "设置", "保护标志"⟩
theorem rule_a943fb54a33d_13 (e : Evidence) :
    review check_a943fb54a33d_13 e = .fulfilled ∨ review check_a943fb54a33d_13 e = .exercised ∨
      review check_a943fb54a33d_13 e = .prohibited ↔ occurred check_a943fb54a33d_13 e :=
  event_iff check_a943fb54a33d_13 e
example : tests check_a943fb54a33d_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
