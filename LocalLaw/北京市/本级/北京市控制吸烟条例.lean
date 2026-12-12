import Std

/-
《北京市控制吸烟条例》 · 2014年11月28日通过，2021年9月24日修正
https://www.beijing.gov.cn/zhengce/dfxfg/202111/t20211103_2528426.html
-/

namespace LocalLaw.«北京市».«控烟»

/- 原文 · 第十四条
第十四条　个人应当遵守法律法规的规定，不得在禁止吸烟场所和排队等候队伍中吸烟；在非禁止吸烟场所吸烟的，应当合理避让不吸烟者，不乱弹烟灰，不乱扔烟头。
-/

/-- 第十四条。地点和是否在排队等候队伍中是独立事实。只判断吸烟禁令。 -/
def smokingProhibited (bannedPlace inQueue : Prop) : Prop :=
  bannedPlace ∨ inQueue

theorem queueOutsideBan (bannedPlace inQueue : Prop) (h : ¬ bannedPlace) :
    smokingProhibited bannedPlace inQueue ↔ inQueue := by
  simp [smokingProhibited, h]

example : smokingProhibited False True := Or.inr trivial

/- 原文 · 第二十五条
第二十五条　个人违反本条例第十四条规定，在幼儿园、中小学校、少年宫、儿童福利机构等以未成年人为主要活动人群的场所吸烟的，由市或者区卫生健康部门责令改正，给予警告，可以并处二百元以上五百元以下罚款；在其他禁止吸烟场所或者排队等候队伍中吸烟的，由市或者区卫生健康部门责令改正，可以处五十元罚款，拒不改正的，处二百元罚款。
个人违反本条例第十四条规定，乱扔烟头的，由城市管理综合执法部门按照市容环境管理的相关法规予以处罚。
-/

/- 第二十五条第一款。假设个人已违反第十四条，地点类型与拒不改正由外部认定。
仅比较条文明确列出的正数金额，单位为元，“以上”和“以下”按含本数处理。
比较的是两处列举的金额集合。可处罚款时也可能不罚，不将未罚记成零元罚款。
未模拟责令改正、警告、裁量、从轻或减免。两个场景独立比较，不合并处罚。 -/
def youthVenueFine (yuan : Nat) : Prop :=
  200 ≤ yuan ∧ yuan ≤ 500

def otherFine (refused : Bool) (yuan : Nat) : Prop :=
  if refused then yuan = 200 else yuan = 50

theorem commonFine (yuan : Nat) :
    (youthVenueFine yuan ∧ ∃ refused, otherFine refused yuan) ↔ yuan = 200 := by
  constructor
  · rintro ⟨⟨lo, _⟩, refused, h⟩
    cases refused <;> simp [otherFine] at h <;> omega
  · rintro rfl
    exact ⟨by unfold youthVenueFine; omega, true, rfl⟩

example : youthVenueFine 500 ∧ ¬ otherFine true 500 := by
  simp [youthVenueFine, otherFine]

end LocalLaw.«北京市».«控烟»
