import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第二十三条（节选）　消费者及其他人员进入农贸市场，应当在指定区域停放车辆，并自觉遵守农贸市场管理制度。
并列行为核对
-/
def check_9ea75464c5aa_23 : Rule := ⟨"消费者及其他人员进入农贸市场，", "在指定区域停放车辆", .none, "自觉遵守农贸市场管理制度"⟩
theorem rule_9ea75464c5aa_23 (e : Evidence) :
    review check_9ea75464c5aa_23 e = .met ↔ fulfilled check_9ea75464c5aa_23 e :=
  met_iff check_9ea75464c5aa_23 e
example : tests check_9ea75464c5aa_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第十五条（节选）　景观灯光设施应当保持完好，并按照规定的时间开启和关闭；
并列行为核对
-/
def check_51a243f639ad_15 : Rule := ⟨"景观灯光设施", "保持完好", .none, "按照规定的时间开启和关闭"⟩
theorem rule_51a243f639ad_15 (e : Evidence) :
    review check_51a243f639ad_15 e = .met ↔ fulfilled check_51a243f639ad_15 e :=
  met_iff check_51a243f639ad_15 e
example : tests check_51a243f639ad_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第十八条（节选）　在临时疏导区（点）摆摊设点的经营者，应当按照规定的时段、地点等规范经营，并保持场地整洁。
并列行为核对
-/
def check_51a243f639ad_18 : Rule := ⟨"在临时疏导区（点）摆摊设点的经营者，", "按照规定的时段、地点等规范经营", .none, "保持场地整洁"⟩
theorem rule_51a243f639ad_18 (e : Evidence) :
    review check_51a243f639ad_18 e = .met ↔ fulfilled check_51a243f639ad_18 e :=
  met_iff check_51a243f639ad_18 e
example : tests check_51a243f639ad_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十二条（节选）　宝石加工园区应当选用低噪声加工工艺、配套建设隔音减震、污水处理、固体废物收集转运、粉尘收集处理等防治污染设施，并保障其正常运行。
并列行为核对
-/
def check_eced47e0f1b6_12 : Rule := ⟨"宝石加工园区", "选用低噪声加工工艺、配套建设隔音减震、污水处理、固体废物收集转运、粉尘收集处理等防治污染设施", .none, "保障其正常运行"⟩
theorem rule_eced47e0f1b6_12 (e : Evidence) :
    review check_eced47e0f1b6_12 e = .met ↔ fulfilled check_eced47e0f1b6_12 e :=
  met_iff check_eced47e0f1b6_12 e
example : tests check_eced47e0f1b6_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十四条（节选）　市、县（市、区）人民政府城市管理部门应当建立健全并组织实施市容环境卫生、城市绿化、户外广告设施设置、垃圾分类处置、背街小巷综合整治提升等管理规范，
并列行为核对
-/
def check_1e87e22ea954_14 : Rule := ⟨"市、县（市、区）人民政府城市管理部门", "建立健全", .none, "组织实施市容环境卫生、城市绿化、户外广告设施设置、垃圾分类处置、背街小巷综合整治提升等管理规范"⟩
theorem rule_1e87e22ea954_14 (e : Evidence) :
    review check_1e87e22ea954_14 e = .met ↔ fulfilled check_1e87e22ea954_14 e :=
  met_iff check_1e87e22ea954_14 e
example : tests check_1e87e22ea954_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第十六条（节选）　梧州市、藤县各有关部门以及非物质文化遗产保护工作机构、文化馆、博物馆、图书馆、档案馆等单位应当依法收集、保存藤县狮舞相关实物图片、资料，并将复制件汇交给本级人民政府文化主管部门，
并列行为核对
-/
def check_e83b47643908_16 : Rule := ⟨"梧州市、藤县各有关部门以及非物质文化遗产保护工作机构、文化馆、博物馆、图书馆、档案馆等单位", "依法收集、保存藤县狮舞相关实物图片、资料", .none, "将复制件汇交给本级人民政府文化主管部门"⟩
theorem rule_e83b47643908_16 (e : Evidence) :
    review check_e83b47643908_16 e = .met ↔ fulfilled check_e83b47643908_16 e :=
  met_iff check_e83b47643908_16 e
example : tests check_e83b47643908_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
