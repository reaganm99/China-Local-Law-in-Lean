import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四十六条（节选）　依法需要采取限制人身自由强制措施的，应当严格依照法定条件和法定程序进行。
分句条件义务
-/
def check_51c0390a6eaf_46 : Branch := ⟨.d, "依法需要采取限制人身自由强制措施的", "", "严格依照法定条件和法定程序进行", ""⟩
theorem rule_51c0390a6eaf_46 (e) :
    evaluate check_51c0390a6eaf_46 e = .opposed ↔ Violated check_51c0390a6eaf_46 e :=
  conflict_iff _ _
example : tests check_51c0390a6eaf_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第四十二条（节选）　残缺破损的，应当及时修复；
分句条件义务
-/
def check_83908b107ac3_42 : Branch := ⟨.d, "残缺破损的", "", "及时修复", ""⟩
theorem rule_83908b107ac3_42 (e) :
    evaluate check_83908b107ac3_42 e = .opposed ↔ Violated check_83908b107ac3_42 e :=
  conflict_iff _ _
example : tests check_83908b107ac3_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第十一条（节选）　确需用于其他建设的，应当报经市人民政府同意。
分句条件义务
-/
def check_ff61b9dc1ac9_11 : Branch := ⟨.d, "确需用于其他建设的", "", "报经市人民政府同意", ""⟩
theorem rule_ff61b9dc1ac9_11 (e) :
    evaluate check_ff61b9dc1ac9_11 e = .opposed ↔ Violated check_ff61b9dc1ac9_11 e :=
  conflict_iff _ _
example : tests check_ff61b9dc1ac9_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第二十条（节选）　开发利用城市绿地地下空间的，应当符合国家有关建设规范，不得影响城市绿地内树木花草正常生长和绿地使用功能。
条件下的义务与禁止
-/
def check_ff61b9dc1ac9_20 : Branch := ⟨.db, "开发利用城市绿地地下空间的", "", "符合国家有关建设规范", "影响城市绿地内树木花草正常生长和绿地使用功能"⟩
theorem rule_ff61b9dc1ac9_20 (e) :
    evaluate check_ff61b9dc1ac9_20 e = .opposed ↔ Violated check_ff61b9dc1ac9_20 e :=
  conflict_iff _ _
example : tests check_ff61b9dc1ac9_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第二十四条（节选）　任何单位和个人不得擅自改变永久性绿地的用途，不得擅自缩小永久性绿地的范围。
两项禁止
-/
def check_ff61b9dc1ac9_24 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变永久性绿地的用途", "擅自缩小永久性绿地的范围"⟩
theorem rule_ff61b9dc1ac9_24 (e) :
    evaluate check_ff61b9dc1ac9_24 e = .opposed ↔ Violated check_ff61b9dc1ac9_24 e :=
  conflict_iff _ _
example : tests check_ff61b9dc1ac9_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第十一条（节选）　任何单位和个人应当尊重环境卫生工作人员，不得妨碍、阻挠其正常作业。
义务与禁止
-/
def check_4142b0dcd456_11 : Branch := ⟨.db, "", "任何单位和个人", "尊重环境卫生工作人员", "妨碍、阻挠其正常作业"⟩
theorem rule_4142b0dcd456_11 (e) :
    evaluate check_4142b0dcd456_11 e = .opposed ↔ Violated check_4142b0dcd456_11 e :=
  conflict_iff _ _
example : tests check_4142b0dcd456_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第五十四条（节选）　新区开发、旧区改建、住宅小区建设、道路拓建以及其他大型公用建筑建设时，应当按照规定的标准配套建设公共厕所、生活垃圾中转站等环境卫生设施，并与其主体工程同时设计、同时施工、同时投入使用。
条件下的两项义务
-/
def check_4142b0dcd456_54 : Branch := ⟨.dd, "新区开发、旧区改建、住宅小区建设、道路拓建以及其他大型公用建筑建设时", "", "按照规定的标准配套建设公共厕所、生活垃圾中转站等环境卫生设施", "与其主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_4142b0dcd456_54 (e) :
    evaluate check_4142b0dcd456_54 e = .opposed ↔ Violated check_4142b0dcd456_54 e :=
  conflict_iff _ _
