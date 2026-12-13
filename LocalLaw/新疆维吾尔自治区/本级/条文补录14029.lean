import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十五条（节选）　经调解，双方当事人达成一致的，专利工作部门应当制作调解协议书，并由双方当事人签名或者盖章；调解不成的，应当终止调解，并作出行政裁决。
两处明示条件及对应事项核对
-/
def check_eed0a35e25bf_25 : Rule :=
  ⟨"经调解，双方当事人达成一致的", "专利工作部门应当制作调解协议书，并由双方当事人签名或者盖章", "调解不成的", "应当终止调解，并作出行政裁决", .independent⟩
theorem rule_eed0a35e25bf_25 (e : Evidence) :
    ((review check_eed0a35e25bf_25 e).1 = .refer check_eed0a35e25bf_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eed0a35e25bf_25.first = .yes) ∧
    ((review check_eed0a35e25bf_25 e).2 = .refer check_eed0a35e25bf_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eed0a35e25bf_25.second = .yes ∧ additional check_eed0a35e25bf_25 e = .yes) :=
  review_iff check_eed0a35e25bf_25 e
set_option maxRecDepth 4096 in
example : tests check_eed0a35e25bf_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第四十二条（节选）　违反本条例第二十九条规定，县级以上人民政府及其有关部门未按照规定进行专利审议，导致技术盲目引进、重复研发、流失或者侵犯、滥用专利权的，由有关主管部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_eed0a35e25bf_42 : Rule :=
  ⟨"违反本条例第二十九条规定，县级以上人民政府及其有关部门未按照规定进行专利审议，导致技术盲目引进、重复研发、流失或者侵犯、滥用专利权的", "由有关主管部门责令限期改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_eed0a35e25bf_42 (e : Evidence) :
    ((review check_eed0a35e25bf_42 e).1 = .refer check_eed0a35e25bf_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eed0a35e25bf_42.first = .yes) ∧
    ((review check_eed0a35e25bf_42 e).2 = .refer check_eed0a35e25bf_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eed0a35e25bf_42.second = .yes ∧ additional check_eed0a35e25bf_42 e = .yes) :=
  review_iff check_eed0a35e25bf_42 e
set_option maxRecDepth 4096 in
example : tests check_eed0a35e25bf_42 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十四条（节选）　质询案以口头答复的，应当由受质询机关负责人到会答复；质询案以书面答复的，应当由受质询机关的负责人签署，由主席团印发会议或者印发提质询案的代表。
两处明示条件及对应事项核对
-/
def check_6407868738d0_24 : Rule :=
  ⟨"质询案以口头答复的", "应当由受质询机关负责人到会答复", "质询案以书面答复的", "应当由受质询机关的负责人签署，由主席团印发会议或者印发提质询案的代表", .independent⟩
theorem rule_6407868738d0_24 (e : Evidence) :
    ((review check_6407868738d0_24 e).1 = .refer check_6407868738d0_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6407868738d0_24.first = .yes) ∧
    ((review check_6407868738d0_24 e).2 = .refer check_6407868738d0_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6407868738d0_24.second = .yes ∧ additional check_6407868738d0_24 e = .yes) :=
  review_iff check_6407868738d0_24 e
set_option maxRecDepth 4096 in
example : tests check_6407868738d0_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十三条（节选）　闭会期间代表提出的议案，属于地方性法规案的，依照《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》的规定，可以先向自治区人民代表大会常务委员会提出；其他议案符合议案基本要求的，在下次大会会议举行时，送交大会秘书处，与会议期间提出的代表议案一并处理。
两处明示条件及对应事项核对
-/
def check_3f47d77c3759_13 : Rule :=
  ⟨"闭会期间代表提出的议案，属于地方性法规案的", "依照《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》的规定，可以先向自治区人民代表大会常务委员会提出", "其他议案符合议案基本要求的", "在下次大会会议举行时，送交大会秘书处，与会议期间提出的代表议案一并处理", .independent⟩
theorem rule_3f47d77c3759_13 (e : Evidence) :
    ((review check_3f47d77c3759_13 e).1 = .refer check_3f47d77c3759_13.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3f47d77c3759_13.first = .yes) ∧
    ((review check_3f47d77c3759_13 e).2 = .refer check_3f47d77c3759_13.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3f47d77c3759_13.second = .yes ∧ additional check_3f47d77c3759_13 e = .yes) :=
  review_iff check_3f47d77c3759_13 e
set_option maxRecDepth 4096 in
example : tests check_3f47d77c3759_13 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十九条（节选）　质询案以口头答复的，应当由受质询机关的主要负责人到会答复；质询案以书面答复的，应当由受质询机关的主要负责人签署，并由主任会议决定印发常务委员会会议或者提出质询案的常务委员会组成人员。
两处明示条件及对应事项核对
-/
def check_f9fdba8a2601_39 : Rule :=
  ⟨"质询案以口头答复的", "应当由受质询机关的主要负责人到会答复", "质询案以书面答复的", "应当由受质询机关的主要负责人签署，并由主任会议决定印发常务委员会会议或者提出质询案的常务委员会组成人员", .independent⟩
theorem rule_f9fdba8a2601_39 (e : Evidence) :
    ((review check_f9fdba8a2601_39 e).1 = .refer check_f9fdba8a2601_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f9fdba8a2601_39.first = .yes) ∧
    ((review check_f9fdba8a2601_39 e).2 = .refer check_f9fdba8a2601_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f9fdba8a2601_39.second = .yes ∧ additional check_f9fdba8a2601_39 e = .yes) :=
  review_iff check_f9fdba8a2601_39 e
set_option maxRecDepth 4096 in
example : tests check_f9fdba8a2601_39 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十七条（节选）　当事人书面申请的，应当提交人民调解申请书；当事人口头申请的，人民调解委员会应当填写人民调解受理登记表。
两处明示条件及对应事项核对
-/
def check_9d83558788e6_27 : Rule :=
  ⟨"当事人书面申请的", "应当提交人民调解申请书", "当事人口头申请的", "人民调解委员会应当填写人民调解受理登记表", .independent⟩
theorem rule_9d83558788e6_27 (e : Evidence) :
    ((review check_9d83558788e6_27 e).1 = .refer check_9d83558788e6_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d83558788e6_27.first = .yes) ∧
    ((review check_9d83558788e6_27 e).2 = .refer check_9d83558788e6_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d83558788e6_27.second = .yes ∧ additional check_9d83558788e6_27 e = .yes) :=
  review_iff check_9d83558788e6_27 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四十四条（节选）　人民调解委员会违反人民调解工作规定的，由设立单位给予批评教育、责令改正；情节严重的，由设立单位依法依规重组或者予以撤销。
程度条件与前段情形分开核对
-/
def check_9d83558788e6_44 : Rule :=
  ⟨"人民调解委员会违反人民调解工作规定的", "由设立单位给予批评教育、责令改正", "情节严重的", "由设立单位依法依规重组或者予以撤销", .degree⟩
theorem rule_9d83558788e6_44 (e : Evidence) :
    ((review check_9d83558788e6_44 e).1 = .refer check_9d83558788e6_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d83558788e6_44.first = .yes) ∧
    ((review check_9d83558788e6_44 e).2 = .refer check_9d83558788e6_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d83558788e6_44.second = .yes ∧ additional check_9d83558788e6_44 e = .yes) :=
  review_iff check_9d83558788e6_44 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_44 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四十六条（节选）　国家机关及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法违纪行为，情节轻微的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法依纪给予处分。
程度条件与前段情形分开核对
-/
def check_9d83558788e6_46 : Rule :=
  ⟨"国家机关及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法违纪行为，情节轻微的", "由有权机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法依纪给予处分", .degree⟩
