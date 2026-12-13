import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第十条（节选）　各级人民政府落实国家粮食安全战略，坚持藏粮于地、藏粮于技，加强粮食生产考核，稳步提升粮食综合生产能力，完善高原特色粮食加工、流通、储备体系。
工作措施与目标分列核对
-/
def check_6de1e1ec983d_10 : Rule :=
  ⟨"各级人民政府", ["落实"], "国家粮食安全战略，坚持藏粮于地、藏粮于技，加强粮食生产考核，稳步提升粮食综合生产能力，完善高原特色粮食加工、流通、储备体系"⟩
theorem rule_6de1e1ec983d_10 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_10 e).1 = .recorded ↔
      check_6de1e1ec983d_10.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_10.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_10.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_10.verbs, e.measure v check_6de1e1ec983d_10.subject = .yes) ∧
    review check_6de1e1ec983d_10 {e with outcome := f} = ((review check_6de1e1ec983d_10 e).1, f check_6de1e1ec983d_10.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_10 e, outcome_independent check_6de1e1ec983d_10 e f⟩
example : tests check_6de1e1ec983d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第十四条（节选）　各级人民政府建立健全耕地质量提升长效机制，推进农牧区土地整理和农用地分类管理，加强农田基础设施建设，推广高效节水灌溉等技术，建设保护高标准农田。
工作措施与目标分列核对
-/
def check_6de1e1ec983d_14 : Rule :=
  ⟨"各级人民政府", ["建立"], "健全耕地质量提升长效机制，推进农牧区土地整理和农用地分类管理，加强农田基础设施建设，推广高效节水灌溉等技术，建设保护高标准农田"⟩
theorem rule_6de1e1ec983d_14 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_14 e).1 = .recorded ↔
      check_6de1e1ec983d_14.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_14.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_14.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_14.verbs, e.measure v check_6de1e1ec983d_14.subject = .yes) ∧
    review check_6de1e1ec983d_14 {e with outcome := f} = ((review check_6de1e1ec983d_14 e).1, f check_6de1e1ec983d_14.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_14 e, outcome_independent check_6de1e1ec983d_14 e f⟩
example : tests check_6de1e1ec983d_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二十六条（节选）　各级人民政府健全完善乡村公共文化体育服务设施和运行机制，推动乡村公共文化、体育服务标准化均等化建设。
工作措施与目标分列核对
-/
def check_6de1e1ec983d_26 : Rule :=
  ⟨"各级人民政府", ["健全"], "完善乡村公共文化体育服务设施和运行机制，推动乡村公共文化、体育服务标准化均等化建设"⟩
theorem rule_6de1e1ec983d_26 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_26 e).1 = .recorded ↔
      check_6de1e1ec983d_26.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_26.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_26.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_26.verbs, e.measure v check_6de1e1ec983d_26.subject = .yes) ∧
    review check_6de1e1ec983d_26 {e with outcome := f} = ((review check_6de1e1ec983d_26 e).1, f check_6de1e1ec983d_26.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_26 e, outcome_independent check_6de1e1ec983d_26 e f⟩
example : tests check_6de1e1ec983d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二十七条（节选）　鼓励和支持非物质文化遗产传承人、其他文化遗产持有人开展保护、传承、创作活动，推动优秀传统文化创造性转化、创新性发展，反映时代精神。
两项措施逐项核对
-/
def check_6de1e1ec983d_27 : Rule :=
  ⟨"", ["鼓励", "支持"], "非物质文化遗产传承人、其他文化遗产持有人开展保护、传承、创作活动，推动优秀传统文化创造性转化、创新性发展，反映时代精神"⟩
theorem rule_6de1e1ec983d_27 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_27 e).1 = .recorded ↔
      check_6de1e1ec983d_27.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_27.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_27.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_27.verbs, e.measure v check_6de1e1ec983d_27.subject = .yes) ∧
    review check_6de1e1ec983d_27 {e with outcome := f} = ((review check_6de1e1ec983d_27 e).1, f check_6de1e1ec983d_27.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_27 e, outcome_independent check_6de1e1ec983d_27 e f⟩
example : tests check_6de1e1ec983d_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第三十三条（节选）　自治区组织实施法治宣传教育规划，加强法治宣传教育，增强基层干部法治观念，维护农牧民合法权益，引导全社会自觉尊法学法守法用法。
工作措施与目标分列核对
-/
def check_6de1e1ec983d_33 : Rule :=
  ⟨"自治区", ["组织"], "实施法治宣传教育规划，加强法治宣传教育，增强基层干部法治观念，维护农牧民合法权益，引导全社会自觉尊法学法守法用法"⟩
theorem rule_6de1e1ec983d_33 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_33 e).1 = .recorded ↔
      check_6de1e1ec983d_33.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_33.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_33.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_33.verbs, e.measure v check_6de1e1ec983d_33.subject = .yes) ∧
    review check_6de1e1ec983d_33 {e with outcome := f} = ((review check_6de1e1ec983d_33 e).1, f check_6de1e1ec983d_33.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_33 e, outcome_independent check_6de1e1ec983d_33 e f⟩
example : tests check_6de1e1ec983d_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第三十六条（节选）　自治区落实国家边防建设和边境经济社会协调发展要求，加强边境基础设施建设，实施边境公路、铁路、机场、电网、信息化等工程建设，提高边境地区公共服务水平。
工作措施与目标分列核对
-/
def check_6de1e1ec983d_36 : Rule :=
  ⟨"自治区", ["落实"], "国家边防建设和边境经济社会协调发展要求，加强边境基础设施建设，实施边境公路、铁路、机场、电网、信息化等工程建设，提高边境地区公共服务水平"⟩
theorem rule_6de1e1ec983d_36 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_36 e).1 = .recorded ↔
      check_6de1e1ec983d_36.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_36.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_36.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_36.verbs, e.measure v check_6de1e1ec983d_36.subject = .yes) ∧
    review check_6de1e1ec983d_36 {e with outcome := f} = ((review check_6de1e1ec983d_36 e).1, f check_6de1e1ec983d_36.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_36 e, outcome_independent check_6de1e1ec983d_36 e f⟩
example : tests check_6de1e1ec983d_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第四十一条（节选）　鼓励和支持边民在边境生产生活，自觉做神圣国土守护者、幸福家园建设者。
两项措施逐项核对
-/
def check_6de1e1ec983d_41 : Rule :=
  ⟨"", ["鼓励", "支持"], "边民在边境生产生活，自觉做神圣国土守护者、幸福家园建设者"⟩
theorem rule_6de1e1ec983d_41 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_41 e).1 = .recorded ↔
      check_6de1e1ec983d_41.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_41.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_41.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_41.verbs, e.measure v check_6de1e1ec983d_41.subject = .yes) ∧
    review check_6de1e1ec983d_41 {e with outcome := f} = ((review check_6de1e1ec983d_41 e).1, f check_6de1e1ec983d_41.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_41 e, outcome_independent check_6de1e1ec983d_41 e f⟩
example : tests check_6de1e1ec983d_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第十八条（节选）　县级以上人民政府制定和完善创业扶持政策措施，坚持创业带动就业，支持创办各类中小企业，建立完善适合中小企业特点的创业服务体系。
两项措施逐项核对
-/
def check_f0133d5db50e_18 : Rule :=
  ⟨"县级以上人民政府", ["制定", "完善"], "创业扶持政策措施，坚持创业带动就业，支持创办各类中小企业，建立完善适合中小企业特点的创业服务体系"⟩
theorem rule_f0133d5db50e_18 (e : Evidence) (f : String → Fact) :
    ((review check_f0133d5db50e_18 e).1 = .recorded ↔
      check_f0133d5db50e_18.verbs ≠ [] ∧ e.scope check_f0133d5db50e_18.context = .yes ∧
      e.sameSubject check_f0133d5db50e_18.subject = .yes ∧
      ∀ v ∈ check_f0133d5db50e_18.verbs, e.measure v check_f0133d5db50e_18.subject = .yes) ∧
    review check_f0133d5db50e_18 {e with outcome := f} = ((review check_f0133d5db50e_18 e).1, f check_f0133d5db50e_18.subject) :=
  ⟨recorded_iff check_f0133d5db50e_18 e, outcome_independent check_f0133d5db50e_18 e f⟩
example : tests check_f0133d5db50e_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四十二条（节选）　县级以上人民政府交通主管部门或其公路管理机构，实施保护公路、公路用地、公路附属设施及公路建筑控制区的行政管理，维护公路管理者、经营者、使用者的合法权益。
工作措施与目标分列核对
-/
def check_e82a8b2dd0b1_42 : Rule :=
  ⟨"县级以上人民政府交通主管部门或其公路管理机构，", ["实施"], "保护公路、公路用地、公路附属设施及公路建筑控制区的行政管理，维护公路管理者、经营者、使用者的合法权益"⟩
theorem rule_e82a8b2dd0b1_42 (e : Evidence) (f : String → Fact) :
    ((review check_e82a8b2dd0b1_42 e).1 = .recorded ↔
      check_e82a8b2dd0b1_42.verbs ≠ [] ∧ e.scope check_e82a8b2dd0b1_42.context = .yes ∧
      e.sameSubject check_e82a8b2dd0b1_42.subject = .yes ∧
      ∀ v ∈ check_e82a8b2dd0b1_42.verbs, e.measure v check_e82a8b2dd0b1_42.subject = .yes) ∧
    review check_e82a8b2dd0b1_42 {e with outcome := f} = ((review check_e82a8b2dd0b1_42 e).1, f check_e82a8b2dd0b1_42.subject) :=
  ⟨recorded_iff check_e82a8b2dd0b1_42 e, outcome_independent check_e82a8b2dd0b1_42 e f⟩
example : tests check_e82a8b2dd0b1_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第四十二条（节选）　自治区持续推动绿色金融产品和服务规范健康发展，鼓励金融机构加大对固体废物污染环境防治项目的信贷投放。
工作措施与目标分列核对
-/
def check_8ec04bb8721f_42 : Rule :=
  ⟨"自治区持续", ["推动"], "绿色金融产品和服务规范健康发展，鼓励金融机构加大对固体废物污染环境防治项目的信贷投放"⟩
theorem rule_8ec04bb8721f_42 (e : Evidence) (f : String → Fact) :
    ((review check_8ec04bb8721f_42 e).1 = .recorded ↔
      check_8ec04bb8721f_42.verbs ≠ [] ∧ e.scope check_8ec04bb8721f_42.context = .yes ∧
      e.sameSubject check_8ec04bb8721f_42.subject = .yes ∧
      ∀ v ∈ check_8ec04bb8721f_42.verbs, e.measure v check_8ec04bb8721f_42.subject = .yes) ∧
    review check_8ec04bb8721f_42 {e with outcome := f} = ((review check_8ec04bb8721f_42 e).1, f check_8ec04bb8721f_42.subject) :=
  ⟨recorded_iff check_8ec04bb8721f_42 e, outcome_independent check_8ec04bb8721f_42 e f⟩
example : tests check_8ec04bb8721f_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第十一条（节选）　自治区加强各民族交往交流交融促进工作，全面推广普及国家通用语言文字，大力宣传各民族守望相助、手足情深、爱国守边的先进典型，加强边境地区互嵌式社会结构和社区环境建设，推动各民族共同创造美好生活、共同守卫祖国边疆。
工作措施与目标分列核对
-/
def check_a6a525d62e0b_11 : Rule :=
  ⟨"自治区", ["加强"], "各民族交往交流交融促进工作，全面推广普及国家通用语言文字，大力宣传各民族守望相助、手足情深、爱国守边的先进典型，加强边境地区互嵌式社会结构和社区环境建设，推动各民族共同创造美好生活、共同守卫祖国边疆"⟩
theorem rule_a6a525d62e0b_11 (e : Evidence) (f : String → Fact) :
    ((review check_a6a525d62e0b_11 e).1 = .recorded ↔
      check_a6a525d62e0b_11.verbs ≠ [] ∧ e.scope check_a6a525d62e0b_11.context = .yes ∧
      e.sameSubject check_a6a525d62e0b_11.subject = .yes ∧
      ∀ v ∈ check_a6a525d62e0b_11.verbs, e.measure v check_a6a525d62e0b_11.subject = .yes) ∧
    review check_a6a525d62e0b_11 {e with outcome := f} = ((review check_a6a525d62e0b_11 e).1, f check_a6a525d62e0b_11.subject) :=
  ⟨recorded_iff check_a6a525d62e0b_11 e, outcome_independent check_a6a525d62e0b_11 e f⟩
example : tests check_a6a525d62e0b_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第十四条（节选）　自治区统筹资源配置，加强护边员队伍建设和管理，完善与边境管理相适应的护边员员额保障体制，建立健全护边员使用、管理、培训和考核机制与保障、抚恤优待机制，增强边境地区综合管控力度。
工作措施与目标分列核对
-/
def check_a6a525d62e0b_14 : Rule :=
  ⟨"自治区", ["统筹"], "资源配置，加强护边员队伍建设和管理，完善与边境管理相适应的护边员员额保障体制，建立健全护边员使用、管理、培训和考核机制与保障、抚恤优待机制，增强边境地区综合管控力度"⟩
theorem rule_a6a525d62e0b_14 (e : Evidence) (f : String → Fact) :
    ((review check_a6a525d62e0b_14 e).1 = .recorded ↔
      check_a6a525d62e0b_14.verbs ≠ [] ∧ e.scope check_a6a525d62e0b_14.context = .yes ∧
      e.sameSubject check_a6a525d62e0b_14.subject = .yes ∧
      ∀ v ∈ check_a6a525d62e0b_14.verbs, e.measure v check_a6a525d62e0b_14.subject = .yes) ∧
    review check_a6a525d62e0b_14 {e with outcome := f} = ((review check_a6a525d62e0b_14 e).1, f check_a6a525d62e0b_14.subject) :=
  ⟨recorded_iff check_a6a525d62e0b_14 e, outcome_independent check_a6a525d62e0b_14 e f⟩
example : tests check_a6a525d62e0b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第九条（节选）　县级以上人民政府及其有关部门鼓励社会组织和个人资助义务教育。
工作措施与目标分列核对
-/
def check_b7c3d480147a_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["鼓励"], "社会组织和个人资助义务教育"⟩
theorem rule_b7c3d480147a_9 (e : Evidence) (f : String → Fact) :
    ((review check_b7c3d480147a_9 e).1 = .recorded ↔
      check_b7c3d480147a_9.verbs ≠ [] ∧ e.scope check_b7c3d480147a_9.context = .yes ∧
      e.sameSubject check_b7c3d480147a_9.subject = .yes ∧
      ∀ v ∈ check_b7c3d480147a_9.verbs, e.measure v check_b7c3d480147a_9.subject = .yes) ∧
    review check_b7c3d480147a_9 {e with outcome := f} = ((review check_b7c3d480147a_9 e).1, f check_b7c3d480147a_9.subject) :=
  ⟨recorded_iff check_b7c3d480147a_9 e, outcome_independent check_b7c3d480147a_9 e f⟩
example : tests check_b7c3d480147a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第十三条（节选）　自治区加强特色优势产业、生态环境保护、社会管理和公共服务等领域标准制定工作，推动先进适用技术推广和应用。
工作措施与目标分列核对
-/
def check_62a7c8aac3fc_13 : Rule :=
  ⟨"自治区", ["加强"], "特色优势产业、生态环境保护、社会管理和公共服务等领域标准制定工作，推动先进适用技术推广和应用"⟩
theorem rule_62a7c8aac3fc_13 (e : Evidence) (f : String → Fact) :
    ((review check_62a7c8aac3fc_13 e).1 = .recorded ↔
      check_62a7c8aac3fc_13.verbs ≠ [] ∧ e.scope check_62a7c8aac3fc_13.context = .yes ∧
      e.sameSubject check_62a7c8aac3fc_13.subject = .yes ∧
      ∀ v ∈ check_62a7c8aac3fc_13.verbs, e.measure v check_62a7c8aac3fc_13.subject = .yes) ∧
    review check_62a7c8aac3fc_13 {e with outcome := f} = ((review check_62a7c8aac3fc_13 e).1, f check_62a7c8aac3fc_13.subject) :=
  ⟨recorded_iff check_62a7c8aac3fc_13 e, outcome_independent check_62a7c8aac3fc_13 e f⟩
example : tests check_62a7c8aac3fc_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四十条（节选）　自治区鼓励创业投资机构投资科技成果转化项目，引导和支持创业投资机构投资初创期科技型中小企业。
工作措施与目标分列核对
-/
def check_62a7c8aac3fc_40 : Rule :=
  ⟨"自治区", ["鼓励"], "创业投资机构投资科技成果转化项目，引导和支持创业投资机构投资初创期科技型中小企业"⟩
theorem rule_62a7c8aac3fc_40 (e : Evidence) (f : String → Fact) :
    ((review check_62a7c8aac3fc_40 e).1 = .recorded ↔
      check_62a7c8aac3fc_40.verbs ≠ [] ∧ e.scope check_62a7c8aac3fc_40.context = .yes ∧
      e.sameSubject check_62a7c8aac3fc_40.subject = .yes ∧
      ∀ v ∈ check_62a7c8aac3fc_40.verbs, e.measure v check_62a7c8aac3fc_40.subject = .yes) ∧
    review check_62a7c8aac3fc_40 {e with outcome := f} = ((review check_62a7c8aac3fc_40 e).1, f check_62a7c8aac3fc_40.subject) :=
  ⟨recorded_iff check_62a7c8aac3fc_40 e, outcome_independent check_62a7c8aac3fc_40 e f⟩
example : tests check_62a7c8aac3fc_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四条（节选）　人大常委会加强人大监督与其他监督形式的衔接配合和协调联动，统筹监督立项、实施、问效等工作，构建事前联商、事中联动、事后联督的监督工作体系，形成监督合力。
工作措施与目标分列核对
-/
def check_f88e84215aea_4 : Rule :=
  ⟨"人大常委会", ["加强"], "人大监督与其他监督形式的衔接配合和协调联动，统筹监督立项、实施、问效等工作，构建事前联商、事中联动、事后联督的监督工作体系，形成监督合力"⟩
theorem rule_f88e84215aea_4 (e : Evidence) (f : String → Fact) :
    ((review check_f88e84215aea_4 e).1 = .recorded ↔
      check_f88e84215aea_4.verbs ≠ [] ∧ e.scope check_f88e84215aea_4.context = .yes ∧
      e.sameSubject check_f88e84215aea_4.subject = .yes ∧
      ∀ v ∈ check_f88e84215aea_4.verbs, e.measure v check_f88e84215aea_4.subject = .yes) ∧
    review check_f88e84215aea_4 {e with outcome := f} = ((review check_f88e84215aea_4 e).1, f check_f88e84215aea_4.subject) :=
  ⟨recorded_iff check_f88e84215aea_4 e, outcome_independent check_f88e84215aea_4 e f⟩
example : tests check_f88e84215aea_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十一条（节选）　自治区实行耕地保护补偿制度。
工作措施与目标分列核对
-/
def check_b0e19c782bc7_21 : Rule :=
  ⟨"自治区", ["实行"], "耕地保护补偿制度"⟩
theorem rule_b0e19c782bc7_21 (e : Evidence) (f : String → Fact) :
    ((review check_b0e19c782bc7_21 e).1 = .recorded ↔
      check_b0e19c782bc7_21.verbs ≠ [] ∧ e.scope check_b0e19c782bc7_21.context = .yes ∧
      e.sameSubject check_b0e19c782bc7_21.subject = .yes ∧
      ∀ v ∈ check_b0e19c782bc7_21.verbs, e.measure v check_b0e19c782bc7_21.subject = .yes) ∧
    review check_b0e19c782bc7_21 {e with outcome := f} = ((review check_b0e19c782bc7_21 e).1, f check_b0e19c782bc7_21.subject) :=
  ⟨recorded_iff check_b0e19c782bc7_21 e, outcome_independent check_b0e19c782bc7_21 e f⟩
example : tests check_b0e19c782bc7_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第十八条（节选）　自治区加强林地保护，严格实施林地用途管理制度，确保林地保有量不减少。
工作措施与目标分列核对
-/
def check_e48b5233847f_18 : Rule :=
  ⟨"自治区", ["加强"], "林地保护，严格实施林地用途管理制度，确保林地保有量不减少"⟩
theorem rule_e48b5233847f_18 (e : Evidence) (f : String → Fact) :
    ((review check_e48b5233847f_18 e).1 = .recorded ↔
      check_e48b5233847f_18.verbs ≠ [] ∧ e.scope check_e48b5233847f_18.context = .yes ∧
      e.sameSubject check_e48b5233847f_18.subject = .yes ∧
      ∀ v ∈ check_e48b5233847f_18.verbs, e.measure v check_e48b5233847f_18.subject = .yes) ∧
    review check_e48b5233847f_18 {e with outcome := f} = ((review check_e48b5233847f_18 e).1, f check_e48b5233847f_18.subject) :=
  ⟨recorded_iff check_e48b5233847f_18 e, outcome_independent check_e48b5233847f_18 e f⟩
example : tests check_e48b5233847f_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二十二条（节选）　自治区依法优化边境地区林地定额管理和林地使用审核审批程序，保障边境地区基础设施项目、公共事业和民生项目使用林地需求。
工作措施与目标分列核对
-/
def check_e48b5233847f_22 : Rule :=
  ⟨"自治区依法", ["优化"], "边境地区林地定额管理和林地使用审核审批程序，保障边境地区基础设施项目、公共事业和民生项目使用林地需求"⟩
theorem rule_e48b5233847f_22 (e : Evidence) (f : String → Fact) :
    ((review check_e48b5233847f_22 e).1 = .recorded ↔
      check_e48b5233847f_22.verbs ≠ [] ∧ e.scope check_e48b5233847f_22.context = .yes ∧
      e.sameSubject check_e48b5233847f_22.subject = .yes ∧
      ∀ v ∈ check_e48b5233847f_22.verbs, e.measure v check_e48b5233847f_22.subject = .yes) ∧
    review check_e48b5233847f_22 {e with outcome := f} = ((review check_e48b5233847f_22 e).1, f check_e48b5233847f_22.subject) :=
  ⟨recorded_iff check_e48b5233847f_22 e, outcome_independent check_e48b5233847f_22 e f⟩
example : tests check_e48b5233847f_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二十五条（节选）　自治区统筹城乡造林绿化，开展大规模国土绿化行动，推动森林城市、森林小镇、森林乡村建设，促进乡村振兴，建设美丽西藏。
工作措施与目标分列核对
-/
def check_e48b5233847f_25 : Rule :=
  ⟨"自治区", ["统筹"], "城乡造林绿化，开展大规模国土绿化行动，推动森林城市、森林小镇、森林乡村建设，促进乡村振兴，建设美丽西藏"⟩
theorem rule_e48b5233847f_25 (e : Evidence) (f : String → Fact) :
    ((review check_e48b5233847f_25 e).1 = .recorded ↔
      check_e48b5233847f_25.verbs ≠ [] ∧ e.scope check_e48b5233847f_25.context = .yes ∧
      e.sameSubject check_e48b5233847f_25.subject = .yes ∧
      ∀ v ∈ check_e48b5233847f_25.verbs, e.measure v check_e48b5233847f_25.subject = .yes) ∧
    review check_e48b5233847f_25 {e with outcome := f} = ((review check_e48b5233847f_25 e).1, f check_e48b5233847f_25.subject) :=
  ⟨recorded_iff check_e48b5233847f_25 e, outcome_independent check_e48b5233847f_25 e f⟩
example : tests check_e48b5233847f_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第十条（节选）　倡导和鼓励社会力量捐资助残，支持残疾人福利基金会依法开展募捐活动。
两项措施逐项核对
-/
def check_1dfd55235607_10 : Rule :=
  ⟨"", ["倡导", "鼓励"], "社会力量捐资助残，支持残疾人福利基金会依法开展募捐活动"⟩
theorem rule_1dfd55235607_10 (e : Evidence) (f : String → Fact) :
    ((review check_1dfd55235607_10 e).1 = .recorded ↔
      check_1dfd55235607_10.verbs ≠ [] ∧ e.scope check_1dfd55235607_10.context = .yes ∧
      e.sameSubject check_1dfd55235607_10.subject = .yes ∧
      ∀ v ∈ check_1dfd55235607_10.verbs, e.measure v check_1dfd55235607_10.subject = .yes) ∧
    review check_1dfd55235607_10 {e with outcome := f} = ((review check_1dfd55235607_10 e).1, f check_1dfd55235607_10.subject) :=
  ⟨recorded_iff check_1dfd55235607_10 e, outcome_independent check_1dfd55235607_10 e f⟩
example : tests check_1dfd55235607_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第十六条（节选）　自治区鼓励再生水、雨水、洪水利用，鼓励园林绿化、环境卫生、工程施工、高耗水行业等利用再生水，提高污水再生利用率，促进水资源可持续利用。
工作措施与目标分列核对
-/
def check_2a384ddce6c1_16 : Rule :=
  ⟨"自治区", ["鼓励"], "再生水、雨水、洪水利用，鼓励园林绿化、环境卫生、工程施工、高耗水行业等利用再生水，提高污水再生利用率，促进水资源可持续利用"⟩
theorem rule_2a384ddce6c1_16 (e : Evidence) (f : String → Fact) :
    ((review check_2a384ddce6c1_16 e).1 = .recorded ↔
      check_2a384ddce6c1_16.verbs ≠ [] ∧ e.scope check_2a384ddce6c1_16.context = .yes ∧
      e.sameSubject check_2a384ddce6c1_16.subject = .yes ∧
      ∀ v ∈ check_2a384ddce6c1_16.verbs, e.measure v check_2a384ddce6c1_16.subject = .yes) ∧
    review check_2a384ddce6c1_16 {e with outcome := f} = ((review check_2a384ddce6c1_16 e).1, f check_2a384ddce6c1_16.subject) :=
  ⟨recorded_iff check_2a384ddce6c1_16 e, outcome_independent check_2a384ddce6c1_16 e f⟩
example : tests check_2a384ddce6c1_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第三十二条（节选）　自治区鼓励发挥草原生态和文化功能，打造草原旅游景区、度假地和精品旅游线路，支持草原畜牧业与乡村文旅产业融合发展。
工作措施与目标分列核对
-/
def check_ba9b2324490a_32 : Rule :=
  ⟨"自治区", ["鼓励"], "发挥草原生态和文化功能，打造草原旅游景区、度假地和精品旅游线路，支持草原畜牧业与乡村文旅产业融合发展"⟩
theorem rule_ba9b2324490a_32 (e : Evidence) (f : String → Fact) :
    ((review check_ba9b2324490a_32 e).1 = .recorded ↔
      check_ba9b2324490a_32.verbs ≠ [] ∧ e.scope check_ba9b2324490a_32.context = .yes ∧
      e.sameSubject check_ba9b2324490a_32.subject = .yes ∧
      ∀ v ∈ check_ba9b2324490a_32.verbs, e.measure v check_ba9b2324490a_32.subject = .yes) ∧
    review check_ba9b2324490a_32 {e with outcome := f} = ((review check_ba9b2324490a_32 e).1, f check_ba9b2324490a_32.subject) :=
  ⟨recorded_iff check_ba9b2324490a_32 e, outcome_independent check_ba9b2324490a_32 e f⟩
example : tests check_ba9b2324490a_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第四十二条（节选）　自治区人民政府鼓励金融机构为种子生产经营和收储提供信贷。
工作措施与目标分列核对
-/
def check_ff32757226c4_42 : Rule :=
  ⟨"自治区人民政府", ["鼓励"], "金融机构为种子生产经营和收储提供信贷"⟩
theorem rule_ff32757226c4_42 (e : Evidence) (f : String → Fact) :
    ((review check_ff32757226c4_42 e).1 = .recorded ↔
      check_ff32757226c4_42.verbs ≠ [] ∧ e.scope check_ff32757226c4_42.context = .yes ∧
      e.sameSubject check_ff32757226c4_42.subject = .yes ∧
      ∀ v ∈ check_ff32757226c4_42.verbs, e.measure v check_ff32757226c4_42.subject = .yes) ∧
    review check_ff32757226c4_42 {e with outcome := f} = ((review check_ff32757226c4_42 e).1, f check_ff32757226c4_42.subject) :=
  ⟨recorded_iff check_ff32757226c4_42 e, outcome_independent check_ff32757226c4_42 e f⟩
example : tests check_ff32757226c4_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第四十三条（节选）　自治区人民政府鼓励保险机构开展种子生产保险业务，扩大保险范围，建立健全保险费补贴机制，支持种业发展。
工作措施与目标分列核对
-/
def check_ff32757226c4_43 : Rule :=
  ⟨"自治区人民政府", ["鼓励"], "保险机构开展种子生产保险业务，扩大保险范围，建立健全保险费补贴机制，支持种业发展"⟩
theorem rule_ff32757226c4_43 (e : Evidence) (f : String → Fact) :
    ((review check_ff32757226c4_43 e).1 = .recorded ↔
      check_ff32757226c4_43.verbs ≠ [] ∧ e.scope check_ff32757226c4_43.context = .yes ∧
      e.sameSubject check_ff32757226c4_43.subject = .yes ∧
      ∀ v ∈ check_ff32757226c4_43.verbs, e.measure v check_ff32757226c4_43.subject = .yes) ∧
    review check_ff32757226c4_43 {e with outcome := f} = ((review check_ff32757226c4_43 e).1, f check_ff32757226c4_43.subject) :=
  ⟨recorded_iff check_ff32757226c4_43 e, outcome_independent check_ff32757226c4_43 e f⟩
example : tests check_ff32757226c4_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第六条（节选）　自治区鼓励科学技术研究开发与高等教育、产业发展相结合，鼓励学科交叉融合和相互促进。
工作措施与目标分列核对
-/
def check_54079843570b_6 : Rule :=
  ⟨"自治区", ["鼓励"], "科学技术研究开发与高等教育、产业发展相结合，鼓励学科交叉融合和相互促进"⟩
theorem rule_54079843570b_6 (e : Evidence) (f : String → Fact) :
    ((review check_54079843570b_6 e).1 = .recorded ↔
      check_54079843570b_6.verbs ≠ [] ∧ e.scope check_54079843570b_6.context = .yes ∧
      e.sameSubject check_54079843570b_6.subject = .yes ∧
      ∀ v ∈ check_54079843570b_6.verbs, e.measure v check_54079843570b_6.subject = .yes) ∧
    review check_54079843570b_6 {e with outcome := f} = ((review check_54079843570b_6 e).1, f check_54079843570b_6.subject) :=
  ⟨recorded_iff check_54079843570b_6 e, outcome_independent check_54079843570b_6 e f⟩
example : tests check_54079843570b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第十条（节选）　鼓励国内外的组织或者个人依法设立科学技术奖项，对科学技术进步活动中做出贡献的组织和个人给予奖励。
工作措施与目标分列核对
-/
def check_54079843570b_10 : Rule :=
  ⟨"", ["鼓励"], "国内外的组织或者个人依法设立科学技术奖项，对科学技术进步活动中做出贡献的组织和个人给予奖励"⟩
theorem rule_54079843570b_10 (e : Evidence) (f : String → Fact) :
    ((review check_54079843570b_10 e).1 = .recorded ↔
      check_54079843570b_10.verbs ≠ [] ∧ e.scope check_54079843570b_10.context = .yes ∧
      e.sameSubject check_54079843570b_10.subject = .yes ∧
      ∀ v ∈ check_54079843570b_10.verbs, e.measure v check_54079843570b_10.subject = .yes) ∧
    review check_54079843570b_10 {e with outcome := f} = ((review check_54079843570b_10 e).1, f check_54079843570b_10.subject) :=
  ⟨recorded_iff check_54079843570b_10 e, outcome_independent check_54079843570b_10 e f⟩
example : tests check_54079843570b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第十一条（节选）　自治区人民政府建立完善基础研究、应用研究与成果转化体系，推动高原特色产业、优势产业、新兴产业应用性基础研究和前沿技术开发，统筹规划和组织推进基础研究与应用技术协同创新，推动科技创新和产业创新深度融合，因地制宜发展新质生产力。
工作措施与目标分列核对
-/
def check_54079843570b_11 : Rule :=
  ⟨"自治区人民政府", ["建立"], "完善基础研究、应用研究与成果转化体系，推动高原特色产业、优势产业、新兴产业应用性基础研究和前沿技术开发，统筹规划和组织推进基础研究与应用技术协同创新，推动科技创新和产业创新深度融合，因地制宜发展新质生产力"⟩
theorem rule_54079843570b_11 (e : Evidence) (f : String → Fact) :
    ((review check_54079843570b_11 e).1 = .recorded ↔
      check_54079843570b_11.verbs ≠ [] ∧ e.scope check_54079843570b_11.context = .yes ∧
      e.sameSubject check_54079843570b_11.subject = .yes ∧
      ∀ v ∈ check_54079843570b_11.verbs, e.measure v check_54079843570b_11.subject = .yes) ∧
    review check_54079843570b_11 {e with outcome := f} = ((review check_54079843570b_11 e).1, f check_54079843570b_11.subject) :=
  ⟨recorded_iff check_54079843570b_11 e, outcome_independent check_54079843570b_11 e f⟩
example : tests check_54079843570b_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第二条（节选）　本办法适用于自治区各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。
工作措施与目标分列核对
-/
def check_e43192586c54_2 : Rule :=
  ⟨"本办法适用于自治区各级人民政府、县级以上人民政府统计机构和有关部门", ["组织"], "实施的统计活动"⟩
theorem rule_e43192586c54_2 (e : Evidence) (f : String → Fact) :
    ((review check_e43192586c54_2 e).1 = .recorded ↔
      check_e43192586c54_2.verbs ≠ [] ∧ e.scope check_e43192586c54_2.context = .yes ∧
      e.sameSubject check_e43192586c54_2.subject = .yes ∧
      ∀ v ∈ check_e43192586c54_2.verbs, e.measure v check_e43192586c54_2.subject = .yes) ∧
    review check_e43192586c54_2 {e with outcome := f} = ((review check_e43192586c54_2 e).1, f check_e43192586c54_2.subject) :=
  ⟨recorded_iff check_e43192586c54_2 e, outcome_independent check_e43192586c54_2 e f⟩
example : tests check_e43192586c54_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十二条（节选）　政府鼓励孤寡老年人与社会团体、村（居）民委员会或者个人订立遗赠扶养协议。
工作措施与目标分列核对
-/
def check_d526e8aaf9ea_12 : Rule :=
  ⟨"政府", ["鼓励"], "孤寡老年人与社会团体、村（居）民委员会或者个人订立遗赠扶养协议"⟩
theorem rule_d526e8aaf9ea_12 (e : Evidence) (f : String → Fact) :
    ((review check_d526e8aaf9ea_12 e).1 = .recorded ↔
      check_d526e8aaf9ea_12.verbs ≠ [] ∧ e.scope check_d526e8aaf9ea_12.context = .yes ∧
      e.sameSubject check_d526e8aaf9ea_12.subject = .yes ∧
      ∀ v ∈ check_d526e8aaf9ea_12.verbs, e.measure v check_d526e8aaf9ea_12.subject = .yes) ∧
    review check_d526e8aaf9ea_12 {e with outcome := f} = ((review check_d526e8aaf9ea_12 e).1, f check_d526e8aaf9ea_12.subject) :=
  ⟨recorded_iff check_d526e8aaf9ea_12 e, outcome_independent check_d526e8aaf9ea_12 e f⟩
example : tests check_d526e8aaf9ea_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第九条（节选）　县级以上人民政府草原行政主管部门和同级统计部门共同制定草原统计调查办法，依法对草原的面积、等级、产草量、载畜量等进行统计，定期发布草原统计资料。
工作措施与目标分列核对
-/
def check_8d22e6f31869_9 : Rule :=
  ⟨"县级以上人民政府草原行政主管部门和同级统计部门共同", ["制定"], "草原统计调查办法，依法对草原的面积、等级、产草量、载畜量等进行统计，定期发布草原统计资料"⟩
theorem rule_8d22e6f31869_9 (e : Evidence) (f : String → Fact) :
    ((review check_8d22e6f31869_9 e).1 = .recorded ↔
      check_8d22e6f31869_9.verbs ≠ [] ∧ e.scope check_8d22e6f31869_9.context = .yes ∧
      e.sameSubject check_8d22e6f31869_9.subject = .yes ∧
      ∀ v ∈ check_8d22e6f31869_9.verbs, e.measure v check_8d22e6f31869_9.subject = .yes) ∧
    review check_8d22e6f31869_9 {e with outcome := f} = ((review check_8d22e6f31869_9 e).1, f check_8d22e6f31869_9.subject) :=
  ⟨recorded_iff check_8d22e6f31869_9 e, outcome_independent check_8d22e6f31869_9 e f⟩
example : tests check_8d22e6f31869_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第二十九条（节选）　自治区提倡在农区、半农半牧区和有条件的牧区实行牲畜舍饲或者半舍饲。
工作措施与目标分列核对
-/
def check_8d22e6f31869_29 : Rule :=
  ⟨"自治区", ["提倡"], "在农区、半农半牧区和有条件的牧区实行牲畜舍饲或者半舍饲"⟩
theorem rule_8d22e6f31869_29 (e : Evidence) (f : String → Fact) :
    ((review check_8d22e6f31869_29 e).1 = .recorded ↔
      check_8d22e6f31869_29.verbs ≠ [] ∧ e.scope check_8d22e6f31869_29.context = .yes ∧
      e.sameSubject check_8d22e6f31869_29.subject = .yes ∧
      ∀ v ∈ check_8d22e6f31869_29.verbs, e.measure v check_8d22e6f31869_29.subject = .yes) ∧
    review check_8d22e6f31869_29 {e with outcome := f} = ((review check_8d22e6f31869_29 e).1, f check_8d22e6f31869_29.subject) :=
  ⟨recorded_iff check_8d22e6f31869_29 e, outcome_independent check_8d22e6f31869_29 e f⟩
example : tests check_8d22e6f31869_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第十五条（节选）　自治区加强生态保护修复，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，综合运用科技、法律、政策和经济等手段，推进山水林田湖草沙等自然生态要素一体化保护修复。
工作措施与目标分列核对
-/
def check_ded72bf6e466_15 : Rule :=
  ⟨"自治区", ["加强"], "生态保护修复，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，综合运用科技、法律、政策和经济等手段，推进山水林田湖草沙等自然生态要素一体化保护修复"⟩
theorem rule_ded72bf6e466_15 (e : Evidence) (f : String → Fact) :
    ((review check_ded72bf6e466_15 e).1 = .recorded ↔
      check_ded72bf6e466_15.verbs ≠ [] ∧ e.scope check_ded72bf6e466_15.context = .yes ∧
      e.sameSubject check_ded72bf6e466_15.subject = .yes ∧
      ∀ v ∈ check_ded72bf6e466_15.verbs, e.measure v check_ded72bf6e466_15.subject = .yes) ∧
    review check_ded72bf6e466_15 {e with outcome := f} = ((review check_ded72bf6e466_15 e).1, f check_ded72bf6e466_15.subject) :=
  ⟨recorded_iff check_ded72bf6e466_15 e, outcome_independent check_ded72bf6e466_15 e f⟩
example : tests check_ded72bf6e466_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第六条（节选）　自治区扶持人口较少民族、边境地区的非物质文化遗产保护、保存工作。
工作措施与目标分列核对
-/
def check_2f78473c90f6_6 : Rule :=
  ⟨"自治区", ["扶持"], "人口较少民族、边境地区的非物质文化遗产保护、保存工作"⟩
theorem rule_2f78473c90f6_6 (e : Evidence) (f : String → Fact) :
    ((review check_2f78473c90f6_6 e).1 = .recorded ↔
      check_2f78473c90f6_6.verbs ≠ [] ∧ e.scope check_2f78473c90f6_6.context = .yes ∧
      e.sameSubject check_2f78473c90f6_6.subject = .yes ∧
      ∀ v ∈ check_2f78473c90f6_6.verbs, e.measure v check_2f78473c90f6_6.subject = .yes) ∧
    review check_2f78473c90f6_6 {e with outcome := f} = ((review check_2f78473c90f6_6 e).1, f check_2f78473c90f6_6.subject) :=
  ⟨recorded_iff check_2f78473c90f6_6 e, outcome_independent check_2f78473c90f6_6 e f⟩
example : tests check_2f78473c90f6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第三十六条（节选）　自治区鼓励开展与非物质文化遗产有关的科学技术研究和非物质文化遗产保护、保存方法研究，鼓励开展非物质文化遗产的记录和非物质文化遗产代表性项目的整理、出版等活动。
工作措施与目标分列核对
-/
def check_2f78473c90f6_36 : Rule :=
  ⟨"自治区", ["鼓励"], "开展与非物质文化遗产有关的科学技术研究和非物质文化遗产保护、保存方法研究，鼓励开展非物质文化遗产的记录和非物质文化遗产代表性项目的整理、出版等活动"⟩
theorem rule_2f78473c90f6_36 (e : Evidence) (f : String → Fact) :
    ((review check_2f78473c90f6_36 e).1 = .recorded ↔
      check_2f78473c90f6_36.verbs ≠ [] ∧ e.scope check_2f78473c90f6_36.context = .yes ∧
      e.sameSubject check_2f78473c90f6_36.subject = .yes ∧
      ∀ v ∈ check_2f78473c90f6_36.verbs, e.measure v check_2f78473c90f6_36.subject = .yes) ∧
    review check_2f78473c90f6_36 {e with outcome := f} = ((review check_2f78473c90f6_36 e).1, f check_2f78473c90f6_36.subject) :=
  ⟨recorded_iff check_2f78473c90f6_36 e, outcome_independent check_2f78473c90f6_36 e f⟩
example : tests check_2f78473c90f6_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第四条（节选）　鼓励和扶持开展具有民族特色、地方特色、时代特色的建筑设计和科研活动，支持开发和采用先进技术、先进工艺、先进设备、新型建筑材料和现代管理方式，培养和使用少数民族工程技术人员，提高我区建筑物设计、建造的能力和现代化水平。
两项措施逐项核对
-/
def check_06ac4c5cfcec_4 : Rule :=
  ⟨"", ["鼓励", "扶持"], "开展具有民族特色、地方特色、时代特色的建筑设计和科研活动，支持开发和采用先进技术、先进工艺、先进设备、新型建筑材料和现代管理方式，培养和使用少数民族工程技术人员，提高我区建筑物设计、建造的能力和现代化水平"⟩
theorem rule_06ac4c5cfcec_4 (e : Evidence) (f : String → Fact) :
    ((review check_06ac4c5cfcec_4 e).1 = .recorded ↔
      check_06ac4c5cfcec_4.verbs ≠ [] ∧ e.scope check_06ac4c5cfcec_4.context = .yes ∧
      e.sameSubject check_06ac4c5cfcec_4.subject = .yes ∧
      ∀ v ∈ check_06ac4c5cfcec_4.verbs, e.measure v check_06ac4c5cfcec_4.subject = .yes) ∧
    review check_06ac4c5cfcec_4 {e with outcome := f} = ((review check_06ac4c5cfcec_4 e).1, f check_06ac4c5cfcec_4.subject) :=
  ⟨recorded_iff check_06ac4c5cfcec_4 e, outcome_independent check_06ac4c5cfcec_4 e f⟩
example : tests check_06ac4c5cfcec_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二十五条（节选）　自治区推进房屋建筑和市政基础设施工程实行工程担保制度。
工作措施与目标分列核对
-/
def check_06ac4c5cfcec_25 : Rule :=
  ⟨"自治区", ["推进"], "房屋建筑和市政基础设施工程实行工程担保制度"⟩
theorem rule_06ac4c5cfcec_25 (e : Evidence) (f : String → Fact) :
    ((review check_06ac4c5cfcec_25 e).1 = .recorded ↔
      check_06ac4c5cfcec_25.verbs ≠ [] ∧ e.scope check_06ac4c5cfcec_25.context = .yes ∧
      e.sameSubject check_06ac4c5cfcec_25.subject = .yes ∧
      ∀ v ∈ check_06ac4c5cfcec_25.verbs, e.measure v check_06ac4c5cfcec_25.subject = .yes) ∧
    review check_06ac4c5cfcec_25 {e with outcome := f} = ((review check_06ac4c5cfcec_25 e).1, f check_06ac4c5cfcec_25.subject) :=
  ⟨recorded_iff check_06ac4c5cfcec_25 e, outcome_independent check_06ac4c5cfcec_25 e f⟩
example : tests check_06ac4c5cfcec_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第七条（节选）　自治区发展文物保护事业，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。
工作措施与目标分列核对
-/
def check_51bd77633b37_7 : Rule :=
  ⟨"自治区", ["发展"], "文物保护事业，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求"⟩
theorem rule_51bd77633b37_7 (e : Evidence) (f : String → Fact) :
    ((review check_51bd77633b37_7 e).1 = .recorded ↔
      check_51bd77633b37_7.verbs ≠ [] ∧ e.scope check_51bd77633b37_7.context = .yes ∧
      e.sameSubject check_51bd77633b37_7.subject = .yes ∧
      ∀ v ∈ check_51bd77633b37_7.verbs, e.measure v check_51bd77633b37_7.subject = .yes) ∧
    review check_51bd77633b37_7 {e with outcome := f} = ((review check_51bd77633b37_7 e).1, f check_51bd77633b37_7.subject) :=
  ⟨recorded_iff check_51bd77633b37_7 e, outcome_independent check_51bd77633b37_7 e f⟩
example : tests check_51bd77633b37_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十一条（节选）　自治区加强中华民族共有精神家园建设，传承发展中华优秀传统文化，突出各民族共有共享的中华文化符号和中华民族形象，构建中华文化特征、中华民族精神、中国国家形象表达体系。
工作措施与目标分列核对
-/
def check_a8e2555458c8_11 : Rule :=
  ⟨"自治区", ["加强"], "中华民族共有精神家园建设，传承发展中华优秀传统文化，突出各民族共有共享的中华文化符号和中华民族形象，构建中华文化特征、中华民族精神、中国国家形象表达体系"⟩
theorem rule_a8e2555458c8_11 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_11 e).1 = .recorded ↔
      check_a8e2555458c8_11.verbs ≠ [] ∧ e.scope check_a8e2555458c8_11.context = .yes ∧
      e.sameSubject check_a8e2555458c8_11.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_11.verbs, e.measure v check_a8e2555458c8_11.subject = .yes) ∧
    review check_a8e2555458c8_11 {e with outcome := f} = ((review check_a8e2555458c8_11 e).1, f check_a8e2555458c8_11.subject) :=
  ⟨recorded_iff check_a8e2555458c8_11 e, outcome_independent check_a8e2555458c8_11 e f⟩
