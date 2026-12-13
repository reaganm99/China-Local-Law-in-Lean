import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四条（节选）　法人和其他组织可以
地方分句所列主体与事项类别
-/
def participants_42a3bf1a96dd_4 : List String := ["法人", "其他组织"]
def inClass_42a3bf1a96dd_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42a3bf1a96dd_4)
def roleFor_42a3bf1a96dd_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42a3bf1a96dd_4 p q e cat then some "可选事项" else none
theorem rule_42a3bf1a96dd_4 (p q e : Bool) (cat : String) :
    roleFor_42a3bf1a96dd_4 p q e cat = some "可选事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42a3bf1a96dd_4 := by
  simp [roleFor_42a3bf1a96dd_4, inClass_42a3bf1a96dd_4, and_assoc]
example : roleFor_42a3bf1a96dd_4 true true false "法人" = some "可选事项" := by decide
example : roleFor_42a3bf1a96dd_4 true true false "其他组织" = some "可选事项" := by decide
example : roleFor_42a3bf1a96dd_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_42a3bf1a96dd_4 true false false "法人" = none := by decide
example : roleFor_42a3bf1a96dd_4 true true true "法人" = none := by decide

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第三条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_f66958f37e39_3 : List String := ["单位", "个人"]
def inClass_f66958f37e39_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f66958f37e39_3)
def roleFor_f66958f37e39_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f66958f37e39_3 p q e cat then some "原文并列范围" else none
theorem rule_f66958f37e39_3 (p q e : Bool) (cat : String) :
    roleFor_f66958f37e39_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f66958f37e39_3 := by
  simp [roleFor_f66958f37e39_3, inClass_f66958f37e39_3, and_assoc]
example : roleFor_f66958f37e39_3 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_f66958f37e39_3 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_f66958f37e39_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_f66958f37e39_3 true false false "单位" = none := by decide
example : roleFor_f66958f37e39_3 true true true "单位" = none := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_9375f55d4569_7 : List String := ["单位", "个人"]
def inClass_9375f55d4569_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9375f55d4569_7)
def roleFor_9375f55d4569_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9375f55d4569_7 p q e cat then some "原文并列范围" else none
theorem rule_9375f55d4569_7 (p q e : Bool) (cat : String) :
    roleFor_9375f55d4569_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9375f55d4569_7 := by
  simp [roleFor_9375f55d4569_7, inClass_9375f55d4569_7, and_assoc]
example : roleFor_9375f55d4569_7 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_9375f55d4569_7 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_9375f55d4569_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_9375f55d4569_7 true false false "单位" = none := by decide
example : roleFor_9375f55d4569_7 true true true "单位" = none := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三十条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_6a402c77fa88_30 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_6a402c77fa88_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6a402c77fa88_30)
def roleFor_6a402c77fa88_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6a402c77fa88_30 p q e cat then some "原文并列范围" else none
theorem rule_6a402c77fa88_30 (p q e : Bool) (cat : String) :
    roleFor_6a402c77fa88_30 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6a402c77fa88_30 := by
  simp [roleFor_6a402c77fa88_30, inClass_6a402c77fa88_30, and_assoc]
example : roleFor_6a402c77fa88_30 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_6a402c77fa88_30 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_6a402c77fa88_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_6a402c77fa88_30 true false false "工会" = none := by decide
example : roleFor_6a402c77fa88_30 true true true "工会" = none := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第九十一条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_5be3f7717b57_91 : List String := ["企业", "事业单位"]
def inClass_5be3f7717b57_91 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5be3f7717b57_91)
def roleFor_5be3f7717b57_91 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5be3f7717b57_91 p q e cat then some "原文并列范围" else none
theorem rule_5be3f7717b57_91 (p q e : Bool) (cat : String) :
    roleFor_5be3f7717b57_91 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5be3f7717b57_91 := by
  simp [roleFor_5be3f7717b57_91, inClass_5be3f7717b57_91, and_assoc]
example : roleFor_5be3f7717b57_91 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_5be3f7717b57_91 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_5be3f7717b57_91 true true false "未列入的其他类别" = none := by decide
example : roleFor_5be3f7717b57_91 true false false "企业" = none := by decide
example : roleFor_5be3f7717b57_91 true true true "企业" = none := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第十条（节选）　单位和个人，给予表彰
地方分句所列主体与事项类别
-/
def participants_aada10e7d458_10 : List String := ["单位", "个人"]
def inClass_aada10e7d458_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_aada10e7d458_10)
def roleFor_aada10e7d458_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_aada10e7d458_10 p q e cat then some "表彰对象" else none
theorem rule_aada10e7d458_10 (p q e : Bool) (cat : String) :
    roleFor_aada10e7d458_10 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_aada10e7d458_10 := by
  simp [roleFor_aada10e7d458_10, inClass_aada10e7d458_10, and_assoc]
