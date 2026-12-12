import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_9a18f0e06cd7_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_9a18f0e06cd7_23 (e : Evidence) :
    review check_9a18f0e06cd7_23 e = .met ↔ fulfilled check_9a18f0e06cd7_23 e :=
  met_iff check_9a18f0e06cd7_23 e
example : tests check_9a18f0e06cd7_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第三十六条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_9a18f0e06cd7_36 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_9a18f0e06cd7_36 (e : Evidence) :
    review check_9a18f0e06cd7_36 e = .met ↔ fulfilled check_9a18f0e06cd7_36 e :=
  met_iff check_9a18f0e06cd7_36 e
example : tests check_9a18f0e06cd7_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，应当征求县（市、区）人民代表大会常务委员会和基层立法联系点的意见。
征求职责核对
-/
def check_9a18f0e06cd7_39 : Rule := ⟨"列入常务委员会会议议程的法规案，", .procedure, "征求", "县（市、区）人民代表大会常务委员会和基层立法联系点的意见"⟩
theorem rule_9a18f0e06cd7_39 (e : Evidence) :
    review check_9a18f0e06cd7_39 e = .met ↔ fulfilled check_9a18f0e06cd7_39 e :=
  met_iff check_9a18f0e06cd7_39 e
example : tests check_9a18f0e06cd7_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六条（节选）　市人民代表大会会议举行前，常务委员会应当组织市人民代表大会代表进行专题调研、集中视察，
组织职责核对
-/
def check_89354d4785b3_6 : Rule := ⟨"市人民代表大会会议举行前，常务委员会", .coordination, "组织", "市人民代表大会代表进行专题调研、集中视察"⟩
theorem rule_89354d4785b3_6 (e : Evidence) :
    review check_89354d4785b3_6 e = .met ↔ fulfilled check_89354d4785b3_6 e :=
  met_iff check_89354d4785b3_6 e
example : tests check_89354d4785b3_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第九条（节选）　市、区人民政府及有关部门应当加强历史文化名城保护的宣传教育，
加强工作力度核对
-/
def check_25f57fdafde8_9 : Rule := ⟨"市、区人民政府及有关部门", .strengthen, "加强", "历史文化名城保护的宣传教育"⟩
theorem rule_25f57fdafde8_9 (e : Evidence) :
    review check_25f57fdafde8_9 e = .met ↔ fulfilled check_25f57fdafde8_9 e :=
  met_iff check_25f57fdafde8_9 e
example : tests check_25f57fdafde8_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第十七条（节选）　确需修改的，应当征求有关部门、专家和公众的意见，
征求职责核对
-/
def check_25f57fdafde8_17 : Rule := ⟨"确需修改的，", .procedure, "征求", "有关部门、专家和公众的意见"⟩
theorem rule_25f57fdafde8_17 (e : Evidence) :
    review check_25f57fdafde8_17 e = .met ↔ fulfilled check_25f57fdafde8_17 e :=
  met_iff check_25f57fdafde8_17 e
example : tests check_25f57fdafde8_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二十八条（节选）　市自然资源和规划主管部门在批准之前应当征求历史文化名城保护管理机构、文物主管部门的意见。
征求职责核对
-/
def check_25f57fdafde8_28 : Rule := ⟨"市自然资源和规划主管部门在批准之前", .procedure, "征求", "历史文化名城保护管理机构、文物主管部门的意见"⟩
theorem rule_25f57fdafde8_28 (e : Evidence) :
    review check_25f57fdafde8_28 e = .met ↔ fulfilled check_25f57fdafde8_28 e :=
  met_iff check_25f57fdafde8_28 e
example : tests check_25f57fdafde8_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十六条（节选）　因特殊情况确需更改的，在依法报经批准前，市民政主管部门应当征求历史文化名城保护管理机构、文物主管部门的意见。
征求职责核对
-/
def check_25f57fdafde8_36 : Rule := ⟨"因特殊情况确需更改的，在依法报经批准前，市民政主管部门", .procedure, "征求", "历史文化名城保护管理机构、文物主管部门的意见"⟩
theorem rule_25f57fdafde8_36 (e : Evidence) :
    review check_25f57fdafde8_36 e = .met ↔ fulfilled check_25f57fdafde8_36 e :=
  met_iff check_25f57fdafde8_36 e
