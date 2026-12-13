import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第二条（节选）　本条例所称人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）。
条文明列的对象与对应事项
-/
-- 仅译独立修建和结合地面建筑修建的两类设施，须分别满足所列目的与使用限定，并非所有地下建筑均符合。第一项取「人民防空工程」这类主体或条件，第二项取「地下防护建筑」这类对应事项。
def listedPair_ca579b765dad_2 (scope item : String) : Bool :=
  (["人民防空工程"] : List String).contains scope && (["地下防护建筑", "地下室"] : List String).contains item
theorem rule_ca579b765dad_2 (s i : String) :
    listedPair_ca579b765dad_2 s i = true ↔ s ∈ (["人民防空工程"] : List String) ∧ i ∈ (["地下防护建筑", "地下室"] : List String) := by
  simp only [listedPair_ca579b765dad_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ca579b765dad_2 "人民防空工程" "地下防护建筑" = true := by decide
example : listedPair_ca579b765dad_2 "人民防空工程" "地下室" = true := by decide
example : listedPair_ca579b765dad_2 "人民防空工程" "未列事项" = false := by decide
example : listedPair_ca579b765dad_2 "未列对象" "地下室" = false := by decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第三条（节选）　建设人民防空工程应当坚持长远建设与应急建设相结合，战时防空与平时利用相结合，地上建设与地下开发相结合，国家投资与社会筹资相结合的原则。
条文明列的对象与对应事项
-/
-- 仅译规划、空间和筹资三项结合原则。第一项取「建设人民防空工程」这类主体或条件，第二项取「长远建设与应急建设相结合」这类对应事项。
def listedPair_ca579b765dad_3 (scope item : String) : Bool :=
  (["建设人民防空工程"] : List String).contains scope && (["长远建设与应急建设相结合", "地上建设与地下开发相结合", "国家投资与社会筹资相结合"] : List String).contains item
theorem rule_ca579b765dad_3 (s i : String) :
    listedPair_ca579b765dad_3 s i = true ↔ s ∈ (["建设人民防空工程"] : List String) ∧ i ∈ (["长远建设与应急建设相结合", "地上建设与地下开发相结合", "国家投资与社会筹资相结合"] : List String) := by
  simp only [listedPair_ca579b765dad_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ca579b765dad_3 "建设人民防空工程" "长远建设与应急建设相结合" = true := by decide
example : listedPair_ca579b765dad_3 "建设人民防空工程" "国家投资与社会筹资相结合" = true := by decide
example : listedPair_ca579b765dad_3 "建设人民防空工程" "未列事项" = false := by decide
example : listedPair_ca579b765dad_3 "未列对象" "国家投资与社会筹资相结合" = false := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第十条（节选）　军事设施保护分为军事禁区、军事管理区的保护和没有划入军事禁区、军事管理区的军事设施的保护。
条文明列的对象与对应事项
-/
-- 只译本条的保护分类，不作具体区域判断。第一项取「军事设施保护」这类主体或条件，第二项取「军事禁区」这类对应事项。
def listedPair_aa4864d0c08a_10 (scope item : String) : Bool :=
  (["军事设施保护"] : List String).contains scope && (["军事禁区", "军事管理区", "没有划入军事禁区、军事管理区的军事设施"] : List String).contains item
theorem rule_aa4864d0c08a_10 (s i : String) :
    listedPair_aa4864d0c08a_10 s i = true ↔ s ∈ (["军事设施保护"] : List String) ∧ i ∈ (["军事禁区", "军事管理区", "没有划入军事禁区、军事管理区的军事设施"] : List String) := by
  simp only [listedPair_aa4864d0c08a_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_aa4864d0c08a_10 "军事设施保护" "军事禁区" = true := by decide
example : listedPair_aa4864d0c08a_10 "军事设施保护" "没有划入军事禁区、军事管理区的军事设施" = true := by decide
example : listedPair_aa4864d0c08a_10 "军事设施保护" "未列事项" = false := by decide
example : listedPair_aa4864d0c08a_10 "未列对象" "没有划入军事禁区、军事管理区的军事设施" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十一条（节选）　城市人民政府和同级军事机关，负责组织制定本行政区域的防空袭方案及其实施计划，
条文明列的对象与对应事项
-/
-- 仅核对城市政府和同级机关组织制定的文件类型，适用行政区域须相同，修订职责另计。第一项取「城市人民政府」这类主体或条件，第二项取「防空袭方案」这类对应事项。
def listedPair_eee1ab8ac9ee_11 (scope item : String) : Bool :=
  (["城市人民政府", "同级军事机关"] : List String).contains scope && (["防空袭方案", "实施计划"] : List String).contains item
theorem rule_eee1ab8ac9ee_11 (s i : String) :
    listedPair_eee1ab8ac9ee_11 s i = true ↔ s ∈ (["城市人民政府", "同级军事机关"] : List String) ∧ i ∈ (["防空袭方案", "实施计划"] : List String) := by
  simp only [listedPair_eee1ab8ac9ee_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_eee1ab8ac9ee_11 "城市人民政府" "防空袭方案" = true := by decide
example : listedPair_eee1ab8ac9ee_11 "同级军事机关" "实施计划" = true := by decide
example : listedPair_eee1ab8ac9ee_11 "城市人民政府" "未列事项" = false := by decide
example : listedPair_eee1ab8ac9ee_11 "未列对象" "实施计划" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三十一条（节选）　为实施人民防空疏散提供通信、交通运输、空情、治安、生活物资、医疗卫生等方面的保障。
条文明列的对象与对应事项
-/
-- 仅译有关主管部门须按条文限定情形提供的两项民生保障。第一项取「实施人民防空疏散」这类主体或条件，第二项取「生活物资」这类对应事项。
def listedPair_eee1ab8ac9ee_31 (scope item : String) : Bool :=
  (["实施人民防空疏散"] : List String).contains scope && (["生活物资", "医疗卫生"] : List String).contains item
theorem rule_eee1ab8ac9ee_31 (s i : String) :
    listedPair_eee1ab8ac9ee_31 s i = true ↔ s ∈ (["实施人民防空疏散"] : List String) ∧ i ∈ (["生活物资", "医疗卫生"] : List String) := by
  simp only [listedPair_eee1ab8ac9ee_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_eee1ab8ac9ee_31 "实施人民防空疏散" "生活物资" = true := by decide
example : listedPair_eee1ab8ac9ee_31 "实施人民防空疏散" "医疗卫生" = true := by decide
example : listedPair_eee1ab8ac9ee_31 "实施人民防空疏散" "未列事项" = false := by decide
example : listedPair_eee1ab8ac9ee_31 "未列对象" "医疗卫生" = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第三十二条（节选）　制定和完善相应的工作预案与措施，
条文明列的对象与对应事项
-/
-- 仅译本条所指单位对工作预案与措施的文件职责，单位范围由外部核实。第一项取「制定」这类主体或条件，第二项取「工作预案」这类对应事项。
def listedPair_c3ed34ecc74f_32 (scope item : String) : Bool :=
  (["制定", "完善"] : List String).contains scope && (["工作预案", "措施"] : List String).contains item
theorem rule_c3ed34ecc74f_32 (s i : String) :
    listedPair_c3ed34ecc74f_32 s i = true ↔ s ∈ (["制定", "完善"] : List String) ∧ i ∈ (["工作预案", "措施"] : List String) := by
  simp only [listedPair_c3ed34ecc74f_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c3ed34ecc74f_32 "制定" "工作预案" = true := by decide
example : listedPair_c3ed34ecc74f_32 "完善" "措施" = true := by decide
example : listedPair_c3ed34ecc74f_32 "制定" "未列事项" = false := by decide
example : listedPair_c3ed34ecc74f_32 "未列对象" "措施" = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第三十九条（节选）　应当组建专业保障队伍，制定战时动员计划和预案，定期组织训练、演练。
条文明列的对象与对应事项
-/
-- 仅译前文明列且依法担负国防勤务的单位应定期组织的两类活动，具体内容另核。第一项取「定期组织」这类主体或条件，第二项取「训练」这类对应事项。
def listedPair_c3ed34ecc74f_39 (scope item : String) : Bool :=
  (["定期组织"] : List String).contains scope && (["训练", "演练"] : List String).contains item
theorem rule_c3ed34ecc74f_39 (s i : String) :
    listedPair_c3ed34ecc74f_39 s i = true ↔ s ∈ (["定期组织"] : List String) ∧ i ∈ (["训练", "演练"] : List String) := by
  simp only [listedPair_c3ed34ecc74f_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c3ed34ecc74f_39 "定期组织" "训练" = true := by decide
example : listedPair_c3ed34ecc74f_39 "定期组织" "演练" = true := by decide
example : listedPair_c3ed34ecc74f_39 "定期组织" "未列事项" = false := by decide
example : listedPair_c3ed34ecc74f_39 "未列对象" "演练" = false := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十五条（节选）　公民在设有临时警戒线的机关或者单位附近举行集会、游行、示威时，其他人员不要围观，以免妨碍人民警察或者其他执勤人员执行公务。
条文明列的对象与对应事项
-/
-- 只译在条文所列机关或单位附近举行三类活动时的劝告，不将劝告扩展为处罚依据。第一项取「集会」这类主体或条件，第二项取「其他人员不要围观」这类对应事项。
def listedPair_0e4272cdcfeb_25 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["其他人员不要围观"] : List String).contains item
theorem rule_0e4272cdcfeb_25 (s i : String) :
    listedPair_0e4272cdcfeb_25 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["其他人员不要围观"] : List String) := by
  simp only [listedPair_0e4272cdcfeb_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0e4272cdcfeb_25 "集会" "其他人员不要围观" = true := by decide
example : listedPair_0e4272cdcfeb_25 "示威" "其他人员不要围观" = true := by decide
example : listedPair_0e4272cdcfeb_25 "集会" "未列事项" = false := by decide
example : listedPair_0e4272cdcfeb_25 "未列对象" "其他人员不要围观" = false := by decide

end LocalLaw.Supplement