theorem rule_9d83558788e6_46 (e : Evidence) :
    ((review check_9d83558788e6_46 e).1 = .refer check_9d83558788e6_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d83558788e6_46.first = .yes) ∧
    ((review check_9d83558788e6_46 e).2 = .refer check_9d83558788e6_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d83558788e6_46.second = .yes ∧ additional check_9d83558788e6_46 e = .yes) :=
  review_iff check_9d83558788e6_46 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_46 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第十二条（节选）　经依法认定的新型墙体材料在使用过程中发现不符合认定条件的，由自治区住房和城乡建设主管部门责令召回产品，限期整改；逾期仍然达不到认定条件的，应当撤销认定，收回认定证书，并向社会公布。
后续条件和初始情形分开核对
-/
def check_81bfcdd69b4b_12 : Rule :=
  ⟨"经依法认定的新型墙体材料在使用过程中发现不符合认定条件的", "由自治区住房和城乡建设主管部门责令召回产品，限期整改", "逾期仍然达不到认定条件的", "应当撤销认定，收回认定证书，并向社会公布", .later⟩
theorem rule_81bfcdd69b4b_12 (e : Evidence) :
    ((review check_81bfcdd69b4b_12 e).1 = .refer check_81bfcdd69b4b_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_81bfcdd69b4b_12.first = .yes) ∧
    ((review check_81bfcdd69b4b_12 e).2 = .refer check_81bfcdd69b4b_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_81bfcdd69b4b_12.second = .yes ∧ additional check_81bfcdd69b4b_12 e = .yes) :=
  review_iff check_81bfcdd69b4b_12 e
set_option maxRecDepth 4096 in
example : tests check_81bfcdd69b4b_12 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十四条（节选）　有关机关、单位在受理、办理信访事项过程中，未依法落实属地责任、部门责任和首办责任的，由其主管机关责令改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法依规给予处分。
两处明示条件及对应事项核对
-/
def check_8e0f9d24a332_14 : Rule :=
  ⟨"有关机关、单位在受理、办理信访事项过程中，未依法落实属地责任、部门责任和首办责任的", "由其主管机关责令改正", "造成严重后果的", "对直接负责的主管人员和其他直接责任人员依法依规给予处分", .independent⟩
theorem rule_8e0f9d24a332_14 (e : Evidence) :
    ((review check_8e0f9d24a332_14 e).1 = .refer check_8e0f9d24a332_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8e0f9d24a332_14.first = .yes) ∧
    ((review check_8e0f9d24a332_14 e).2 = .refer check_8e0f9d24a332_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8e0f9d24a332_14.second = .yes ∧ additional check_8e0f9d24a332_14 e = .yes) :=
  review_iff check_8e0f9d24a332_14 e
set_option maxRecDepth 4096 in
example : tests check_8e0f9d24a332_14 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十六条（节选）　农业机械的适用性、可靠性、安全性不符合国家或自治区有关规定，已经取得农业机械推广鉴定证书的，由原发证机构予以撤销；列入自治区支持推广产品目录的，由有关部门予以取消。
两处明示条件及对应事项核对
-/
def check_1feeab2ab626_26 : Rule :=
  ⟨"农业机械的适用性、可靠性、安全性不符合国家或自治区有关规定，已经取得农业机械推广鉴定证书的", "由原发证机构予以撤销", "列入自治区支持推广产品目录的", "由有关部门予以取消", .independent⟩
theorem rule_1feeab2ab626_26 (e : Evidence) :
    ((review check_1feeab2ab626_26 e).1 = .refer check_1feeab2ab626_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1feeab2ab626_26.first = .yes) ∧
    ((review check_1feeab2ab626_26 e).2 = .refer check_1feeab2ab626_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1feeab2ab626_26.second = .yes ∧ additional check_1feeab2ab626_26 e = .yes) :=
  review_iff check_1feeab2ab626_26 e
set_option maxRecDepth 4096 in
example : tests check_1feeab2ab626_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十条（节选）　符合本条例第七条规定的条件，没有申报历史文化街区的，自治区人民政府住房城乡建设主管部门会同同级文物主管部门可以建议该街区所在地的州、市（地）人民政府（行署）申报；仍不申报的，可以直接向自治区人民政府提出确定该街区为历史文化街区的建议。
两处明示条件及对应事项核对
-/
def check_db524b3a98be_10 : Rule :=
  ⟨"符合本条例第七条规定的条件，没有申报历史文化街区的", "自治区人民政府住房城乡建设主管部门会同同级文物主管部门可以建议该街区所在地的州、市（地）人民政府（行署）申报", "仍不申报的", "可以直接向自治区人民政府提出确定该街区为历史文化街区的建议", .independent⟩
theorem rule_db524b3a98be_10 (e : Evidence) :
    ((review check_db524b3a98be_10 e).1 = .refer check_db524b3a98be_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_db524b3a98be_10.first = .yes) ∧
    ((review check_db524b3a98be_10 e).2 = .refer check_db524b3a98be_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_db524b3a98be_10.second = .yes ∧ additional check_db524b3a98be_10 e = .yes) :=
  review_iff check_db524b3a98be_10 e
set_option maxRecDepth 4096 in
example : tests check_db524b3a98be_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第三十一条（节选）　违反本条例规定，县级以上人民政府住房城乡建设主管部门不履行历史文化名城、街区、历史建筑的管理、保护和监督执法职责的，由同级人民政府或者上一级人民政府住房城乡建设主管部门责令限期改正；情节严重，造成历史文化名城、街区、历史建筑损坏后果的，对主要负责人和直接责任人员，给予处分。
程度条件与前段情形分开核对
-/
def check_db524b3a98be_31 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府住房城乡建设主管部门不履行历史文化名城、街区、历史建筑的管理、保护和监督执法职责的", "由同级人民政府或者上一级人民政府住房城乡建设主管部门责令限期改正", "情节严重，造成历史文化名城、街区、历史建筑损坏后果的", "对主要负责人和直接责任人员，给予处分", .degree⟩
theorem rule_db524b3a98be_31 (e : Evidence) :
    ((review check_db524b3a98be_31 e).1 = .refer check_db524b3a98be_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_db524b3a98be_31.first = .yes) ∧
    ((review check_db524b3a98be_31 e).2 = .refer check_db524b3a98be_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_db524b3a98be_31.second = .yes ∧ additional check_db524b3a98be_31 e = .yes) :=
  review_iff check_db524b3a98be_31 e
set_option maxRecDepth 4096 in
example : tests check_db524b3a98be_31 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十九条（节选）　验收合格的，应当向采矿权人出具验收合格确认书；验收不合格的，应当向采矿权人出具书面整改意见，由采矿权人整改完成后重新申请验收。
两处明示条件及对应事项核对
-/
def check_5338eb723ebe_19 : Rule :=
  ⟨"验收合格的", "应当向采矿权人出具验收合格确认书", "验收不合格的", "应当向采矿权人出具书面整改意见，由采矿权人整改完成后重新申请验收", .independent⟩
theorem rule_5338eb723ebe_19 (e : Evidence) :
    ((review check_5338eb723ebe_19 e).1 = .refer check_5338eb723ebe_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5338eb723ebe_19.first = .yes) ∧
    ((review check_5338eb723ebe_19 e).2 = .refer check_5338eb723ebe_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5338eb723ebe_19.second = .yes ∧ additional check_5338eb723ebe_19 e = .yes) :=
  review_iff check_5338eb723ebe_19 e
