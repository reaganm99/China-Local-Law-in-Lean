import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第七条（节选）　市人民代表大会及其常务委员会立法工作经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_637dda4ef60e_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会立法工作经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_637dda4ef60e_7 (e : Evidence) :
    review check_637dda4ef60e_7 e = .fulfilled ∨ review check_637dda4ef60e_7 e = .exercised ∨
      review check_637dda4ef60e_7 e = .prohibited ↔ occurred check_637dda4ef60e_7 e :=
  event_iff check_637dda4ef60e_7 e
example : tests check_637dda4ef60e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第十七条（节选）　城市建设和发展应当保护自然资源和生态环境，
正向行为及其限定核对
-/
def check_2022ca70e534_17 : Rule :=
  ⟨"城市建设和发展", .duty, none, "保护", "自然资源和生态环境"⟩
theorem rule_2022ca70e534_17 (e : Evidence) :
    review check_2022ca70e534_17 e = .fulfilled ∨ review check_2022ca70e534_17 e = .exercised ∨
      review check_2022ca70e534_17 e = .prohibited ↔ occurred check_2022ca70e534_17 e :=
  event_iff check_2022ca70e534_17 e
example : tests check_2022ca70e534_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第十条（节选）　业主行使权利不得危及建筑物的安全，
禁止行为与对象同案核对
-/
def check_b1a783e046e3_10 : Rule :=
  ⟨"业主行使权利", .ban, none, "危及", "建筑物的安全"⟩
theorem rule_b1a783e046e3_10 (e : Evidence) :
    review check_b1a783e046e3_10 e = .fulfilled ∨ review check_b1a783e046e3_10 e = .exercised ∨
      review check_b1a783e046e3_10 e = .prohibited ↔ occurred check_b1a783e046e3_10 e :=
  event_iff check_b1a783e046e3_10 e
example : tests check_b1a783e046e3_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第十三条（节选）　物业管理区域内规划用于停放车辆的车位（库）能够满足业主停车需要的，未经业主共同决定，不得占用业主共有道路或者其他相关场地设置车位（库）。
禁止行为与对象同案核对
-/
def check_b1a783e046e3_13 : Rule :=
  ⟨"物业管理区域内规划用于停放车辆的车位（库）能够满足业主停车需要的，未经业主共同决定，", .ban, none, "占用", "业主共有道路或者其他相关场地设置车位（库）"⟩
theorem rule_b1a783e046e3_13 (e : Evidence) :
    review check_b1a783e046e3_13 e = .fulfilled ∨ review check_b1a783e046e3_13 e = .exercised ∨
      review check_b1a783e046e3_13 e = .prohibited ↔ occurred check_b1a783e046e3_13 e :=
  event_iff check_b1a783e046e3_13 e
example : tests check_b1a783e046e3_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第二十条（节选）　街道办事处或者乡镇人民政府应当指导业主委员会成员和候补成员候选人的推荐工作。
正向行为及其限定核对
-/
def check_b1a783e046e3_20 : Rule :=
  ⟨"街道办事处或者乡镇人民政府", .duty, none, "指导", "业主委员会成员和候补成员候选人的推荐工作"⟩
theorem rule_b1a783e046e3_20 (e : Evidence) :
    review check_b1a783e046e3_20 e = .fulfilled ∨ review check_b1a783e046e3_20 e = .exercised ∨
      review check_b1a783e046e3_20 e = .prohibited ↔ occurred check_b1a783e046e3_20 e :=
  event_iff check_b1a783e046e3_20 e
example : tests check_b1a783e046e3_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第九条（节选）　风景名胜区内的镇规划、乡规划、村寨规划应当服从风景名胜区规划。
正向行为及其限定核对
-/
def check_8682d7e20e7c_9 : Rule :=
  ⟨"风景名胜区内的镇规划、乡规划、村寨规划", .duty, none, "服从", "风景名胜区规划"⟩
theorem rule_8682d7e20e7c_9 (e : Evidence) :
    review check_8682d7e20e7c_9 e = .fulfilled ∨ review check_8682d7e20e7c_9 e = .exercised ∨
      review check_8682d7e20e7c_9 e = .prohibited ↔ occurred check_8682d7e20e7c_9 e :=
  event_iff check_8682d7e20e7c_9 e
example : tests check_8682d7e20e7c_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第三十四条（节选）　管委会、项目特许经营者及相关责任主体应当做好修复废弃宕口、整治滑坡山体等地质灾害防治工作。
正向行为及其限定核对
-/
def check_8682d7e20e7c_34 : Rule :=
  ⟨"管委会、项目特许经营者及相关责任主体", .duty, none, "做好", "修复废弃宕口、整治滑坡山体等地质灾害防治工作"⟩
theorem rule_8682d7e20e7c_34 (e : Evidence) :
    review check_8682d7e20e7c_34 e = .fulfilled ∨ review check_8682d7e20e7c_34 e = .exercised ∨
      review check_8682d7e20e7c_34 e = .prohibited ↔ occurred check_8682d7e20e7c_34 e :=
  event_iff check_8682d7e20e7c_34 e
example : tests check_8682d7e20e7c_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第十二条（节选）　景区建设应当符合资源保护和旅游发展的要求，
正向行为及其限定核对
-/
def check_cf28c853c3ef_12 : Rule :=
  ⟨"景区建设", .duty, none, "符合", "资源保护和旅游发展的要求"⟩
theorem rule_cf28c853c3ef_12 (e : Evidence) :
    review check_cf28c853c3ef_12 e = .fulfilled ∨ review check_cf28c853c3ef_12 e = .exercised ∨
      review check_cf28c853c3ef_12 e = .prohibited ↔ occurred check_cf28c853c3ef_12 e :=
  event_iff check_cf28c853c3ef_12 e
example : tests check_cf28c853c3ef_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
