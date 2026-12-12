import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三十二条（节选）　对于国有历史建筑，市、县（区）住房和城乡建设主管部门与保护责任人应当签订历史建筑保护责任书；
签署事项核对
-/
def check_bf198918c95b_32 : Rule := ⟨"对于国有历史建筑，市、县（区）住房和城乡建设主管部门与保护责任人", .sign, none, "签订", "历史建筑保护责任书", []⟩
theorem rule_bf198918c95b_32 (e : Evidence) :
    review check_bf198918c95b_32 e = .unmet ↔ deficient check_bf198918c95b_32 e :=
  gap_iff check_bf198918c95b_32 e
example : tests check_bf198918c95b_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第十九条（节选）　控制性详细规划确定具体地块的建设用地范围和性质、开发强度、空间布局管理，应当包括地块的主要用途、建筑密度、建筑高度、容积率、绿地率、基础设施和公共服务设施配套规定等强制性内容和主要出入口方位以及专项规划的要求。
明确事项核对
-/
def check_e171b07aa5df_19 : Rule := ⟨"控制性详细规划确定具体地块的建设用地范围和性质、开发强度、空间布局管理，", .specify, none, "包括", "地块的主要用途、建筑密度、建筑高度、容积率、绿地率、基础设施和公共服务设施配套规定等强制性内容和主要出入口方位以及专项规划的要求", []⟩
theorem rule_e171b07aa5df_19 (e : Evidence) :
    review check_e171b07aa5df_19 e = .unmet ↔ deficient check_e171b07aa5df_19 e :=
  gap_iff check_e171b07aa5df_19 e
example : tests check_e171b07aa5df_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五十四条（节选）　有关建设工程设计方案和修建性详细规划成果中，应当包含建筑日照分析报告。
明确事项核对
-/
def check_e171b07aa5df_54 : Rule := ⟨"有关建设工程设计方案和修建性详细规划成果中，", .specify, none, "包含", "建筑日照分析报告", []⟩
theorem rule_e171b07aa5df_54 (e : Evidence) :
    review check_e171b07aa5df_54 e = .unmet ↔ deficient check_e171b07aa5df_54 e :=
  gap_iff check_e171b07aa5df_54 e
example : tests check_e171b07aa5df_54 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五十九条（节选）　同一建设周期内的地块应当包括相应比例的配套设施和绿地。
明确事项核对
-/
def check_e171b07aa5df_59 : Rule := ⟨"同一建设周期内的地块", .specify, none, "包括", "相应比例的配套设施和绿地", []⟩
theorem rule_e171b07aa5df_59 (e : Evidence) :
    review check_e171b07aa5df_59 e = .unmet ↔ deficient check_e171b07aa5df_59 e :=
  gap_iff check_e171b07aa5df_59 e
example : tests check_e171b07aa5df_59 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第九条（节选）　建设单位在办理建设工程施工许可手续前，城乡建设主管部门应当告知其按照国家《建设工程文件归档整理规范》，
说明与告知内容核对
-/
def check_5c7b1c73ca37_9 : Rule := ⟨"建设单位在办理建设工程施工许可手续前，城乡建设主管部门", .explain, none, "告知", "其按照国家《建设工程文件归档整理规范》", []⟩
theorem rule_5c7b1c73ca37_9 (e : Evidence) :
    review check_5c7b1c73ca37_9 e = .unmet ↔ deficient check_5c7b1c73ca37_9 e :=
  gap_iff check_5c7b1c73ca37_9 e
example : tests check_5c7b1c73ca37_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第二十七条（节选）　对可能产生扬尘污染的建设项目，建设单位依法报批的建设项目的生态环境影响报告书、生态环境影响报告表应当包括扬尘污染防治内容。
明确事项核对
-/
def check_c779bbecc27a_27 : Rule := ⟨"对可能产生扬尘污染的建设项目，建设单位依法报批的建设项目的生态环境影响报告书、生态环境影响报告表", .specify, none, "包括", "扬尘污染防治内容", []⟩
theorem rule_c779bbecc27a_27 (e : Evidence) :
    review check_c779bbecc27a_27 e = .unmet ↔ deficient check_c779bbecc27a_27 e :=
  gap_iff check_c779bbecc27a_27 e
example : tests check_c779bbecc27a_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二十二条（节选）　承包、租赁合同中应当明确固定资产的维护和管理责任。
明确事项核对
-/
def check_d3bbc6e4d1fc_22 : Rule := ⟨"承包、租赁合同中", .specify, none, "明确", "固定资产的维护和管理责任", []⟩
theorem rule_d3bbc6e4d1fc_22 (e : Evidence) :
    review check_d3bbc6e4d1fc_22 e = .unmet ↔ deficient check_d3bbc6e4d1fc_22 e :=
  gap_iff check_d3bbc6e4d1fc_22 e
example : tests check_d3bbc6e4d1fc_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十七条（节选）　寄存时，双方应当签订书面合同，
签署事项核对
-/
def check_ccc88742b8a6_17 : Rule := ⟨"寄存时，双方", .sign, none, "签订", "书面合同", []⟩
theorem rule_ccc88742b8a6_17 (e : Evidence) :
    review check_ccc88742b8a6_17 e = .unmet ↔ deficient check_ccc88742b8a6_17 e :=
  gap_iff check_ccc88742b8a6_17 e
example : tests check_ccc88742b8a6_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
