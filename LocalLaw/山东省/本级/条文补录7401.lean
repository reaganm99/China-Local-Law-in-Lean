import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第十条（节选）　各级人民政府及有关部门对在义务教育实施工作中做出突出贡献的社会组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_98ff8c4e68c3_10 : Rule :=
  ⟨"各级人民政府及有关部门对在义务教育实施工作中做出突出贡献的社会组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_98ff8c4e68c3_10 (e : Evidence) :
    review check_98ff8c4e68c3_10 e = .matched ↔ confirmed check_98ff8c4e68c3_10 e :=
  matched_iff check_98ff8c4e68c3_10 e
example : tests check_98ff8c4e68c3_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第七十五条（节选）　社会组织或者个人依法举办的民办学校实施义务教育的，依照《中华人民共和国民办教育促进法》和有关法律、法规规定执行；
明列依据与办理记录核对
-/
def check_98ff8c4e68c3_75 : Rule :=
  ⟨"社会组织或者个人依法举办的民办学校实施义务教育的，", .record, .rule, "依照《中华人民共和国民办教育促进法》和有关法律、法规规定", "执行"⟩
theorem rule_98ff8c4e68c3_75 (e : Evidence) :
    review check_98ff8c4e68c3_75 e = .matched ↔ confirmed check_98ff8c4e68c3_75 e :=
  matched_iff check_98ff8c4e68c3_75 e
example : tests check_98ff8c4e68c3_75 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第五十条（节选）　设立中外合资、合作人力资源服务机构或者从事对外劳务合作活动的，依照有关法律、行政法规和国家有关规定执行。
明列依据与办理记录核对
-/
def check_f5bceec54f28_50 : Rule :=
  ⟨"设立中外合资、合作人力资源服务机构或者从事对外劳务合作活动的，", .record, .rule, "依照有关法律、行政法规和国家有关规定", "执行"⟩
theorem rule_f5bceec54f28_50 (e : Evidence) :
    review check_f5bceec54f28_50 e = .matched ↔ confirmed check_f5bceec54f28_50 e :=
  matched_iff check_f5bceec54f28_50 e
example : tests check_f5bceec54f28_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第七条（节选）　省人民代表大会常务委员会讨论、决定重大事项，依照《山东省人民代表大会常务委员会议事规则》和有关法律、法规的规定办理。
明列依据与办理记录核对
-/
def check_015d39ae1895_7 : Rule :=
  ⟨"省人民代表大会常务委员会讨论、决定重大事项，", .record, .rule, "依照《山东省人民代表大会常务委员会议事规则》和有关法律、法规的规定", "办理"⟩
theorem rule_015d39ae1895_7 (e : Evidence) :
    review check_015d39ae1895_7 e = .matched ↔ confirmed check_015d39ae1895_7 e :=
  matched_iff check_015d39ae1895_7 e
example : tests check_015d39ae1895_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第九条（节选）　重大事项以报告形式提出的，依照《山东省人民代表大会常务委员会议事规则》第四章关于报告的听取和审议的规定办理；
明列依据与办理记录核对
-/
def check_015d39ae1895_9 : Rule :=
  ⟨"重大事项以报告形式提出的，", .record, .rule, "依照《山东省人民代表大会常务委员会议事规则》第四章关于报告的听取和审议的规定", "办理"⟩
theorem rule_015d39ae1895_9 (e : Evidence) :
    review check_015d39ae1895_9 e = .matched ↔ confirmed check_015d39ae1895_9 e :=
  matched_iff check_015d39ae1895_9 e
example : tests check_015d39ae1895_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十七条（节选）　列入常务委员会会议议程的地方性法规案，依照《山东省地方立法条例》的规定办理。
明列依据与办理记录核对
-/
def check_0328901fc30f_17 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，", .record, .rule, "依照《山东省地方立法条例》的规定", "办理"⟩
theorem rule_0328901fc30f_17 (e : Evidence) :
    review check_0328901fc30f_17 e = .matched ↔ confirmed check_0328901fc30f_17 e :=
  matched_iff check_0328901fc30f_17 e
