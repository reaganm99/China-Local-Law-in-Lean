import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十七条（节选）　自治区人民代表大会及其常务委员会通过的关于代表议案审议结果的报告或者决定、决议，需要有关机关、组织具体实施的，实施机关应当在审议结果的报告或者决议、决定通过之日起三个月内，向自治区人民代表大会常务委员会提出实施情况的报告；遇有特殊情况，提出报告的期限至迟不超过六个月。
计量要求的包含式上限
-/
def check_e269e9779c04_27 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会通过的关于代表议案审议结果的报告或者决定、决议，需要有关机关、组织具体实施的，实施机关应当在审议结果的报告或者决议、决定通过之日起三个月内，向自治区人民代表大会常务委员会提出实施情况的报告；遇有特殊情况，提出报告的期限至迟不超过六个月。", "个月", .upper, 6, 1⟩
theorem rule_e269e9779c04_27 (e : Reading) :
    check check_e269e9779c04_27 e = some true ↔ fits check_e269e9779c04_27 e ∧ e.part * 1 ≤ 6 * e.total :=
  upper_iff check_e269e9779c04_27 e rfl
example : tests check_e269e9779c04_27 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十九条（节选）　工资集体协商期限为六十日，自协商一方收到协商要求之日起至工资集体合同草案提交企业职工代表大会或者职工大会审议之日止；经双方协商同意可以延长协商期限，但延长时间最长不超过三十日。
计量要求的包含式上限
-/
def check_666f3d3ea3ae_29 : Rule :=
  ⟨"工资集体协商期限为六十日，自协商一方收到协商要求之日起至工资集体合同草案提交企业职工代表大会或者职工大会审议之日止；经双方协商同意可以延长协商期限，但延长时间最长不超过三十日。", "日", .upper, 30, 1⟩
theorem rule_666f3d3ea3ae_29 (e : Reading) :
    check check_666f3d3ea3ae_29 e = some true ↔ fits check_666f3d3ea3ae_29 e ∧ e.part * 1 ≤ 30 * e.total :=
  upper_iff check_666f3d3ea3ae_29 e rfl
example : tests check_666f3d3ea3ae_29 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十二条（节选）　选区的大小，按照每一选区选一名至三名代表划分，不得超过三名。
计量要求的包含式上限
-/
def check_d618a471594d_22 : Rule :=
  ⟨"选区的大小，按照每一选区选一名至三名代表划分，不得超过三名。", "名", .upper, 3, 1⟩
theorem rule_d618a471594d_22 (e : Reading) :
    check check_d618a471594d_22 e = some true ↔ fits check_d618a471594d_22 e ∧ e.part * 1 ≤ 3 * e.total :=
  upper_iff check_d618a471594d_22 e rfl
example : tests check_d618a471594d_22 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十一条（节选）　属于高速公路的，公路建筑控制区的范围从公路用地外缘起向外的距离标准不少于30米。
计量要求的包含式下限
-/
def check_88f858509487_11 : Rule :=
  ⟨"属于高速公路的，公路建筑控制区的范围从公路用地外缘起向外的距离标准不少于30米。", "米", .lower, 30, 1⟩
theorem rule_88f858509487_11 (e : Reading) :
    check check_88f858509487_11 e = some true ↔ fits check_88f858509487_11 e ∧ 30 * e.total ≤ e.part * 1 :=
  lower_iff check_88f858509487_11 e rfl
example : tests check_88f858509487_11 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十条（节选）　建设单位应当在取得建设用地规划许可证后1年内取得国土资源主管部门批准用地文件；期满需要延续的，应当在期限届满30日前向城乡规划主管部门提出申请，经批准可以延续1次，期限不得超过1年。
计量要求的包含式上限
-/
def check_eb01f3285929_30 : Rule :=
  ⟨"建设单位应当在取得建设用地规划许可证后1年内取得国土资源主管部门批准用地文件；期满需要延续的，应当在期限届满30日前向城乡规划主管部门提出申请，经批准可以延续1次，期限不得超过1年。", "年", .upper, 1, 1⟩
theorem rule_eb01f3285929_30 (e : Reading) :
    check check_eb01f3285929_30 e = some true ↔ fits check_eb01f3285929_30 e ∧ e.part * 1 ≤ 1 * e.total :=
  upper_iff check_eb01f3285929_30 e rfl
example : tests check_eb01f3285929_30 =
    [some true, some true, some false, none, none, none, none, some true, some false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十三条（节选）　建设单位或者个人应当在取得建设工程规划许可证后1年内取得建筑工程施工许可证；期满需要延续的，应当在期限届满30日前向城乡规划主管部门或者自治区人民政府确定的镇人民政府提出申请，经批准可以延续1次，期限不得超过1年。
计量要求的包含式上限
-/
def check_eb01f3285929_33 : Rule :=
  ⟨"建设单位或者个人应当在取得建设工程规划许可证后1年内取得建筑工程施工许可证；期满需要延续的，应当在期限届满30日前向城乡规划主管部门或者自治区人民政府确定的镇人民政府提出申请，经批准可以延续1次，期限不得超过1年。", "年", .upper, 1, 1⟩
theorem rule_eb01f3285929_33 (e : Reading) :
    check check_eb01f3285929_33 e = some true ↔ fits check_eb01f3285929_33 e ∧ e.part * 1 ≤ 1 * e.total :=
  upper_iff check_eb01f3285929_33 e rfl
example : tests check_eb01f3285929_33 =
    [some true, some true, some false, none, none, none, none, some true, some false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十二条（节选）　经营者对已经加工、修理的部位应当予以包修，包修期限不得少于三十日，包修期限自商品加工、修复完成交付消费者之日起计算。
计量要求的包含式下限
-/
def check_806d2f66e240_42 : Rule :=
  ⟨"经营者对已经加工、修理的部位应当予以包修，包修期限不得少于三十日，包修期限自商品加工、修复完成交付消费者之日起计算。", "日", .lower, 30, 1⟩
theorem rule_806d2f66e240_42 (e : Reading) :
    check check_806d2f66e240_42 e = some true ↔ fits check_806d2f66e240_42 e ∧ 30 * e.total ≤ e.part * 1 :=
  lower_iff check_806d2f66e240_42 e rfl
example : tests check_806d2f66e240_42 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十七条（节选）　失信信息披露期限最长不得超过五年，自失信行为认定之日起计算，失信行为处于持续状态的，自失信行为终止之日起计算。
计量要求的包含式上限
-/
def check_c7b050c547da_27 : Rule :=
  ⟨"失信信息披露期限最长不得超过五年，自失信行为认定之日起计算，失信行为处于持续状态的，自失信行为终止之日起计算。", "年", .upper, 5, 1⟩
theorem rule_c7b050c547da_27 (e : Reading) :
    check check_c7b050c547da_27 e = some true ↔ fits check_c7b050c547da_27 e ∧ e.part * 1 ≤ 5 * e.total :=
  upper_iff check_c7b050c547da_27 e rfl
example : tests check_c7b050c547da_27 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
