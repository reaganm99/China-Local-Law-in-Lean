import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十三条（节选）　三清山风景名胜区内建设项目的布局、高度、体量、造型和色彩等，应当保持三清山风景名胜区特色，
正向行为及其限定核对
-/
def check_ecad950d4b36_23 : Rule :=
  ⟨"三清山风景名胜区内建设项目的布局、高度、体量、造型和色彩等，", .duty, none, "保持", "三清山风景名胜区特色"⟩
theorem rule_ecad950d4b36_23 (e : Evidence) :
    review check_ecad950d4b36_23 e = .fulfilled ∨ review check_ecad950d4b36_23 e = .exercised ∨
      review check_ecad950d4b36_23 e = .prohibited ↔ occurred check_ecad950d4b36_23 e :=
  event_iff check_ecad950d4b36_23 e
example : tests check_ecad950d4b36_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第十二条（节选）　抽样时必须出示监督检查计划批准书和组织监督检查的部门签发的抽样凭证，
正向行为及其限定核对
-/
def check_4fa737f7272e_12 : Rule :=
  ⟨"抽样时", .duty, none, "出示", "监督检查计划批准书和组织监督检查的部门签发的抽样凭证"⟩
theorem rule_4fa737f7272e_12 (e : Evidence) :
    review check_4fa737f7272e_12 e = .fulfilled ∨ review check_4fa737f7272e_12 e = .exercised ∨
      review check_4fa737f7272e_12 e = .prohibited ↔ occurred check_4fa737f7272e_12 e :=
  event_iff check_4fa737f7272e_12 e
example : tests check_4fa737f7272e_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第四十五条（节选）　不愿恢复工作的，企业应当依法给予经济补偿和相应赔偿。
正向行为及其限定核对
-/
def check_12f2dd1ceadb_45 : Rule :=
  ⟨"不愿恢复工作的，企业", .duty, (some "依法"), "给予", "经济补偿和相应赔偿"⟩
theorem rule_12f2dd1ceadb_45 (e : Evidence) :
    review check_12f2dd1ceadb_45 e = .fulfilled ∨ review check_12f2dd1ceadb_45 e = .exercised ∨
      review check_12f2dd1ceadb_45 e = .prohibited ↔ occurred check_12f2dd1ceadb_45 e :=
  event_iff check_12f2dd1ceadb_45 e
example : tests check_12f2dd1ceadb_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
