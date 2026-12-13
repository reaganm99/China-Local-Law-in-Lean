import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十一条（节选）　个体工商户、私营企业从业人员在评先进、劳动模范以及参与国家政治生活等方面享有与国有企业、集体企业职工同等的权利。
地方职责、权利范围及政策适用事项
-/
-- 原文两类主体在明列事项享有与国有企业和集体企业职工同等的权利。第一项取「个体工商户」这类主体或条件，第二项取「评先进」这类对应事项。
def listedPair_68b5880eb965_21 (scope item : String) : Bool :=
  (["个体工商户", "私营企业从业人员"] : List String).contains scope && (["评先进", "劳动模范", "参与国家政治生活"] : List String).contains item
theorem rule_68b5880eb965_21 (s i : String) :
    listedPair_68b5880eb965_21 s i = true ↔ s ∈ (["个体工商户", "私营企业从业人员"] : List String) ∧ i ∈ (["评先进", "劳动模范", "参与国家政治生活"] : List String) := by
  simp only [listedPair_68b5880eb965_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_68b5880eb965_21 "个体工商户" "评先进" = true := by decide
example : listedPair_68b5880eb965_21 "私营企业从业人员" "参与国家政治生活" = true := by decide
example : listedPair_68b5880eb965_21 "个体工商户" "未列事项" = false := by decide
example : listedPair_68b5880eb965_21 "未列对象" "参与国家政治生活" = false := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四十九条（节选）　学生人身伤害事故损害赔偿的范围和标准,适用有关法律和国家、本省相关的规定。
地方职责、权利范围及政策适用事项
-/
-- 限学生人身伤害事故损害赔偿的依据，国家与本省指相应规定。第一项取「范围」这类主体或条件，第二项取「有关法律」这类对应事项。
def listedPair_16bc05201aec_49 (scope item : String) : Bool :=
  (["范围", "标准"] : List String).contains scope && (["有关法律", "国家", "本省"] : List String).contains item
theorem rule_16bc05201aec_49 (s i : String) :
    listedPair_16bc05201aec_49 s i = true ↔ s ∈ (["范围", "标准"] : List String) ∧ i ∈ (["有关法律", "国家", "本省"] : List String) := by
  simp only [listedPair_16bc05201aec_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_16bc05201aec_49 "范围" "有关法律" = true := by decide
example : listedPair_16bc05201aec_49 "标准" "本省" = true := by decide
example : listedPair_16bc05201aec_49 "范围" "未列事项" = false := by decide
example : listedPair_16bc05201aec_49 "未列对象" "本省" = false := by decide

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第三条（节选）　煤炭资源属于国家所有。
地方职责、权利范围及政策适用事项
-/
-- 煤炭资源权属类别不受土地权属影响。第一项取「煤炭资源」这类主体或条件，第二项取「国家所有」这类对应事项。
def listedPair_837e4969f6ce_3 (scope item : String) : Bool :=
  (["煤炭资源"] : List String).contains scope && (["国家所有"] : List String).contains item
theorem rule_837e4969f6ce_3 (s i : String) :
    listedPair_837e4969f6ce_3 s i = true ↔ s ∈ (["煤炭资源"] : List String) ∧ i ∈ (["国家所有"] : List String) := by
  simp only [listedPair_837e4969f6ce_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_837e4969f6ce_3 "煤炭资源" "国家所有" = true := by decide
example : listedPair_837e4969f6ce_3 "煤炭资源" "国家所有" = true := by decide
example : listedPair_837e4969f6ce_3 "煤炭资源" "未列事项" = false := by decide
example : listedPair_837e4969f6ce_3 "未列对象" "国家所有" = false := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第七条（节选）　矿山企业在签订矿山工程承包合同时，必须把双方应当承担的安全责任和应当采取的安全措施以及应当达到的安全指标等内容列入合同。
地方职责、权利范围及政策适用事项
-/
-- 核对双方签约必须列明的项目。第一项取「矿山工程承包合同」这类主体或条件，第二项取「安全责任」这类对应事项。
def listedPair_ff68e9000a86_7 (scope item : String) : Bool :=
  (["矿山工程承包合同"] : List String).contains scope && (["安全责任", "安全措施", "安全指标"] : List String).contains item
theorem rule_ff68e9000a86_7 (s i : String) :
    listedPair_ff68e9000a86_7 s i = true ↔ s ∈ (["矿山工程承包合同"] : List String) ∧ i ∈ (["安全责任", "安全措施", "安全指标"] : List String) := by
  simp only [listedPair_ff68e9000a86_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff68e9000a86_7 "矿山工程承包合同" "安全责任" = true := by decide
example : listedPair_ff68e9000a86_7 "矿山工程承包合同" "安全指标" = true := by decide
example : listedPair_ff68e9000a86_7 "矿山工程承包合同" "未列事项" = false := by decide
example : listedPair_ff68e9000a86_7 "未列对象" "安全指标" = false := by decide

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十九条（节选）　民办学校教职工在教师资格认定、职称评定、业务培训、教龄和工龄计算、表彰奖励、科研项目和课题申报、社会活动等方面，享有与公办学校教职工同等的权利。
地方职责、权利范围及政策适用事项
-/
-- 核对与公办学校教职工权利相同的事项。第一项取「民办学校教职工」这类主体或条件，第二项取「教师资格认定」这类对应事项。
def listedPair_f367c1328ca0_39 (scope item : String) : Bool :=
  (["民办学校教职工"] : List String).contains scope && (["教师资格认定", "职称评定", "业务培训", "教龄和工龄计算", "表彰奖励", "科研项目和课题申报", "社会活动"] : List String).contains item
theorem rule_f367c1328ca0_39 (s i : String) :
    listedPair_f367c1328ca0_39 s i = true ↔ s ∈ (["民办学校教职工"] : List String) ∧ i ∈ (["教师资格认定", "职称评定", "业务培训", "教龄和工龄计算", "表彰奖励", "科研项目和课题申报", "社会活动"] : List String) := by
  simp only [listedPair_f367c1328ca0_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f367c1328ca0_39 "民办学校教职工" "教师资格认定" = true := by decide
example : listedPair_f367c1328ca0_39 "民办学校教职工" "社会活动" = true := by decide
example : listedPair_f367c1328ca0_39 "民办学校教职工" "未列事项" = false := by decide
example : listedPair_f367c1328ca0_39 "未列对象" "社会活动" = false := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十九条（节选）　处理因计量器具准确度和计量数据引起的纠纷，以国家计量基准器具或者社会公用计量标准器具检定的数据为准。
地方职责、权利范围及政策适用事项
-/
-- 限由两类事项引起纠纷时所采检定数据的来源。第一项取「计量器具准确度」这类主体或条件，第二项取「国家计量基准器具」这类对应事项。
def listedPair_43fb2cfbb66b_19 (scope item : String) : Bool :=
  (["计量器具准确度", "计量数据"] : List String).contains scope && (["国家计量基准器具", "社会公用计量标准器具"] : List String).contains item
theorem rule_43fb2cfbb66b_19 (s i : String) :
    listedPair_43fb2cfbb66b_19 s i = true ↔ s ∈ (["计量器具准确度", "计量数据"] : List String) ∧ i ∈ (["国家计量基准器具", "社会公用计量标准器具"] : List String) := by
  simp only [listedPair_43fb2cfbb66b_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_43fb2cfbb66b_19 "计量器具准确度" "国家计量基准器具" = true := by decide
example : listedPair_43fb2cfbb66b_19 "计量数据" "社会公用计量标准器具" = true := by decide
example : listedPair_43fb2cfbb66b_19 "计量器具准确度" "未列事项" = false := by decide
example : listedPair_43fb2cfbb66b_19 "未列对象" "社会公用计量标准器具" = false := by decide

end LocalLaw.Supplement
