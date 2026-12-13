import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第十一条（节选）　符合条件的,应当予以登记,发放养犬登记证和智能犬只识别牌，
正向行为及其限定核对
-/
def check_bac08cd5f46c_11 : Rule :=
  ⟨"符合条件的,", .duty, none, "予以", "登记,发放养犬登记证和智能犬只识别牌"⟩
theorem rule_bac08cd5f46c_11 (e : Evidence) :
    review check_bac08cd5f46c_11 e = .fulfilled ∨ review check_bac08cd5f46c_11 e = .exercised ∨
      review check_bac08cd5f46c_11 e = .prohibited ↔ occurred check_bac08cd5f46c_11 e :=
  event_iff check_bac08cd5f46c_11 e
example : tests check_bac08cd5f46c_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第十四条（节选）　携带外来犬只进入本条例施行区域的，应当遵守本条例规定，
正向行为及其限定核对
-/
def check_bac08cd5f46c_14 : Rule :=
  ⟨"携带外来犬只进入本条例施行区域的，", .duty, none, "遵守", "本条例规定"⟩
theorem rule_bac08cd5f46c_14 (e : Evidence) :
    review check_bac08cd5f46c_14 e = .fulfilled ∨ review check_bac08cd5f46c_14 e = .exercised ∨
      review check_bac08cd5f46c_14 e = .prohibited ↔ occurred check_bac08cd5f46c_14 e :=
  event_iff check_bac08cd5f46c_14 e
example : tests check_bac08cd5f46c_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第八条（节选）　州、县（市）和乡镇人民政府及其有关部门，应当加强安全生产法律、法规和知识的宣传教育，
正向行为及其限定核对
-/
def check_485532ed9ccc_8 : Rule :=
  ⟨"州、县（市）和乡镇人民政府及其有关部门，", .duty, none, "加强", "安全生产法律、法规和知识的宣传教育"⟩
theorem rule_485532ed9ccc_8 (e : Evidence) :
    review check_485532ed9ccc_8 e = .fulfilled ∨ review check_485532ed9ccc_8 e = .exercised ∨
      review check_485532ed9ccc_8 e = .prohibited ↔ occurred check_485532ed9ccc_8 e :=
  event_iff check_485532ed9ccc_8 e
example : tests check_485532ed9ccc_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
