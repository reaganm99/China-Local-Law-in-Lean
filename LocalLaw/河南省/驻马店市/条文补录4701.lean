import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十七条（节选）　市、县（区）人民政府应当建立统一的综合政务服务大厅，实行综合窗口受理、限时办结、首问负责、一次性告知、容缺受理等制度，实现一窗通办、一次办妥。
层级履行核对
-/
def check_d031c4f9c2b2_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立统一的综合政务服务大厅，实行综合窗口受理、限时办结、首问负责、一次性告知、容缺受理等制度，实现一窗通办、一次办妥"⟩
theorem rule_d031c4f9c2b2_17 (e : Evidence) :
    review check_d031c4f9c2b2_17 e = .differentLevel ↔
    (e check_d031c4f9c2b2_17).area = .yes ∧ ∃ k, (e check_d031c4f9c2b2_17).category = some k ∧
      k ∉ check_d031c4f9c2b2_17.named := other_level_iff check_d031c4f9c2b2_17 e
example : tests check_d031c4f9c2b2_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十一条（节选）　市、县（区）人民政府及有关部门应当为市场主体设立、变更、注销等提供便利，精简审批材料，减少环节，压缩办理时间，实行零收费。
层级履行核对
-/
def check_d031c4f9c2b2_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "为市场主体设立、变更、注销等提供便利，精简审批材料，减少环节，压缩办理时间，实行零收费"⟩
theorem rule_d031c4f9c2b2_21 (e : Evidence) :
    review check_d031c4f9c2b2_21 e = .differentLevel ↔
    (e check_d031c4f9c2b2_21).area = .yes ∧ ∃ k, (e check_d031c4f9c2b2_21).category = some k ∧
      k ∉ check_d031c4f9c2b2_21.named := other_level_iff check_d031c4f9c2b2_21 e
example : tests check_d031c4f9c2b2_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十二条（节选）　市、县（区）人民政府有关部门应当对工程建设项目统一审批流程，精简审批环节，推行并联审批、区域评估、多图联审、联合竣工验收、告知承诺制等方式；
层级履行核对
-/
def check_d031c4f9c2b2_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .duty, "对工程建设项目统一审批流程，精简审批环节，推行并联审批、区域评估、多图联审、联合竣工验收、告知承诺制等方式"⟩
theorem rule_d031c4f9c2b2_22 (e : Evidence) :
    review check_d031c4f9c2b2_22 e = .differentLevel ↔
    (e check_d031c4f9c2b2_22).area = .yes ∧ ∃ k, (e check_d031c4f9c2b2_22).category = some k ∧
      k ∉ check_d031c4f9c2b2_22.named := other_level_iff check_d031c4f9c2b2_22 e
example : tests check_d031c4f9c2b2_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十三条（节选）　市、县（区）人民政府应当全面提升公共资源交易电子化服务能力，推进不见面开标、远程异地评标，降低企业交易成本。
层级履行核对
-/
def check_d031c4f9c2b2_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "全面提升公共资源交易电子化服务能力，推进不见面开标、远程异地评标，降低企业交易成本"⟩
theorem rule_d031c4f9c2b2_23 (e : Evidence) :
    review check_d031c4f9c2b2_23 e = .differentLevel ↔
    (e check_d031c4f9c2b2_23).area = .yes ∧ ∃ k, (e check_d031c4f9c2b2_23).category = some k ∧
      k ∉ check_d031c4f9c2b2_23.named := other_level_iff check_d031c4f9c2b2_23 e
example : tests check_d031c4f9c2b2_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第十一条（节选）　县、区人民政府应当根据农村特点和村（居）民生活习惯，逐步推进生活垃圾分类处理，实现资源化利用。
层级履行核对
-/
def check_31768060d934_11 : Rule :=
  ⟨"县、区人民政府", [.county, .district], none, false, .duty, "根据农村特点和村（居）民生活习惯，逐步推进生活垃圾分类处理，实现资源化利用"⟩
theorem rule_31768060d934_11 (e : Evidence) :
    review check_31768060d934_11 e = .differentLevel ↔
    (e check_31768060d934_11).area = .yes ∧ ∃ k, (e check_31768060d934_11).category = some k ∧
      k ∉ check_31768060d934_11.named := other_level_iff check_31768060d934_11 e
example : tests check_31768060d934_11 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第十二条（节选）　市、县（区）人民政府应当加强煤炭市场的监督管理，支持电代煤、气代煤、清洁能源等项目建设，并制定奖励或者补贴政策。
层级履行核对
-/
def check_814908832c88_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强煤炭市场的监督管理，支持电代煤、气代煤、清洁能源等项目建设，并制定奖励或者补贴政策"⟩
theorem rule_814908832c88_12 (e : Evidence) :
    review check_814908832c88_12 e = .differentLevel ↔
    (e check_814908832c88_12).area = .yes ∧ ∃ k, (e check_814908832c88_12).category = some k ∧
      k ∉ check_814908832c88_12.named := other_level_iff check_814908832c88_12 e
example : tests check_814908832c88_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二十条（节选）　市、县（区）人民政府应当规划建设车辆冲洗场所，对穿越城区国道、省道的运输车辆进行免费清洗。
层级履行核对
-/
def check_814908832c88_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "规划建设车辆冲洗场所，对穿越城区国道、省道的运输车辆进行免费清洗"⟩
theorem rule_814908832c88_20 (e : Evidence) :
    review check_814908832c88_20 e = .differentLevel ↔
    (e check_814908832c88_20).area = .yes ∧ ∃ k, (e check_814908832c88_20).category = some k ∧
      k ∉ check_814908832c88_20.named := other_level_iff check_814908832c88_20 e
example : tests check_814908832c88_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第三十条（节选）　市、县（区）人民政府应当合理规划建设城市排水设施，加快旧城区排水设施的升级改造，利用天然洼地、池塘、湖泊、河道等建设雨水调蓄设施和城市水系，形成科学的排水管网系统。
层级履行核对
-/
def check_6bfc63f50cca_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "合理规划建设城市排水设施，加快旧城区排水设施的升级改造，利用天然洼地、池塘、湖泊、河道等建设雨水调蓄设施和城市水系，形成科学的排水管网系统"⟩
theorem rule_6bfc63f50cca_30 (e : Evidence) :
    review check_6bfc63f50cca_30 e = .differentLevel ↔
    (e check_6bfc63f50cca_30).area = .yes ∧ ∃ k, (e check_6bfc63f50cca_30).category = some k ∧
      k ∉ check_6bfc63f50cca_30.named := other_level_iff check_6bfc63f50cca_30 e
example : tests check_6bfc63f50cca_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