example : tests check_0328901fc30f_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第十七条（节选）　国家出资企业的改制、关联交易、资产评估、国有资产转让等重大事项依照《中华人民共和国企业国有资产法》的规定执行。
明列依据与办理记录核对
-/
def check_d4ffc7ba2a70_17 : Rule :=
  ⟨"国家出资企业的改制、关联交易、资产评估、国有资产转让等重大事项", .record, .rule, "依照《中华人民共和国企业国有资产法》的规定", "执行"⟩
theorem rule_d4ffc7ba2a70_17 (e : Evidence) :
    review check_d4ffc7ba2a70_17 e = .matched ↔ confirmed check_d4ffc7ba2a70_17 e :=
  matched_iff check_d4ffc7ba2a70_17 e
example : tests check_d4ffc7ba2a70_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第四十六条（节选）　村道的路政管理，按照《山东省农村公路条例》的规定执行。
明列依据与办理记录核对
-/
def check_2dc39b38b2df_46 : Rule :=
  ⟨"村道的路政管理，", .record, .rule, "按照《山东省农村公路条例》的规定", "执行"⟩
theorem rule_2dc39b38b2df_46 (e : Evidence) :
    review check_2dc39b38b2df_46 e = .matched ↔ confirmed check_2dc39b38b2df_46 e :=
  matched_iff check_2dc39b38b2df_46 e
example : tests check_2dc39b38b2df_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第四十二条（节选）　县道、乡道的保护管理依照《公路安全保护条例》《山东省公路路政条例》的规定执行。
明列依据与办理记录核对
-/
def check_c8ff79c0c7bf_42 : Rule :=
  ⟨"县道、乡道的保护管理", .record, .rule, "依照《公路安全保护条例》《山东省公路路政条例》的规定", "执行"⟩
theorem rule_c8ff79c0c7bf_42 (e : Evidence) :
    review check_c8ff79c0c7bf_42 e = .matched ↔ confirmed check_c8ff79c0c7bf_42 e :=
  matched_iff check_c8ff79c0c7bf_42 e
example : tests check_c8ff79c0c7bf_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第六条（节选）　教育、卫生和计划生育、科学技术、文化等部门按照职责分工，做好劳动人事争议调解仲裁的相关工作。
明列依据与办理记录核对
-/
def check_ad20becafe1b_6 : Rule :=
  ⟨"教育、卫生和计划生育、科学技术、文化等部门", .record, .division, "按照职责分工", "做好劳动人事争议调解仲裁的相关工作"⟩
theorem rule_ad20becafe1b_6 (e : Evidence) :
    review check_ad20becafe1b_6 e = .matched ↔ confirmed check_ad20becafe1b_6 e :=
  matched_iff check_ad20becafe1b_6 e
example : tests check_ad20becafe1b_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第六条（节选）　评估论证结果按照规定报省住房城乡建设主管部门。
明列依据与办理记录核对
-/
def check_0e7762a63ea7_6 : Rule :=
  ⟨"评估论证结果", .record, .rule, "按照规定", "报省住房城乡建设主管部门"⟩
theorem rule_0e7762a63ea7_6 (e : Evidence) :
    review check_0e7762a63ea7_6 e = .matched ↔ confirmed check_0e7762a63ea7_6 e :=
  matched_iff check_0e7762a63ea7_6 e
example : tests check_0e7762a63ea7_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十二条（节选）　投票时，选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_1e09e07284c3_42 : Rule :=
  ⟨"投票时，选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_1e09e07284c3_42 (e : Evidence) :
    review check_1e09e07284c3_42 e = .matched ↔ confirmed check_1e09e07284c3_42 e :=
  matched_iff check_1e09e07284c3_42 e
example : tests check_1e09e07284c3_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第十一条（节选）　外国籍交通运输工具临时进出非开放口岸的报批程序，按国家有关规定办理。
明列依据与办理记录核对
-/
def check_f9bad2dc8c42_11 : Rule :=
  ⟨"外国籍交通运输工具临时进出非开放口岸的报批程序，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_f9bad2dc8c42_11 (e : Evidence) :
    review check_f9bad2dc8c42_11 e = .matched ↔ confirmed check_f9bad2dc8c42_11 e :=
  matched_iff check_f9bad2dc8c42_11 e