set_option maxRecDepth 4096 in
example : tests check_5338eb723ebe_19 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第三十一条（节选）　使用坎儿井发生水事纠纷的，应当协商解决；协商不成的，当事人可以依法选择调解、仲裁、诉讼等途径化解纠纷。
两处明示条件及对应事项核对
-/
def check_b4af8d981ad3_31 : Rule :=
  ⟨"使用坎儿井发生水事纠纷的", "应当协商解决", "协商不成的", "当事人可以依法选择调解、仲裁、诉讼等途径化解纠纷", .independent⟩
theorem rule_b4af8d981ad3_31 (e : Evidence) :
    ((review check_b4af8d981ad3_31 e).1 = .refer check_b4af8d981ad3_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b4af8d981ad3_31.first = .yes) ∧
    ((review check_b4af8d981ad3_31 e).2 = .refer check_b4af8d981ad3_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b4af8d981ad3_31.second = .yes ∧ additional check_b4af8d981ad3_31 e = .yes) :=
  review_iff check_b4af8d981ad3_31 e
set_option maxRecDepth 4096 in
example : tests check_b4af8d981ad3_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十二条（节选）　房屋权利人、利害关系人认为房屋权属登记错误的，可以依法申请更正；登记机构发现登记错误的，应当书面告知房屋权利人，并依法进行更正。
两处明示条件及对应事项核对
-/
def check_9305dbd0e8f0_22 : Rule :=
  ⟨"房屋权利人、利害关系人认为房屋权属登记错误的", "可以依法申请更正", "登记机构发现登记错误的", "应当书面告知房屋权利人，并依法进行更正", .independent⟩
theorem rule_9305dbd0e8f0_22 (e : Evidence) :
    ((review check_9305dbd0e8f0_22 e).1 = .refer check_9305dbd0e8f0_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9305dbd0e8f0_22.first = .yes) ∧
    ((review check_9305dbd0e8f0_22 e).2 = .refer check_9305dbd0e8f0_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9305dbd0e8f0_22.second = .yes ∧ additional check_9305dbd0e8f0_22 e = .yes) :=
  review_iff check_9305dbd0e8f0_22 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十条（节选）　登记申请人撤回登记申请的，登记机构应当退还登记费；登记机构作出不予登记决定的，应当退还证书工本费。
两处明示条件及对应事项核对
-/
def check_9305dbd0e8f0_30 : Rule :=
  ⟨"登记申请人撤回登记申请的", "登记机构应当退还登记费", "登记机构作出不予登记决定的", "应当退还证书工本费", .independent⟩
theorem rule_9305dbd0e8f0_30 (e : Evidence) :
    ((review check_9305dbd0e8f0_30 e).1 = .refer check_9305dbd0e8f0_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9305dbd0e8f0_30.first = .yes) ∧
    ((review check_9305dbd0e8f0_30 e).2 = .refer check_9305dbd0e8f0_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9305dbd0e8f0_30.second = .yes ∧ additional check_9305dbd0e8f0_30 e = .yes) :=
  review_iff check_9305dbd0e8f0_30 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十七条（节选）　申请办理共有房屋、出租房屋转移登记的，出让人应当提交优先购买权人已放弃优先购买权的书面证明；无法提供书面证明的，出让人应当在申请书中明示优先购买权人已经放弃优先权，并承担相应的法律责任。
两处明示条件及对应事项核对
-/
def check_9305dbd0e8f0_37 : Rule :=
  ⟨"申请办理共有房屋、出租房屋转移登记的", "出让人应当提交优先购买权人已放弃优先购买权的书面证明", "无法提供书面证明的", "出让人应当在申请书中明示优先购买权人已经放弃优先权，并承担相应的法律责任", .independent⟩
theorem rule_9305dbd0e8f0_37 (e : Evidence) :
    ((review check_9305dbd0e8f0_37 e).1 = .refer check_9305dbd0e8f0_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9305dbd0e8f0_37.first = .yes) ∧
    ((review check_9305dbd0e8f0_37 e).2 = .refer check_9305dbd0e8f0_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9305dbd0e8f0_37.second = .yes ∧ additional check_9305dbd0e8f0_37 e = .yes) :=
  review_iff check_9305dbd0e8f0_37 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十条（节选）　依法以房屋设定抵押权或者地役权的，应当申请办理房屋他项权登记；房屋租赁的，可以申请办理他项权登记。
两处明示条件及对应事项核对
-/
def check_9305dbd0e8f0_40 : Rule :=
  ⟨"依法以房屋设定抵押权或者地役权的", "应当申请办理房屋他项权登记", "房屋租赁的", "可以申请办理他项权登记", .independent⟩
theorem rule_9305dbd0e8f0_40 (e : Evidence) :
    ((review check_9305dbd0e8f0_40 e).1 = .refer check_9305dbd0e8f0_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9305dbd0e8f0_40.first = .yes) ∧
    ((review check_9305dbd0e8f0_40 e).2 = .refer check_9305dbd0e8f0_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9305dbd0e8f0_40.second = .yes ∧ additional check_9305dbd0e8f0_40 e = .yes) :=
  review_iff check_9305dbd0e8f0_40 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_40 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十一条（节选）　供热设施验收合格的，建设单位应当及时向供热单位移交供热设施的管理、维护职责以及档案资料；未经验收或者验收不合格的，不得交付使用。
两处明示条件及对应事项核对
-/
def check_ce80f8961a30_11 : Rule :=
  ⟨"供热设施验收合格的", "建设单位应当及时向供热单位移交供热设施的管理、维护职责以及档案资料", "未经验收或者验收不合格的", "不得交付使用", .independent⟩
theorem rule_ce80f8961a30_11 (e : Evidence) :
    ((review check_ce80f8961a30_11 e).1 = .refer check_ce80f8961a30_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ce80f8961a30_11.first = .yes) ∧
    ((review check_ce80f8961a30_11 e).2 = .refer check_ce80f8961a30_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ce80f8961a30_11.second = .yes ∧ additional check_ce80f8961a30_11 e = .yes) :=
  review_iff check_ce80f8961a30_11 e
set_option maxRecDepth 4096 in
example : tests check_ce80f8961a30_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十九条（节选）　非因居民热用户原因造成卧室、起居室（厅）内温度低于20℃，高于18℃（含18℃）的，由供热单位按日退还或者减收热用户日标准热费的百分之五十；低于18℃的，按日退还或者减收热用户日标准热费的百分之百。
两处明示条件及对应事项核对
-/
def check_ce80f8961a30_29 : Rule :=
  ⟨"非因居民热用户原因造成卧室、起居室（厅）内温度低于20℃，高于18℃（含18℃）的", "由供热单位按日退还或者减收热用户日标准热费的百分之五十", "低于18℃的", "按日退还或者减收热用户日标准热费的百分之百", .independent⟩
theorem rule_ce80f8961a30_29 (e : Evidence) :
    ((review check_ce80f8961a30_29 e).1 = .refer check_ce80f8961a30_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ce80f8961a30_29.first = .yes) ∧
    ((review check_ce80f8961a30_29 e).2 = .refer check_ce80f8961a30_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ce80f8961a30_29.second = .yes ∧ additional check_ce80f8961a30_29 e = .yes) :=
  review_iff check_ce80f8961a30_29 e
set_option maxRecDepth 4096 in
example : tests check_ce80f8961a30_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十四条（节选）　在塔里木河干流和主要源流新建、改建、扩建入河（湖）排污口的，应当经过塔管局或者直属流域管理机构同意；在其他源流新建、改建、扩建入河（湖）排污口的，需经有关水行政主管部门或者流域管理机构同意。
两处明示条件及对应事项核对
-/
def check_8786994bacf9_34 : Rule :=
  ⟨"在塔里木河干流和主要源流新建、改建、扩建入河（湖）排污口的", "应当经过塔管局或者直属流域管理机构同意", "在其他源流新建、改建、扩建入河（湖）排污口的", "需经有关水行政主管部门或者流域管理机构同意", .independent⟩
