import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第十四条（节选）　在农村地区开展旅游等活动的单位和个人，应当自觉遵守垃圾分类规定。
正向行为及其限定核对
-/
def check_cf4c0f4f1741_14 : Rule :=
  ⟨"在农村地区开展旅游等活动的单位和个人，", .duty, (some "自觉"), "遵守", "垃圾分类规定"⟩
theorem rule_cf4c0f4f1741_14 (e : Evidence) :
    review check_cf4c0f4f1741_14 e = .fulfilled ∨ review check_cf4c0f4f1741_14 e = .exercised ∨
      review check_cf4c0f4f1741_14 e = .prohibited ↔ occurred check_cf4c0f4f1741_14 e :=
  event_iff check_cf4c0f4f1741_14 e
example : tests check_cf4c0f4f1741_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_91a94061c1d1_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_91a94061c1d1_4 (e : Evidence) :
    review check_91a94061c1d1_4 e = .fulfilled ∨ review check_91a94061c1d1_4 e = .exercised ∨
      review check_91a94061c1d1_4 e = .prohibited ↔ occurred check_91a94061c1d1_4 e :=
  event_iff check_91a94061c1d1_4 e
example : tests check_91a94061c1d1_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_91a94061c1d1_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_91a94061c1d1_5 (e : Evidence) :
    review check_91a94061c1d1_5 e = .fulfilled ∨ review check_91a94061c1d1_5 e = .exercised ∨
      review check_91a94061c1d1_5 e = .prohibited ↔ occurred check_91a94061c1d1_5 e :=
  event_iff check_91a94061c1d1_5 e
example : tests check_91a94061c1d1_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第八条（节选）　地方立法应当适应本市经济社会发展和全面深化改革需要，
正向行为及其限定核对
-/
def check_91a94061c1d1_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "本市经济社会发展和全面深化改革需要"⟩
theorem rule_91a94061c1d1_8 (e : Evidence) :
    review check_91a94061c1d1_8 e = .fulfilled ∨ review check_91a94061c1d1_8 e = .exercised ∨
      review check_91a94061c1d1_8 e = .prohibited ↔ occurred check_91a94061c1d1_8 e :=
  event_iff check_91a94061c1d1_8 e
example : tests check_91a94061c1d1_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十八条（节选）　城市照明应当符合生态环境保护的要求，
正向行为及其限定核对
-/
def check_e4f9fb83b21e_28 : Rule :=
  ⟨"城市照明", .duty, none, "符合", "生态环境保护的要求"⟩
theorem rule_e4f9fb83b21e_28 (e : Evidence) :
    review check_e4f9fb83b21e_28 e = .fulfilled ∨ review check_e4f9fb83b21e_28 e = .exercised ∨
      review check_e4f9fb83b21e_28 e = .prohibited ↔ occurred check_e4f9fb83b21e_28 e :=
  event_iff check_e4f9fb83b21e_28 e
example : tests check_e4f9fb83b21e_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十五条（节选）　政府有关主管部门应当做好有害垃圾的贮存、运输、处理、处置过程中污染防治的监督管理工作。
正向行为及其限定核对
-/
def check_e4f9fb83b21e_45 : Rule :=
  ⟨"政府有关主管部门", .duty, none, "做好", "有害垃圾的贮存、运输、处理、处置过程中污染防治的监督管理工作"⟩
theorem rule_e4f9fb83b21e_45 (e : Evidence) :
    review check_e4f9fb83b21e_45 e = .fulfilled ∨ review check_e4f9fb83b21e_45 e = .exercised ∨
      review check_e4f9fb83b21e_45 e = .prohibited ↔ occurred check_e4f9fb83b21e_45 e :=
  event_iff check_e4f9fb83b21e_45 e
example : tests check_e4f9fb83b21e_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十条（节选）　市、县级人民政府以及相关部门应当宣传推广青少年足球的教育、健康、激励价值和多元育人功能，
正向行为及其限定核对
-/
def check_3a98f472df22_10 : Rule :=
  ⟨"市、县级人民政府以及相关部门", .duty, none, "宣传", "推广青少年足球的教育、健康、激励价值和多元育人功能"⟩
theorem rule_3a98f472df22_10 (e : Evidence) :
    review check_3a98f472df22_10 e = .fulfilled ∨ review check_3a98f472df22_10 e = .exercised ∨
      review check_3a98f472df22_10 e = .prohibited ↔ occurred check_3a98f472df22_10 e :=
  event_iff check_3a98f472df22_10 e
example : tests check_3a98f472df22_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