example : roleFor_aada10e7d458_10 true true false "单位" = some "表彰对象" := by decide
example : roleFor_aada10e7d458_10 true true false "个人" = some "表彰对象" := by decide
example : roleFor_aada10e7d458_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_aada10e7d458_10 true false false "单位" = none := by decide
example : roleFor_aada10e7d458_10 true true true "单位" = none := by decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十五条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_5354f9d80627_15 : List String := ["单位", "个人"]
def inClass_5354f9d80627_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5354f9d80627_15)
def roleFor_5354f9d80627_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5354f9d80627_15 p q e cat then some "禁止事项" else none
theorem rule_5354f9d80627_15 (p q e : Bool) (cat : String) :
    roleFor_5354f9d80627_15 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5354f9d80627_15 := by
  simp [roleFor_5354f9d80627_15, inClass_5354f9d80627_15, and_assoc]
example : roleFor_5354f9d80627_15 true true false "单位" = some "禁止事项" := by decide
example : roleFor_5354f9d80627_15 true true false "个人" = some "禁止事项" := by decide
example : roleFor_5354f9d80627_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_5354f9d80627_15 true false false "单位" = none := by decide
example : roleFor_5354f9d80627_15 true true true "单位" = none := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第七条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_2128ffcf33db_7 : List String := ["单位", "个人"]
def inClass_2128ffcf33db_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2128ffcf33db_7)
def roleFor_2128ffcf33db_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2128ffcf33db_7 p q e cat then some "应办事项" else none
theorem rule_2128ffcf33db_7 (p q e : Bool) (cat : String) :
    roleFor_2128ffcf33db_7 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2128ffcf33db_7 := by
  simp [roleFor_2128ffcf33db_7, inClass_2128ffcf33db_7, and_assoc]
example : roleFor_2128ffcf33db_7 true true false "单位" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_7 true true false "个人" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_2128ffcf33db_7 true false false "单位" = none := by decide
example : roleFor_2128ffcf33db_7 true true true "单位" = none := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十五条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_2128ffcf33db_15 : List String := ["单位", "个人"]
def inClass_2128ffcf33db_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2128ffcf33db_15)
def roleFor_2128ffcf33db_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2128ffcf33db_15 p q e cat then some "应办事项" else none
theorem rule_2128ffcf33db_15 (p q e : Bool) (cat : String) :
    roleFor_2128ffcf33db_15 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2128ffcf33db_15 := by
  simp [roleFor_2128ffcf33db_15, inClass_2128ffcf33db_15, and_assoc]
example : roleFor_2128ffcf33db_15 true true false "单位" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_15 true true false "个人" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_2128ffcf33db_15 true false false "单位" = none := by decide
example : roleFor_2128ffcf33db_15 true true true "单位" = none := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十四条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_2128ffcf33db_24 : List String := ["单位", "个人"]
def inClass_2128ffcf33db_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2128ffcf33db_24)
def roleFor_2128ffcf33db_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2128ffcf33db_24 p q e cat then some "应办事项" else none
theorem rule_2128ffcf33db_24 (p q e : Bool) (cat : String) :
    roleFor_2128ffcf33db_24 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2128ffcf33db_24 := by
  simp [roleFor_2128ffcf33db_24, inClass_2128ffcf33db_24, and_assoc]
example : roleFor_2128ffcf33db_24 true true false "单位" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_24 true true false "个人" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_2128ffcf33db_24 true false false "单位" = none := by decide
example : roleFor_2128ffcf33db_24 true true true "单位" = none := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十七条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_2128ffcf33db_27 : List String := ["单位", "个人"]
def inClass_2128ffcf33db_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2128ffcf33db_27)
def roleFor_2128ffcf33db_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2128ffcf33db_27 p q e cat then some "应办事项" else none
theorem rule_2128ffcf33db_27 (p q e : Bool) (cat : String) :
    roleFor_2128ffcf33db_27 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2128ffcf33db_27 := by
  simp [roleFor_2128ffcf33db_27, inClass_2128ffcf33db_27, and_assoc]
