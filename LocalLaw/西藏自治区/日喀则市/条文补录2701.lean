import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第五条（节选）　执法检查应当依照法定职责、限于法定范围、遵守法定程序、紧扣法律规定、突出法律责任开展，
遵照依据核对
-/
def check_a497df2b440f_5 : Rule := ⟨"执法检查", .source, "依照", "法定职责、限于法定范围、遵守法定程序、紧扣法律规定、突出法律责任", "开展"⟩
theorem rule_a497df2b440f_5 (e : Evidence) :
    review check_a497df2b440f_5 e = .met ↔ fulfilled check_a497df2b440f_5 e :=
  met_iff check_a497df2b440f_5 e
example : tests check_a497df2b440f_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第八条（节选）　市、县（区）人民政府应当根据城乡规划工作需要，将城乡规划的编制和管理经费纳入本级财政预算。
遵照依据核对
-/
def check_0ad143170747_8 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "城乡规划工作需要", "将城乡规划的编制和管理经费纳入本级财政预算"⟩
theorem rule_0ad143170747_8 (e : Evidence) :
    review check_0ad143170747_8 e = .met ↔ fulfilled check_0ad143170747_8 e :=
  met_iff check_0ad143170747_8 e
example : tests check_0ad143170747_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第二十三条（节选）　在主要道路及公共场所设置的雕塑、建筑小品等建筑景观，应当与周围景观相协调，
协调关系核对
-/
def check_1dd3474418d0_23 : Rule := ⟨"在主要道路及公共场所设置的雕塑、建筑小品等建筑景观，", .relation, "与", "周围景观", "相协调"⟩
theorem rule_1dd3474418d0_23 (e : Evidence) :
    review check_1dd3474418d0_23 e = .met ↔ fulfilled check_1dd3474418d0_23 e :=
  met_iff check_1dd3474418d0_23 e
example : tests check_1dd3474418d0_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第三十二条（节选）　废旧物品经营场所应当采取围挡、遮盖等措施，保持场所整洁，
明示途径核对
-/
def check_1dd3474418d0_32 : Rule := ⟨"废旧物品经营场所", .means, "采取", "围挡、遮盖等措施", "保持场所整洁"⟩
theorem rule_1dd3474418d0_32 (e : Evidence) :
    review check_1dd3474418d0_32 e = .met ↔ fulfilled check_1dd3474418d0_32 e :=
  met_iff check_1dd3474418d0_32 e
example : tests check_1dd3474418d0_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十一条（节选）　市、县（区）人民政府及其有关部门应当采取措施，保护雅鲁藏布江流域历史文化名城名镇名村，
明示途径核对
-/
def check_9b3688ca4533_11 : Rule := ⟨"市、县（区）人民政府及其有关部门", .means, "采取", "措施", "保护雅鲁藏布江流域历史文化名城名镇名村"⟩
theorem rule_9b3688ca4533_11 (e : Evidence) :
    review check_9b3688ca4533_11 e = .met ↔ fulfilled check_9b3688ca4533_11 e :=
  met_iff check_9b3688ca4533_11 e
example : tests check_9b3688ca4533_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十五条（节选）　市、雅鲁藏布江流域县（区）、乡（镇）人民政府应当采取有效措施，加强人工林的抚育和管护，
明示途径核对
-/
def check_9b3688ca4533_25 : Rule := ⟨"市、雅鲁藏布江流域县（区）、乡（镇）人民政府", .means, "采取", "有效措施", "加强人工林的抚育和管护"⟩
theorem rule_9b3688ca4533_25 (e : Evidence) :
    review check_9b3688ca4533_25 e = .met ↔ fulfilled check_9b3688ca4533_25 e :=
  met_iff check_9b3688ca4533_25 e
example : tests check_9b3688ca4533_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十七条（节选）　市、雅鲁藏布江流域县（区）人民政府应当采取防护林建设、禁牧封育、工程固沙、沙化土地封禁保护等措施，加强雅鲁藏布江流域重要生态功能区域天然林、湿地、草原保护与修复，
明示途径核对
-/
def check_9b3688ca4533_27 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .means, "采取", "防护林建设、禁牧封育、工程固沙、沙化土地封禁保护等措施", "加强雅鲁藏布江流域重要生态功能区域天然林、湿地、草原保护与修复"⟩
theorem rule_9b3688ca4533_27 (e : Evidence) :
    review check_9b3688ca4533_27 e = .met ↔ fulfilled check_9b3688ca4533_27 e :=
  met_iff check_9b3688ca4533_27 e
example : tests check_9b3688ca4533_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