example : tests check_a8e2555458c8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十二条（节选）　自治区全面推广普及国家通用语言文字，全面推行使用国家统编教材，科学保护各民族语言文字，尊重和保障少数民族语言文字学习使用。
工作措施与目标分列核对
-/
def check_a8e2555458c8_12 : Rule :=
  ⟨"自治区全面", ["推广"], "普及国家通用语言文字，全面推行使用国家统编教材，科学保护各民族语言文字，尊重和保障少数民族语言文字学习使用"⟩
theorem rule_a8e2555458c8_12 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_12 e).1 = .recorded ↔
      check_a8e2555458c8_12.verbs ≠ [] ∧ e.scope check_a8e2555458c8_12.context = .yes ∧
      e.sameSubject check_a8e2555458c8_12.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_12.verbs, e.measure v check_a8e2555458c8_12.subject = .yes) ∧
    review check_a8e2555458c8_12 {e with outcome := f} = ((review check_a8e2555458c8_12 e).1, f check_a8e2555458c8_12.subject) :=
  ⟨recorded_iff check_a8e2555458c8_12 e, outcome_independent check_a8e2555458c8_12 e f⟩
example : tests check_a8e2555458c8_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十九条（节选）　自治区推动民族团结进步模范区创建活动进机关、进乡镇（街道）、进村（社区）、进学校、进宗教活动场所、进连队、进企业、进景区、进网络、进家庭等，组织开展模范集体、模范个人的表彰。
工作措施与目标分列核对
-/
def check_a8e2555458c8_19 : Rule :=
  ⟨"自治区", ["推动"], "民族团结进步模范区创建活动进机关、进乡镇（街道）、进村（社区）、进学校、进宗教活动场所、进连队、进企业、进景区、进网络、进家庭等，组织开展模范集体、模范个人的表彰"⟩