theorem rule_8786994bacf9_34 (e : Evidence) :
    ((review check_8786994bacf9_34 e).1 = .refer check_8786994bacf9_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8786994bacf9_34.first = .yes) ∧
    ((review check_8786994bacf9_34 e).2 = .refer check_8786994bacf9_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8786994bacf9_34.second = .yes ∧ additional check_8786994bacf9_34 e = .yes) :=
  review_iff check_8786994bacf9_34 e
set_option maxRecDepth 4096 in
example : tests check_8786994bacf9_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十条（节选）　在天山自然遗产地内开展科学研究、设置户外广告等活动的，应当经天山自然遗产管理机构审核同意；开展大型演出、影视拍摄活动的，应当提交活动计划和生态保护方案，并经自治区林业和草原主管部门审核同意。
两处明示条件及对应事项核对
-/
def check_9ad033b7f82c_20 : Rule :=
  ⟨"在天山自然遗产地内开展科学研究、设置户外广告等活动的", "应当经天山自然遗产管理机构审核同意", "开展大型演出、影视拍摄活动的", "应当提交活动计划和生态保护方案，并经自治区林业和草原主管部门审核同意", .independent⟩
theorem rule_9ad033b7f82c_20 (e : Evidence) :
    ((review check_9ad033b7f82c_20 e).1 = .refer check_9ad033b7f82c_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9ad033b7f82c_20.first = .yes) ∧
    ((review check_9ad033b7f82c_20 e).2 = .refer check_9ad033b7f82c_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9ad033b7f82c_20.second = .yes ∧ additional check_9ad033b7f82c_20 e = .yes) :=
  review_iff check_9ad033b7f82c_20 e
set_option maxRecDepth 4096 in
example : tests check_9ad033b7f82c_20 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十五条（节选）　宗教团体、宗教院校、宗教活动场所接受境外组织和个人捐赠金额超过十万元的，应当报县级以上人民政府宗教事务部门审批；接受境外组织和个人捐赠金额在十万元以下的，依照《社会团体登记管理条例》《宗教院校管理办法》《宗教活动场所财务管理办法》的相关规定办理。
两处明示条件及对应事项核对
-/
def check_bffa01816302_45 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所接受境外组织和个人捐赠金额超过十万元的", "应当报县级以上人民政府宗教事务部门审批", "接受境外组织和个人捐赠金额在十万元以下的", "依照《社会团体登记管理条例》《宗教院校管理办法》《宗教活动场所财务管理办法》的相关规定办理", .independent⟩
theorem rule_bffa01816302_45 (e : Evidence) :
    ((review check_bffa01816302_45 e).1 = .refer check_bffa01816302_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bffa01816302_45.first = .yes) ∧
    ((review check_bffa01816302_45 e).2 = .refer check_bffa01816302_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bffa01816302_45.second = .yes ∧ additional check_bffa01816302_45 e = .yes) :=
  review_iff check_bffa01816302_45 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十五条（节选）　违反本条例第二十五条规定，擅自改建、新建建筑物、扩建、异地重建的，由县级以上人民政府宗教事务部门会同有关部门责令停止施工，限期改正；有违法房屋、构筑物的，由城乡规划、住房和城乡建设等主管部门依法处理。
两处明示条件及对应事项核对
-/
def check_bffa01816302_65 : Rule :=
  ⟨"违反本条例第二十五条规定，擅自改建、新建建筑物、扩建、异地重建的", "由县级以上人民政府宗教事务部门会同有关部门责令停止施工，限期改正", "有违法房屋、构筑物的", "由城乡规划、住房和城乡建设等主管部门依法处理", .independent⟩
theorem rule_bffa01816302_65 (e : Evidence) :
    ((review check_bffa01816302_65 e).1 = .refer check_bffa01816302_65.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bffa01816302_65.first = .yes) ∧
    ((review check_bffa01816302_65 e).2 = .refer check_bffa01816302_65.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bffa01816302_65.second = .yes ∧ additional check_bffa01816302_65 e = .yes) :=
  review_iff check_bffa01816302_65 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_65 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十七条（节选）　对宗教事务部门的行政行为不服的，可以依法申请行政复议；对行政复议决定不服的，可以依法提起行政诉讼。
两处明示条件及对应事项核对
-/
def check_bffa01816302_77 : Rule :=
  ⟨"对宗教事务部门的行政行为不服的", "可以依法申请行政复议", "对行政复议决定不服的", "可以依法提起行政诉讼", .independent⟩
theorem rule_bffa01816302_77 (e : Evidence) :
    ((review check_bffa01816302_77 e).1 = .refer check_bffa01816302_77.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bffa01816302_77.first = .yes) ∧
    ((review check_bffa01816302_77 e).2 = .refer check_bffa01816302_77.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bffa01816302_77.second = .yes ∧ additional check_bffa01816302_77 e = .yes) :=
  review_iff check_bffa01816302_77 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_77 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十五条（节选）　政府设立的研究开发机构、高等院校在职务科技成果转化后，未依法给予完成、转化职务科技成果的人员奖励或者报酬的，由其主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_949a73e321a1_35 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校在职务科技成果转化后，未依法给予完成、转化职务科技成果的人员奖励或者报酬的", "由其主管部门责令限期改正", "逾期未改正的", "对直接负责的主管人员和其他责任人员依法给予处分", .later⟩
theorem rule_949a73e321a1_35 (e : Evidence) :
    ((review check_949a73e321a1_35 e).1 = .refer check_949a73e321a1_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_949a73e321a1_35.first = .yes) ∧
    ((review check_949a73e321a1_35 e).2 = .refer check_949a73e321a1_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_949a73e321a1_35.second = .yes ∧ additional check_949a73e321a1_35 e = .yes) :=
  review_iff check_949a73e321a1_35 e
set_option maxRecDepth 4096 in
example : tests check_949a73e321a1_35 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第六条（节选）　农民集体所有的土地依法属于村农民集体所有的，由村集体经济组织或者村民委员会发包；已经分别属于村内两个以上农村集体经济组织的农民集体所有的，由村内各该农村集体经济组织或者村民小组发包。
两处明示条件及对应事项核对
-/
def check_1a0bd231b1a7_6 : Rule :=
  ⟨"农民集体所有的土地依法属于村农民集体所有的", "由村集体经济组织或者村民委员会发包", "已经分别属于村内两个以上农村集体经济组织的农民集体所有的", "由村内各该农村集体经济组织或者村民小组发包", .independent⟩
theorem rule_1a0bd231b1a7_6 (e : Evidence) :
    ((review check_1a0bd231b1a7_6 e).1 = .refer check_1a0bd231b1a7_6.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1a0bd231b1a7_6.first = .yes) ∧
    ((review check_1a0bd231b1a7_6 e).2 = .refer check_1a0bd231b1a7_6.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1a0bd231b1a7_6.second = .yes ∧ additional check_1a0bd231b1a7_6 e = .yes) :=
  review_iff check_1a0bd231b1a7_6 e
set_option maxRecDepth 4096 in
example : tests check_1a0bd231b1a7_6 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十三条（节选）　对承包方连续二年以上弃耕抛荒承包地的，发包方应当督促承包方恢复耕种；拒不恢复耕种的，发包方可以组织代耕，发包方和代耕方按照约定享有代耕收益。
后续条件和初始情形分开核对
-/
def check_1a0bd231b1a7_33 : Rule :=
  ⟨"对承包方连续二年以上弃耕抛荒承包地的", "发包方应当督促承包方恢复耕种", "拒不恢复耕种的", "发包方可以组织代耕，发包方和代耕方按照约定享有代耕收益", .later⟩