example : tests check_f9bad2dc8c42_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第五条（节选）　人民代表大会专门委员会、常务委员会工作机构按照职责分工，承担相关规范性文件的审查工作。
明列依据与办理记录核对
-/
def check_3e603cd6703c_5 : Rule :=
  ⟨"人民代表大会专门委员会、常务委员会工作机构", .record, .division, "按照职责分工", "承担相关规范性文件的审查工作"⟩
theorem rule_3e603cd6703c_5 (e : Evidence) :
    review check_3e603cd6703c_5 e = .matched ↔ confirmed check_3e603cd6703c_5 e :=
  matched_iff check_3e603cd6703c_5 e
example : tests check_3e603cd6703c_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七十八条（节选）　省人民代表大会有关专门委员会、常务委员会工作机构可以根据工作需要，对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估。
明列依据与可选行为核对
-/
def check_0a3ad8d73c99_78 : Rule :=
  ⟨"省人民代表大会有关专门委员会、常务委员会工作机构", .option, .need, "根据工作需要", "对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估"⟩
theorem rule_0a3ad8d73c99_78 (e : Evidence) :
    review check_0a3ad8d73c99_78 e = .matched ↔ confirmed check_0a3ad8d73c99_78 e :=
  matched_iff check_0a3ad8d73c99_78 e
example : tests check_0a3ad8d73c99_78 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十二条（节选）　城乡规划主管部门依据控制性详细规划，提出划拨用地规划条件，
明列依据与办理记录核对
-/
def check_7633544400d9_42 : Rule :=
  ⟨"城乡规划主管部门", .record, .plan, "依据控制性详细规划", "提出划拨用地规划条件"⟩
theorem rule_7633544400d9_42 (e : Evidence) :
    review check_7633544400d9_42 e = .matched ↔ confirmed check_7633544400d9_42 e :=
  matched_iff check_7633544400d9_42 e
example : tests check_7633544400d9_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第六十一条（节选）　学生在学校学习、生活期间受到人身损害的，依照民事法律规定确定学校责任；
明列依据与办理记录核对
-/
def check_a9a199b748f7_61 : Rule :=
  ⟨"学生在学校学习、生活期间受到人身损害的，", .record, .rule, "依照民事法律规定", "确定学校责任"⟩
theorem rule_a9a199b748f7_61 (e : Evidence) :
    review check_a9a199b748f7_61 e = .matched ↔ confirmed check_a9a199b748f7_61 e :=
  matched_iff check_a9a199b748f7_61 e
example : tests check_a9a199b748f7_61 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第五十二条（节选）　学生在体育课、体育竞赛和课外体育活动中受到人身损害的，依照民事法律的规定确定责任。
明列依据与办理记录核对
-/
def check_a63d5fe1ef8c_52 : Rule :=
  ⟨"学生在体育课、体育竞赛和课外体育活动中受到人身损害的，", .record, .rule, "依照民事法律的规定", "确定责任"⟩
theorem rule_a63d5fe1ef8c_52 (e : Evidence) :
    review check_a63d5fe1ef8c_52 e = .matched ↔ confirmed check_a63d5fe1ef8c_52 e :=
  matched_iff check_a63d5fe1ef8c_52 e
example : tests check_a63d5fe1ef8c_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十八条（节选）　出版公开发行的宗教出版物，按照国家出版管理规定办理。
明列依据与办理记录核对
-/
def check_7c497a7af6eb_38 : Rule :=
  ⟨"出版公开发行的宗教出版物，", .record, .rule, "按照国家出版管理规定", "办理"⟩
theorem rule_7c497a7af6eb_38 (e : Evidence) :
    review check_7c497a7af6eb_38 e = .matched ↔ confirmed check_7c497a7af6eb_38 e :=
  matched_iff check_7c497a7af6eb_38 e
example : tests check_7c497a7af6eb_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十四条（节选）　土地承包经营权的首次登记、变更登记、转移登记和注销登记，按照国家不动产登记的有关规定执行。
明列依据与办理记录核对
-/
def check_8d42223c7d3d_24 : Rule :=
  ⟨"土地承包经营权的首次登记、变更登记、转移登记和注销登记，", .record, .rule, "按照国家不动产登记的有关规定", "执行"⟩
