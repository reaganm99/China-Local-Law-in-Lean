import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四条（节选）　自治州立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_995ca5643240_4 : Rule :=
  ⟨"自治州立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_995ca5643240_4 (e : Evidence) :
    review check_995ca5643240_4 e = .fulfilled ∨ review check_995ca5643240_4 e = .exercised ∨
      review check_995ca5643240_4 e = .prohibited ↔ occurred check_995ca5643240_4 e :=
  event_iff check_995ca5643240_4 e
example : tests check_995ca5643240_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第七条（节选）　自治州立法应当适应改革需要，
正向行为及其限定核对
-/
def check_995ca5643240_7 : Rule :=
  ⟨"自治州立法", .duty, none, "适应", "改革需要"⟩
theorem rule_995ca5643240_7 (e : Evidence) :
    review check_995ca5643240_7 e = .fulfilled ∨ review check_995ca5643240_7 e = .exercised ∨
      review check_995ca5643240_7 e = .prohibited ↔ occurred check_995ca5643240_7 e :=
  event_iff check_995ca5643240_7 e
example : tests check_995ca5643240_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第二十一条（节选）　博斯腾湖周边区域从事水产养殖应当科学划定养殖区，
正向行为及其限定核对
-/
def check_a6f8fc744702_21 : Rule :=
  ⟨"博斯腾湖周边区域从事水产养殖", .duty, (some "科学"), "划定", "养殖区"⟩
theorem rule_a6f8fc744702_21 (e : Evidence) :
    review check_a6f8fc744702_21 e = .fulfilled ∨ review check_a6f8fc744702_21 e = .exercised ∨
      review check_a6f8fc744702_21 e = .prohibited ↔ occurred check_a6f8fc744702_21 e :=
  event_iff check_a6f8fc744702_21 e
example : tests check_a6f8fc744702_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第八条（节选）　保护区管理机构所需经费应当纳入自治州财政预算。
正向行为及其限定核对
-/
def check_587681fe5ce2_8 : Rule :=
  ⟨"保护区管理机构所需经费", .duty, none, "纳入", "自治州财政预算"⟩
theorem rule_587681fe5ce2_8 (e : Evidence) :
    review check_587681fe5ce2_8 e = .fulfilled ∨ review check_587681fe5ce2_8 e = .exercised ∨
      review check_587681fe5ce2_8 e = .prohibited ↔ occurred check_587681fe5ce2_8 e :=
  event_iff check_587681fe5ce2_8 e
example : tests check_587681fe5ce2_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
