import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第二十九条（节选）　申请人应当书面承诺该经营场所符合有关规定要求，在方位示意图中标明经营区域和面积等经营场所信息，并对承诺的真实性、合法性、完整性负责，
并列行为核对
-/
def check_f22978287496_29 : Rule := ⟨"申请人", "书面承诺该经营场所符合有关规定要求，在方位示意图中标明经营区域和面积等经营场所信息", .none, "对承诺的真实性、合法性、完整性负责"⟩
theorem rule_f22978287496_29 (e : Evidence) :
    review check_f22978287496_29 e = .met ↔ fulfilled check_f22978287496_29 e :=
  met_iff check_f22978287496_29 e
example : tests check_f22978287496_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第三十五条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_a4984693d1e8_35 : Rule := ⟨"列入市人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_a4984693d1e8_35 (e : Evidence) :
    review check_a4984693d1e8_35 e = .met ↔ fulfilled check_a4984693d1e8_35 e :=
  met_iff check_a4984693d1e8_35 e
example : tests check_a4984693d1e8_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第三十九条（节选）　居民二次供水设施的设计、施工和监理，应当委托具有相应资质的单位承担，并严格执行国家和地方有关技术标准、规范和规程。
并列行为核对
-/
def check_5800c291cb21_39 : Rule := ⟨"居民二次供水设施的设计、施工和监理，", "委托具有相应资质的单位承担", .none, "严格执行国家和地方有关技术标准、规范和规程"⟩
theorem rule_5800c291cb21_39 (e : Evidence) :
    review check_5800c291cb21_39 e = .met ↔ fulfilled check_5800c291cb21_39 e :=
  met_iff check_5800c291cb21_39 e
example : tests check_5800c291cb21_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第十四条（节选）　各项拍摄活动应当注重保护文物古迹，并在古堡文物保护管理工作人员的监督下进行。
并列行为核对
-/
def check_ac4325271650_14 : Rule := ⟨"各项拍摄活动", "注重保护文物古迹", .none, "在古堡文物保护管理工作人员的监督下进行"⟩
theorem rule_ac4325271650_14 (e : Evidence) :
    review check_ac4325271650_14 e = .met ↔ fulfilled check_ac4325271650_14 e :=
  met_iff check_ac4325271650_14 e
example : tests check_ac4325271650_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第二十一条（节选）　修缮方案应当严格按照保护规划编制，保持古堡原有形制、结构、材料、工艺及整体建筑色调，并依法报相关部门批准。
并列依据核对
-/
def check_ac4325271650_21 : Rule := ⟨"修缮方案", "严格按照保护规划编制，保持古堡原有形制、结构、材料、工艺及整体建筑色调", .legalBasis "依法", "报相关部门批准"⟩
theorem rule_ac4325271650_21 (e : Evidence) :
    review check_ac4325271650_21 e = .met ↔ fulfilled check_ac4325271650_21 e :=
  met_iff check_ac4325271650_21 e
example : tests check_ac4325271650_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第十条（节选）　海绵城市专项规划应当纳入国土空间规划，并明确海绵城市建设目标、分区建设指引、建设管控要求等内容。
并列行为核对
-/
def check_018d9e7c0ba6_10 : Rule := ⟨"海绵城市专项规划", "纳入国土空间规划", .none, "明确海绵城市建设目标、分区建设指引、建设管控要求等内容"⟩
theorem rule_018d9e7c0ba6_10 (e : Evidence) :
    review check_018d9e7c0ba6_10 e = .met ↔ fulfilled check_018d9e7c0ba6_10 e :=
  met_iff check_018d9e7c0ba6_10 e
example : tests check_018d9e7c0ba6_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第二十四条（节选）　因工程建设需要，确需挖掘、拆除、改动、占用海绵城市设施设备的，建设单位应当报经住房和城乡建设主管部门同意，并承担包括恢复和改建在内的全部费用。
并列行为核对
-/
def check_018d9e7c0ba6_24 : Rule := ⟨"因工程建设需要，确需挖掘、拆除、改动、占用海绵城市设施设备的，建设单位", "报经住房和城乡建设主管部门同意", .none, "承担包括恢复和改建在内的全部费用"⟩
theorem rule_018d9e7c0ba6_24 (e : Evidence) :
    review check_018d9e7c0ba6_24 e = .met ↔ fulfilled check_018d9e7c0ba6_24 e :=
  met_iff check_018d9e7c0ba6_24 e
example : tests check_018d9e7c0ba6_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第十三条（节选）　市、县（市、区）人民政府确定的生活垃圾分类管理部门应当会同发展和改革、规划和自然资源等部门，按照国土空间规划，组织编制生活垃圾治理专项规划，并报本级人民政府批准后实施。
并列行为核对
-/
def check_f9da8cd4ec11_13 : Rule := ⟨"市、县（市、区）人民政府确定的生活垃圾分类管理部门", "会同发展和改革、规划和自然资源等部门，按照国土空间规划，组织编制生活垃圾治理专项规划", .none, "报本级人民政府批准后实施"⟩
theorem rule_f9da8cd4ec11_13 (e : Evidence) :
    review check_f9da8cd4ec11_13 e = .met ↔ fulfilled check_f9da8cd4ec11_13 e :=
  met_iff check_f9da8cd4ec11_13 e
example : tests check_f9da8cd4ec11_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第十七条（节选）　新建、改建、扩建生活垃圾集中收集、转运、处理设施，应当依法进行环境影响评价，并遵守国家、省有关建设项目环境保护管理的规定。
并列行为核对
-/
def check_f9da8cd4ec11_17 : Rule := ⟨"新建、改建、扩建生活垃圾集中收集、转运、处理设施，", "依法进行环境影响评价", .none, "遵守国家、省有关建设项目环境保护管理的规定"⟩
theorem rule_f9da8cd4ec11_17 (e : Evidence) :
    review check_f9da8cd4ec11_17 e = .met ↔ fulfilled check_f9da8cd4ec11_17 e :=
  met_iff check_f9da8cd4ec11_17 e
example : tests check_f9da8cd4ec11_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