theorem rule_8d42223c7d3d_24 (e : Evidence) :
    review check_8d42223c7d3d_24 e = .matched ↔ confirmed check_8d42223c7d3d_24 e :=
  matched_iff check_8d42223c7d3d_24 e
example : tests check_8d42223c7d3d_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第三十八条（节选）　残疾人取得培训合格证书的，按照有关规定享受培训补贴。
明列依据与办理记录核对
-/
def check_e6aa27b1e2a6_38 : Rule :=
  ⟨"残疾人取得培训合格证书的，", .record, .rule, "按照有关规定", "享受培训补贴"⟩
theorem rule_e6aa27b1e2a6_38 (e : Evidence) :
    review check_e6aa27b1e2a6_38 e = .matched ↔ confirmed check_e6aa27b1e2a6_38 e :=
  matched_iff check_e6aa27b1e2a6_38 e
example : tests check_e6aa27b1e2a6_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十九条（节选）　对符合条件的重度残疾人，按照规定发放重度残疾人护理补贴；
明列依据与办理记录核对
-/
def check_e6aa27b1e2a6_49 : Rule :=
  ⟨"对符合条件的重度残疾人，", .record, .rule, "按照规定", "发放重度残疾人护理补贴"⟩
theorem rule_e6aa27b1e2a6_49 (e : Evidence) :
    review check_e6aa27b1e2a6_49 e = .matched ↔ confirmed check_e6aa27b1e2a6_49 e :=
  matched_iff check_e6aa27b1e2a6_49 e
example : tests check_e6aa27b1e2a6_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第十四条（节选）　国家建设征用集体所有已用于养殖的水域、滩涂，按照国家、省有关征用耕地的补偿规定给予补偿。
明列依据与办理记录核对
-/
def check_18009cbf8e22_14 : Rule :=
  ⟨"国家建设征用集体所有已用于养殖的水域、滩涂，", .record, .rule, "按照国家、省有关征用耕地的补偿规定", "给予补偿"⟩
theorem rule_18009cbf8e22_14 (e : Evidence) :
    review check_18009cbf8e22_14 e = .matched ↔ confirmed check_18009cbf8e22_14 e :=
  matched_iff check_18009cbf8e22_14 e
example : tests check_18009cbf8e22_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第三十三条（节选）　建设单位或者个人应当按照要求进行整改。
明列依据与办理记录核对
-/
def check_6d8e39b17234_33 : Rule :=
  ⟨"建设单位或者个人", .duty, .requirement, "按照要求", "进行整改"⟩
theorem rule_6d8e39b17234_33 (e : Evidence) :
    review check_6d8e39b17234_33 e = .matched ↔ confirmed check_6d8e39b17234_33 e :=
  matched_iff check_6d8e39b17234_33 e
example : tests check_6d8e39b17234_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第十六条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_bc1e5508ad48_16 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_bc1e5508ad48_16 (e : Evidence) :
    review check_bc1e5508ad48_16 e = .matched ↔ confirmed check_bc1e5508ad48_16 e :=
  matched_iff check_bc1e5508ad48_16 e
example : tests check_bc1e5508ad48_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第五十九条（节选）　县级以上人民政府及其有关部门对符合发展导向的数字经济重点项目，按照有关规定保障项目合理用地需求，
明列依据与办理记录核对
-/
def check_81e5af9cff7a_59 : Rule :=
  ⟨"县级以上人民政府及其有关部门对符合发展导向的数字经济重点项目，", .record, .rule, "按照有关规定", "保障项目合理用地需求"⟩
theorem rule_81e5af9cff7a_59 (e : Evidence) :
    review check_81e5af9cff7a_59 e = .matched ↔ confirmed check_81e5af9cff7a_59 e :=
  matched_iff check_81e5af9cff7a_59 e
example : tests check_81e5af9cff7a_59 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十五条（节选）　各级文物保护单位分别由省人民政府和设区的市、县（市、区）人民政府区别情况，按照规定设置专门机构或者明确专人负责管理。
明列依据与办理记录核对
-/
def check_bf4fbe9dcf81_15 : Rule :=
  ⟨"各级文物保护单位分别由省人民政府和设区的市、县（市、区）人民政府区别情况，", .record, .rule, "按照规定", "设置专门机构或者明确专人负责管理"⟩
