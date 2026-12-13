import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第八条（节选）　县级以上人民政府应当完善经济运行监测长效机制，
制度建设动作核对
-/
def check_a23cba3fdac8_8 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .improve, none, "经济运行监测长效机制"⟩
theorem rule_a23cba3fdac8_8 (e : Evidence) :
    review check_a23cba3fdac8_8 e = .matched ↔ confirmed check_a23cba3fdac8_8 e :=
  matched_iff check_a23cba3fdac8_8 e
example : tests check_a23cba3fdac8_8 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十六条（节选）　县级以上人民政府政务服务管理机构应当建立政务服务投诉举报处理机制，
制度建设动作核对
-/
def check_cd4ddf46377b_46 : Rule :=
  ⟨"县级以上人民政府政务服务管理机构", .duty, "", .establish, none, "政务服务投诉举报处理机制"⟩
theorem rule_cd4ddf46377b_46 (e : Evidence) :
    review check_cd4ddf46377b_46 e = .matched ↔ confirmed check_cd4ddf46377b_46 e :=
  matched_iff check_cd4ddf46377b_46 e
example : tests check_cd4ddf46377b_46 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十二条（节选）　信访事项实行首办责任制，
制度运行与推行核对
-/
def check_8e0f9d24a332_12 : Rule :=
  ⟨"信访事项", .stated, "", .operate, none, "首办责任制"⟩
theorem rule_8e0f9d24a332_12 (e : Evidence) :
    review check_8e0f9d24a332_12 e = .matched ↔ confirmed check_8e0f9d24a332_12 e :=
  matched_iff check_8e0f9d24a332_12 e
example : tests check_8e0f9d24a332_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第十七条（节选）　农村集体经济组织资产实行民主管理，
制度运行与推行核对
-/
def check_381786643e01_17 : Rule :=
  ⟨"农村集体经济组织资产", .stated, "", .operate, none, "民主管理"⟩
theorem rule_381786643e01_17 (e : Evidence) :
    review check_381786643e01_17 e = .matched ↔ confirmed check_381786643e01_17 e :=
  matched_iff check_381786643e01_17 e
example : tests check_381786643e01_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第十三条（节选）　县级以上人民政府应当建立、完善保障适龄学生接受高中阶段教育的工作机制，
制度建立和完善分项核对
-/
def check_b0c8c12349de_13 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .improve), "保障适龄学生接受高中阶段教育的工作机制"⟩
theorem rule_b0c8c12349de_13 (e : Evidence) :
    review check_b0c8c12349de_13 e = .matched ↔ confirmed check_b0c8c12349de_13 e :=
  matched_iff check_b0c8c12349de_13 e
example : tests check_b0c8c12349de_13 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第十七条（节选）　县级以上人民政府教育、人力资源和社会保障行政部门应当建立南疆地区普通高中教育质量监测制度，
制度建设动作核对
-/
def check_b0c8c12349de_17 : Rule :=
  ⟨"县级以上人民政府教育、人力资源和社会保障行政部门", .duty, "", .establish, none, "南疆地区普通高中教育质量监测制度"⟩
theorem rule_b0c8c12349de_17 (e : Evidence) :
    review check_b0c8c12349de_17 e = .matched ↔ confirmed check_b0c8c12349de_17 e :=
  matched_iff check_b0c8c12349de_17 e
example : tests check_b0c8c12349de_17 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十八条（节选）　对坎儿井用水实行总量控制与定额管理相结合的制度，
制度运行与推行核对
-/
def check_b4af8d981ad3_28 : Rule :=
  ⟨"对坎儿井用水", .stated, "", .operate, none, "总量控制与定额管理相结合的制度"⟩
theorem rule_b4af8d981ad3_28 (e : Evidence) :
    review check_b4af8d981ad3_28 e = .matched ↔ confirmed check_b4af8d981ad3_28 e :=
  matched_iff check_b4af8d981ad3_28 e
example : tests check_b4af8d981ad3_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十四条（节选）　自治区建立重点区域大气污染联防联控机制，
制度建设动作核对
-/
def check_651d17aa03ad_54 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "重点区域大气污染联防联控机制"⟩
theorem rule_651d17aa03ad_54 (e : Evidence) :
    review check_651d17aa03ad_54 e = .matched ↔ confirmed check_651d17aa03ad_54 e :=
  matched_iff check_651d17aa03ad_54 e
example : tests check_651d17aa03ad_54 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三条（节选）　自治区建立区域、兵地重大安全风险联防联控机制，
制度建设动作核对
-/
def check_f852ae56985f_3 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "区域、兵地重大安全风险联防联控机制"⟩
theorem rule_f852ae56985f_3 (e : Evidence) :
    review check_f852ae56985f_3 e = .matched ↔ confirmed check_f852ae56985f_3 e :=
  matched_iff check_f852ae56985f_3 e
example : tests check_f852ae56985f_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十条（节选）　安全生产实行标准化管理，
制度运行与推行核对
-/
def check_f852ae56985f_10 : Rule :=
  ⟨"安全生产", .stated, "", .operate, none, "标准化管理"⟩
theorem rule_f852ae56985f_10 (e : Evidence) :
    review check_f852ae56985f_10 e = .matched ↔ confirmed check_f852ae56985f_10 e :=
  matched_iff check_f852ae56985f_10 e
example : tests check_f852ae56985f_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十八条（节选）　自治区建立健全海外利益保护工作机制，
制度建立和完善分项核对
-/
def check_3eae60db6476_28 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "海外利益保护工作机制"⟩
theorem rule_3eae60db6476_28 (e : Evidence) :
    review check_3eae60db6476_28 e = .matched ↔ confirmed check_3eae60db6476_28 e :=
  matched_iff check_3eae60db6476_28 e
