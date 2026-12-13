import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十八条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的车辆应当采用全密闭化车辆运输，
正向行为及其限定核对
-/
def check_9cc4ad6b4b80_18 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的车辆", .duty, none, "采用", "全密闭化车辆运输"⟩
theorem rule_9cc4ad6b4b80_18 (e : Evidence) :
    review check_9cc4ad6b4b80_18 e = .fulfilled ∨ review check_9cc4ad6b4b80_18 e = .exercised ∨
      review check_9cc4ad6b4b80_18 e = .prohibited ↔ occurred check_9cc4ad6b4b80_18 e :=
  event_iff check_9cc4ad6b4b80_18 e
example : tests check_9cc4ad6b4b80_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第二十二条（节选）　市、县（区）、乡镇人民政府和街道办事处应当加强城乡结合部、城中村、背街小巷、建筑工地、闲置空地、废品收购贮存点、公路铁路沿线等地段或者区域的环境卫生治理，
正向行为及其限定核对
-/
def check_ee65727510aa_22 : Rule :=
  ⟨"市、县（区）、乡镇人民政府和街道办事处", .duty, none, "加强", "城乡结合部、城中村、背街小巷、建筑工地、闲置空地、废品收购贮存点、公路铁路沿线等地段或者区域的环境卫生治理"⟩
theorem rule_ee65727510aa_22 (e : Evidence) :
    review check_ee65727510aa_22 e = .fulfilled ∨ review check_ee65727510aa_22 e = .exercised ∨
      review check_ee65727510aa_22 e = .prohibited ↔ occurred check_ee65727510aa_22 e :=
  event_iff check_ee65727510aa_22 e
example : tests check_ee65727510aa_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