theorem rule_1a0bd231b1a7_33 (e : Evidence) :
    ((review check_1a0bd231b1a7_33 e).1 = .refer check_1a0bd231b1a7_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1a0bd231b1a7_33.first = .yes) ∧
    ((review check_1a0bd231b1a7_33 e).2 = .refer check_1a0bd231b1a7_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1a0bd231b1a7_33.second = .yes ∧ additional check_1a0bd231b1a7_33 e = .yes) :=
  review_iff check_1a0bd231b1a7_33 e
set_option maxRecDepth 4096 in
example : tests check_1a0bd231b1a7_33 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十四条（节选）　因土地承包经营发生纠纷的，当事人可以通过协商解决；协商不成的，可以请求村民委员会、乡（镇）人民政府等调解解决或者向县级农村土地承包仲裁委员会申请仲裁，也可以直接向人民法院起诉。
两处明示条件及对应事项核对
-/
def check_1a0bd231b1a7_34 : Rule :=
  ⟨"因土地承包经营发生纠纷的", "当事人可以通过协商解决", "协商不成的", "可以请求村民委员会、乡（镇）人民政府等调解解决或者向县级农村土地承包仲裁委员会申请仲裁，也可以直接向人民法院起诉", .independent⟩
theorem rule_1a0bd231b1a7_34 (e : Evidence) :
    ((review check_1a0bd231b1a7_34 e).1 = .refer check_1a0bd231b1a7_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1a0bd231b1a7_34.first = .yes) ∧
    ((review check_1a0bd231b1a7_34 e).2 = .refer check_1a0bd231b1a7_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1a0bd231b1a7_34.second = .yes ∧ additional check_1a0bd231b1a7_34 e = .yes) :=
  review_iff check_1a0bd231b1a7_34 e
set_option maxRecDepth 4096 in
example : tests check_1a0bd231b1a7_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十五条（节选）　非农业建设经依法批准占用耕地的，由占用耕地的单位负责开垦与所占用耕地的数量和质量相当的耕地；没有条件开垦或者开垦的耕地不符合要求的，按照自治区规定缴纳耕地开垦费，专款用于开垦新的耕地。
两处明示条件及对应事项核对
-/
def check_07312b78c923_15 : Rule :=
  ⟨"非农业建设经依法批准占用耕地的", "由占用耕地的单位负责开垦与所占用耕地的数量和质量相当的耕地", "没有条件开垦或者开垦的耕地不符合要求的", "按照自治区规定缴纳耕地开垦费，专款用于开垦新的耕地", .independent⟩
theorem rule_07312b78c923_15 (e : Evidence) :
    ((review check_07312b78c923_15 e).1 = .refer check_07312b78c923_15.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_07312b78c923_15.first = .yes) ∧
    ((review check_07312b78c923_15 e).2 = .refer check_07312b78c923_15.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_07312b78c923_15.second = .yes ∧ additional check_07312b78c923_15 e = .yes) :=
  review_iff check_07312b78c923_15 e
set_option maxRecDepth 4096 in
example : tests check_07312b78c923_15 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十四条（节选）　以出让方式取得建设用地使用权的建设单位，经依法批准变更规划条件的，由建设用地批准机关重新出让建设用地使用权；无法重新出让的，按照不少于变更后增加建筑面积对应的建设用地二倍追征土地出让金。
两处明示条件及对应事项核对
-/
def check_751548831eca_34 : Rule :=
  ⟨"以出让方式取得建设用地使用权的建设单位，经依法批准变更规划条件的", "由建设用地批准机关重新出让建设用地使用权", "无法重新出让的", "按照不少于变更后增加建筑面积对应的建设用地二倍追征土地出让金", .independent⟩
theorem rule_751548831eca_34 (e : Evidence) :
    ((review check_751548831eca_34 e).1 = .refer check_751548831eca_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_751548831eca_34.first = .yes) ∧
    ((review check_751548831eca_34 e).2 = .refer check_751548831eca_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_751548831eca_34.second = .yes ∧ additional check_751548831eca_34 e = .yes) :=
  review_iff check_751548831eca_34 e
set_option maxRecDepth 4096 in
example : tests check_751548831eca_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十八条（节选）　符合规划条件的，向建设单位出具建设工程规划竣工认可文件；对不符合规划条件的，责令其限期改正，重新予以核实。
两处明示条件及对应事项核对
-/
def check_751548831eca_48 : Rule :=
  ⟨"符合规划条件的", "向建设单位出具建设工程规划竣工认可文件", "对不符合规划条件的", "责令其限期改正，重新予以核实", .independent⟩
theorem rule_751548831eca_48 (e : Evidence) :
    ((review check_751548831eca_48 e).1 = .refer check_751548831eca_48.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_751548831eca_48.first = .yes) ∧
    ((review check_751548831eca_48 e).2 = .refer check_751548831eca_48.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_751548831eca_48.second = .yes ∧ additional check_751548831eca_48 e = .yes) :=
  review_iff check_751548831eca_48 e
set_option maxRecDepth 4096 in
example : tests check_751548831eca_48 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十四条（节选）　离退休人员和其他有经济收入的人员担任居民委员会成员的，应当给予生活补贴；居民委员会主任、副主任由于年老体弱，离开居民委员会工作岗位，无固定收入的，按其在居民委员会工作年限，可以一次性给予补贴或按月发给生活补贴。
两处明示条件及对应事项核对
-/
def check_e7cb6bfaa6d1_24 : Rule :=
  ⟨"离退休人员和其他有经济收入的人员担任居民委员会成员的", "应当给予生活补贴", "居民委员会主任、副主任由于年老体弱，离开居民委员会工作岗位，无固定收入的", "按其在居民委员会工作年限，可以一次性给予补贴或按月发给生活补贴", .independent⟩
theorem rule_e7cb6bfaa6d1_24 (e : Evidence) :
    ((review check_e7cb6bfaa6d1_24 e).1 = .refer check_e7cb6bfaa6d1_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e7cb6bfaa6d1_24.first = .yes) ∧
    ((review check_e7cb6bfaa6d1_24 e).2 = .refer check_e7cb6bfaa6d1_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e7cb6bfaa6d1_24.second = .yes ∧ additional check_e7cb6bfaa6d1_24 e = .yes) :=
  review_iff check_e7cb6bfaa6d1_24 e
set_option maxRecDepth 4096 in
example : tests check_e7cb6bfaa6d1_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十三条（节选）　机动车行经人行横道遇行人正在通过人行横道的，应当停车让行；机动车行经没有交通信号的道路遇行人横过道路或者机动车在道路上遇非机动车驾驶人推行非机动车横过道路的，应当避让。
两处明示条件及对应事项核对
-/
def check_bed1f4886268_33 : Rule :=
  ⟨"机动车行经人行横道遇行人正在通过人行横道的", "应当停车让行", "机动车行经没有交通信号的道路遇行人横过道路或者机动车在道路上遇非机动车驾驶人推行非机动车横过道路的", "应当避让", .independent⟩
theorem rule_bed1f4886268_33 (e : Evidence) :
    ((review check_bed1f4886268_33 e).1 = .refer check_bed1f4886268_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bed1f4886268_33.first = .yes) ∧
    ((review check_bed1f4886268_33 e).2 = .refer check_bed1f4886268_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bed1f4886268_33.second = .yes ∧ additional check_bed1f4886268_33 e = .yes) :=
  review_iff check_bed1f4886268_33 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第五十二条（节选）　国家机关工作人员在未成年人保护工作中不依法履行职责的，由其所在单位或者上级主管部门责令改正；玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
