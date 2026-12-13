import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五条（节选）　鼓励单位和个人
地方分句所列主体与事项类别
-/
def participants_c8ed213a6287_5 : List String := ["单位", "个人"]
def inClass_c8ed213a6287_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c8ed213a6287_5)
def roleFor_c8ed213a6287_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c8ed213a6287_5 p q e cat then some "鼓励事项" else none
theorem rule_c8ed213a6287_5 (p q e : Bool) (cat : String) :
    roleFor_c8ed213a6287_5 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c8ed213a6287_5 := by
  simp [roleFor_c8ed213a6287_5, inClass_c8ed213a6287_5, and_assoc]
example : roleFor_c8ed213a6287_5 true true false "单位" = some "鼓励事项" := by decide
example : roleFor_c8ed213a6287_5 true true false "个人" = some "鼓励事项" := by decide
example : roleFor_c8ed213a6287_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_c8ed213a6287_5 true false false "单位" = none := by decide
example : roleFor_c8ed213a6287_5 true true true "单位" = none := by decide

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第七条（节选）　单位和个人可以
地方分句所列主体与事项类别
-/
def participants_c8ed213a6287_7 : List String := ["单位", "个人"]
def inClass_c8ed213a6287_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c8ed213a6287_7)
def roleFor_c8ed213a6287_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c8ed213a6287_7 p q e cat then some "可选事项" else none
theorem rule_c8ed213a6287_7 (p q e : Bool) (cat : String) :
    roleFor_c8ed213a6287_7 p q e cat = some "可选事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c8ed213a6287_7 := by
  simp [roleFor_c8ed213a6287_7, inClass_c8ed213a6287_7, and_assoc]
example : roleFor_c8ed213a6287_7 true true false "单位" = some "可选事项" := by decide
example : roleFor_c8ed213a6287_7 true true false "个人" = some "可选事项" := by decide
example : roleFor_c8ed213a6287_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_c8ed213a6287_7 true false false "单位" = none := by decide
example : roleFor_c8ed213a6287_7 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十二条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_949a73e321a1_32 : List String := ["企业", "事业单位"]
def inClass_949a73e321a1_32 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_949a73e321a1_32)
def roleFor_949a73e321a1_32 (p q e : Bool) (cat : String) : Option String :=
  if inClass_949a73e321a1_32 p q e cat then some "原文并列范围" else none
theorem rule_949a73e321a1_32 (p q e : Bool) (cat : String) :
    roleFor_949a73e321a1_32 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_949a73e321a1_32 := by
  simp [roleFor_949a73e321a1_32, inClass_949a73e321a1_32, and_assoc]
example : roleFor_949a73e321a1_32 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_949a73e321a1_32 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_949a73e321a1_32 true true false "未列入的其他类别" = none := by decide
example : roleFor_949a73e321a1_32 true false false "企业" = none := by decide
example : roleFor_949a73e321a1_32 true true true "企业" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第七条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_63e1be03f22c_7 : List String := ["单位", "个人"]
def inClass_63e1be03f22c_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_63e1be03f22c_7)
def roleFor_63e1be03f22c_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_63e1be03f22c_7 p q e cat then some "应办事项" else none
theorem rule_63e1be03f22c_7 (p q e : Bool) (cat : String) :
    roleFor_63e1be03f22c_7 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_63e1be03f22c_7 := by
  simp [roleFor_63e1be03f22c_7, inClass_63e1be03f22c_7, and_assoc]
example : roleFor_63e1be03f22c_7 true true false "单位" = some "应办事项" := by decide
example : roleFor_63e1be03f22c_7 true true false "个人" = some "应办事项" := by decide
example : roleFor_63e1be03f22c_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_63e1be03f22c_7 true false false "单位" = none := by decide
example : roleFor_63e1be03f22c_7 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十一条（节选）　村民委员会、居民委员会
按并列称谓核对人员和机关范围
-/
def participants_52977c5b15ff_21 : List String := ["村民委员会", "居民委员会"]
def inClass_52977c5b15ff_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_52977c5b15ff_21)
def roleFor_52977c5b15ff_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_52977c5b15ff_21 p q e cat then some "原文并列范围" else none
theorem rule_52977c5b15ff_21 (p q e : Bool) (cat : String) :
    roleFor_52977c5b15ff_21 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_52977c5b15ff_21 := by
  simp [roleFor_52977c5b15ff_21, inClass_52977c5b15ff_21, and_assoc]
example : roleFor_52977c5b15ff_21 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_52977c5b15ff_21 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_52977c5b15ff_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_52977c5b15ff_21 true false false "村民委员会" = none := by decide
example : roleFor_52977c5b15ff_21 true true true "村民委员会" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第六条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_07312b78c923_6 : List String := ["单位", "个人"]
def inClass_07312b78c923_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_07312b78c923_6)
def roleFor_07312b78c923_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_07312b78c923_6 p q e cat then some "禁止事项" else none
theorem rule_07312b78c923_6 (p q e : Bool) (cat : String) :
    roleFor_07312b78c923_6 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_07312b78c923_6 := by
  simp [roleFor_07312b78c923_6, inClass_07312b78c923_6, and_assoc]
