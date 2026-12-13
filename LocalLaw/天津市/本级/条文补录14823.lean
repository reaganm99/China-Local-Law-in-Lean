import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第七条（节选）　餐饮场所、歌(舞)厅、公共浴室设置吸烟室的，吸烟室应当具备独立空间、独立有效的通风换气装置，
正向行为及其限定核对
-/
def check_50f9571e3ab5_7 : Rule :=
  ⟨"餐饮场所、歌(舞)厅、公共浴室设置吸烟室的，吸烟室", .duty, none, "具备", "独立空间、独立有效的通风换气装置"⟩
theorem rule_50f9571e3ab5_7 (e : Evidence) :
    review check_50f9571e3ab5_7 e = .fulfilled ∨ review check_50f9571e3ab5_7 e = .exercised ∨
      review check_50f9571e3ab5_7 e = .prohibited ↔ occurred check_50f9571e3ab5_7 e :=
  event_iff check_50f9571e3ab5_7 e
example : tests check_50f9571e3ab5_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