theorem rule_a8e2555458c8_19 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_19 e).1 = .recorded ↔
      check_a8e2555458c8_19.verbs ≠ [] ∧ e.scope check_a8e2555458c8_19.context = .yes ∧
      e.sameSubject check_a8e2555458c8_19.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_19.verbs, e.measure v check_a8e2555458c8_19.subject = .yes) ∧
    review check_a8e2555458c8_19 {e with outcome := f} = ((review check_a8e2555458c8_19 e).1, f check_a8e2555458c8_19.subject) :=
  ⟨recorded_iff check_a8e2555458c8_19 e, outcome_independent check_a8e2555458c8_19 e f⟩
example : tests check_a8e2555458c8_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第三十五条（节选）　自治区加强中华民族共同体理论体系建设，推进铸牢中华民族共同体意识教育实践基地建设，加强中华民族历史和中华民族共同体理论研究。
工作措施与目标分列核对
-/
def check_a8e2555458c8_35 : Rule :=
  ⟨"自治区", ["加强"], "中华民族共同体理论体系建设，推进铸牢中华民族共同体意识教育实践基地建设，加强中华民族历史和中华民族共同体理论研究"⟩
theorem rule_a8e2555458c8_35 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_35 e).1 = .recorded ↔
      check_a8e2555458c8_35.verbs ≠ [] ∧ e.scope check_a8e2555458c8_35.context = .yes ∧
      e.sameSubject check_a8e2555458c8_35.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_35.verbs, e.measure v check_a8e2555458c8_35.subject = .yes) ∧
    review check_a8e2555458c8_35 {e with outcome := f} = ((review check_a8e2555458c8_35 e).1, f check_a8e2555458c8_35.subject) :=
  ⟨recorded_iff check_a8e2555458c8_35 e, outcome_independent check_a8e2555458c8_35 e f⟩