example : roleFor_07312b78c923_6 true true false "单位" = some "禁止事项" := by decide
example : roleFor_07312b78c923_6 true true false "个人" = some "禁止事项" := by decide
example : roleFor_07312b78c923_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_07312b78c923_6 true false false "单位" = none := by decide
example : roleFor_07312b78c923_6 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第九条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_3daff42bd4b6_9 : List String := ["企业", "事业单位"]
def inClass_3daff42bd4b6_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3daff42bd4b6_9)
def roleFor_3daff42bd4b6_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3daff42bd4b6_9 p q e cat then some "原文并列范围" else none
theorem rule_3daff42bd4b6_9 (p q e : Bool) (cat : String) :
    roleFor_3daff42bd4b6_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3daff42bd4b6_9 := by
  simp [roleFor_3daff42bd4b6_9, inClass_3daff42bd4b6_9, and_assoc]
example : roleFor_3daff42bd4b6_9 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_3daff42bd4b6_9 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_3daff42bd4b6_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_3daff42bd4b6_9 true false false "企业" = none := by decide
example : roleFor_3daff42bd4b6_9 true true true "企业" = none := by decide

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六条（节选）　单位和个人都有权
地方分句所列主体与事项类别
-/
def participants_a2e0db76f97d_6 : List String := ["单位", "个人"]
def inClass_a2e0db76f97d_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a2e0db76f97d_6)
def roleFor_a2e0db76f97d_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a2e0db76f97d_6 p q e cat then some "权利事项" else none
theorem rule_a2e0db76f97d_6 (p q e : Bool) (cat : String) :
    roleFor_a2e0db76f97d_6 p q e cat = some "权利事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a2e0db76f97d_6 := by
  simp [roleFor_a2e0db76f97d_6, inClass_a2e0db76f97d_6, and_assoc]
example : roleFor_a2e0db76f97d_6 true true false "单位" = some "权利事项" := by decide
example : roleFor_a2e0db76f97d_6 true true false "个人" = some "权利事项" := by decide
example : roleFor_a2e0db76f97d_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_a2e0db76f97d_6 true false false "单位" = none := by decide
example : roleFor_a2e0db76f97d_6 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_fa1568400a61_28 : List String := ["单位", "个人"]
def inClass_fa1568400a61_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fa1568400a61_28)
def roleFor_fa1568400a61_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fa1568400a61_28 p q e cat then some "原文并列范围" else none
theorem rule_fa1568400a61_28 (p q e : Bool) (cat : String) :
    roleFor_fa1568400a61_28 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fa1568400a61_28 := by
  simp [roleFor_fa1568400a61_28, inClass_fa1568400a61_28, and_assoc]
example : roleFor_fa1568400a61_28 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_fa1568400a61_28 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_fa1568400a61_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_fa1568400a61_28 true false false "单位" = none := by decide
example : roleFor_fa1568400a61_28 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第十六条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_2931ddd6b3a4_16 : List String := ["单位", "个人"]
def inClass_2931ddd6b3a4_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2931ddd6b3a4_16)
def roleFor_2931ddd6b3a4_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2931ddd6b3a4_16 p q e cat then some "禁止事项" else none
theorem rule_2931ddd6b3a4_16 (p q e : Bool) (cat : String) :
    roleFor_2931ddd6b3a4_16 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2931ddd6b3a4_16 := by
  simp [roleFor_2931ddd6b3a4_16, inClass_2931ddd6b3a4_16, and_assoc]
example : roleFor_2931ddd6b3a4_16 true true false "单位" = some "禁止事项" := by decide
example : roleFor_2931ddd6b3a4_16 true true false "个人" = some "禁止事项" := by decide
example : roleFor_2931ddd6b3a4_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_2931ddd6b3a4_16 true false false "单位" = none := by decide
example : roleFor_2931ddd6b3a4_16 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十九条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_ff72401dd178_29 : List String := ["单位", "个人"]
def inClass_ff72401dd178_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ff72401dd178_29)
def roleFor_ff72401dd178_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ff72401dd178_29 p q e cat then some "原文并列范围" else none
theorem rule_ff72401dd178_29 (p q e : Bool) (cat : String) :
    roleFor_ff72401dd178_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ff72401dd178_29 := by
  simp [roleFor_ff72401dd178_29, inClass_ff72401dd178_29, and_assoc]
example : roleFor_ff72401dd178_29 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ff72401dd178_29 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ff72401dd178_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_ff72401dd178_29 true false false "单位" = none := by decide
example : roleFor_ff72401dd178_29 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十六条（节选）　村民委员会、居民委员会
按并列称谓核对人员和机关范围
-/
def participants_6ebf0ceac28a_26 : List String := ["村民委员会", "居民委员会"]
def inClass_6ebf0ceac28a_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6ebf0ceac28a_26)
def roleFor_6ebf0ceac28a_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6ebf0ceac28a_26 p q e cat then some "原文并列范围" else none
theorem rule_6ebf0ceac28a_26 (p q e : Bool) (cat : String) :
    roleFor_6ebf0ceac28a_26 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6ebf0ceac28a_26 := by
  simp [roleFor_6ebf0ceac28a_26, inClass_6ebf0ceac28a_26, and_assoc]
example : roleFor_6ebf0ceac28a_26 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_6ebf0ceac28a_26 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_6ebf0ceac28a_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_6ebf0ceac28a_26 true false false "村民委员会" = none := by decide
example : roleFor_6ebf0ceac28a_26 true true true "村民委员会" = none := by decide

end LocalLaw.Supplement