两处明示条件及对应事项核对
-/
def check_5206f77c34a1_52 : Rule :=
  ⟨"国家机关工作人员在未成年人保护工作中不依法履行职责的", "由其所在单位或者上级主管部门责令改正", "玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .independent⟩
theorem rule_5206f77c34a1_52 (e : Evidence) :
    ((review check_5206f77c34a1_52 e).1 = .refer check_5206f77c34a1_52.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5206f77c34a1_52.first = .yes) ∧
    ((review check_5206f77c34a1_52 e).2 = .refer check_5206f77c34a1_52.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5206f77c34a1_52.second = .yes ∧ additional check_5206f77c34a1_52 e = .yes) :=
  review_iff check_5206f77c34a1_52 e
set_option maxRecDepth 4096 in
example : tests check_5206f77c34a1_52 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十一条（节选）　登记参加选举的村民过半数参加投票，且收回选票数等于或者少于发出选票数的，选举有效；收回选票数多于发出选票数的，选举无效。
两处明示条件及对应事项核对
-/
def check_dbf913d3f972_31 : Rule :=
  ⟨"登记参加选举的村民过半数参加投票，且收回选票数等于或者少于发出选票数的", "选举有效", "收回选票数多于发出选票数的", "选举无效", .independent⟩
theorem rule_dbf913d3f972_31 (e : Evidence) :
    ((review check_dbf913d3f972_31 e).1 = .refer check_dbf913d3f972_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dbf913d3f972_31.first = .yes) ∧
    ((review check_dbf913d3f972_31 e).2 = .refer check_dbf913d3f972_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dbf913d3f972_31.second = .yes ∧ additional check_dbf913d3f972_31 e = .yes) :=
  review_iff check_dbf913d3f972_31 e
set_option maxRecDepth 4096 in
example : tests check_dbf913d3f972_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十四条（节选）　主任暂缺的，由当选得票多的副主任主持工作；主任、副主任都暂缺的，由村民代表会议在当选的委员中推选一人主持工作。
两处明示条件及对应事项核对
-/
def check_dbf913d3f972_34 : Rule :=
  ⟨"主任暂缺的", "由当选得票多的副主任主持工作", "主任、副主任都暂缺的", "由村民代表会议在当选的委员中推选一人主持工作", .independent⟩
theorem rule_dbf913d3f972_34 (e : Evidence) :
    ((review check_dbf913d3f972_34 e).1 = .refer check_dbf913d3f972_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dbf913d3f972_34.first = .yes) ∧
    ((review check_dbf913d3f972_34 e).2 = .refer check_dbf913d3f972_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dbf913d3f972_34.second = .yes ∧ additional check_dbf913d3f972_34 e = .yes) :=
  review_iff check_dbf913d3f972_34 e
set_option maxRecDepth 4096 in
example : tests check_dbf913d3f972_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十五条（节选）　县级以上人民政府有关部门在标准制定、实施过程中发生争议的，由同级标准化行政主管部门组织协商；协商不成的，由本级人民政府或者通过标准化协调机制解决。
两处明示条件及对应事项核对
-/
def check_6faa9a96f8e2_45 : Rule :=
  ⟨"县级以上人民政府有关部门在标准制定、实施过程中发生争议的", "由同级标准化行政主管部门组织协商", "协商不成的", "由本级人民政府或者通过标准化协调机制解决", .independent⟩
theorem rule_6faa9a96f8e2_45 (e : Evidence) :
    ((review check_6faa9a96f8e2_45 e).1 = .refer check_6faa9a96f8e2_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6faa9a96f8e2_45.first = .yes) ∧
    ((review check_6faa9a96f8e2_45 e).2 = .refer check_6faa9a96f8e2_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6faa9a96f8e2_45.second = .yes ∧ additional check_6faa9a96f8e2_45 e = .yes) :=
  review_iff check_6faa9a96f8e2_45 e
set_option maxRecDepth 4096 in
example : tests check_6faa9a96f8e2_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第五十一条（节选）　违反本条例第二十三条第二款规定的，由县级以上人民政府标准化行政主管部门责令限期改正；逾期不改正的，由自治区人民政府标准化行政主管部门废止相关标准，并在标准信息公共服务平台上公示。
后续条件和初始情形分开核对
-/
def check_6faa9a96f8e2_51 : Rule :=
  ⟨"违反本条例第二十三条第二款规定的", "由县级以上人民政府标准化行政主管部门责令限期改正", "逾期不改正的", "由自治区人民政府标准化行政主管部门废止相关标准，并在标准信息公共服务平台上公示", .later⟩
theorem rule_6faa9a96f8e2_51 (e : Evidence) :
    ((review check_6faa9a96f8e2_51 e).1 = .refer check_6faa9a96f8e2_51.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6faa9a96f8e2_51.first = .yes) ∧
    ((review check_6faa9a96f8e2_51 e).2 = .refer check_6faa9a96f8e2_51.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6faa9a96f8e2_51.second = .yes ∧ additional check_6faa9a96f8e2_51 e = .yes) :=
  review_iff check_6faa9a96f8e2_51 e
set_option maxRecDepth 4096 in
example : tests check_6faa9a96f8e2_51 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第五十二条（节选）　违反本条例第三十四条第二款、第三十五条第四款规定的，由县级以上人民政府标准化行政主管部门责令限期改正；逾期不改正造成后果的，依照《中华人民共和国产品质量法》等有关法律、法规处理，并由自治区人民政府标准化行政主管部门，在标准信息公共服务平台上公示。
后续条件和初始情形分开核对
-/
def check_6faa9a96f8e2_52 : Rule :=
  ⟨"违反本条例第三十四条第二款、第三十五条第四款规定的", "由县级以上人民政府标准化行政主管部门责令限期改正", "逾期不改正造成后果的", "依照《中华人民共和国产品质量法》等有关法律、法规处理，并由自治区人民政府标准化行政主管部门，在标准信息公共服务平台上公示", .later⟩
theorem rule_6faa9a96f8e2_52 (e : Evidence) :
    ((review check_6faa9a96f8e2_52 e).1 = .refer check_6faa9a96f8e2_52.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6faa9a96f8e2_52.first = .yes) ∧
    ((review check_6faa9a96f8e2_52 e).2 = .refer check_6faa9a96f8e2_52.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6faa9a96f8e2_52.second = .yes ∧ additional check_6faa9a96f8e2_52 e = .yes) :=
  review_iff check_6faa9a96f8e2_52 e
set_option maxRecDepth 4096 in
example : tests check_6faa9a96f8e2_52 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三十一条（节选）　任何单位和个人，凡对河道水工程设施造成损坏的，由责任者负责修复；造成河道淤积的，由责任者负责清淤。
两处明示条件及对应事项核对
-/
def check_4345d7e6c99b_31 : Rule :=
  ⟨"任何单位和个人，凡对河道水工程设施造成损坏的", "由责任者负责修复", "造成河道淤积的", "由责任者负责清淤", .independent⟩
theorem rule_4345d7e6c99b_31 (e : Evidence) :
    ((review check_4345d7e6c99b_31 e).1 = .refer check_4345d7e6c99b_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4345d7e6c99b_31.first = .yes) ∧
    ((review check_4345d7e6c99b_31 e).2 = .refer check_4345d7e6c99b_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4345d7e6c99b_31.second = .yes ∧ additional check_4345d7e6c99b_31 e = .yes) :=
  review_iff check_4345d7e6c99b_31 e