theorem rule_bf4fbe9dcf81_15 (e : Evidence) :
    review check_bf4fbe9dcf81_15 e = .matched ↔ confirmed check_bf4fbe9dcf81_15 e :=
  matched_iff check_bf4fbe9dcf81_15 e
example : tests check_bf4fbe9dcf81_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第四条（节选）　发展改革、经济和信息化、国土资源、住房城乡建设、城乡规划、环境保护等有关部门按照职责分工做好气象设施和气象探测环境保护的有关工作。
明列依据与办理记录核对
-/
def check_ccd185ade6df_4 : Rule :=
  ⟨"发展改革、经济和信息化、国土资源、住房城乡建设、城乡规划、环境保护等有关部门", .record, .division, "按照职责分工", "做好气象设施和气象探测环境保护的有关工作"⟩
theorem rule_ccd185ade6df_4 (e : Evidence) :
    review check_ccd185ade6df_4 e = .matched ↔ confirmed check_ccd185ade6df_4 e :=
  matched_iff check_ccd185ade6df_4 e
example : tests check_ccd185ade6df_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第十一条（节选）　(六)按照规定对法治宣传教育工作情况进行考核、表彰和奖励；
明列依据与办理记录核对
-/
def check_4a81bc7ce7e2_11 : Rule :=
  ⟨"(六)", .record, .rule, "按照规定", "对法治宣传教育工作情况进行考核、表彰和奖励"⟩
theorem rule_4a81bc7ce7e2_11 (e : Evidence) :
    review check_4a81bc7ce7e2_11 e = .matched ↔ confirmed check_4a81bc7ce7e2_11 e :=
  matched_iff check_4a81bc7ce7e2_11 e
example : tests check_4a81bc7ce7e2_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第二十三条（节选）　需要进行招标投标的测绘地理信息项目，依照招标投标和政府采购的法律、法规规定执行。
明列依据与办理记录核对
-/
def check_c01ec17fe3ce_23 : Rule :=
  ⟨"需要进行招标投标的测绘地理信息项目，", .record, .rule, "依照招标投标和政府采购的法律、法规规定", "执行"⟩
theorem rule_c01ec17fe3ce_23 (e : Evidence) :
    review check_c01ec17fe3ce_23 e = .matched ↔ confirmed check_c01ec17fe3ce_23 e :=
  matched_iff check_c01ec17fe3ce_23 e
example : tests check_c01ec17fe3ce_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十五条（节选）　经营者提供商品或者服务，应当依照法律、法规和本条例的规定履行义务。
明列依据与办理记录核对
-/
def check_4ff885f9e29d_15 : Rule :=
  ⟨"经营者提供商品或者服务，", .duty, .rule, "依照法律、法规和本条例的规定", "履行义务"⟩
theorem rule_4ff885f9e29d_15 (e : Evidence) :
    review check_4ff885f9e29d_15 e = .matched ↔ confirmed check_4ff885f9e29d_15 e :=
  matched_iff check_4ff885f9e29d_15 e
example : tests check_4ff885f9e29d_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第八条（节选）　发电设施、变电设施、电力线路设施及其有关辅助设施的保护范围依照国务院《电力设施保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_eb386d22c9e8_8 : Rule :=
  ⟨"发电设施、变电设施、电力线路设施及其有关辅助设施的保护范围", .record, .rule, "依照国务院《电力设施保护条例》的规定", "执行"⟩
theorem rule_eb386d22c9e8_8 (e : Evidence) :
    review check_eb386d22c9e8_8 e = .matched ↔ confirmed check_eb386d22c9e8_8 e :=
  matched_iff check_eb386d22c9e8_8 e
example : tests check_eb386d22c9e8_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第九条（节选）　电力线路保护区依照国务院《电力设施保护条例》等国家有关规定确定。
明列依据与办理记录核对
-/
def check_eb386d22c9e8_9 : Rule :=
  ⟨"电力线路保护区", .record, .rule, "依照国务院《电力设施保护条例》等国家有关规定", "确定"⟩