example : tests check_25f57fdafde8_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第九条（节选）　对地下热水边缘地带低温热水和温泉保护区内地下冷水的开发利用，也应当统筹规划、统一管理、合理利用。
统筹职责核对
-/
def check_dd06532b5e90_9 : Rule := ⟨"对地下热水边缘地带低温热水和温泉保护区内地下冷水的开发利用，也", .coordination, "统筹", "规划、统一管理、合理利用"⟩
theorem rule_dd06532b5e90_9 (e : Evidence) :
    review check_dd06532b5e90_9 e = .met ↔ fulfilled check_dd06532b5e90_9 e :=
  met_iff check_dd06532b5e90_9 e
example : tests check_dd06532b5e90_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第六条（节选）　企业事业单位和其他生产经营者负责本单位的大气污染防治工作，应当加强清洁生产管理，
加强工作力度核对
-/
def check_d6b2df6b6a33_6 : Rule := ⟨"企业事业单位和其他生产经营者负责本单位的大气污染防治工作，", .strengthen, "加强", "清洁生产管理"⟩
theorem rule_d6b2df6b6a33_6 (e : Evidence) :
    review check_d6b2df6b6a33_6 e = .met ↔ fulfilled check_d6b2df6b6a33_6 e :=
  met_iff check_d6b2df6b6a33_6 e
example : tests check_d6b2df6b6a33_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第十一条（节选）　市工业和信息化、教育等行政主管部门应当鼓励工艺美术大师、工艺美术名艺人等参与寿山石雕刻技艺教育教学，
鼓励职责核对
-/
def check_23bec4089733_11 : Rule := ⟨"市工业和信息化、教育等行政主管部门", .promotion, "鼓励", "工艺美术大师、工艺美术名艺人等参与寿山石雕刻技艺教育教学"⟩
theorem rule_23bec4089733_11 (e : Evidence) :
    review check_23bec4089733_11 e = .met ↔ fulfilled check_23bec4089733_11 e :=
  met_iff check_23bec4089733_11 e
example : tests check_23bec4089733_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二十条（节选）　县（市、区）文物行政主管部门对实行三级保护的摩崖石刻，应当组织开展文物认定。
组织开展职责核对
-/
def check_f727615c6232_20 : Rule := ⟨"县（市、区）文物行政主管部门对实行三级保护的摩崖石刻，", .combined, "组织开展", "文物认定"⟩
theorem rule_f727615c6232_20 (e : Evidence) :
    review check_f727615c6232_20 e = .met ↔ fulfilled check_f727615c6232_20 e :=
  met_iff check_f727615c6232_20 e
example : tests check_f727615c6232_20 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十四条（节选）　市、县（市、区）相关主管部门应当会同气象主管机构、应急管理部门监督检查重点单位履行气象灾害防御责任情况。
会同职责核对
-/
def check_f0340ce2a788_14 : Rule := ⟨"市、县（市、区）相关主管部门", .coordination, "会同", "气象主管机构、应急管理部门监督检查重点单位履行气象灾害防御责任情况"⟩
theorem rule_f0340ce2a788_14 (e : Evidence) :
    review check_f0340ce2a788_14 e = .met ↔ fulfilled check_f0340ce2a788_14 e :=
  met_iff check_f0340ce2a788_14 e
example : tests check_f0340ce2a788_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第十四条（节选）　确需修改的，应当征求有关部门、专家和公众的意见，
征求职责核对
-/
def check_04200050cec4_14 : Rule := ⟨"确需修改的，", .procedure, "征求", "有关部门、专家和公众的意见"⟩
theorem rule_04200050cec4_14 (e : Evidence) :
    review check_04200050cec4_14 e = .met ↔ fulfilled check_04200050cec4_14 e :=
  met_iff check_04200050cec4_14 e
