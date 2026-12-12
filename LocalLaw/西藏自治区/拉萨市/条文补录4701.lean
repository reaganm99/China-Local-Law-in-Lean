import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十条（节选）　市、县（区）人民政府有关部门应当采取缩短时限、优化流程、缩减材料、降低办理成本等措施简化市场主体登记手续。
层级履行核对
-/
def check_d487ee24f5d7_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .duty, "采取缩短时限、优化流程、缩减材料、降低办理成本等措施简化市场主体登记手续"⟩
theorem rule_d487ee24f5d7_10 (e : Evidence) :
    review check_d487ee24f5d7_10 e = .differentLevel ↔
    (e check_d487ee24f5d7_10).area = .yes ∧ ∃ k, (e check_d487ee24f5d7_10).category = some k ∧
      k ∉ check_d487ee24f5d7_10.named := other_level_iff check_d487ee24f5d7_10 e
example : tests check_d487ee24f5d7_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十二条（节选）　市、县（区）人民政府可以依据国土空间详细规划，综合产业政策、产业发展趋势、企业用地需求等，依法采用长期租赁、先租后让、弹性年期出让等方式供应产业用地并合理确定土地使用年限，简化用地审批流程，优化土地供应方式，保障有效投资用地需求，依法向市场主体出让土地使用权，确保出让的土地权属清晰和无纠纷。
层级权限核对
-/
def check_d487ee24f5d7_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "依据国土空间详细规划，综合产业政策、产业发展趋势、企业用地需求等，依法采用长期租赁、先租后让、弹性年期出让等方式供应产业用地并合理确定土地使用年限，简化用地审批流程，优化土地供应方式，保障有效投资用地需求，依法向市场主体出让土地使用权，确保出让的土地权属清晰和无纠纷"⟩
theorem rule_d487ee24f5d7_22 (e : Evidence) :
    review check_d487ee24f5d7_22 e = .differentLevel ↔
    (e check_d487ee24f5d7_22).area = .yes ∧ ∃ k, (e check_d487ee24f5d7_22).category = some k ∧
      k ∉ check_d487ee24f5d7_22.named := other_level_iff check_d487ee24f5d7_22 e
example : tests check_d487ee24f5d7_22 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十四条（节选）　市、县（区）人民政府及其有关部门应当落实行政执法自由裁量基准制度，根据违法行为的事实、性质、情节以及社会危害程度、危害后果消除情况、违法行为人的主观过错等，完善行政执法自由裁量基准并予以公布。
层级履行核对
-/
def check_d487ee24f5d7_34 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "落实行政执法自由裁量基准制度，根据违法行为的事实、性质、情节以及社会危害程度、危害后果消除情况、违法行为人的主观过错等，完善行政执法自由裁量基准并予以公布"⟩
theorem rule_d487ee24f5d7_34 (e : Evidence) :
    review check_d487ee24f5d7_34 e = .differentLevel ↔
    (e check_d487ee24f5d7_34).area = .yes ∧ ∃ k, (e check_d487ee24f5d7_34).category = some k ∧
      k ∉ check_d487ee24f5d7_34.named := other_level_iff check_d487ee24f5d7_34 e
example : tests check_d487ee24f5d7_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十七条（节选）　市、县（区）人民政府及其有关部门应当依托12345政务服务便民热线、门户网站、政务服务平台等，受理社会各界对损害营商环境行为的投诉举报，建立投诉举报事项核查机制，在规定时限内依法处理投诉举报事项，并将办理结果及时反馈给投诉人、举报人。
层级履行核对
-/
def check_d487ee24f5d7_37 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "依托12345政务服务便民热线、门户网站、政务服务平台等，受理社会各界对损害营商环境行为的投诉举报，建立投诉举报事项核查机制，在规定时限内依法处理投诉举报事项，并将办理结果及时反馈给投诉人、举报人"⟩
theorem rule_d487ee24f5d7_37 (e : Evidence) :
    review check_d487ee24f5d7_37 e = .differentLevel ↔
    (e check_d487ee24f5d7_37).area = .yes ∧ ∃ k, (e check_d487ee24f5d7_37).category = some k ∧
      k ∉ check_d487ee24f5d7_37.named := other_level_iff check_d487ee24f5d7_37 e
example : tests check_d487ee24f5d7_37 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十八条（节选）　市、县（区）人民政府应当按照标准在旅游景区（点）、客运站点等游客集中场所和旅游公路沿线统筹建设旅游厕所，提升管理服务水平。
层级履行核对
-/
def check_f15b0f499e32_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照标准在旅游景区（点）、客运站点等游客集中场所和旅游公路沿线统筹建设旅游厕所，提升管理服务水平"⟩
theorem rule_f15b0f499e32_18 (e : Evidence) :
    review check_f15b0f499e32_18 e = .differentLevel ↔
    (e check_f15b0f499e32_18).area = .yes ∧ ∃ k, (e check_f15b0f499e32_18).category = some k ∧
      k ∉ check_f15b0f499e32_18.named := other_level_iff check_f15b0f499e32_18 e
example : tests check_f15b0f499e32_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第五条（节选）　市、县（区）人民政府应当组织开展禁止生产、运输、仓储、销售和使用超薄塑料购物袋，有偿使用非超薄塑料购物袋的宣传教育活动。
层级履行核对
-/
def check_2d1ca9f2a705_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "组织开展禁止生产、运输、仓储、销售和使用超薄塑料购物袋，有偿使用非超薄塑料购物袋的宣传教育活动"⟩
theorem rule_2d1ca9f2a705_5 (e : Evidence) :
    review check_2d1ca9f2a705_5 e = .differentLevel ↔
    (e check_2d1ca9f2a705_5).area = .yes ∧ ∃ k, (e check_2d1ca9f2a705_5).category = some k ∧
      k ∉ check_2d1ca9f2a705_5.named := other_level_iff check_2d1ca9f2a705_5 e