theorem rule_eb386d22c9e8_9 (e : Evidence) :
    review check_eb386d22c9e8_9 e = .matched ↔ confirmed check_eb386d22c9e8_9 e :=
  matched_iff check_eb386d22c9e8_9 e
example : tests check_eb386d22c9e8_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第九条（节选）　省级各预算部门、单位应当按照《中华人民共和国预算法》和有关法律、法规的规定，在省政府规定的时间内完成本部门、单位的预算草案编制工作。
明列依据与办理记录核对
-/
def check_effea198ecce_9 : Rule :=
  ⟨"省级各预算部门、单位", .duty, .rule, "按照《中华人民共和国预算法》和有关法律、法规的规定", "在省政府规定的时间内完成本部门、单位的预算草案编制工作"⟩
theorem rule_effea198ecce_9 (e : Evidence) :
    review check_effea198ecce_9 e = .matched ↔ confirmed check_effea198ecce_9 e :=
  matched_iff check_effea198ecce_9 e
example : tests check_effea198ecce_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第二十七条（节选）　省人民代表大会代表和省人大常委会组成人员依照法定程序，对预算、预算执行、预算变更和决算中的有关问题提出质询案，
明列依据与办理记录核对
-/
def check_effea198ecce_27 : Rule :=
  ⟨"省人民代表大会代表和省人大常委会组成人员", .record, .process, "依照法定程序", "对预算、预算执行、预算变更和决算中的有关问题提出质询案"⟩
theorem rule_effea198ecce_27 (e : Evidence) :
    review check_effea198ecce_27 e = .matched ↔ confirmed check_effea198ecce_27 e :=
  matched_iff check_effea198ecce_27 e
example : tests check_effea198ecce_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第六十三条（节选）　转基因植物品种的选育、试验、审定、生产经营、推广工作以及种子进出口和对外合作，依照国家有关法律、行政法规规定执行。
明列依据与办理记录核对
-/
def check_d9e5e12fe0d8_63 : Rule :=
  ⟨"转基因植物品种的选育、试验、审定、生产经营、推广工作以及种子进出口和对外合作，", .record, .rule, "依照国家有关法律、行政法规规定", "执行"⟩
theorem rule_d9e5e12fe0d8_63 (e : Evidence) :
    review check_d9e5e12fe0d8_63 e = .matched ↔ confirmed check_d9e5e12fe0d8_63 e :=
  matched_iff check_d9e5e12fe0d8_63 e
example : tests check_d9e5e12fe0d8_63 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第二十五条（节选）　对在科学技术活动中做出突出贡献的科学技术协会及其所属学会、协会、研究会、科学技术协会基层组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_cdb8732df41e_25 : Rule :=
  ⟨"对在科学技术活动中做出突出贡献的科学技术协会及其所属学会、协会、研究会、科学技术协会基层组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_cdb8732df41e_25 (e : Evidence) :
    review check_cdb8732df41e_25 e = .matched ↔ confirmed check_cdb8732df41e_25 e :=
  matched_iff check_cdb8732df41e_25 e
example : tests check_cdb8732df41e_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第九条（节选）　县级以上人民政府和有关部门对在精神卫生工作中作出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_2ea357cf28ea_9 : Rule :=
  ⟨"县级以上人民政府和有关部门对在精神卫生工作中作出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_2ea357cf28ea_9 (e : Evidence) :
    review check_2ea357cf28ea_9 e = .matched ↔ confirmed check_2ea357cf28ea_9 e :=
  matched_iff check_2ea357cf28ea_9 e
example : tests check_2ea357cf28ea_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第九条（节选）　县级以上人民政府对在保护传承红色文化工作中做出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_da4d6a09815e_9 : Rule :=
  ⟨"县级以上人民政府对在保护传承红色文化工作中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_da4d6a09815e_9 (e : Evidence) :
    review check_da4d6a09815e_9 e = .matched ↔ confirmed check_da4d6a09815e_9 e :=
  matched_iff check_da4d6a09815e_9 e