example : tests check_4142b0dcd456_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六十条（节选）　在作出行政处罚决定之前，应当告知当事人拟作出行政处罚内容及事实、理由、依据，并告知当事人依法享有的陈述、申辩、要求听证等权利。
条件下的两项义务
-/
def check_4142b0dcd456_60 : Branch := ⟨.dd, "在作出行政处罚决定之前", "", "告知当事人拟作出行政处罚内容及事实、理由、依据", "告知当事人依法享有的陈述、申辩、要求听证等权利"⟩
theorem rule_4142b0dcd456_60 (e) :
    evaluate check_4142b0dcd456_60 e = .opposed ↔ Violated check_4142b0dcd456_60 e :=
  conflict_iff _ _
example : tests check_4142b0dcd456_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第八条（节选）　有关部门接到举报后，应当对举报内容及时调查核实、依法处理，并回复举报人。
条件下的两项义务
-/
def check_461c8651c8b6_8 : Branch := ⟨.dd, "有关部门接到举报后", "", "对举报内容及时调查核实、依法处理", "回复举报人"⟩
theorem rule_461c8651c8b6_8 (e) :
    evaluate check_461c8651c8b6_8 e = .opposed ↔ Violated check_461c8651c8b6_8 e :=
  conflict_iff _ _
example : tests check_461c8651c8b6_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十二条（节选）　公民应当关爱、尊重英雄模范、烈士、军人及其家属，不得侮辱英雄模范、烈士和军人。
义务与禁止
-/
def check_cc49fe915bac_22 : Branch := ⟨.db, "", "公民", "关爱、尊重英雄模范、烈士、军人及其家属", "侮辱英雄模范、烈士和军人"⟩
theorem rule_cc49fe915bac_22 (e) :
    evaluate check_cc49fe915bac_22 e = .opposed ↔ Violated check_cc49fe915bac_22 e :=
  conflict_iff _ _
example : tests check_cc49fe915bac_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十七条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持；
分句条件义务
-/
def check_cc49fe915bac_27 : Branch := ⟨.d, "志愿者参加志愿服务活动的", "所在单位", "给予支持", ""⟩
theorem rule_cc49fe915bac_27 (e) :
    evaluate check_cc49fe915bac_27 e = .opposed ↔ Violated check_cc49fe915bac_27 e :=
  conflict_iff _ _
example : tests check_cc49fe915bac_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十六条（节选）　因地下水开采造成地面沉降、塌陷等地质环境灾害时，城乡水务主管部门、自然资源和规划主管部门应当按照职责责令停止开采，采取补救措施。
分句条件义务
-/
def check_037a28b8c8f0_36 : Branch := ⟨.d, "因地下水开采造成地面沉降、塌陷等地质环境灾害时", "城乡水务主管部门、自然资源和规划主管部门", "按照职责责令停止开采，采取补救措施", ""⟩
theorem rule_037a28b8c8f0_36 (e) :
    evaluate check_037a28b8c8f0_36 e = .opposed ↔ Violated check_037a28b8c8f0_36 e :=
  conflict_iff _ _
example : tests check_037a28b8c8f0_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十六条（节选）　任何单位和个人不得破坏水质净化工程保护监测设施设备，不得损坏、擅自移动水质净化工程界标、宣传牌等保护标识。
两项禁止
-/
def check_037a28b8c8f0_46 : Branch := ⟨.bb, "", "任何单位和个人", "破坏水质净化工程保护监测设施设备", "损坏、擅自移动水质净化工程界标、宣传牌等保护标识"⟩
theorem rule_037a28b8c8f0_46 (e) :
    evaluate check_037a28b8c8f0_46 e = .opposed ↔ Violated check_037a28b8c8f0_46 e :=
  conflict_iff _ _