set_option maxRecDepth 4096 in
example : tests check_4345d7e6c99b_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十四条（节选）　建设项目规划选址、选线审批或者核准时，涉及自治区级重要湿地的，应当征求自治区人民政府林业草原主管部门的意见；涉及一般湿地的，应当按照管理权限，征求县级以上人民政府林业草原主管部门的意见。
两处明示条件及对应事项核对
-/
def check_a8a0ffc29d56_14 : Rule :=
  ⟨"建设项目规划选址、选线审批或者核准时，涉及自治区级重要湿地的", "应当征求自治区人民政府林业草原主管部门的意见", "涉及一般湿地的", "应当按照管理权限，征求县级以上人民政府林业草原主管部门的意见", .independent⟩
theorem rule_a8a0ffc29d56_14 (e : Evidence) :
    ((review check_a8a0ffc29d56_14 e).1 = .refer check_a8a0ffc29d56_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a8a0ffc29d56_14.first = .yes) ∧
    ((review check_a8a0ffc29d56_14 e).2 = .refer check_a8a0ffc29d56_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a8a0ffc29d56_14.second = .yes ∧ additional check_a8a0ffc29d56_14 e = .yes) :=
  review_iff check_a8a0ffc29d56_14 e
set_option maxRecDepth 4096 in
example : tests check_a8a0ffc29d56_14 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十二条（节选）　物业的配套设施设备共用的，应当划定为一个物业管理区域；配套设施设备能够分割、独立使用的，可以划定为不同的物业管理区域。
两处明示条件及对应事项核对
-/
def check_4ff48313a194_12 : Rule :=
  ⟨"物业的配套设施设备共用的", "应当划定为一个物业管理区域", "配套设施设备能够分割、独立使用的", "可以划定为不同的物业管理区域", .independent⟩
theorem rule_4ff48313a194_12 (e : Evidence) :
    ((review check_4ff48313a194_12 e).1 = .refer check_4ff48313a194_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4ff48313a194_12.first = .yes) ∧
    ((review check_4ff48313a194_12 e).2 = .refer check_4ff48313a194_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4ff48313a194_12.second = .yes ∧ additional check_4ff48313a194_12 e = .yes) :=
  review_iff check_4ff48313a194_12 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_12 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十六条（节选）　采用书面征求意见方式的，应当将征求意见书送交业主签收；无法送交业主签收的，应当在物业管理区域内公示，并设置密封箱回收业主意见，公示期不得少于十五日。
两处明示条件及对应事项核对
-/
def check_4ff48313a194_26 : Rule :=
  ⟨"采用书面征求意见方式的", "应当将征求意见书送交业主签收", "无法送交业主签收的", "应当在物业管理区域内公示，并设置密封箱回收业主意见，公示期不得少于十五日", .independent⟩
theorem rule_4ff48313a194_26 (e : Evidence) :
    ((review check_4ff48313a194_26 e).1 = .refer check_4ff48313a194_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4ff48313a194_26.first = .yes) ∧
    ((review check_4ff48313a194_26 e).2 = .refer check_4ff48313a194_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4ff48313a194_26.second = .yes ∧ additional check_4ff48313a194_26 e = .yes) :=
  review_iff check_4ff48313a194_26 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十一条（节选）　物业服务人未履行通知义务或者未办理物业移交手续的，不得擅自撤离物业管理区域或者停止物业服务；法律或者合同未明确物业服务人通知义务期限的，应当提前九十日通知业主或者业主委员会。
两处明示条件及对应事项核对
-/
def check_4ff48313a194_51 : Rule :=
  ⟨"物业服务人未履行通知义务或者未办理物业移交手续的", "不得擅自撤离物业管理区域或者停止物业服务", "法律或者合同未明确物业服务人通知义务期限的", "应当提前九十日通知业主或者业主委员会", .independent⟩
theorem rule_4ff48313a194_51 (e : Evidence) :
    ((review check_4ff48313a194_51 e).1 = .refer check_4ff48313a194_51.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4ff48313a194_51.first = .yes) ∧
    ((review check_4ff48313a194_51 e).2 = .refer check_4ff48313a194_51.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4ff48313a194_51.second = .yes ∧ additional check_4ff48313a194_51 e = .yes) :=
  review_iff check_4ff48313a194_51 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_51 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十九条（节选）　业主违反约定逾期不支付物业费的，物业服务人可以催告其在合理期限内支付；合理期限届满仍不支付的，物业服务人可以提起诉讼或者申请仲裁。
两处明示条件及对应事项核对
-/
def check_4ff48313a194_59 : Rule :=
  ⟨"业主违反约定逾期不支付物业费的", "物业服务人可以催告其在合理期限内支付", "合理期限届满仍不支付的", "物业服务人可以提起诉讼或者申请仲裁", .independent⟩
theorem rule_4ff48313a194_59 (e : Evidence) :
    ((review check_4ff48313a194_59 e).1 = .refer check_4ff48313a194_59.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4ff48313a194_59.first = .yes) ∧
    ((review check_4ff48313a194_59 e).2 = .refer check_4ff48313a194_59.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4ff48313a194_59.second = .yes ∧ additional check_4ff48313a194_59 e = .yes) :=
  review_iff check_4ff48313a194_59 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_59 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十九条（节选）　违反本条例规定，企业事业单位和其他生产经营者，超过国家、自治区规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物以及其他违法排放污染物的，县级以上人民政府环境保护主管部门可以责令其采取限制生产、排放或停产整顿等措施；情节严重的，报经有批准权的人民政府责令停业、关闭。
程度条件与前段情形分开核对
-/
def check_b58c4cce1097_59 : Rule :=
  ⟨"违反本条例规定，企业事业单位和其他生产经营者，超过国家、自治区规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物以及其他违法排放污染物的", "县级以上人民政府环境保护主管部门可以责令其采取限制生产、排放或停产整顿等措施", "情节严重的", "报经有批准权的人民政府责令停业、关闭", .degree⟩
theorem rule_b58c4cce1097_59 (e : Evidence) :
    ((review check_b58c4cce1097_59 e).1 = .refer check_b58c4cce1097_59.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b58c4cce1097_59.first = .yes) ∧
    ((review check_b58c4cce1097_59 e).2 = .refer check_b58c4cce1097_59.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b58c4cce1097_59.second = .yes ∧ additional check_b58c4cce1097_59 e = .yes) :=
  review_iff check_b58c4cce1097_59 e
set_option maxRecDepth 4096 in
example : tests check_b58c4cce1097_59 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十二条（节选）　探矿权人之间因勘查权属发生争议的，由当事人协商解决；当事人不愿协商或者协商不成的，由自治区地质矿产主管部门裁决。
两处明示条件及对应事项核对
-/
def check_262cd64c1084_22 : Rule :=
  ⟨"探矿权人之间因勘查权属发生争议的", "由当事人协商解决", "当事人不愿协商或者协商不成的", "由自治区地质矿产主管部门裁决", .independent⟩
theorem rule_262cd64c1084_22 (e : Evidence) :
    ((review check_262cd64c1084_22 e).1 = .refer check_262cd64c1084_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_262cd64c1084_22.first = .yes) ∧
    ((review check_262cd64c1084_22 e).2 = .refer check_262cd64c1084_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_262cd64c1084_22.second = .yes ∧ additional check_262cd64c1084_22 e = .yes) :=
  review_iff check_262cd64c1084_22 e
