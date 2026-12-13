import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二条（节选）　本办法所称代表议案，是指在自治区人民代表大会会议期间，大会主席团决定的议案截止时间前，由自治区人民代表大会一个代表团或者十人以上的代表联名向自治区人民代表大会提出属于自治区人民代表大会职权范围内的议事原案。
术语与末尾属类同一对象核对
-/
def check_6e1a6b7767d7_2 : Rule :=
  ⟨"代表议案", "在自治区人民代表大会会议期间，大会主席团决定的议案截止时间前，由自治区人民代表大会一个代表团或者十人以上的代表联名向自治区人民代表大会提出属于自治区人民代表大会职权范围内", "议事原案", none⟩
theorem rule_6e1a6b7767d7_2 (e : Evidence) :
    positive (review check_6e1a6b7767d7_2 e) ↔ confirmed check_6e1a6b7767d7_2 e :=
  positive_iff check_6e1a6b7767d7_2 e
example : tests check_6e1a6b7767d7_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三条（节选）　本条例所称企业国有资产，是指旗县级以上人民政府对企业各种形式的出资所形成的权益。
术语与末尾属类同一对象核对
-/
def check_f2e590ff8ada_3 : Rule :=
  ⟨"企业国有资产", "旗县级以上人民政府对企业各种形式的出资所形成", "权益", none⟩
theorem rule_f2e590ff8ada_3 (e : Evidence) :
    positive (review check_f2e590ff8ada_3 e) ↔ confirmed check_f2e590ff8ada_3 e :=
  positive_iff check_f2e590ff8ada_3 e
example : tests check_f2e590ff8ada_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二条（节选）　本条例所称噪声污染，是指在工业生产、建筑施工、交通运输和社会生活中超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象。
术语与末尾属类同一对象核对
-/
def check_66d365ca3cf3_2 : Rule :=
  ⟨"噪声污染", "在工业生产、建筑施工、交通运输和社会生活中超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习", "现象", none⟩
theorem rule_66d365ca3cf3_2 (e : Evidence) :
    positive (review check_66d365ca3cf3_2 e) ↔ confirmed check_66d365ca3cf3_2 e :=
  positive_iff check_66d365ca3cf3_2 e
example : tests check_66d365ca3cf3_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第七十条（节选）　(一)旅游业，是指利用旅游资源，为旅游者提供观光游览、休闲度假、文化体验、商务会展以及吃、住、行、游、购、娱等服务的综合性产业。
分项释义同一对象核对
-/
def check_0a3696357db0_70 : Rule :=
  ⟨"旅游业", "利用旅游资源，为旅游者提供观光游览、休闲度假、文化体验、商务会展以及吃、住、行、游、购、娱等服务", "综合性产业", none⟩
theorem rule_0a3696357db0_70 (e : Evidence) :
    positive (review check_0a3696357db0_70 e) ↔ confirmed check_0a3696357db0_70 e :=
  positive_iff check_0a3696357db0_70 e
example : tests check_0a3696357db0_70 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第三十二条（节选）　（一）主要林木是指国务院和自治区人民政府林业和草原主管部门确定公布的林木。
分项释义同一对象核对
-/
def check_740fc5c5dd7d_32 : Rule :=
  ⟨"主要林木", "国务院和自治区人民政府林业和草原主管部门确定公布", "林木", none⟩
theorem rule_740fc5c5dd7d_32 (e : Evidence) :
    positive (review check_740fc5c5dd7d_32 e) ↔ confirmed check_740fc5c5dd7d_32 e :=
  positive_iff check_740fc5c5dd7d_32 e
example : tests check_740fc5c5dd7d_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第三条（节选）　本条例所称气象灾害，是指因干旱、大风（沙尘暴）、寒潮、暴雨（雪）、冰雹、霜（冰）冻、高温、低温、雷电、大雾、干热风、连阴雨等造成的灾害。
术语与末尾属类同一对象核对
-/
def check_4fe28eddcb00_3 : Rule :=
  ⟨"气象灾害", "因干旱、大风（沙尘暴）、寒潮、暴雨（雪）、冰雹、霜（冰）冻、高温、低温、雷电、大雾、干热风、连阴雨等造成", "灾害", none⟩
theorem rule_4fe28eddcb00_3 (e : Evidence) :
    positive (review check_4fe28eddcb00_3 e) ↔ confirmed check_4fe28eddcb00_3 e :=
  positive_iff check_4fe28eddcb00_3 e
example : tests check_4fe28eddcb00_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织等信用主体遵守法定义务、依法履行职责或者履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_e5e4a3629762_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织等信用主体遵守法定义务、依法履行职责或者履行约定义务", "状态", none⟩
theorem rule_e5e4a3629762_3 (e : Evidence) :
    positive (review check_e5e4a3629762_3 e) ↔ confirmed check_e5e4a3629762_3 e :=
  positive_iff check_e5e4a3629762_3 e
example : tests check_e5e4a3629762_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第三十九条（节选）　（一）边境地区，是指自治区与毗邻国家接壤的旗市区行政区域。
分项释义同一对象核对
-/
def check_bb974b80623e_39 : Rule :=
  ⟨"边境地区", "自治区与毗邻国家接壤", "旗市区行政区域", none⟩
theorem rule_bb974b80623e_39 (e : Evidence) :
    positive (review check_bb974b80623e_39 e) ↔ confirmed check_bb974b80623e_39 e :=
  positive_iff check_bb974b80623e_39 e
example : tests check_bb974b80623e_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第三条（节选）　本条例所称革命文物，是指见证中国共产党团结带领中国人民进行新民主主义革命、社会主义革命和建设、改革开放和社会主义现代化建设、新时代中国特色社会主义的伟大成就，展现近现代以来中国人民争取中华民族独立、人民解放、国家富强、人民幸福的光荣历史，具有纪念意义、教育意义、史料价值的实物遗存。
术语与末尾属类同一对象核对
-/
def check_2076cf565ee9_3 : Rule :=
  ⟨"革命文物", "见证中国共产党团结带领中国人民进行新民主主义革命、社会主义革命和建设、改革开放和社会主义现代化建设、新时代中国特色社会主义的伟大成就，展现近现代以来中国人民争取中华民族独立、人民解放、国家富强、人民幸福的光荣历史，具有纪念意义、教育意义、史料价值", "实物遗存", none⟩
theorem rule_2076cf565ee9_3 (e : Evidence) :
    positive (review check_2076cf565ee9_3 e) ↔ confirmed check_2076cf565ee9_3 e :=
  positive_iff check_2076cf565ee9_3 e
example : tests check_2076cf565ee9_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第六十条（节选）　高速公路建筑控制区，是指高速公路用地外缘起向外各三十米以及立交桥匝道、高速公路连接线两侧、收费站周围各一百米范围内的区域。
术语与末尾属类同一对象核对
-/
def check_3e52f676acb8_60 : Rule :=
  ⟨"高速公路建筑控制区", "高速公路用地外缘起向外各三十米以及立交桥匝道、高速公路连接线两侧、收费站周围各一百米范围内", "区域", none⟩
theorem rule_3e52f676acb8_60 (e : Evidence) :
    positive (review check_3e52f676acb8_60 e) ↔ confirmed check_3e52f676acb8_60 e :=
  positive_iff check_3e52f676acb8_60 e
example : tests check_3e52f676acb8_60 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