example : tests check_da4d6a09815e_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第九条（节选）　县级以上人民政府对在非化石能源开发、节能管理、节能科学技术研究和推广应用中取得显著成绩以及检举严重浪费能源行为的单位和个人，按照有关规定给予表扬和奖励。
明列依据与办理记录核对
-/
def check_62624f09fc8b_9 : Rule :=
  ⟨"县级以上人民政府对在非化石能源开发、节能管理、节能科学技术研究和推广应用中取得显著成绩以及检举严重浪费能源行为的单位和个人，", .record, .rule, "按照有关规定", "给予表扬和奖励"⟩
theorem rule_62624f09fc8b_9 (e : Evidence) :
    review check_62624f09fc8b_9 e = .matched ↔ confirmed check_62624f09fc8b_9 e :=
  matched_iff check_62624f09fc8b_9 e
example : tests check_62624f09fc8b_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十三条（节选）　著作权的保护期限依照著作权法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_db26ec271489_13 : Rule :=
  ⟨"著作权的保护期限", .record, .rule, "依照著作权法律、法规的规定", "执行"⟩
theorem rule_db26ec271489_13 (e : Evidence) :
    review check_db26ec271489_13 e = .matched ↔ confirmed check_db26ec271489_13 e :=
  matched_iff check_db26ec271489_13 e
example : tests check_db26ec271489_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十六条（节选）　向见义勇为基金会捐赠的单位和个人，按照有关规定享受税收优惠。
明列依据与办理记录核对
-/
def check_0e08a8f891a9_36 : Rule :=
  ⟨"向见义勇为基金会捐赠的单位和个人，", .record, .rule, "按照有关规定", "享受税收优惠"⟩
theorem rule_0e08a8f891a9_36 (e : Evidence) :
    review check_0e08a8f891a9_36 e = .matched ↔ confirmed check_0e08a8f891a9_36 e :=
  matched_iff check_0e08a8f891a9_36 e
example : tests check_0e08a8f891a9_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十六条（节选）　交通运输主管部门或者其他有关部门应当根据出租汽车客运发展规划，综合考虑出租汽车客运市场供求状况，
明列依据与办理记录核对
-/
def check_9086c9792e3b_26 : Rule :=
  ⟨"交通运输主管部门或者其他有关部门", .duty, .plan, "根据出租汽车客运发展规划", "综合考虑出租汽车客运市场供求状况"⟩
theorem rule_9086c9792e3b_26 (e : Evidence) :
    review check_9086c9792e3b_26 e = .matched ↔ confirmed check_9086c9792e3b_26 e :=
  matched_iff check_9086c9792e3b_26 e
example : tests check_9086c9792e3b_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十三条（节选）　铁路线路安全保护区的范围、划定、公告等，依照《铁路安全管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_643007594580_23 : Rule :=
  ⟨"铁路线路安全保护区的范围、划定、公告等，", .record, .rule, "依照《铁路安全管理条例》的规定", "执行"⟩
theorem rule_643007594580_23 (e : Evidence) :
    review check_643007594580_23 e = .matched ↔ confirmed check_643007594580_23 e :=
  matched_iff check_643007594580_23 e
example : tests check_643007594580_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十七条（节选）　国内货物进入保税港区视同出口，按照规定实行退免税；
明列依据与办理记录核对
-/
def check_39e54b726faf_27 : Rule :=
  ⟨"国内货物进入保税港区视同出口，", .record, .rule, "按照规定", "实行退免税"⟩
theorem rule_39e54b726faf_27 (e : Evidence) :
    review check_39e54b726faf_27 e = .matched ↔ confirmed check_39e54b726faf_27 e :=
  matched_iff check_39e54b726faf_27 e
example : tests check_39e54b726faf_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十条（节选）　保税港区内企业的外汇收支，按国家外汇管理的有关规定执行。
明列依据与办理记录核对
-/
def check_39e54b726faf_30 : Rule :=
  ⟨"保税港区内企业的外汇收支，", .record, .rule, "按国家外汇管理的有关规定", "执行"⟩
theorem rule_39e54b726faf_30 (e : Evidence) :
    review check_39e54b726faf_30 e = .matched ↔ confirmed check_39e54b726faf_30 e :=
  matched_iff check_39e54b726faf_30 e
example : tests check_39e54b726faf_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
