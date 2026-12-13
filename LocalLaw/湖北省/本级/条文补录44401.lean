import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第二十条（节选）　农村公路养护应当按照技术规范和操作规程进行，做到路基、边坡稳定，路面、构造物完好，排水畅通，保证公路处于良好的技术状态。
适用对象与法定事项的地方条文列举
-/
-- 限养护遵循的两类依据。第一项取「农村公路养护」这类主体或条件，第二项取「技术规范」这类对应事项。
def listedPair_d1ff492bedb4_20 (scope item : String) : Bool :=
  (["农村公路养护"] : List String).contains scope && (["技术规范", "操作规程"] : List String).contains item
theorem rule_d1ff492bedb4_20 (s i : String) :
    listedPair_d1ff492bedb4_20 s i = true ↔ s ∈ (["农村公路养护"] : List String) ∧ i ∈ (["技术规范", "操作规程"] : List String) := by
  simp only [listedPair_d1ff492bedb4_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d1ff492bedb4_20 "农村公路养护" "技术规范" = true := by decide
example : listedPair_d1ff492bedb4_20 "农村公路养护" "操作规程" = true := by decide
example : listedPair_d1ff492bedb4_20 "农村公路养护" "未列事项" = false := by decide
example : listedPair_d1ff492bedb4_20 "未列对象" "操作规程" = false := by decide

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十条（节选）　建立、完善自然灾害的监测和防控体系，加强应急救援、卫生防疫、转移安置等防灾减灾知识普及、技能培训和设施建设，提高贫困地区防灾减灾能力。
适用对象与法定事项的地方条文列举
-/
-- 核对提高贫困地区防灾减灾能力的工作范围。第一项取「应急救援」这类主体或条件，第二项取「知识普及」这类对应事项。
def listedPair_26c40f5c1c83_30 (scope item : String) : Bool :=
  (["应急救援", "卫生防疫", "转移安置"] : List String).contains scope && (["知识普及", "技能培训", "设施建设"] : List String).contains item
theorem rule_26c40f5c1c83_30 (s i : String) :
    listedPair_26c40f5c1c83_30 s i = true ↔ s ∈ (["应急救援", "卫生防疫", "转移安置"] : List String) ∧ i ∈ (["知识普及", "技能培训", "设施建设"] : List String) := by
  simp only [listedPair_26c40f5c1c83_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_26c40f5c1c83_30 "应急救援" "知识普及" = true := by decide
example : listedPair_26c40f5c1c83_30 "转移安置" "设施建设" = true := by decide
example : listedPair_26c40f5c1c83_30 "应急救援" "未列事项" = false := by decide
example : listedPair_26c40f5c1c83_30 "未列对象" "设施建设" = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十二条（节选）　驻鄂人民解放军和人民武装警察部队应当支持和配合地方开展国防教育。
适用对象与法定事项的地方条文列举
-/
-- 限驻鄂部队对地方开展国防教育的职责。第一项取「驻鄂人民解放军」这类主体或条件，第二项取「支持」这类对应事项。
def listedPair_767fbe7d3fb1_12 (scope item : String) : Bool :=
  (["驻鄂人民解放军", "人民武装警察部队"] : List String).contains scope && (["支持", "配合"] : List String).contains item
theorem rule_767fbe7d3fb1_12 (s i : String) :
    listedPair_767fbe7d3fb1_12 s i = true ↔ s ∈ (["驻鄂人民解放军", "人民武装警察部队"] : List String) ∧ i ∈ (["支持", "配合"] : List String) := by
  simp only [listedPair_767fbe7d3fb1_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_767fbe7d3fb1_12 "驻鄂人民解放军" "支持" = true := by decide
example : listedPair_767fbe7d3fb1_12 "人民武装警察部队" "配合" = true := by decide
example : listedPair_767fbe7d3fb1_12 "驻鄂人民解放军" "未列事项" = false := by decide
example : listedPair_767fbe7d3fb1_12 "未列对象" "配合" = false := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第三十五条（节选）　鼓励和扶持社会化防治组织开展林业有害生物调查监测、灾害鉴定、风险评估、疫情治理及其监理等活动。
适用对象与法定事项的地方条文列举
-/
-- 仅列鼓励和扶持开展的林业有害生物防治服务类别。第一项取「社会化防治组织」这类主体或条件，第二项取「调查监测」这类对应事项。
def listedPair_1b3e925060c1_35 (scope item : String) : Bool :=
  (["社会化防治组织"] : List String).contains scope && (["调查监测", "灾害鉴定", "风险评估", "疫情治理"] : List String).contains item
theorem rule_1b3e925060c1_35 (s i : String) :
    listedPair_1b3e925060c1_35 s i = true ↔ s ∈ (["社会化防治组织"] : List String) ∧ i ∈ (["调查监测", "灾害鉴定", "风险评估", "疫情治理"] : List String) := by
  simp only [listedPair_1b3e925060c1_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1b3e925060c1_35 "社会化防治组织" "调查监测" = true := by decide
example : listedPair_1b3e925060c1_35 "社会化防治组织" "疫情治理" = true := by decide
example : listedPair_1b3e925060c1_35 "社会化防治组织" "未列事项" = false := by decide
example : listedPair_1b3e925060c1_35 "未列对象" "疫情治理" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第三十条（节选）　民兵、预备役部队军事训练经费，以上级下达的年度训练任务及人均开支标准为基数计算。
适用对象与法定事项的地方条文列举
-/
-- 仅核对军事训练经费计算采用的两项基数，不推定支出金额。第一项取「民兵」这类主体或条件，第二项取「年度训练任务」这类对应事项。
def listedPair_0a42eeb04ecb_30 (scope item : String) : Bool :=
  (["民兵", "预备役部队"] : List String).contains scope && (["年度训练任务", "人均开支标准"] : List String).contains item
theorem rule_0a42eeb04ecb_30 (s i : String) :
    listedPair_0a42eeb04ecb_30 s i = true ↔ s ∈ (["民兵", "预备役部队"] : List String) ∧ i ∈ (["年度训练任务", "人均开支标准"] : List String) := by
  simp only [listedPair_0a42eeb04ecb_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a42eeb04ecb_30 "民兵" "年度训练任务" = true := by decide
example : listedPair_0a42eeb04ecb_30 "预备役部队" "人均开支标准" = true := by decide
example : listedPair_0a42eeb04ecb_30 "民兵" "未列事项" = false := by decide
example : listedPair_0a42eeb04ecb_30 "未列对象" "人均开支标准" = false := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十三条（节选）　流动人口在传染病防治、儿童规划免疫、妇幼保健、计划生育等方面，享受与居住地户籍人口同等的免费服务和优惠政策。
适用对象与法定事项的地方条文列举
-/
-- 流动人口与居住地户籍人口享受同等待遇的领域和项目。第一项取「传染病防治」这类主体或条件，第二项取「免费服务」这类对应事项。
def listedPair_176346ce7c47_13 (scope item : String) : Bool :=
  (["传染病防治", "儿童规划免疫", "妇幼保健", "计划生育"] : List String).contains scope && (["免费服务", "优惠政策"] : List String).contains item
theorem rule_176346ce7c47_13 (s i : String) :
    listedPair_176346ce7c47_13 s i = true ↔ s ∈ (["传染病防治", "儿童规划免疫", "妇幼保健", "计划生育"] : List String) ∧ i ∈ (["免费服务", "优惠政策"] : List String) := by
  simp only [listedPair_176346ce7c47_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_176346ce7c47_13 "传染病防治" "免费服务" = true := by decide
example : listedPair_176346ce7c47_13 "计划生育" "优惠政策" = true := by decide
example : listedPair_176346ce7c47_13 "传染病防治" "未列事项" = false := by decide
example : listedPair_176346ce7c47_13 "未列对象" "优惠政策" = false := by decide

end LocalLaw.Supplement