example : tests check_037a28b8c8f0_46 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第五十二条（节选）　因施工造成给排水管网损坏的，应当及时修复。
分句条件义务
-/
def check_037a28b8c8f0_52 : Branch := ⟨.d, "因施工造成给排水管网损坏的", "", "及时修复", ""⟩
theorem rule_037a28b8c8f0_52 (e) :
    evaluate check_037a28b8c8f0_52 e = .opposed ↔ Violated check_037a28b8c8f0_52 e :=
  conflict_iff _ _
example : tests check_037a28b8c8f0_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第十五条（节选）　有夜间住宿和营业情形的，应当加强夜间防火巡查。
分句条件义务
-/
def check_63a70e1be7d2_15 : Branch := ⟨.d, "有夜间住宿和营业情形的", "", "加强夜间防火巡查", ""⟩
theorem rule_63a70e1be7d2_15 (e) :
    evaluate check_63a70e1be7d2_15 e = .opposed ↔ Violated check_63a70e1be7d2_15 e :=
  conflict_iff _ _
example : tests check_63a70e1be7d2_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第二十条（节选）　新建、改建、扩建市政道路时，应当建设市政消火栓，并与市政道路同步设计、同步施工、同步投入使用。
条件下的两项义务
-/
def check_63a70e1be7d2_20 : Branch := ⟨.dd, "新建、改建、扩建市政道路时", "", "建设市政消火栓", "与市政道路同步设计、同步施工、同步投入使用"⟩
theorem rule_63a70e1be7d2_20 (e) :
    evaluate check_63a70e1be7d2_20 e = .opposed ↔ Violated check_63a70e1be7d2_20 e :=
  conflict_iff _ _
example : tests check_63a70e1be7d2_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第十一条（节选）　各级人民政府及有关部门应当严格执行湿地保护规划，不得违反规划批准建设项目或者进行其他开发建设活动。
义务与禁止
-/
def check_868d250f2187_11 : Branch := ⟨.db, "", "各级人民政府及有关部门", "严格执行湿地保护规划", "违反规划批准建设项目或者进行其他开发建设活动"⟩
theorem rule_868d250f2187_11 (e) :
    evaluate check_868d250f2187_11 e = .opposed ↔ Violated check_868d250f2187_11 e :=
  conflict_iff _ _
example : tests check_868d250f2187_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第十一条（节选）　建设单位在物业服务区域划定后，应当依法选聘前期物业服务人，签订书面物业服务合同；
分句条件义务
-/
def check_c8b7975faa86_11 : Branch := ⟨.d, "建设单位在物业服务区域划定后", "", "依法选聘前期物业服务人，签订书面物业服务合同", ""⟩
theorem rule_c8b7975faa86_11 (e) :
    evaluate check_c8b7975faa86_11 e = .opposed ↔ Violated check_c8b7975faa86_11 e :=
  conflict_iff _ _
example : tests check_c8b7975faa86_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第十七条（节选）　符合首次业主大会会议召开条件的，建设单位、前期物业服务人应当及时书面告知街道办事处、乡镇人民政府，并在物业服务区域内显著位置公告。
条件下的两项义务
-/
def check_c8b7975faa86_17 : Branch := ⟨.dd, "符合首次业主大会会议召开条件的", "建设单位、前期物业服务人", "及时书面告知街道办事处、乡镇人民政府", "在物业服务区域内显著位置公告"⟩
theorem rule_c8b7975faa86_17 (e) :
    evaluate check_c8b7975faa86_17 e = .opposed ↔ Violated check_c8b7975faa86_17 e :=
  conflict_iff _ _
example : tests check_c8b7975faa86_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第二十条（节选）　存在严重事故隐患的，应当及时告知电梯使用单位暂停使用电梯，并立即向特种设备安全监督管理部门报告。
条件下的两项义务
-/
def check_a42c22527636_20 : Branch := ⟨.dd, "存在严重事故隐患的", "", "及时告知电梯使用单位暂停使用电梯", "立即向特种设备安全监督管理部门报告"⟩
theorem rule_a42c22527636_20 (e) :
    evaluate check_a42c22527636_20 e = .opposed ↔ Violated check_a42c22527636_20 e :=
  conflict_iff _ _
example : tests check_a42c22527636_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
