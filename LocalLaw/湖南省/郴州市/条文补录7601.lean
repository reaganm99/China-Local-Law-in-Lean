import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第七条（节选）　村民委员会应当指导村民申报、办理或者受村民委托代办住房建设审批手续等工作；
正向行为及其限定核对
-/
def check_52d8074c8eb8_7 : Rule :=
  ⟨"村民委员会", .duty, none, "指导", "村民申报、办理或者受村民委托代办住房建设审批手续等工作"⟩
theorem rule_52d8074c8eb8_7 (e : Evidence) :
    review check_52d8074c8eb8_7 e = .fulfilled ∨ review check_52d8074c8eb8_7 e = .exercised ∨
      review check_52d8074c8eb8_7 e = .prohibited ↔ occurred check_52d8074c8eb8_7 e :=
  event_iff check_52d8074c8eb8_7 e
example : tests check_52d8074c8eb8_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第二十二条（节选）　对按照承诺书的承诺拆除原有建筑物，将旧宅基地退回集体经济组织的村民，可以给予适当奖励或者补助。
可选行为及其限定核对
-/
def check_52d8074c8eb8_22 : Rule :=
  ⟨"对按照承诺书的承诺拆除原有建筑物，将旧宅基地退回集体经济组织的村民，", .option, none, "给予", "适当奖励或者补助"⟩
theorem rule_52d8074c8eb8_22 (e : Evidence) :
    review check_52d8074c8eb8_22 e = .fulfilled ∨ review check_52d8074c8eb8_22 e = .exercised ∨
      review check_52d8074c8eb8_22 e = .prohibited ↔ occurred check_52d8074c8eb8_22 e :=
  event_iff check_52d8074c8eb8_22 e
example : tests check_52d8074c8eb8_22 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第六条（节选）　在苏仙岭―万华岩风景名胜区内的公民、法人或者其他组织应当服从苏仙岭―万华岩风景名胜区管理机构对风景名胜资源的统一管理。
正向行为及其限定核对
-/
def check_2e11101802d3_6 : Rule :=
  ⟨"在苏仙岭―万华岩风景名胜区内的公民、法人或者其他组织", .duty, none, "服从", "苏仙岭―万华岩风景名胜区管理机构对风景名胜资源的统一管理"⟩
theorem rule_2e11101802d3_6 (e : Evidence) :
    review check_2e11101802d3_6 e = .fulfilled ∨ review check_2e11101802d3_6 e = .exercised ∨
      review check_2e11101802d3_6 e = .prohibited ↔ occurred check_2e11101802d3_6 e :=
  event_iff check_2e11101802d3_6 e
example : tests check_2e11101802d3_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第十一条（节选）　苏仙岭―万华岩风景名胜区内的经营活动应当使用清洁能源，
正向行为及其限定核对
-/
def check_2e11101802d3_11 : Rule :=
  ⟨"苏仙岭―万华岩风景名胜区内的经营活动", .duty, none, "使用", "清洁能源"⟩
theorem rule_2e11101802d3_11 (e : Evidence) :
    review check_2e11101802d3_11 e = .fulfilled ∨ review check_2e11101802d3_11 e = .exercised ∨
      review check_2e11101802d3_11 e = .prohibited ↔ occurred check_2e11101802d3_11 e :=
  event_iff check_2e11101802d3_11 e
example : tests check_2e11101802d3_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