example : tests check_a8e2555458c8_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第四十二条（节选）　自治区完善和落实领导干部联系各族各界代表人士工作机制，做好各族各界代表人士团结、教育、服务、引导工作，充分发挥各族各界代表人士在民族团结进步模范创建中的积极作用。
两项措施逐项核对
-/
def check_a8e2555458c8_42 : Rule :=
  ⟨"自治区", ["完善", "落实"], "领导干部联系各族各界代表人士工作机制，做好各族各界代表人士团结、教育、服务、引导工作，充分发挥各族各界代表人士在民族团结进步模范创建中的积极作用"⟩
theorem rule_a8e2555458c8_42 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_42 e).1 = .recorded ↔
      check_a8e2555458c8_42.verbs ≠ [] ∧ e.scope check_a8e2555458c8_42.context = .yes ∧
      e.sameSubject check_a8e2555458c8_42.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_42.verbs, e.measure v check_a8e2555458c8_42.subject = .yes) ∧
    review check_a8e2555458c8_42 {e with outcome := f} = ((review check_a8e2555458c8_42 e).1, f check_a8e2555458c8_42.subject) :=
  ⟨recorded_iff check_a8e2555458c8_42 e, outcome_independent check_a8e2555458c8_42 e f⟩
example : tests check_a8e2555458c8_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第二十一条（节选）　自治区保护流动人口在依法登记的宗教活动场所开展正常的宗教活动，维护流动人口的宗教信仰权利。
工作措施与目标分列核对
-/
def check_485bb695aa8b_21 : Rule :=
  ⟨"自治区", ["保护"], "流动人口在依法登记的宗教活动场所开展正常的宗教活动，维护流动人口的宗教信仰权利"⟩
