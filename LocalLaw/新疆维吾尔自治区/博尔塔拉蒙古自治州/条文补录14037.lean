import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十二条（节选）　自治州、县（市）人民政府应当推动康养旅游与传统农牧业、现代产业融合发展，
正向行为及其限定核对
-/
def check_326fc78b2464_12 : Rule :=
  ⟨"自治州、县（市）人民政府", .duty, none, "推动", "康养旅游与传统农牧业、现代产业融合发展"⟩
theorem rule_326fc78b2464_12 (e : Evidence) :
    review check_326fc78b2464_12 e = .fulfilled ∨ review check_326fc78b2464_12 e = .exercised ∨
      review check_326fc78b2464_12 e = .prohibited ↔ occurred check_326fc78b2464_12 e :=
  event_iff check_326fc78b2464_12 e
example : tests check_326fc78b2464_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十四条（节选）　自治州、县（市）人民政府应当完善康养旅游信息共享和发布机制，
正向行为及其限定核对
-/
def check_326fc78b2464_24 : Rule :=
  ⟨"自治州、县（市）人民政府", .duty, none, "完善", "康养旅游信息共享和发布机制"⟩
theorem rule_326fc78b2464_24 (e : Evidence) :
    review check_326fc78b2464_24 e = .fulfilled ∨ review check_326fc78b2464_24 e = .exercised ∨
      review check_326fc78b2464_24 e = .prohibited ↔ occurred check_326fc78b2464_24 e :=
  event_iff check_326fc78b2464_24 e
example : tests check_326fc78b2464_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第四条（节选）　自治州和有关县（市）人民政府应当加强对精河枸杞产业发展工作的领导，
正向行为及其限定核对
-/
def check_f9c3cbbd5bd4_4 : Rule :=
  ⟨"自治州和有关县（市）人民政府", .duty, none, "加强", "对精河枸杞产业发展工作的领导"⟩
theorem rule_f9c3cbbd5bd4_4 (e : Evidence) :
    review check_f9c3cbbd5bd4_4 e = .fulfilled ∨ review check_f9c3cbbd5bd4_4 e = .exercised ∨
      review check_f9c3cbbd5bd4_4 e = .prohibited ↔ occurred check_f9c3cbbd5bd4_4 e :=
  event_iff check_f9c3cbbd5bd4_4 e
example : tests check_f9c3cbbd5bd4_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第九条（节选）　自治州和有关县（市）人民政府应当制定促进精河枸杞产业发展的优惠政策，
正向行为及其限定核对
-/
def check_f9c3cbbd5bd4_9 : Rule :=
  ⟨"自治州和有关县（市）人民政府", .duty, none, "制定", "促进精河枸杞产业发展的优惠政策"⟩
theorem rule_f9c3cbbd5bd4_9 (e : Evidence) :
    review check_f9c3cbbd5bd4_9 e = .fulfilled ∨ review check_f9c3cbbd5bd4_9 e = .exercised ∨
      review check_f9c3cbbd5bd4_9 e = .prohibited ↔ occurred check_f9c3cbbd5bd4_9 e :=
  event_iff check_f9c3cbbd5bd4_9 e
example : tests check_f9c3cbbd5bd4_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十一条（节选）　自治州和有关县（市）人民政府应当加强精河枸杞产业专业人才队伍建设，
正向行为及其限定核对
-/
def check_f9c3cbbd5bd4_11 : Rule :=
  ⟨"自治州和有关县（市）人民政府", .duty, none, "加强", "精河枸杞产业专业人才队伍建设"⟩
theorem rule_f9c3cbbd5bd4_11 (e : Evidence) :
    review check_f9c3cbbd5bd4_11 e = .fulfilled ∨ review check_f9c3cbbd5bd4_11 e = .exercised ∨
      review check_f9c3cbbd5bd4_11 e = .prohibited ↔ occurred check_f9c3cbbd5bd4_11 e :=
  event_iff check_f9c3cbbd5bd4_11 e
example : tests check_f9c3cbbd5bd4_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三十一条（节选）　自治州和有关县（市）人民政府农业农村等有关部门应当加强农产品质量安全信用体系建设，
正向行为及其限定核对
-/
def check_f9c3cbbd5bd4_31 : Rule :=
  ⟨"自治州和有关县（市）人民政府农业农村等有关部门", .duty, none, "加强", "农产品质量安全信用体系建设"⟩
theorem rule_f9c3cbbd5bd4_31 (e : Evidence) :
    review check_f9c3cbbd5bd4_31 e = .fulfilled ∨ review check_f9c3cbbd5bd4_31 e = .exercised ∨
      review check_f9c3cbbd5bd4_31 e = .prohibited ↔ occurred check_f9c3cbbd5bd4_31 e :=
  event_iff check_f9c3cbbd5bd4_31 e
example : tests check_f9c3cbbd5bd4_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第四十一条（节选）　自治州和有关县（市）人民政府应当组织有关部门挖掘整理精河枸杞文化资源，
正向行为及其限定核对
-/
def check_f9c3cbbd5bd4_41 : Rule :=
  ⟨"自治州和有关县（市）人民政府", .duty, none, "组织", "有关部门挖掘整理精河枸杞文化资源"⟩
theorem rule_f9c3cbbd5bd4_41 (e : Evidence) :
    review check_f9c3cbbd5bd4_41 e = .fulfilled ∨ review check_f9c3cbbd5bd4_41 e = .exercised ∨
      review check_f9c3cbbd5bd4_41 e = .prohibited ↔ occurred check_f9c3cbbd5bd4_41 e :=
  event_iff check_f9c3cbbd5bd4_41 e
example : tests check_f9c3cbbd5bd4_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
