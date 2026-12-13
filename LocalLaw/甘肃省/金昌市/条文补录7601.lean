import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二十条（节选）　城市道路运输砂石、渣土、水泥等散装货物或者液体、垃圾、粪便等的车辆，应当保持车容整洁，
正向行为及其限定核对
-/
def check_70b5883bd33c_20 : Rule :=
  ⟨"城市道路运输砂石、渣土、水泥等散装货物或者液体、垃圾、粪便等的车辆，", .duty, none, "保持", "车容整洁"⟩
theorem rule_70b5883bd33c_20 (e : Evidence) :
    review check_70b5883bd33c_20 e = .fulfilled ∨ review check_70b5883bd33c_20 e = .exercised ∨
      review check_70b5883bd33c_20 e = .prohibited ↔ occurred check_70b5883bd33c_20 e :=
  event_iff check_70b5883bd33c_20 e
example : tests check_70b5883bd33c_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二十九条（节选）　城市公共水域岸坡应当保持整洁完好，
正向行为及其限定核对
-/
def check_70b5883bd33c_29 : Rule :=
  ⟨"城市公共水域岸坡", .duty, none, "保持", "整洁完好"⟩
theorem rule_70b5883bd33c_29 (e : Evidence) :
    review check_70b5883bd33c_29 e = .fulfilled ∨ review check_70b5883bd33c_29 e = .exercised ∨
      review check_70b5883bd33c_29 e = .prohibited ↔ occurred check_70b5883bd33c_29 e :=
  event_iff check_70b5883bd33c_29 e
example : tests check_70b5883bd33c_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二十六条（节选）　广播、电视、报刊、网络等各类媒体应当加强对生活垃圾源头减量和分类的公益宣传，
正向行为及其限定核对
-/
def check_640436e9e365_26 : Rule :=
  ⟨"广播、电视、报刊、网络等各类媒体", .duty, none, "加强", "对生活垃圾源头减量和分类的公益宣传"⟩
theorem rule_640436e9e365_26 (e : Evidence) :
    review check_640436e9e365_26 e = .fulfilled ∨ review check_640436e9e365_26 e = .exercised ∨
      review check_640436e9e365_26 e = .prohibited ↔ occurred check_640436e9e365_26 e :=
  event_iff check_640436e9e365_26 e
example : tests check_640436e9e365_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第七条（节选）　市、县（区）人民政府及其工作部门、乡（镇）人民政府、街道办事处应当加强市政公用设施管理的宣传教育，
正向行为及其限定核对
-/
def check_cf855e6c3864_7 : Rule :=
  ⟨"市、县（区）人民政府及其工作部门、乡（镇）人民政府、街道办事处", .duty, none, "加强", "市政公用设施管理的宣传教育"⟩
theorem rule_cf855e6c3864_7 (e : Evidence) :
    review check_cf855e6c3864_7 e = .fulfilled ∨ review check_cf855e6c3864_7 e = .exercised ∨
      review check_cf855e6c3864_7 e = .prohibited ↔ occurred check_cf855e6c3864_7 e :=
  event_iff check_cf855e6c3864_7 e
example : tests check_cf855e6c3864_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第三十九条（节选）　市政公用设施养护、维修的专用车辆应当使用统一标志；
正向行为及其限定核对
-/
def check_cf855e6c3864_39 : Rule :=
  ⟨"市政公用设施养护、维修的专用车辆", .duty, none, "使用", "统一标志"⟩
theorem rule_cf855e6c3864_39 (e : Evidence) :
    review check_cf855e6c3864_39 e = .fulfilled ∨ review check_cf855e6c3864_39 e = .exercised ∨
      review check_cf855e6c3864_39 e = .prohibited ↔ occurred check_cf855e6c3864_39 e :=
  event_iff check_cf855e6c3864_39 e
example : tests check_cf855e6c3864_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第四十一条（节选）　从事物业服务的企业应当具有独立的法人资格。
正向行为及其限定核对
-/
def check_376494846322_41 : Rule :=
  ⟨"从事物业服务的企业", .duty, none, "具有", "独立的法人资格"⟩
theorem rule_376494846322_41 (e : Evidence) :
    review check_376494846322_41 e = .fulfilled ∨ review check_376494846322_41 e = .exercised ∨
      review check_376494846322_41 e = .prohibited ↔ occurred check_376494846322_41 e :=
  event_iff check_376494846322_41 e
example : tests check_376494846322_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第五十六条（节选）　物业管理区域内规划建设的物业共用部位、共用设施设备，物业服务人、业主、物业使用人应当承担保护责任，
正向行为及其限定核对
-/
def check_376494846322_56 : Rule :=
  ⟨"物业管理区域内规划建设的物业共用部位、共用设施设备，物业服务人、业主、物业使用人", .duty, none, "承担", "保护责任"⟩
theorem rule_376494846322_56 (e : Evidence) :
    review check_376494846322_56 e = .fulfilled ∨ review check_376494846322_56 e = .exercised ∨
      review check_376494846322_56 e = .prohibited ↔ occurred check_376494846322_56 e :=
  event_iff check_376494846322_56 e
example : tests check_376494846322_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
