import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十九条（节选）　发言内容应当维护人民群众的共同利益，
正向行为及其限定核对
-/
def check_b6a7b4277352_59 : Rule :=
  ⟨"发言内容", .duty, none, "维护", "人民群众的共同利益"⟩
theorem rule_b6a7b4277352_59 (e : Evidence) :
    review check_b6a7b4277352_59 e = .fulfilled ∨ review check_b6a7b4277352_59 e = .exercised ∨
      review check_b6a7b4277352_59 e = .prohibited ↔ occurred check_b6a7b4277352_59 e :=
  event_iff check_b6a7b4277352_59 e
example : tests check_b6a7b4277352_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第二十条（节选）　农村生活垃圾处理场所选址，应当符合《生活垃圾填埋场污染控制标准》《生活垃圾焚烧污染控制标准》以及镇总体规划、乡规划、环境卫生专业规划，
正向行为及其限定核对
-/
def check_d2161f2e7789_20 : Rule :=
  ⟨"农村生活垃圾处理场所选址，", .duty, none, "符合", "《生活垃圾填埋场污染控制标准》《生活垃圾焚烧污染控制标准》以及镇总体规划、乡规划、环境卫生专业规划"⟩
theorem rule_d2161f2e7789_20 (e : Evidence) :
    review check_d2161f2e7789_20 e = .fulfilled ∨ review check_d2161f2e7789_20 e = .exercised ∨
      review check_d2161f2e7789_20 e = .prohibited ↔ occurred check_d2161f2e7789_20 e :=
  event_iff check_d2161f2e7789_20 e
example : tests check_d2161f2e7789_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第四十三条（节选）　村民聚居地、企业事业单位驻地和其他公共区域内有碍观瞻的废弃建筑物、生产生活废弃物堆放场所、大面积裸露地面，应当采取清理、修缮或者净化、绿化、美化等措施。
正向行为及其限定核对
-/
def check_d2161f2e7789_43 : Rule :=
  ⟨"村民聚居地、企业事业单位驻地和其他公共区域内有碍观瞻的废弃建筑物、生产生活废弃物堆放场所、大面积裸露地面，", .duty, none, "采取", "清理、修缮或者净化、绿化、美化等措施"⟩
theorem rule_d2161f2e7789_43 (e : Evidence) :
    review check_d2161f2e7789_43 e = .fulfilled ∨ review check_d2161f2e7789_43 e = .exercised ∨
      review check_d2161f2e7789_43 e = .prohibited ↔ occurred check_d2161f2e7789_43 e :=
  event_iff check_d2161f2e7789_43 e
example : tests check_d2161f2e7789_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第十六条（节选）　建房人应当委托具有相应资质的施工单位或者农村房屋建设专业合作社承揽自建房屋的设计、施工、监理等业务。
正向行为及其限定核对
-/
def check_78ea5423b7fe_16 : Rule :=
  ⟨"建房人", .duty, none, "委托", "具有相应资质的施工单位或者农村房屋建设专业合作社承揽自建房屋的设计、施工、监理等业务"⟩
theorem rule_78ea5423b7fe_16 (e : Evidence) :
    review check_78ea5423b7fe_16 e = .fulfilled ∨ review check_78ea5423b7fe_16 e = .exercised ∨
      review check_78ea5423b7fe_16 e = .prohibited ↔ occurred check_78ea5423b7fe_16 e :=
  event_iff check_78ea5423b7fe_16 e
example : tests check_78ea5423b7fe_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五条（节选）　地方立法应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_832ca0ef4d41_5 : Rule :=
  ⟨"地方立法", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_832ca0ef4d41_5 (e : Evidence) :
    review check_832ca0ef4d41_5 e = .fulfilled ∨ review check_832ca0ef4d41_5 e = .exercised ∨
      review check_832ca0ef4d41_5 e = .prohibited ↔ occurred check_832ca0ef4d41_5 e :=
  event_iff check_832ca0ef4d41_5 e
example : tests check_832ca0ef4d41_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第十七条（节选）　新建、改建、扩建及在用燃煤发电项目和自备燃煤发电机组，应当达到相应大气污染物超低排放限值要求。
正向行为及其限定核对
-/
def check_80641606b31d_17 : Rule :=
  ⟨"新建、改建、扩建及在用燃煤发电项目和自备燃煤发电机组，", .duty, none, "达到", "相应大气污染物超低排放限值要求"⟩
theorem rule_80641606b31d_17 (e : Evidence) :
    review check_80641606b31d_17 e = .fulfilled ∨ review check_80641606b31d_17 e = .exercised ∨
      review check_80641606b31d_17 e = .prohibited ↔ occurred check_80641606b31d_17 e :=
  event_iff check_80641606b31d_17 e
example : tests check_80641606b31d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第九条（节选）　本市生产、销售的电动自行车，应当符合国家标准并获得强制性产品认证。
正向行为及其限定核对
-/
def check_b2dfcd624314_9 : Rule :=
  ⟨"本市生产、销售的电动自行车，", .duty, none, "符合", "国家标准并获得强制性产品认证"⟩
theorem rule_b2dfcd624314_9 (e : Evidence) :
    review check_b2dfcd624314_9 e = .fulfilled ∨ review check_b2dfcd624314_9 e = .exercised ∨
      review check_b2dfcd624314_9 e = .prohibited ↔ occurred check_b2dfcd624314_9 e :=
  event_iff check_b2dfcd624314_9 e
example : tests check_b2dfcd624314_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第二十七条（节选）　市、县（市、区）人民政府生态环境行政主管部门应当加强对饮用水水源保护区及有关流域、区域内污染物排放情况的监督检查，
正向行为及其限定核对
-/
def check_95c4083e6d74_27 : Rule :=
  ⟨"市、县（市、区）人民政府生态环境行政主管部门", .duty, none, "加强", "对饮用水水源保护区及有关流域、区域内污染物排放情况的监督检查"⟩
theorem rule_95c4083e6d74_27 (e : Evidence) :
    review check_95c4083e6d74_27 e = .fulfilled ∨ review check_95c4083e6d74_27 e = .exercised ∨
      review check_95c4083e6d74_27 e = .prohibited ↔ occurred check_95c4083e6d74_27 e :=
  event_iff check_95c4083e6d74_27 e
example : tests check_95c4083e6d74_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