set_option maxRecDepth 4096 in
example : tests check_262cd64c1084_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四十三条（节选）　违反本条例规定为老年人提供优待服务的单位，未落实对老年人的优待服务，或者未明示优待服务内容的，由其主管部门责令改正；逾期不改的，由其主管部门通报批评。
后续条件和初始情形分开核对
-/
def check_5483536fd485_43 : Rule :=
  ⟨"违反本条例规定为老年人提供优待服务的单位，未落实对老年人的优待服务，或者未明示优待服务内容的", "由其主管部门责令改正", "逾期不改的", "由其主管部门通报批评", .later⟩
theorem rule_5483536fd485_43 (e : Evidence) :
    ((review check_5483536fd485_43 e).1 = .refer check_5483536fd485_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5483536fd485_43.first = .yes) ∧
    ((review check_5483536fd485_43 e).2 = .refer check_5483536fd485_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5483536fd485_43.second = .yes ∧ additional check_5483536fd485_43 e = .yes) :=
  review_iff check_5483536fd485_43 e
set_option maxRecDepth 4096 in
example : tests check_5483536fd485_43 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二十五条（节选）　行政执法监督人员本人或者其近亲属与办理的监督事项有利害关系，或者有其他情形可能影响监督事项公正处理的，应当自行回避；未自行回避的，被监督机关、投诉人有权申请其回避。
两处明示条件及对应事项核对
-/
def check_a1852eeacfb2_25 : Rule :=
  ⟨"行政执法监督人员本人或者其近亲属与办理的监督事项有利害关系，或者有其他情形可能影响监督事项公正处理的", "应当自行回避", "未自行回避的", "被监督机关、投诉人有权申请其回避", .independent⟩
theorem rule_a1852eeacfb2_25 (e : Evidence) :
    ((review check_a1852eeacfb2_25 e).1 = .refer check_a1852eeacfb2_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a1852eeacfb2_25.first = .yes) ∧
    ((review check_a1852eeacfb2_25 e).2 = .refer check_a1852eeacfb2_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a1852eeacfb2_25.second = .yes ∧ additional check_a1852eeacfb2_25 e = .yes) :=
  review_iff check_a1852eeacfb2_25 e
set_option maxRecDepth 4096 in
example : tests check_a1852eeacfb2_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十六条（节选）　建设单位未按照国家规定的标准设置信报箱的，由邮政管理机构责令限期改正；逾期未改正的，由邮政管理机构指定其他单位设置信报箱，所需费用由该居民楼的建设单位承担。
后续条件和初始情形分开核对
-/
def check_2a37d639f7de_16 : Rule :=
  ⟨"建设单位未按照国家规定的标准设置信报箱的", "由邮政管理机构责令限期改正", "逾期未改正的", "由邮政管理机构指定其他单位设置信报箱，所需费用由该居民楼的建设单位承担", .later⟩
theorem rule_2a37d639f7de_16 (e : Evidence) :
    ((review check_2a37d639f7de_16 e).1 = .refer check_2a37d639f7de_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2a37d639f7de_16.first = .yes) ∧
    ((review check_2a37d639f7de_16 e).2 = .refer check_2a37d639f7de_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2a37d639f7de_16.second = .yes ∧ additional check_2a37d639f7de_16 e = .yes) :=
  review_iff check_2a37d639f7de_16 e
set_option maxRecDepth 4096 in
example : tests check_2a37d639f7de_16 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十七条（节选）　采集自治区一级保护野生植物，用于人工培育的，还应当提交培育基地规模、技术力量等可行性研究报告和相关背景材料；用于科学研究、文化交流等其他用途的，还应当提交相关背景材料。
两处明示条件及对应事项核对
-/
def check_e2f21b789202_17 : Rule :=
  ⟨"采集自治区一级保护野生植物，用于人工培育的", "还应当提交培育基地规模、技术力量等可行性研究报告和相关背景材料", "用于科学研究、文化交流等其他用途的", "还应当提交相关背景材料", .independent⟩
theorem rule_e2f21b789202_17 (e : Evidence) :
    ((review check_e2f21b789202_17 e).1 = .refer check_e2f21b789202_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e2f21b789202_17.first = .yes) ∧
    ((review check_e2f21b789202_17 e).2 = .refer check_e2f21b789202_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e2f21b789202_17.second = .yes ∧ additional check_e2f21b789202_17 e = .yes) :=
  review_iff check_e2f21b789202_17 e
set_option maxRecDepth 4096 in
example : tests check_e2f21b789202_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十七条（节选）　协商一致的，原集体合同继续履行；协商不一致的，用人单位与职工方应当重新进行集体协商。
两处明示条件及对应事项核对
-/
def check_505ecf508649_37 : Rule :=
  ⟨"协商一致的", "原集体合同继续履行", "协商不一致的", "用人单位与职工方应当重新进行集体协商", .independent⟩
theorem rule_505ecf508649_37 (e : Evidence) :
    ((review check_505ecf508649_37 e).1 = .refer check_505ecf508649_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_505ecf508649_37.first = .yes) ∧
    ((review check_505ecf508649_37 e).2 = .refer check_505ecf508649_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_505ecf508649_37.second = .yes ∧ additional check_505ecf508649_37 e = .yes) :=
  review_iff check_505ecf508649_37 e
set_option maxRecDepth 4096 in
example : tests check_505ecf508649_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十四条（节选）　集体协商过程中发生争议，双方当事人不能协商解决的，当事人一方或者双方可以书面向县级以上人力资源和社会保障行政部门提出协调处理申请；未提出申请的，人力资源和社会保障行政部门认为必要时也可以进行协调处理。
两处明示条件及对应事项核对
-/
def check_505ecf508649_44 : Rule :=
  ⟨"集体协商过程中发生争议，双方当事人不能协商解决的", "当事人一方或者双方可以书面向县级以上人力资源和社会保障行政部门提出协调处理申请", "未提出申请的", "人力资源和社会保障行政部门认为必要时也可以进行协调处理", .independent⟩
theorem rule_505ecf508649_44 (e : Evidence) :
    ((review check_505ecf508649_44 e).1 = .refer check_505ecf508649_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_505ecf508649_44.first = .yes) ∧
    ((review check_505ecf508649_44 e).2 = .refer check_505ecf508649_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_505ecf508649_44.second = .yes ∧ additional check_505ecf508649_44 e = .yes) :=
  review_iff check_505ecf508649_44 e
set_option maxRecDepth 4096 in
example : tests check_505ecf508649_44 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十七条（节选）　违反本条例规定，在复学、升学、就业等方面歧视接受专门教育、专门矫治教育、社区矫正、社会观护以及刑满释放的未成年人的，由所在单位或者教育、人力资源和社会保障等部门责令改正；拒不改正的，对直接负责的主管人员或者其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_6ebf0ceac28a_47 : Rule :=
  ⟨"违反本条例规定，在复学、升学、就业等方面歧视接受专门教育、专门矫治教育、社区矫正、社会观护以及刑满释放的未成年人的", "由所在单位或者教育、人力资源和社会保障等部门责令改正", "拒不改正的", "对直接负责的主管人员或者其他直接责任人员依法给予处分", .later⟩
theorem rule_6ebf0ceac28a_47 (e : Evidence) :
    ((review check_6ebf0ceac28a_47 e).1 = .refer check_6ebf0ceac28a_47.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6ebf0ceac28a_47.first = .yes) ∧
    ((review check_6ebf0ceac28a_47 e).2 = .refer check_6ebf0ceac28a_47.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6ebf0ceac28a_47.second = .yes ∧ additional check_6ebf0ceac28a_47 e = .yes) :=
  review_iff check_6ebf0ceac28a_47 e
set_option maxRecDepth 4096 in
example : tests check_6ebf0ceac28a_47 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
