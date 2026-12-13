import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第二十四条（节选）　乡村民宿经营者应当依法保护消费者隐私，
正向行为及其限定核对
-/
def check_f379102c28b8_24 : Rule :=
  ⟨"乡村民宿经营者", .duty, (some "依法"), "保护", "消费者隐私"⟩
theorem rule_f379102c28b8_24 (e : Evidence) :
    review check_f379102c28b8_24 e = .fulfilled ∨ review check_f379102c28b8_24 e = .exercised ∨
      review check_f379102c28b8_24 e = .prohibited ↔ occurred check_f379102c28b8_24 e :=
  event_iff check_f379102c28b8_24 e
example : tests check_f379102c28b8_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第十四条（节选）　乡镇人民政府、街道办事处可以指导业主对业主委员会工作与履职情况进行评估，
可选行为及其限定核对
-/
def check_469875f9e9c1_14 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .option, none, "指导", "业主对业主委员会工作与履职情况进行评估"⟩
theorem rule_469875f9e9c1_14 (e : Evidence) :
    review check_469875f9e9c1_14 e = .fulfilled ∨ review check_469875f9e9c1_14 e = .exercised ∨
      review check_469875f9e9c1_14 e = .prohibited ↔ occurred check_469875f9e9c1_14 e :=
  event_iff check_469875f9e9c1_14 e
example : tests check_469875f9e9c1_14 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第八条（节选）　城市管理活动中应当保障公民、法人和其他组织的合法权益。
正向行为及其限定核对
-/
def check_574d7433afa3_8 : Rule :=
  ⟨"城市管理活动中", .duty, none, "保障", "公民、法人和其他组织的合法权益"⟩
theorem rule_574d7433afa3_8 (e : Evidence) :
    review check_574d7433afa3_8 e = .fulfilled ∨ review check_574d7433afa3_8 e = .exercised ∨
      review check_574d7433afa3_8 e = .prohibited ↔ occurred check_574d7433afa3_8 e :=
  event_iff check_574d7433afa3_8 e
example : tests check_574d7433afa3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
