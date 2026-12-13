import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第六条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_a044e6e804ab_6 : List String := ["乡人民政府", "镇人民政府"]
def inClass_a044e6e804ab_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a044e6e804ab_6)
def roleFor_a044e6e804ab_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a044e6e804ab_6 p q e cat then some "原文并列范围" else none
theorem rule_a044e6e804ab_6 (p q e : Bool) (cat : String) :
    roleFor_a044e6e804ab_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a044e6e804ab_6 := by
  simp [roleFor_a044e6e804ab_6, inClass_a044e6e804ab_6, and_assoc]
example : roleFor_a044e6e804ab_6 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_a044e6e804ab_6 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_a044e6e804ab_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_a044e6e804ab_6 true false false "乡人民政府" = none := by decide
example : roleFor_a044e6e804ab_6 true true true "乡人民政府" = none := by decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第十二条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_36dcc2842532_12 : List String := ["企业", "事业单位"]
def inClass_36dcc2842532_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_36dcc2842532_12)
def roleFor_36dcc2842532_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_36dcc2842532_12 p q e cat then some "原文并列范围" else none
theorem rule_36dcc2842532_12 (p q e : Bool) (cat : String) :
    roleFor_36dcc2842532_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_36dcc2842532_12 := by
  simp [roleFor_36dcc2842532_12, inClass_36dcc2842532_12, and_assoc]
example : roleFor_36dcc2842532_12 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_36dcc2842532_12 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_36dcc2842532_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_36dcc2842532_12 true false false "企业" = none := by decide
example : roleFor_36dcc2842532_12 true true true "企业" = none := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第四十九条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_793c1186639c_49 : List String := ["企业", "事业单位"]
def inClass_793c1186639c_49 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_793c1186639c_49)
def roleFor_793c1186639c_49 (p q e : Bool) (cat : String) : Option String :=
  if inClass_793c1186639c_49 p q e cat then some "原文并列范围" else none
theorem rule_793c1186639c_49 (p q e : Bool) (cat : String) :
    roleFor_793c1186639c_49 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_793c1186639c_49 := by
  simp [roleFor_793c1186639c_49, inClass_793c1186639c_49, and_assoc]
example : roleFor_793c1186639c_49 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_793c1186639c_49 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_793c1186639c_49 true true false "未列入的其他类别" = none := by decide
example : roleFor_793c1186639c_49 true false false "企业" = none := by decide
example : roleFor_793c1186639c_49 true true true "企业" = none := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第七条（节选）　鼓励单位和个人
地方分句所列主体与事项类别
-/
def participants_af7a4912421b_7 : List String := ["单位", "个人"]
def inClass_af7a4912421b_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_af7a4912421b_7)
def roleFor_af7a4912421b_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_af7a4912421b_7 p q e cat then some "鼓励事项" else none
theorem rule_af7a4912421b_7 (p q e : Bool) (cat : String) :
    roleFor_af7a4912421b_7 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_af7a4912421b_7 := by
  simp [roleFor_af7a4912421b_7, inClass_af7a4912421b_7, and_assoc]
example : roleFor_af7a4912421b_7 true true false "单位" = some "鼓励事项" := by decide
example : roleFor_af7a4912421b_7 true true false "个人" = some "鼓励事项" := by decide
example : roleFor_af7a4912421b_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_af7a4912421b_7 true false false "单位" = none := by decide
example : roleFor_af7a4912421b_7 true true true "单位" = none := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第四十二条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_e7b1b9dea823_42 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_e7b1b9dea823_42 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e7b1b9dea823_42)
def roleFor_e7b1b9dea823_42 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e7b1b9dea823_42 p q e cat then some "原文并列范围" else none
theorem rule_e7b1b9dea823_42 (p q e : Bool) (cat : String) :
    roleFor_e7b1b9dea823_42 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e7b1b9dea823_42 := by
  simp [roleFor_e7b1b9dea823_42, inClass_e7b1b9dea823_42, and_assoc]
example : roleFor_e7b1b9dea823_42 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_e7b1b9dea823_42 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_e7b1b9dea823_42 true true false "未列入的其他类别" = none := by decide
example : roleFor_e7b1b9dea823_42 true false false "乡人民政府" = none := by decide
example : roleFor_e7b1b9dea823_42 true true true "乡人民政府" = none := by decide

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ee0c0e3e8790_11 : List String := ["单位", "个人"]
def inClass_ee0c0e3e8790_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ee0c0e3e8790_11)
def roleFor_ee0c0e3e8790_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ee0c0e3e8790_11 p q e cat then some "原文并列范围" else none
theorem rule_ee0c0e3e8790_11 (p q e : Bool) (cat : String) :
    roleFor_ee0c0e3e8790_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ee0c0e3e8790_11 := by
  simp [roleFor_ee0c0e3e8790_11, inClass_ee0c0e3e8790_11, and_assoc]
example : roleFor_ee0c0e3e8790_11 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ee0c0e3e8790_11 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ee0c0e3e8790_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_ee0c0e3e8790_11 true false false "单位" = none := by decide
example : roleFor_ee0c0e3e8790_11 true true true "单位" = none := by decide

end LocalLaw.Supplement