example : tests check_04200050cec4_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当组织对海丝史迹承载的历史信息、艺术和科学价值，
组织职责核对
-/
def check_04200050cec4_23 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "对海丝史迹承载的历史信息、艺术和科学价值"⟩
theorem rule_04200050cec4_23 (e : Evidence) :
    review check_04200050cec4_23 e = .met ↔ fulfilled check_04200050cec4_23 e :=
  met_iff check_04200050cec4_23 e
example : tests check_04200050cec4_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第十五条（节选）　宗教和民间信仰活动场所应当加强消防水源、消防车通道等消防基础设施建设，
加强工作力度核对
-/
def check_31bbeea1599a_15 : Rule := ⟨"宗教和民间信仰活动场所", .strengthen, "加强", "消防水源、消防车通道等消防基础设施建设"⟩
theorem rule_31bbeea1599a_15 (e : Evidence) :
    review check_31bbeea1599a_15 e = .met ↔ fulfilled check_31bbeea1599a_15 e :=
  met_iff check_31bbeea1599a_15 e
example : tests check_31bbeea1599a_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第四十四条（节选）　文化和旅游主管部门应当指导督促歌舞厅、游戏厅、网吧等文化市场经营场所以及由其监督管理的旅行社、饭店、民宿等场所依法履行消防安全主体责任。
指导职责核对
-/
def check_31bbeea1599a_44 : Rule := ⟨"文化和旅游主管部门", .assistance, "指导", "督促歌舞厅、游戏厅、网吧等文化市场经营场所以及由其监督管理的旅行社、饭店、民宿等场所依法履行消防安全主体责任"⟩
theorem rule_31bbeea1599a_44 (e : Evidence) :
    review check_31bbeea1599a_44 e = .met ↔ fulfilled check_31bbeea1599a_44 e :=
  met_iff check_31bbeea1599a_44 e
example : tests check_31bbeea1599a_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十条（节选）　私营企业工会应当协助企业组织职工学习科学文化知识，
协助职责核对
-/
def check_5fb2c26f7de6_10 : Rule := ⟨"私营企业工会", .assistance, "协助", "企业组织职工学习科学文化知识"⟩
theorem rule_5fb2c26f7de6_10 (e : Evidence) :
    review check_5fb2c26f7de6_10 e = .met ↔ fulfilled check_5fb2c26f7de6_10 e :=
  met_iff check_5fb2c26f7de6_10 e
example : tests check_5fb2c26f7de6_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十一条（节选）　私营企业工会应当协助企业开展文化、体育活动，
协助职责核对
-/
def check_5fb2c26f7de6_11 : Rule := ⟨"私营企业工会", .assistance, "协助", "企业开展文化、体育活动"⟩
theorem rule_5fb2c26f7de6_11 (e : Evidence) :
    review check_5fb2c26f7de6_11 e = .met ↔ fulfilled check_5fb2c26f7de6_11 e :=
  met_iff check_5fb2c26f7de6_11 e
example : tests check_5fb2c26f7de6_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第十四条（节选）　市市场监督管理、工业和信息化等行政主管部门应当会同行业协会、脱胎漆器生产企业推动脱胎漆器行业有关标准的制定、完善和实施。
会同职责核对
-/
def check_2ad1c08051fc_14 : Rule := ⟨"市市场监督管理、工业和信息化等行政主管部门", .coordination, "会同", "行业协会、脱胎漆器生产企业推动脱胎漆器行业有关标准的制定、完善和实施"⟩
theorem rule_2ad1c08051fc_14 (e : Evidence) :
    review check_2ad1c08051fc_14 e = .met ↔ fulfilled check_2ad1c08051fc_14 e :=
  met_iff check_2ad1c08051fc_14 e
example : tests check_2ad1c08051fc_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第九条（节选）　在规划用地区域内，林业行政管理部门应当加强对防护林的管理和保护。
加强工作力度核对
-/
def check_e74110da441e_9 : Rule := ⟨"在规划用地区域内，林业行政管理部门", .strengthen, "加强", "对防护林的管理和保护"⟩
theorem rule_e74110da441e_9 (e : Evidence) :
    review check_e74110da441e_9 e = .met ↔ fulfilled check_e74110da441e_9 e :=
  met_iff check_e74110da441e_9 e
example : tests check_e74110da441e_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