example : roleFor_2128ffcf33db_27 true true false "单位" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_27 true true false "个人" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_2128ffcf33db_27 true false false "单位" = none := by decide
example : roleFor_2128ffcf33db_27 true true true "单位" = none := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十九条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_2128ffcf33db_29 : List String := ["单位", "个人"]
def inClass_2128ffcf33db_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2128ffcf33db_29)
def roleFor_2128ffcf33db_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2128ffcf33db_29 p q e cat then some "应办事项" else none
theorem rule_2128ffcf33db_29 (p q e : Bool) (cat : String) :
    roleFor_2128ffcf33db_29 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2128ffcf33db_29 := by
  simp [roleFor_2128ffcf33db_29, inClass_2128ffcf33db_29, and_assoc]
example : roleFor_2128ffcf33db_29 true true false "单位" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_29 true true false "个人" = some "应办事项" := by decide
example : roleFor_2128ffcf33db_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_2128ffcf33db_29 true false false "单位" = none := by decide
example : roleFor_2128ffcf33db_29 true true true "单位" = none := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三十四条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_2128ffcf33db_34 : List String := ["单位", "个人"]
def inClass_2128ffcf33db_34 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2128ffcf33db_34)
def roleFor_2128ffcf33db_34 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2128ffcf33db_34 p q e cat then some "原文并列范围" else none
theorem rule_2128ffcf33db_34 (p q e : Bool) (cat : String) :
    roleFor_2128ffcf33db_34 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2128ffcf33db_34 := by
  simp [roleFor_2128ffcf33db_34, inClass_2128ffcf33db_34, and_assoc]
example : roleFor_2128ffcf33db_34 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_2128ffcf33db_34 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_2128ffcf33db_34 true true false "未列入的其他类别" = none := by decide
example : roleFor_2128ffcf33db_34 true false false "单位" = none := by decide
example : roleFor_2128ffcf33db_34 true true true "单位" = none := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_968c326561c4_11 : List String := ["单位", "个人"]
def inClass_968c326561c4_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_968c326561c4_11)
def roleFor_968c326561c4_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_968c326561c4_11 p q e cat then some "原文并列范围" else none
theorem rule_968c326561c4_11 (p q e : Bool) (cat : String) :
    roleFor_968c326561c4_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_968c326561c4_11 := by
  simp [roleFor_968c326561c4_11, inClass_968c326561c4_11, and_assoc]
example : roleFor_968c326561c4_11 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_968c326561c4_11 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_968c326561c4_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_968c326561c4_11 true false false "单位" = none := by decide
example : roleFor_968c326561c4_11 true true true "单位" = none := by decide

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第四条（节选）　乡镇人民政府，负责
地方分句所列主体与事项类别
-/
def participants_f689939c800a_4 : List String := ["乡人民政府", "镇人民政府"]
def inClass_f689939c800a_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f689939c800a_4)
def roleFor_f689939c800a_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f689939c800a_4 p q e cat then some "职责范围" else none
theorem rule_f689939c800a_4 (p q e : Bool) (cat : String) :
    roleFor_f689939c800a_4 p q e cat = some "职责范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f689939c800a_4 := by
  simp [roleFor_f689939c800a_4, inClass_f689939c800a_4, and_assoc]
example : roleFor_f689939c800a_4 true true false "乡人民政府" = some "职责范围" := by decide
example : roleFor_f689939c800a_4 true true false "镇人民政府" = some "职责范围" := by decide
example : roleFor_f689939c800a_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_f689939c800a_4 true false false "乡人民政府" = none := by decide
example : roleFor_f689939c800a_4 true true true "乡人民政府" = none := by decide

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第二十条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_3a961b5359b9_20 : List String := ["单位", "个人"]
def inClass_3a961b5359b9_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3a961b5359b9_20)
def roleFor_3a961b5359b9_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3a961b5359b9_20 p q e cat then some "原文并列范围" else none
theorem rule_3a961b5359b9_20 (p q e : Bool) (cat : String) :
    roleFor_3a961b5359b9_20 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3a961b5359b9_20 := by
  simp [roleFor_3a961b5359b9_20, inClass_3a961b5359b9_20, and_assoc]
example : roleFor_3a961b5359b9_20 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_3a961b5359b9_20 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_3a961b5359b9_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_3a961b5359b9_20 true false false "单位" = none := by decide
example : roleFor_3a961b5359b9_20 true true true "单位" = none := by decide

end LocalLaw.Supplement
