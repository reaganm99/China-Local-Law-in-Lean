import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第十三条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_2d7c3fc23df0_13 : List String := ["单位", "个人"]
def inClass_2d7c3fc23df0_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2d7c3fc23df0_13)
def roleFor_2d7c3fc23df0_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2d7c3fc23df0_13 p q e cat then some "原文并列范围" else none
theorem rule_2d7c3fc23df0_13 (p q e : Bool) (cat : String) :
    roleFor_2d7c3fc23df0_13 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2d7c3fc23df0_13 := by
  simp [roleFor_2d7c3fc23df0_13, inClass_2d7c3fc23df0_13, and_assoc]
example : roleFor_2d7c3fc23df0_13 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_2d7c3fc23df0_13 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_2d7c3fc23df0_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_2d7c3fc23df0_13 true false false "单位" = none := by decide
example : roleFor_2d7c3fc23df0_13 true true true "单位" = none := by decide

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二十四条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_e7f397a13336_24 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_e7f397a13336_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e7f397a13336_24)
def roleFor_e7f397a13336_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e7f397a13336_24 p q e cat then some "原文并列范围" else none
theorem rule_e7f397a13336_24 (p q e : Bool) (cat : String) :
    roleFor_e7f397a13336_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e7f397a13336_24 := by
  simp [roleFor_e7f397a13336_24, inClass_e7f397a13336_24, and_assoc]
example : roleFor_e7f397a13336_24 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_e7f397a13336_24 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_e7f397a13336_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_e7f397a13336_24 true false false "工会" = none := by decide
example : roleFor_e7f397a13336_24 true true true "工会" = none := by decide

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第三条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_a301548b3d4d_3 : List String := ["企业", "事业单位"]
def inClass_a301548b3d4d_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a301548b3d4d_3)
def roleFor_a301548b3d4d_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a301548b3d4d_3 p q e cat then some "原文并列范围" else none
theorem rule_a301548b3d4d_3 (p q e : Bool) (cat : String) :
    roleFor_a301548b3d4d_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a301548b3d4d_3 := by
  simp [roleFor_a301548b3d4d_3, inClass_a301548b3d4d_3, and_assoc]
example : roleFor_a301548b3d4d_3 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_a301548b3d4d_3 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_a301548b3d4d_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_a301548b3d4d_3 true false false "企业" = none := by decide
example : roleFor_a301548b3d4d_3 true true true "企业" = none := by decide

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十三条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_01ae8465a5f7_13 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_01ae8465a5f7_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_01ae8465a5f7_13)
def roleFor_01ae8465a5f7_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_01ae8465a5f7_13 p q e cat then some "原文并列范围" else none
theorem rule_01ae8465a5f7_13 (p q e : Bool) (cat : String) :
    roleFor_01ae8465a5f7_13 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_01ae8465a5f7_13 := by
  simp [roleFor_01ae8465a5f7_13, inClass_01ae8465a5f7_13, and_assoc]
example : roleFor_01ae8465a5f7_13 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_01ae8465a5f7_13 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_01ae8465a5f7_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_01ae8465a5f7_13 true false false "乡人民政府" = none := by decide
example : roleFor_01ae8465a5f7_13 true true true "乡人民政府" = none := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第二十条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_3a76c6a7c110_20 : List String := ["单位", "个人"]
def inClass_3a76c6a7c110_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3a76c6a7c110_20)
def roleFor_3a76c6a7c110_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3a76c6a7c110_20 p q e cat then some "应办事项" else none
theorem rule_3a76c6a7c110_20 (p q e : Bool) (cat : String) :
    roleFor_3a76c6a7c110_20 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3a76c6a7c110_20 := by
  simp [roleFor_3a76c6a7c110_20, inClass_3a76c6a7c110_20, and_assoc]
example : roleFor_3a76c6a7c110_20 true true false "单位" = some "应办事项" := by decide
example : roleFor_3a76c6a7c110_20 true true false "个人" = some "应办事项" := by decide
example : roleFor_3a76c6a7c110_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_3a76c6a7c110_20 true false false "单位" = none := by decide
example : roleFor_3a76c6a7c110_20 true true true "单位" = none := by decide

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_86af813c2d78_8 : List String := ["单位", "个人"]
def inClass_86af813c2d78_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_86af813c2d78_8)
def roleFor_86af813c2d78_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_86af813c2d78_8 p q e cat then some "原文并列范围" else none
theorem rule_86af813c2d78_8 (p q e : Bool) (cat : String) :
    roleFor_86af813c2d78_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_86af813c2d78_8 := by
  simp [roleFor_86af813c2d78_8, inClass_86af813c2d78_8, and_assoc]
example : roleFor_86af813c2d78_8 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_86af813c2d78_8 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_86af813c2d78_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_86af813c2d78_8 true false false "单位" = none := by decide
example : roleFor_86af813c2d78_8 true true true "单位" = none := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第二十四条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_9cae984094d0_24 : List String := ["单位", "个人"]
def inClass_9cae984094d0_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9cae984094d0_24)
def roleFor_9cae984094d0_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9cae984094d0_24 p q e cat then some "原文并列范围" else none
theorem rule_9cae984094d0_24 (p q e : Bool) (cat : String) :
    roleFor_9cae984094d0_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9cae984094d0_24 := by
  simp [roleFor_9cae984094d0_24, inClass_9cae984094d0_24, and_assoc]
example : roleFor_9cae984094d0_24 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_9cae984094d0_24 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_9cae984094d0_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_9cae984094d0_24 true false false "单位" = none := by decide
example : roleFor_9cae984094d0_24 true true true "单位" = none := by decide

end LocalLaw.Supplement