example : tests check_3eae60db6476_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十五条（节选）　县级以上国家安全领导机构建立健全危机管控工作制度，
制度建立和完善分项核对
-/
def check_3eae60db6476_35 : Rule :=
  ⟨"县级以上国家安全领导机构", .stated, "", .establish, (some .strengthen), "危机管控工作制度"⟩
theorem rule_3eae60db6476_35 (e : Evidence) :
    review check_3eae60db6476_35 e = .matched ↔ confirmed check_3eae60db6476_35 e :=
  matched_iff check_3eae60db6476_35 e
example : tests check_3eae60db6476_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第九条（节选）　基础测绘实行分级管理。
制度运行与推行核对
-/
def check_4b95d4548d2d_9 : Rule :=
  ⟨"基础测绘", .stated, "", .operate, none, "分级管理"⟩
theorem rule_4b95d4548d2d_9 (e : Evidence) :
    review check_4b95d4548d2d_9 e = .matched ↔ confirmed check_4b95d4548d2d_9 e :=
  matched_iff check_4b95d4548d2d_9 e
example : tests check_4b95d4548d2d_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第二条（节选）　自治区实行无偿献血制度。
制度运行与推行核对
-/
def check_eca7fd3c7a87_2 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "无偿献血制度"⟩
theorem rule_eca7fd3c7a87_2 (e : Evidence) :
    review check_eca7fd3c7a87_2 e = .matched ↔ confirmed check_eca7fd3c7a87_2 e :=
  matched_iff check_eca7fd3c7a87_2 e
example : tests check_eca7fd3c7a87_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十四条（节选）　自治区人民政府农业农村、林业草原主管部门与海关等部门建立协调工作机制，
制度建设动作核对
-/
def check_4d2536d2ddb1_34 : Rule :=
  ⟨"自治区人民政府农业农村、林业草原主管部门与海关等部门", .stated, "", .establish, none, "协调工作机制"⟩
theorem rule_4d2536d2ddb1_34 (e : Evidence) :
    review check_4d2536d2ddb1_34 e = .matched ↔ confirmed check_4d2536d2ddb1_34 e :=
  matched_iff check_4d2536d2ddb1_34 e
example : tests check_4d2536d2ddb1_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十条（节选）　各级人民政府及有关部门应当健全重大决策社会稳定风险评估制度，
制度建设动作核对
-/
def check_3daff42bd4b6_20 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, "", .strengthen, none, "重大决策社会稳定风险评估制度"⟩
theorem rule_3daff42bd4b6_20 (e : Evidence) :
    review check_3daff42bd4b6_20 e = .matched ↔ confirmed check_3daff42bd4b6_20 e :=
  matched_iff check_3daff42bd4b6_20 e
example : tests check_3daff42bd4b6_20 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五条（节选）　自治区、州（市、地）、县（市、区）建立党委领导、政府（行政公署）统筹、部门联动的综合协调机制，
制度建设动作核对
-/
def check_75d03c0d81c4_5 : Rule :=
  ⟨"自治区、州（市、地）、县（市、区）", .stated, "", .establish, none, "党委领导、政府（行政公署）统筹、部门联动的综合协调机制"⟩
theorem rule_75d03c0d81c4_5 (e : Evidence) :
    review check_75d03c0d81c4_5 e = .matched ↔ confirmed check_75d03c0d81c4_5 e :=
  matched_iff check_75d03c0d81c4_5 e
example : tests check_75d03c0d81c4_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第五条（节选）　流动人口服务管理实行居住登记和居住证制度。
制度运行与推行核对
-/
def check_d4995dd07292_5 : Rule :=
  ⟨"流动人口服务管理", .stated, "", .operate, none, "居住登记和居住证制度"⟩
theorem rule_d4995dd07292_5 (e : Evidence) :
    review check_d4995dd07292_5 e = .matched ↔ confirmed check_d4995dd07292_5 e :=
  matched_iff check_d4995dd07292_5 e
example : tests check_d4995dd07292_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第十三条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门应当建立健全玛纳斯非物质文化遗产相关人才的储备、激励机制，
制度建立和完善分项核对
-/
def check_f1681b35eb3d_13 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门", .duty, "", .establish, (some .strengthen), "玛纳斯非物质文化遗产相关人才的储备、激励机制"⟩
theorem rule_f1681b35eb3d_13 (e : Evidence) :
    review check_f1681b35eb3d_13 e = .matched ↔ confirmed check_f1681b35eb3d_13 e :=
  matched_iff check_f1681b35eb3d_13 e
example : tests check_f1681b35eb3d_13 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五条（节选）　自治区建立区域、兵地环境保护联合防治、联合控制协调机制。
制度建设动作核对
-/
def check_b58c4cce1097_5 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "区域、兵地环境保护联合防治、联合控制协调机制"⟩
theorem rule_b58c4cce1097_5 (e : Evidence) :
    review check_b58c4cce1097_5 e = .matched ↔ confirmed check_b58c4cce1097_5 e :=
  matched_iff check_b58c4cce1097_5 e
example : tests check_b58c4cce1097_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第二十二条（节选）　管委会建立知识产权转化奖励机制，
制度建设动作核对
-/
def check_5e04ada246c0_22 : Rule :=
  ⟨"管委会", .stated, "", .establish, none, "知识产权转化奖励机制"⟩
theorem rule_5e04ada246c0_22 (e : Evidence) :
    review check_5e04ada246c0_22 e = .matched ↔ confirmed check_5e04ada246c0_22 e :=
  matched_iff check_5e04ada246c0_22 e
example : tests check_5e04ada246c0_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
