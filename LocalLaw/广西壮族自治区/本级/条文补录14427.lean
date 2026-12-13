import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十八条（节选）　自然保护区内的居民，应当遵守自然保护区的有关规定，
正向行为及其限定核对
-/
def check_ad12079c27ff_18 : Rule :=
  ⟨"自然保护区内的居民，", .duty, none, "遵守", "自然保护区的有关规定"⟩
theorem rule_ad12079c27ff_18 (e : Evidence) :
    review check_ad12079c27ff_18 e = .fulfilled ∨ review check_ad12079c27ff_18 e = .exercised ∨
      review check_ad12079c27ff_18 e = .prohibited ↔ occurred check_ad12079c27ff_18 e :=
  event_iff check_ad12079c27ff_18 e
example : tests check_ad12079c27ff_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十四条（节选）　各级人民政府及其所属有关部门应当加强对出租房屋和流动人口的管理，
正向行为及其限定核对
-/
def check_64d571494e35_14 : Rule :=
  ⟨"各级人民政府及其所属有关部门", .duty, none, "加强", "对出租房屋和流动人口的管理"⟩
theorem rule_64d571494e35_14 (e : Evidence) :
    review check_64d571494e35_14 e = .fulfilled ∨ review check_64d571494e35_14 e = .exercised ∨
      review check_64d571494e35_14 e = .prohibited ↔ occurred check_64d571494e35_14 e :=
  event_iff check_64d571494e35_14 e
example : tests check_64d571494e35_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十五条（节选）　各级人民政府及其所属有关部门应当依法加强安全生产监督管理，
正向行为及其限定核对
-/
def check_64d571494e35_15 : Rule :=
  ⟨"各级人民政府及其所属有关部门", .duty, (some "依法"), "加强", "安全生产监督管理"⟩
theorem rule_64d571494e35_15 (e : Evidence) :
    review check_64d571494e35_15 e = .fulfilled ∨ review check_64d571494e35_15 e = .exercised ∨
      review check_64d571494e35_15 e = .prohibited ↔ occurred check_64d571494e35_15 e :=
  event_iff check_64d571494e35_15 e
example : tests check_64d571494e35_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十三条（节选）　各级工会、共青团、妇联应当依法维护职工、青少年、妇女和儿童的合法权益，
正向行为及其限定核对
-/
def check_64d571494e35_33 : Rule :=
  ⟨"各级工会、共青团、妇联", .duty, (some "依法"), "维护", "职工、青少年、妇女和儿童的合法权益"⟩
theorem rule_64d571494e35_33 (e : Evidence) :
    review check_64d571494e35_33 e = .fulfilled ∨ review check_64d571494e35_33 e = .exercised ∨
      review check_64d571494e35_33 e = .prohibited ↔ occurred check_64d571494e35_33 e :=
  event_iff check_64d571494e35_33 e
example : tests check_64d571494e35_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十四条（节选）　食品、餐饮、烹饪等行业协会应当加强行业自律，
正向行为及其限定核对
-/
def check_f0b12360e673_24 : Rule :=
  ⟨"食品、餐饮、烹饪等行业协会", .duty, none, "加强", "行业自律"⟩
theorem rule_f0b12360e673_24 (e : Evidence) :
    review check_f0b12360e673_24 e = .fulfilled ∨ review check_f0b12360e673_24 e = .exercised ∨
      review check_f0b12360e673_24 e = .prohibited ↔ occurred check_f0b12360e673_24 e :=
  event_iff check_f0b12360e673_24 e
example : tests check_f0b12360e673_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
