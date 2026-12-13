import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十一条（节选）　市、县（区）人民政府水行政主管部门应当加强地下水取水工程管理，
正向行为及其限定核对
-/
def check_1df3539796b1_21 : Rule :=
  ⟨"市、县（区）人民政府水行政主管部门", .duty, none, "加强", "地下水取水工程管理"⟩
theorem rule_1df3539796b1_21 (e : Evidence) :
    review check_1df3539796b1_21 e = .fulfilled ∨ review check_1df3539796b1_21 e = .exercised ∨
      review check_1df3539796b1_21 e = .prohibited ↔ occurred check_1df3539796b1_21 e :=
  event_iff check_1df3539796b1_21 e
example : tests check_1df3539796b1_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第十五条（节选）　城市公共厕所应当设置规范统一的标识，
正向行为及其限定核对
-/
def check_bdbdb847ecdf_15 : Rule :=
  ⟨"城市公共厕所", .duty, none, "设置", "规范统一的标识"⟩
theorem rule_bdbdb847ecdf_15 (e : Evidence) :
    review check_bdbdb847ecdf_15 e = .fulfilled ∨ review check_bdbdb847ecdf_15 e = .exercised ∨
      review check_bdbdb847ecdf_15 e = .prohibited ↔ occurred check_bdbdb847ecdf_15 e :=
  event_iff check_bdbdb847ecdf_15 e
example : tests check_bdbdb847ecdf_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第十一条（节选）　城市绿化工程的设计，应当委托具有相应资质条件的设计单位承担，
正向行为及其限定核对
-/
def check_5a6c76bd6ca1_11 : Rule :=
  ⟨"城市绿化工程的设计，", .duty, none, "委托", "具有相应资质条件的设计单位承担"⟩
theorem rule_5a6c76bd6ca1_11 (e : Evidence) :
    review check_5a6c76bd6ca1_11 e = .fulfilled ∨ review check_5a6c76bd6ca1_11 e = .exercised ∨
      review check_5a6c76bd6ca1_11 e = .prohibited ↔ occurred check_5a6c76bd6ca1_11 e :=
  event_iff check_5a6c76bd6ca1_11 e
example : tests check_5a6c76bd6ca1_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第二十一条（节选）　城市规划区内新建、改建的建设项目，其绿地指标应当符合规定或者规划的标准。
正向行为及其限定核对
-/
def check_5a6c76bd6ca1_21 : Rule :=
  ⟨"城市规划区内新建、改建的建设项目，其绿地指标", .duty, none, "符合", "规定或者规划的标准"⟩
theorem rule_5a6c76bd6ca1_21 (e : Evidence) :
    review check_5a6c76bd6ca1_21 e = .fulfilled ∨ review check_5a6c76bd6ca1_21 e = .exercised ∨
      review check_5a6c76bd6ca1_21 e = .prohibited ↔ occurred check_5a6c76bd6ca1_21 e :=
  event_iff check_5a6c76bd6ca1_21 e
example : tests check_5a6c76bd6ca1_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十五条（节选）　市、县（区）住建主管部门应当加强建筑勘查、设计、施工、监理、监测和房地产开发、物业服务、房屋租赁等方面的信用管理，
正向行为及其限定核对
-/
def check_409d5a319aa2_15 : Rule :=
  ⟨"市、县（区）住建主管部门", .duty, none, "加强", "建筑勘查、设计、施工、监理、监测和房地产开发、物业服务、房屋租赁等方面的信用管理"⟩
theorem rule_409d5a319aa2_15 (e : Evidence) :
    review check_409d5a319aa2_15 e = .fulfilled ∨ review check_409d5a319aa2_15 e = .exercised ∨
      review check_409d5a319aa2_15 e = .prohibited ↔ occurred check_409d5a319aa2_15 e :=
  event_iff check_409d5a319aa2_15 e
example : tests check_409d5a319aa2_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
