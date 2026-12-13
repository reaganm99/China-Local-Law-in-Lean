import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十八条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_e69b71c6de7d_38 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_e69b71c6de7d_38 (a s : Bool) (r tier b : String) :
    participant_e69b71c6de7d_38 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_e69b71c6de7d_38]
example : participant_e69b71c6de7d_38 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_e69b71c6de7d_38 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_e69b71c6de7d_38 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_e69b71c6de7d_38 false true "办理方" "本级" "公安机关" = false := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第五十三条（节选）　报送省司法行政部门备案
明示程序对象和机关层级范围
-/
def participant_081fce7e2528_53 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "报送对象" ∧ body = "司法行政部门" ∧ tier ∈ ["省"])
theorem rule_081fce7e2528_53 (a s : Bool) (r tier b : String) :
    participant_081fce7e2528_53 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "报送对象" ∧ b = "司法行政部门" ∧ tier ∈ ["省"] := by
  simp [participant_081fce7e2528_53]
example : participant_081fce7e2528_53 true true "报送对象" "省" "司法行政部门" = true := by decide
example : participant_081fce7e2528_53 true true "接收方" "省" "司法行政部门" = false := by decide
example : participant_081fce7e2528_53 true true "报送对象" "省" "其他主体" = false := by decide
example : participant_081fce7e2528_53 false true "报送对象" "省" "司法行政部门" = false := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第四十八条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_2445d4f8a228_48 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_2445d4f8a228_48 (a s : Bool) (r tier b : String) :
    participant_2445d4f8a228_48 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_2445d4f8a228_48]
example : participant_2445d4f8a228_48 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_2445d4f8a228_48 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_2445d4f8a228_48 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_2445d4f8a228_48 false true "办理方" "本级" "公安机关" = false := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第八条（节选）　由省人民政府
明示程序对象和机关层级范围
-/
def participant_bdb3d05b3392_8 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["省"])
theorem rule_bdb3d05b3392_8 (a s : Bool) (r tier b : String) :
    participant_bdb3d05b3392_8 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["省"] := by
  simp [participant_bdb3d05b3392_8]
example : participant_bdb3d05b3392_8 true true "办理方" "省" "人民政府" = true := by decide
example : participant_bdb3d05b3392_8 true true "接收方" "省" "人民政府" = false := by decide
example : participant_bdb3d05b3392_8 true true "办理方" "省" "其他主体" = false := by decide
example : participant_bdb3d05b3392_8 false true "办理方" "省" "人民政府" = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第十二条（节选）　向省生态环境主管部门
明示程序对象和机关层级范围
-/
def participant_66410aa3f088_12 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "生态环境主管部门" ∧ tier ∈ ["省"])
theorem rule_66410aa3f088_12 (a s : Bool) (r tier b : String) :
    participant_66410aa3f088_12 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "生态环境主管部门" ∧ tier ∈ ["省"] := by
  simp [participant_66410aa3f088_12]
example : participant_66410aa3f088_12 true true "接收方" "省" "生态环境主管部门" = true := by decide
example : participant_66410aa3f088_12 true true "办理方" "省" "生态环境主管部门" = false := by decide
example : participant_66410aa3f088_12 true true "接收方" "省" "其他主体" = false := by decide
example : participant_66410aa3f088_12 false true "接收方" "省" "生态环境主管部门" = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十五条（节选）　由县级以上人民政府负责
明示程序对象和机关层级范围
-/
def participant_c71534bd0c83_35 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c71534bd0c83_35 (a s : Bool) (r tier b : String) :
    participant_c71534bd0c83_35 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_c71534bd0c83_35]
example : participant_c71534bd0c83_35 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_c71534bd0c83_35 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_c71534bd0c83_35 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_c71534bd0c83_35 false true "办理方" "县级" "人民政府" = false := by decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第十九条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_e4fbd3fe73ca_19 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_e4fbd3fe73ca_19 (a s : Bool) (r tier b : String) :
    participant_e4fbd3fe73ca_19 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_e4fbd3fe73ca_19]
example : participant_e4fbd3fe73ca_19 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_e4fbd3fe73ca_19 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_e4fbd3fe73ca_19 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_e4fbd3fe73ca_19 false true "接收方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