theorem rule_485bb695aa8b_21 (e : Evidence) (f : String → Fact) :
    ((review check_485bb695aa8b_21 e).1 = .recorded ↔
      check_485bb695aa8b_21.verbs ≠ [] ∧ e.scope check_485bb695aa8b_21.context = .yes ∧
      e.sameSubject check_485bb695aa8b_21.subject = .yes ∧
      ∀ v ∈ check_485bb695aa8b_21.verbs, e.measure v check_485bb695aa8b_21.subject = .yes) ∧
    review check_485bb695aa8b_21 {e with outcome := f} = ((review check_485bb695aa8b_21 e).1, f check_485bb695aa8b_21.subject) :=
  ⟨recorded_iff check_485bb695aa8b_21 e, outcome_independent check_485bb695aa8b_21 e f⟩
example : tests check_485bb695aa8b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第二十五条（节选）　鼓励国家机关、企业事业单位和社会团体对本单位的见义勇为人员予以奖励。
工作措施与目标分列核对
-/
def check_9964549933cd_25 : Rule :=
  ⟨"", ["鼓励"], "国家机关、企业事业单位和社会团体对本单位的见义勇为人员予以奖励"⟩
theorem rule_9964549933cd_25 (e : Evidence) (f : String → Fact) :
    ((review check_9964549933cd_25 e).1 = .recorded ↔
      check_9964549933cd_25.verbs ≠ [] ∧ e.scope check_9964549933cd_25.context = .yes ∧
      e.sameSubject check_9964549933cd_25.subject = .yes ∧
      ∀ v ∈ check_9964549933cd_25.verbs, e.measure v check_9964549933cd_25.subject = .yes) ∧
    review check_9964549933cd_25 {e with outcome := f} = ((review check_9964549933cd_25 e).1, f check_9964549933cd_25.subject) :=
  ⟨recorded_iff check_9964549933cd_25 e, outcome_independent check_9964549933cd_25 e f⟩
example : tests check_9964549933cd_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
