import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第四条（节选）　本市立法应当严格遵循立法法规定的各项基本原则，
正向行为及其限定核对
-/
def check_be098a8d2e5b_4 : Rule :=
  ⟨"本市立法", .duty, (some "严格"), "遵循", "立法法规定的各项基本原则"⟩
theorem rule_be098a8d2e5b_4 (e : Evidence) :
    review check_be098a8d2e5b_4 e = .fulfilled ∨ review check_be098a8d2e5b_4 e = .exercised ∨
      review check_be098a8d2e5b_4 e = .prohibited ↔ occurred check_be098a8d2e5b_4 e :=
  event_iff check_be098a8d2e5b_4 e
example : tests check_be098a8d2e5b_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门、教育机构、新闻媒体、公共交通以及公共场所的经营者或者管理者应当加强市容和环境卫生知识的宣传教育，
正向行为及其限定核对
-/
def check_1afae8ff2aa6_6 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、教育机构、新闻媒体、公共交通以及公共场所的经营者或者管理者", .duty, none, "加强", "市容和环境卫生知识的宣传教育"⟩
theorem rule_1afae8ff2aa6_6 (e : Evidence) :
    review check_1afae8ff2aa6_6 e = .fulfilled ∨ review check_1afae8ff2aa6_6 e = .exercised ∨
      review check_1afae8ff2aa6_6 e = .prohibited ↔ occurred check_1afae8ff2aa6_6 e :=
  event_iff check_1afae8ff2aa6_6 e
example : tests check_1afae8ff2aa6_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第三十一条（节选）　排放油烟的餐饮服务业经营者、机关企事业单位食堂应当安装油烟净化设施并保持正常使用，
正向行为及其限定核对
-/
def check_1afae8ff2aa6_31 : Rule :=
  ⟨"排放油烟的餐饮服务业经营者、机关企事业单位食堂", .duty, none, "安装", "油烟净化设施并保持正常使用"⟩
theorem rule_1afae8ff2aa6_31 (e : Evidence) :
    review check_1afae8ff2aa6_31 e = .fulfilled ∨ review check_1afae8ff2aa6_31 e = .exercised ∨
      review check_1afae8ff2aa6_31 e = .prohibited ↔ occurred check_1afae8ff2aa6_31 e :=
  event_iff check_1afae8ff2aa6_31 e
example : tests check_1afae8ff2aa6_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第三十五条（节选）　废品收购单位或者个人应当保持收购场所干净整洁，
正向行为及其限定核对
-/
def check_1afae8ff2aa6_35 : Rule :=
  ⟨"废品收购单位或者个人", .duty, none, "保持", "收购场所干净整洁"⟩
theorem rule_1afae8ff2aa6_35 (e : Evidence) :
    review check_1afae8ff2aa6_35 e = .fulfilled ∨ review check_1afae8ff2aa6_35 e = .exercised ∨
      review check_1afae8ff2aa6_35 e = .prohibited ↔ occurred check_1afae8ff2aa6_35 e :=
  event_iff check_1afae8ff2aa6_35 e
example : tests check_1afae8ff2aa6_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第十二条（节选）　户外招牌设置应当符合招牌设置导则，
正向行为及其限定核对
-/
def check_8469af3207e6_12 : Rule :=
  ⟨"户外招牌设置", .duty, none, "符合", "招牌设置导则"⟩
theorem rule_8469af3207e6_12 (e : Evidence) :
    review check_8469af3207e6_12 e = .fulfilled ∨ review check_8469af3207e6_12 e = .exercised ∨
      review check_8469af3207e6_12 e = .prohibited ↔ occurred check_8469af3207e6_12 e :=
  event_iff check_8469af3207e6_12 e
example : tests check_8469af3207e6_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第二十二条（节选）　市、县（市、区）人民政府及有关部门，乡（镇）人民政府、街道办事处和各类新闻媒体应当宣传普及木拱廊桥知识，
正向行为及其限定核对
-/
def check_1f7454a102f4_22 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门，乡（镇）人民政府、街道办事处和各类新闻媒体", .duty, none, "宣传", "普及木拱廊桥知识"⟩
theorem rule_1f7454a102f4_22 (e : Evidence) :
    review check_1f7454a102f4_22 e = .fulfilled ∨ review check_1f7454a102f4_22 e = .exercised ∨
      review check_1f7454a102f4_22 e = .prohibited ↔ occurred check_1f7454a102f4_22 e :=
  event_iff check_1f7454a102f4_22 e
example : tests check_1f7454a102f4_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第十三条（节选）　实施生产性保护的单位和个人，应当保持传统工艺流程的整体性和核心技艺的真实性，
正向行为及其限定核对
-/
def check_d8a11a7b0d59_13 : Rule :=
  ⟨"实施生产性保护的单位和个人，", .duty, none, "保持", "传统工艺流程的整体性和核心技艺的真实性"⟩
theorem rule_d8a11a7b0d59_13 (e : Evidence) :
    review check_d8a11a7b0d59_13 e = .fulfilled ∨ review check_d8a11a7b0d59_13 e = .exercised ∨
      review check_d8a11a7b0d59_13 e = .prohibited ↔ occurred check_d8a11a7b0d59_13 e :=
  event_iff check_d8a11a7b0d59_13 e
example : tests check_d8a11a7b0d59_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
