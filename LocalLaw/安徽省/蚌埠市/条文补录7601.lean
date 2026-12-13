import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第四十一条（节选）　禁止饲养家禽家畜，
禁止行为与对象同案核对
-/
def check_06a49b6dc57f_41 : Rule :=
  ⟨"", .ban, none, "饲养", "家禽家畜"⟩
theorem rule_06a49b6dc57f_41 (e : Evidence) :
    review check_06a49b6dc57f_41 e = .fulfilled ∨ review check_06a49b6dc57f_41 e = .exercised ∨
      review check_06a49b6dc57f_41 e = .prohibited ↔ occurred check_06a49b6dc57f_41 e :=
  event_iff check_06a49b6dc57f_41 e
example : tests check_06a49b6dc57f_41 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第十四条（节选）　旧城区改建三百米半径内应当规划建设街头绿地，
正向行为及其限定核对
-/
def check_28538618fb8a_14 : Rule :=
  ⟨"旧城区改建三百米半径内", .duty, none, "规划", "建设街头绿地"⟩
theorem rule_28538618fb8a_14 (e : Evidence) :
    review check_28538618fb8a_14 e = .fulfilled ∨ review check_28538618fb8a_14 e = .exercised ∨
      review check_28538618fb8a_14 e = .prohibited ↔ occurred check_28538618fb8a_14 e :=
  event_iff check_28538618fb8a_14 e
example : tests check_28538618fb8a_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第三条（节选）　大遗址保护应当贯彻国家文物工作方针，
正向行为及其限定核对
-/
def check_6d5f6a366d15_3 : Rule :=
  ⟨"大遗址保护", .duty, none, "贯彻", "国家文物工作方针"⟩
theorem rule_6d5f6a366d15_3 (e : Evidence) :
    review check_6d5f6a366d15_3 e = .fulfilled ∨ review check_6d5f6a366d15_3 e = .exercised ∨
      review check_6d5f6a366d15_3 e = .prohibited ↔ occurred check_6d5f6a366d15_3 e :=
  event_iff check_6d5f6a366d15_3 e
example : tests check_6d5f6a366d15_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第二十条（节选）　市、县、区人民政府文化和旅游部门、大遗址专门管理机构应当做好大遗址历史文化价值的宣传、教育，
正向行为及其限定核对
-/
def check_6d5f6a366d15_20 : Rule :=
  ⟨"市、县、区人民政府文化和旅游部门、大遗址专门管理机构", .duty, none, "做好", "大遗址历史文化价值的宣传、教育"⟩
theorem rule_6d5f6a366d15_20 (e : Evidence) :
    review check_6d5f6a366d15_20 e = .fulfilled ∨ review check_6d5f6a366d15_20 e = .exercised ∨
      review check_6d5f6a366d15_20 e = .prohibited ↔ occurred check_6d5f6a366d15_20 e :=
  event_iff check_6d5f6a366d15_20 e
example : tests check_6d5f6a366d15_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第十三条（节选）　新建住宅小区和其他建筑应当规划建设电动自行车集中停放和充电场所，
正向行为及其限定核对
-/
def check_e43c8de0c809_13 : Rule :=
  ⟨"新建住宅小区和其他建筑", .duty, none, "规划", "建设电动自行车集中停放和充电场所"⟩
theorem rule_e43c8de0c809_13 (e : Evidence) :
    review check_e43c8de0c809_13 e = .fulfilled ∨ review check_e43c8de0c809_13 e = .exercised ∨
      review check_e43c8de0c809_13 e = .prohibited ↔ occurred check_e43c8de0c809_13 e :=
  event_iff check_e43c8de0c809_13 e
example : tests check_e43c8de0c809_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第十七条（节选）　龙子湖常水位应当保持1985国家高程基准17.5米。
正向行为及其限定核对
-/
def check_71a5902281b4_17 : Rule :=
  ⟨"龙子湖常水位", .duty, none, "保持", "1985国家高程基准17.5米"⟩
theorem rule_71a5902281b4_17 (e : Evidence) :
    review check_71a5902281b4_17 e = .fulfilled ∨ review check_71a5902281b4_17 e = .exercised ∨
      review check_71a5902281b4_17 e = .prohibited ↔ occurred check_71a5902281b4_17 e :=
  event_iff check_71a5902281b4_17 e
example : tests check_71a5902281b4_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第二十七条（节选）　景区内从事观光游览等经营服务的车辆、船舶应当采用清洁能源，
正向行为及其限定核对
-/
def check_71a5902281b4_27 : Rule :=
  ⟨"景区内从事观光游览等经营服务的车辆、船舶", .duty, none, "采用", "清洁能源"⟩
theorem rule_71a5902281b4_27 (e : Evidence) :
    review check_71a5902281b4_27 e = .fulfilled ∨ review check_71a5902281b4_27 e = .exercised ∨
      review check_71a5902281b4_27 e = .prohibited ↔ occurred check_71a5902281b4_27 e :=
  event_iff check_71a5902281b4_27 e
example : tests check_71a5902281b4_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
