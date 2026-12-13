import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第十九条（节选）　全省每年征兵的人数、次数、时间和要求，按照国务院、中央军事委员会的征兵命令执行。
地方机构职责与政策事项的具体对应
-/
-- 全省年度征兵所列事项均按照国务院、中央军事委员会的征兵命令执行。第一项取「人数」这类主体或条件，第二项取「征兵命令」这类对应事项。
def listedPair_e6db9c955604_19 (scope item : String) : Bool :=
  (["人数", "次数", "时间", "要求"] : List String).contains scope && (["征兵命令"] : List String).contains item
theorem rule_e6db9c955604_19 (s i : String) :
    listedPair_e6db9c955604_19 s i = true ↔ s ∈ (["人数", "次数", "时间", "要求"] : List String) ∧ i ∈ (["征兵命令"] : List String) := by
  simp only [listedPair_e6db9c955604_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e6db9c955604_19 "人数" "征兵命令" = true := by decide
example : listedPair_e6db9c955604_19 "要求" "征兵命令" = true := by decide
example : listedPair_e6db9c955604_19 "人数" "未列事项" = false := by decide
example : listedPair_e6db9c955604_19 "未列对象" "征兵命令" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第十三条（节选）　专职人民武装干部应当从下列人员中选配：（一）军队转业军官；（二）人民武装学校毕业学员；（三）优秀退伍军人；（四）优秀民兵干部；（五）其他适合做人民武装工作的人员。
地方机构职责与政策事项的具体对应
-/
-- 选配来源列举，是否优秀或适合另行认定。第一项取「专职人民武装干部」这类主体或条件，第二项取「军队转业军官」这类对应事项。
def listedPair_7b8bcce6671f_13 (scope item : String) : Bool :=
  (["专职人民武装干部"] : List String).contains scope && (["军队转业军官", "人民武装学校毕业学员", "优秀退伍军人", "优秀民兵干部", "其他适合做人民武装工作的人员"] : List String).contains item
theorem rule_7b8bcce6671f_13 (s i : String) :
    listedPair_7b8bcce6671f_13 s i = true ↔ s ∈ (["专职人民武装干部"] : List String) ∧ i ∈ (["军队转业军官", "人民武装学校毕业学员", "优秀退伍军人", "优秀民兵干部", "其他适合做人民武装工作的人员"] : List String) := by
  simp only [listedPair_7b8bcce6671f_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7b8bcce6671f_13 "专职人民武装干部" "军队转业军官" = true := by decide
example : listedPair_7b8bcce6671f_13 "专职人民武装干部" "其他适合做人民武装工作的人员" = true := by decide
example : listedPair_7b8bcce6671f_13 "专职人民武装干部" "未列事项" = false := by decide
example : listedPair_7b8bcce6671f_13 "未列对象" "其他适合做人民武装工作的人员" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第二十八条（节选）　民兵、预备役人员参加军事训练期间的待遇，是农村村民和企业事业单位职工的，依照《民兵工作条例》第二十四条规定执行；
地方机构职责与政策事项的具体对应
-/
-- 限民兵、预备役人员参加军事训练期间的待遇依据。第一项取「农村村民」这类主体或条件，第二项取「《民兵工作条例》第二十四条」这类对应事项。
def listedPair_7b8bcce6671f_28 (scope item : String) : Bool :=
  (["农村村民", "企业事业单位职工"] : List String).contains scope && (["《民兵工作条例》第二十四条"] : List String).contains item
theorem rule_7b8bcce6671f_28 (s i : String) :
    listedPair_7b8bcce6671f_28 s i = true ↔ s ∈ (["农村村民", "企业事业单位职工"] : List String) ∧ i ∈ (["《民兵工作条例》第二十四条"] : List String) := by
  simp only [listedPair_7b8bcce6671f_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7b8bcce6671f_28 "农村村民" "《民兵工作条例》第二十四条" = true := by decide
example : listedPair_7b8bcce6671f_28 "企业事业单位职工" "《民兵工作条例》第二十四条" = true := by decide
example : listedPair_7b8bcce6671f_28 "农村村民" "未列事项" = false := by decide
example : listedPair_7b8bcce6671f_28 "未列对象" "《民兵工作条例》第二十四条" = false := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第十七条（节选）　畜禽定点屠宰厂（点）屠宰的畜禽，应当依法经动物卫生监督机构检疫合格，并附有检疫证明。
地方机构职责与政策事项的具体对应
-/
-- 所列检疫资格与证明要求均须满足。第一项取「畜禽定点屠宰厂（点）屠宰的畜禽」这类主体或条件，第二项取「依法经动物卫生监督机构检疫合格」这类对应事项。
def listedPair_66b50374a6d6_17 (scope item : String) : Bool :=
  (["畜禽定点屠宰厂（点）屠宰的畜禽"] : List String).contains scope && (["依法经动物卫生监督机构检疫合格", "附有检疫证明"] : List String).contains item
theorem rule_66b50374a6d6_17 (s i : String) :
    listedPair_66b50374a6d6_17 s i = true ↔ s ∈ (["畜禽定点屠宰厂（点）屠宰的畜禽"] : List String) ∧ i ∈ (["依法经动物卫生监督机构检疫合格", "附有检疫证明"] : List String) := by
  simp only [listedPair_66b50374a6d6_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_66b50374a6d6_17 "畜禽定点屠宰厂（点）屠宰的畜禽" "依法经动物卫生监督机构检疫合格" = true := by decide
example : listedPair_66b50374a6d6_17 "畜禽定点屠宰厂（点）屠宰的畜禽" "附有检疫证明" = true := by decide
example : listedPair_66b50374a6d6_17 "畜禽定点屠宰厂（点）屠宰的畜禽" "未列事项" = false := by decide
example : listedPair_66b50374a6d6_17 "未列对象" "附有检疫证明" = false := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第六十一条（节选）　本条例规定的货值金额按照肉品品质检验合格和检疫合格的同类畜禽、畜禽产品的市场价格计算。
地方机构职责与政策事项的具体对应
-/
-- 本条例货值金额的取价对象须同类且肉品品质检验和检疫均合格。第一项取「畜禽」这类主体或条件，第二项取「市场价格」这类对应事项。
def listedPair_66b50374a6d6_61 (scope item : String) : Bool :=
  (["畜禽", "畜禽产品"] : List String).contains scope && (["市场价格"] : List String).contains item
theorem rule_66b50374a6d6_61 (s i : String) :
    listedPair_66b50374a6d6_61 s i = true ↔ s ∈ (["畜禽", "畜禽产品"] : List String) ∧ i ∈ (["市场价格"] : List String) := by
  simp only [listedPair_66b50374a6d6_61, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_66b50374a6d6_61 "畜禽" "市场价格" = true := by decide
example : listedPair_66b50374a6d6_61 "畜禽产品" "市场价格" = true := by decide
example : listedPair_66b50374a6d6_61 "畜禽" "未列事项" = false := by decide
example : listedPair_66b50374a6d6_61 "未列对象" "市场价格" = false := by decide

end LocalLaw.Supplement
