import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_2dca31dee04a_3 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_2dca31dee04a_3 (e : Evidence) :
    review check_2dca31dee04a_3 e = .fulfilled ∨ review check_2dca31dee04a_3 e = .exercised ∨
      review check_2dca31dee04a_3 e = .prohibited ↔ occurred check_2dca31dee04a_3 e :=
  event_iff check_2dca31dee04a_3 e
example : tests check_2dca31dee04a_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第二十五条（节选）　在历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物或者其他设施时，应当符合保护规划，
正向行为及其限定核对
-/
def check_998ca2410280_25 : Rule :=
  ⟨"在历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物或者其他设施时，", .duty, none, "符合", "保护规划"⟩
theorem rule_998ca2410280_25 (e : Evidence) :
    review check_998ca2410280_25 e = .fulfilled ∨ review check_998ca2410280_25 e = .exercised ∨
      review check_998ca2410280_25 e = .prohibited ↔ occurred check_998ca2410280_25 e :=
  event_iff check_998ca2410280_25 e
example : tests check_998ca2410280_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十七条（节选）　各级人民政府及有关部门应当加强城市科学规划，
正向行为及其限定核对
-/
def check_8449a2a20fc1_27 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, none, "加强", "城市科学规划"⟩
theorem rule_8449a2a20fc1_27 (e : Evidence) :
    review check_8449a2a20fc1_27 e = .fulfilled ∨ review check_8449a2a20fc1_27 e = .exercised ∨
      review check_8449a2a20fc1_27 e = .prohibited ↔ occurred check_8449a2a20fc1_27 e :=
  event_iff check_8449a2a20fc1_27 e
example : tests check_8449a2a20fc1_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第十三条（节选）　直接或者间接向河涌排放污染物的企业事业单位和其他生产经营者应当承担水污染防治主体责任，
正向行为及其限定核对
-/
def check_a0cb29cc9591_13 : Rule :=
  ⟨"直接或者间接向河涌排放污染物的企业事业单位和其他生产经营者", .duty, none, "承担", "水污染防治主体责任"⟩
theorem rule_a0cb29cc9591_13 (e : Evidence) :
    review check_a0cb29cc9591_13 e = .fulfilled ∨ review check_a0cb29cc9591_13 e = .exercised ∨
      review check_a0cb29cc9591_13 e = .prohibited ↔ occurred check_a0cb29cc9591_13 e :=
  event_iff check_a0cb29cc9591_13 e
example : tests check_a0cb29cc9591_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第二十五条（节选）　市、区、镇人民政府（街道办事处）应当优化产业结构，
正向行为及其限定核对
-/
def check_a0cb29cc9591_25 : Rule :=
  ⟨"市、区、镇人民政府（街道办事处）", .duty, none, "优化", "产业结构"⟩
theorem rule_a0cb29cc9591_25 (e : Evidence) :
    review check_a0cb29cc9591_25 e = .fulfilled ∨ review check_a0cb29cc9591_25 e = .exercised ∨
      review check_a0cb29cc9591_25 e = .prohibited ↔ occurred check_a0cb29cc9591_25 e :=
  event_iff check_a0cb29cc9591_25 e
example : tests check_a0cb29cc9591_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第十条（节选）　任何单位和个人不得破坏治超系统相关设备、设施，
禁止行为与对象同案核对
-/
def check_55ea5c3b1fac_10 : Rule :=
  ⟨"任何单位和个人", .ban, none, "破坏", "治超系统相关设备、设施"⟩
theorem rule_55ea5c3b1fac_10 (e : Evidence) :
    review check_55ea5c3b1fac_10 e = .fulfilled ∨ review check_55ea5c3b1fac_10 e = .exercised ∨
      review check_55ea5c3b1fac_10 e = .prohibited ↔ occurred check_55ea5c3b1fac_10 e :=
  event_iff check_55ea5c3b1fac_10 e
example : tests check_55ea5c3b1fac_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
