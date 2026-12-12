import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第四条（节选）　市、县（区）人民政府有关部门、司法机关、人民团体应当按照各自职责，做好优化营商环境相关工作。
依明示要求办理
-/
def check_23826127f011_4 : Rule := ⟨"市、县（区）人民政府有关部门、司法机关、人民团体", .instruction, "按照各自职责", "做好优化营商环境相关工作"⟩
theorem rule_23826127f011_4 (e : Evidence) :
    review check_23826127f011_4 e = .missing ↔ gap check_23826127f011_4 e :=
  gap_iff check_23826127f011_4 e
example : tests check_23826127f011_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第二十八条（节选）　国家机关、企业事业单位和其他组织应当根据行业特点，组织开展各具特色的健身活动；
根据实际情况办理
-/
def check_0bd4a23a317b_28 : Rule := ⟨"国家机关、企业事业单位和其他组织", .circumstance, "根据行业特点", "组织开展各具特色的健身活动"⟩
theorem rule_0bd4a23a317b_28 (e : Evidence) :
    review check_0bd4a23a317b_28 e = .missing ↔ gap check_0bd4a23a317b_28 e :=
  gap_iff check_0bd4a23a317b_28 e
example : tests check_0bd4a23a317b_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第三十条（节选）　市、县区人民政府应当根据辖区养犬管理工作的需要，设立犬只收容救助留检场所，
根据实际情况办理
-/
def check_9ef7b94ca5c5_30 : Rule := ⟨"市、县区人民政府", .circumstance, "根据辖区养犬管理工作的需要", "设立犬只收容救助留检场所"⟩
theorem rule_9ef7b94ca5c5_30 (e : Evidence) :
    review check_9ef7b94ca5c5_30 e = .missing ↔ gap check_9ef7b94ca5c5_30 e :=
  gap_iff check_9ef7b94ca5c5_30 e
example : tests check_9ef7b94ca5c5_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第三十五条（节选）　新区开发、城市更新、城中村改造以及新建、改建、扩建项目等，应当按照法律、法规、规章规定和环境卫生设施相关标准，建设、配套和完善环境卫生设施，
依明示要求办理
-/
def check_3d281de1720f_35 : Rule := ⟨"新区开发、城市更新、城中村改造以及新建、改建、扩建项目等，", .instruction, "按照法律、法规、规章规定和环境卫生设施相关标准", "建设、配套和完善环境卫生设施"⟩
theorem rule_3d281de1720f_35 (e : Evidence) :
    review check_3d281de1720f_35 e = .missing ↔ gap check_3d281de1720f_35 e :=
  gap_iff check_3d281de1720f_35 e
example : tests check_3d281de1720f_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第五条（节选）　国家机关、企事业单位、社会团体及其他组织应当结合自身实际，积极开展文明创建活动，
结合特定情况办理
-/
def check_e77ecc27275b_5 : Rule := ⟨"国家机关、企事业单位、社会团体及其他组织", .consider, "结合自身实际", "积极开展文明创建活动"⟩
theorem rule_e77ecc27275b_5 (e : Evidence) :
    review check_e77ecc27275b_5 e = .missing ↔ gap check_e77ecc27275b_5 e :=
  gap_iff check_e77ecc27275b_5 e
example : tests check_e77ecc27275b_5 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四十三条（节选）　市、县（区）人民政府应当根据本地区经济社会发展状况和海上搜救工作需要编制海上搜救应急能力建设规划，建立海上搜救协调联动工作机制，
依明示要求办理
-/
def check_2e3bed6c48d0_43 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据本地区经济社会发展状况和海上搜救工作需要编制海上搜救应急能力建设规划", "建立海上搜救协调联动工作机制"⟩
theorem rule_2e3bed6c48d0_43 (e : Evidence) :
    review check_2e3bed6c48d0_43 e = .missing ↔ gap check_2e3bed6c48d0_43 e :=
  gap_iff check_2e3bed6c48d0_43 e
example : tests check_2e3bed6c48d0_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十七条（节选）　市人民政府应当按照海岸带保护规划要求，科学合理划定海岸建筑退缩线。
依明示要求办理
-/
def check_1613ce2759a8_17 : Rule := ⟨"市人民政府", .instruction, "按照海岸带保护规划要求", "科学合理划定海岸建筑退缩线"⟩
theorem rule_1613ce2759a8_17 (e : Evidence) :
    review check_1613ce2759a8_17 e = .missing ↔ gap check_1613ce2759a8_17 e :=
  gap_iff check_1613ce2759a8_17 e
example : tests check_1613ce2759a8_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十九条（节选）　市、沿海县（区）人民政府应当按照国家环境保护有关法律、法规的规定，加强海岸带范围内油气勘探开发综合管理。
依明示要求办理
-/
def check_1613ce2759a8_19 : Rule := ⟨"市、沿海县（区）人民政府", .instruction, "按照国家环境保护有关法律、法规的规定", "加强海岸带范围内油气勘探开发综合管理"⟩
theorem rule_1613ce2759a8_19 (e : Evidence) :
    review check_1613ce2759a8_19 e = .missing ↔ gap check_1613ce2759a8_19 e :=
  gap_iff check_1613ce2759a8_19 e
example : tests check_1613ce2759a8_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第三十三条（节选）　市、县（区）林业主管部门应当按照监测技术规范，开展湿地动态监测，
依明示要求办理
-/
def check_68bcc2768834_33 : Rule := ⟨"市、县（区）林业主管部门", .instruction, "按照监测技术规范", "开展湿地动态监测"⟩
theorem rule_68bcc2768834_33 (e : Evidence) :
    review check_68bcc2768834_33 e = .missing ↔ gap check_68bcc2768834_33 e :=
  gap_iff check_68bcc2768834_33 e
example : tests check_68bcc2768834_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十六条（节选）　工矿废弃地、村庄拆迁土地以及其他建设用地整治，应当按照宜耕则耕、宜林则林、宜草则草、宜湿则湿、宜荒则荒的原则，进行生态修复。
依明示要求办理
-/
def check_5658314f30bb_16 : Rule := ⟨"工矿废弃地、村庄拆迁土地以及其他建设用地整治，", .instruction, "按照宜耕则耕、宜林则林、宜草则草、宜湿则湿、宜荒则荒的原则", "进行生态修复"⟩
theorem rule_5658314f30bb_16 (e : Evidence) :
    review check_5658314f30bb_16 e = .missing ↔ gap check_5658314f30bb_16 e :=
  gap_iff check_5658314f30bb_16 e
example : tests check_5658314f30bb_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第三十四条（节选）　市、县（区）人民政府应当按照国家和省有关规定，加强国家公园、自然保护区和各类自然公园等自然保护地建设，
依明示要求办理
-/
def check_5658314f30bb_34 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家和省有关规定", "加强国家公园、自然保护区和各类自然公园等自然保护地建设"⟩
theorem rule_5658314f30bb_34 (e : Evidence) :
    review check_5658314f30bb_34 e = .missing ↔ gap check_5658314f30bb_34 e :=
  gap_iff check_5658314f30bb_34 e
example : tests check_5658314f30bb_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第四十条（节选）　市、县（区）人民政府应当根据生态环境功能需要，组织开展河湖水系生态修复，
根据实际情况办理
-/
def check_5658314f30bb_40 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据生态环境功能需要", "组织开展河湖水系生态修复"⟩
theorem rule_5658314f30bb_40 (e : Evidence) :
    review check_5658314f30bb_40 e = .missing ↔ gap check_5658314f30bb_40 e :=
  gap_iff check_5658314f30bb_40 e
example : tests check_5658314f30bb_40 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