example : tests check_2d1ca9f2a705_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第七条（节选）　市、县（区）人民政府应当加强建筑垃圾源头减量、综合利用、分类处理等方面的宣传教育和科学普及，增强公众建筑垃圾分类、回收利用、保护高原生态环境的意识。
层级履行核对
-/
def check_d62f32ccbf35_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强建筑垃圾源头减量、综合利用、分类处理等方面的宣传教育和科学普及，增强公众建筑垃圾分类、回收利用、保护高原生态环境的意识"⟩
theorem rule_d62f32ccbf35_7 (e : Evidence) :
    review check_d62f32ccbf35_7 e = .differentLevel ↔
    (e check_d62f32ccbf35_7).area = .yes ∧ ∃ k, (e check_d62f32ccbf35_7).category = some k ∧
      k ∉ check_d62f32ccbf35_7.named := other_level_iff check_d62f32ccbf35_7 e
example : tests check_d62f32ccbf35_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十四条（节选）　市、县（区）人民政府应当推广普及国家通用语言文字，全面加强国家通用语言文字教育，科学保护各民族语言文字。
层级履行核对
-/
def check_aab9b8466081_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "推广普及国家通用语言文字，全面加强国家通用语言文字教育，科学保护各民族语言文字"⟩
theorem rule_aab9b8466081_14 (e : Evidence) :
    review check_aab9b8466081_14 e = .differentLevel ↔
    (e check_aab9b8466081_14).area = .yes ∧ ∃ k, (e check_aab9b8466081_14).category = some k ∧
      k ∉ check_aab9b8466081_14.named := other_level_iff check_aab9b8466081_14 e
example : tests check_aab9b8466081_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十七条（节选）　市、县（区）人民政府应当贯彻落实总体国家安全观，加强平安拉萨建设，深入开展反分裂反渗透斗争，有效预防、依法处理涉及民族因素的矛盾和纠纷，坚决防范民族领域重大风险隐患。
层级履行核对
-/
def check_aab9b8466081_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "贯彻落实总体国家安全观，加强平安拉萨建设，深入开展反分裂反渗透斗争，有效预防、依法处理涉及民族因素的矛盾和纠纷，坚决防范民族领域重大风险隐患"⟩
theorem rule_aab9b8466081_17 (e : Evidence) :
    review check_aab9b8466081_17 e = .differentLevel ↔
    (e check_aab9b8466081_17).area = .yes ∧ ∃ k, (e check_aab9b8466081_17).category = some k ∧
      k ∉ check_aab9b8466081_17.named := other_level_iff check_aab9b8466081_17 e
example : tests check_aab9b8466081_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十八条（节选）　市、县（区）人民政府应当贯彻党的宗教工作基本方针，坚持我国宗教中国化方向，做好宗教界人士和信教群众的民族团结进步教育工作，引导不同宗教之间、同一宗教内部以及各民族信教群众与不信教群众之间相互尊重、和睦相处、团结友善。
层级履行核对
-/
def check_aab9b8466081_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "贯彻党的宗教工作基本方针，坚持我国宗教中国化方向，做好宗教界人士和信教群众的民族团结进步教育工作，引导不同宗教之间、同一宗教内部以及各民族信教群众与不信教群众之间相互尊重、和睦相处、团结友善"⟩
theorem rule_aab9b8466081_18 (e : Evidence) :
    review check_aab9b8466081_18 e = .differentLevel ↔
    (e check_aab9b8466081_18).area = .yes ∧ ∃ k, (e check_aab9b8466081_18).category = some k ∧
      k ∉ check_aab9b8466081_18.named := other_level_iff check_aab9b8466081_18 e
example : tests check_aab9b8466081_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第二十三条（节选）　市、县（区）人民政府应当做好拥军优属、拥政爱民工作，积极服务固边兴边富边强边事业，引导各民族群众争做神圣国土守护者、幸福家园建设者。
层级履行核对
-/
def check_aab9b8466081_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "做好拥军优属、拥政爱民工作，积极服务固边兴边富边强边事业，引导各民族群众争做神圣国土守护者、幸福家园建设者"⟩
theorem rule_aab9b8466081_23 (e : Evidence) :
    review check_aab9b8466081_23 e = .differentLevel ↔
    (e check_aab9b8466081_23).area = .yes ∧ ∃ k, (e check_aab9b8466081_23).category = some k ∧
      k ∉ check_aab9b8466081_23.named := other_level_iff check_aab9b8466081_23 e
example : tests check_aab9b8466081_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第十七条（节选）　市、县（区）人民政府应当将农村环境卫生优化提升纳入全面实施乡村振兴战略，推进村庄清洁、改水改厕等工作，改善村容风貌，建设宜居宜业和美乡村。
层级履行核对
-/
def check_89b5bd1e1f8d_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将农村环境卫生优化提升纳入全面实施乡村振兴战略，推进村庄清洁、改水改厕等工作，改善村容风貌，建设宜居宜业和美乡村"⟩
theorem rule_89b5bd1e1f8d_17 (e : Evidence) :
    review check_89b5bd1e1f8d_17 e = .differentLevel ↔
    (e check_89b5bd1e1f8d_17).area = .yes ∧ ∃ k, (e check_89b5bd1e1f8d_17).category = some k ∧
      k ∉ check_89b5bd1e1f8d_17.named := other_level_iff check_89b5bd1e1f8d_17 e
example : tests check_89b5bd1e1f8d_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
