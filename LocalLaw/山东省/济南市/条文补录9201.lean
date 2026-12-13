import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第九十六条（节选）　建筑方案，是指建设单位或者个人自行绘制的能够反映拟建建设工程基本情况的建设简图。
术语与末尾属类同一对象核对
-/
def check_e171b07aa5df_96 : Rule :=
  ⟨"建筑方案", "建设单位或者个人自行绘制的能够反映拟建建设工程基本情况", "建设简图", none⟩
theorem rule_e171b07aa5df_96 (e : Evidence) :
    positive (review check_e171b07aa5df_96 e) ↔ confirmed check_e171b07aa5df_96 e :=
  positive_iff check_e171b07aa5df_96 e
example : tests check_e171b07aa5df_96 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第二条（节选）　本条例所称城市公共交通，是指在市和县（市）、长清区人民政府确定的区域内，利用公共汽（电）车和城市公共交通设施，按照核定线路、站点、时间、票价运营，为公众提供基本出行服务的社会公益性事业。
术语与末尾属类同一对象核对
-/
def check_480ef3e46de0_2 : Rule :=
  ⟨"城市公共交通", "在市和县（市）、长清区人民政府确定的区域内，利用公共汽（电）车和城市公共交通设施，按照核定线路、站点、时间、票价运营，为公众提供基本出行服务", "社会公益性事业", none⟩
theorem rule_480ef3e46de0_2 (e : Evidence) :
    positive (review check_480ef3e46de0_2 e) ↔ confirmed check_480ef3e46de0_2 e :=
  positive_iff check_480ef3e46de0_2 e
example : tests check_480ef3e46de0_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第三条（节选）　本规定所称城建档案是指在城市规划、建设和管理中直接形成的有保存价值的文字、图表、图片、声像等纸质、电子和其他载体形式的历史记录。
术语与末尾属类同一对象核对
-/
def check_5c7b1c73ca37_3 : Rule :=
  ⟨"城建档案", "在城市规划、建设和管理中直接形成的有保存价值的文字、图表、图片、声像等纸质、电子和其他载体形式", "历史记录", none⟩
theorem rule_5c7b1c73ca37_3 (e : Evidence) :
    positive (review check_5c7b1c73ca37_3 e) ↔ confirmed check_5c7b1c73ca37_3 e :=
  positive_iff check_5c7b1c73ca37_3 e
example : tests check_5c7b1c73ca37_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第三条（节选）　本条例所称城市集中供热是指利用热电联产、区域锅炉、工业余热等热源通过热网向若干个街区乃至整个城市的热用户供热。
术语与末尾属类同一对象核对
-/
def check_85792f03d51e_3 : Rule :=
  ⟨"城市集中供热", "利用热电联产、区域锅炉、工业余热等热源通过热网向若干个街区乃至整个城市", "热用户供热", none⟩
theorem rule_85792f03d51e_3 (e : Evidence) :
    positive (review check_85792f03d51e_3 e) ↔ confirmed check_85792f03d51e_3 e :=
  positive_iff check_85792f03d51e_3 e
example : tests check_85792f03d51e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第七十八条（节选）　本条例所称城市道路地下空间是指城市道路规划红线内地下一定范围内的空间。
术语与末尾属类同一对象核对
-/
def check_1d68ba7b3e30_78 : Rule :=
  ⟨"城市道路地下空间", "城市道路规划红线内地下一定范围内", "空间", none⟩
theorem rule_1d68ba7b3e30_78 (e : Evidence) :
    positive (review check_1d68ba7b3e30_78 e) ↔ confirmed check_1d68ba7b3e30_78 e :=
  positive_iff check_1d68ba7b3e30_78 e
example : tests check_1d68ba7b3e30_78 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第四十七条（节选）　河道，是指河水流经的路线，包括湖泊（含水库）、行洪区、蓄洪区、滞洪区、人工水道。
释义及其明列示例核对
-/
def check_6699a2a37f4b_47 : Rule :=
  ⟨"河道", "河水流经", "路线", some "湖泊（含水库）、行洪区、蓄洪区、滞洪区、人工水道"⟩
theorem rule_6699a2a37f4b_47 (e : Evidence) :
    positive (review check_6699a2a37f4b_47 e) ↔ confirmed check_6699a2a37f4b_47 e :=
  positive_iff check_6699a2a37f4b_47 e
example : tests check_6699a2a37f4b_47 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第七十四条（节选）　重要用户，是指在本市社会、政治、经济生活中占有重要地位，对其中断供电将可能造成人身伤亡、较大环境污染、较大政治影响、较大经济损失、社会公共秩序严重混乱的用电单位或者对供电可靠性有特殊要求的用电场所的用电单位。
术语与末尾属类同一对象核对
-/
def check_65a54c721f6f_74 : Rule :=
  ⟨"重要用户", "在本市社会、政治、经济生活中占有重要地位，对其中断供电将可能造成人身伤亡、较大环境污染、较大政治影响、较大经济损失、社会公共秩序严重混乱的用电单位或者对供电可靠性有特殊要求的用电场所", "用电单位", none⟩
theorem rule_65a54c721f6f_74 (e : Evidence) :
    positive (review check_65a54c721f6f_74 e) ↔ confirmed check_65a54c721f6f_74 e :=
  positive_iff check_65a54c721f6f_74 e
example : tests check_65a54c721f6f_74 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第二条（节选）　本条例所称职业技能鉴定是指对劳动者或符合就业条件的其他人员进行技术等级的考核和技师资格的考评。
术语与末尾属类同一对象核对
-/
def check_55e8a2cee520_2 : Rule :=
  ⟨"职业技能鉴定", "对劳动者或符合就业条件的其他人员进行技术等级的考核和技师资格", "考评", none⟩
theorem rule_55e8a2cee520_2 (e : Evidence) :
    positive (review check_55e8a2cee520_2 e) ↔ confirmed check_55e8a2cee520_2 e :=
  positive_iff check_55e8a2cee520_2 e
example : tests check_55e8a2cee520_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第四十条（节选）　本条例所称再生水是指以污废水为水源，经再生工艺净化处理后水质达到再利用标准的非饮用水。
术语与末尾属类同一对象核对
-/
def check_284707f7a9b2_40 : Rule :=
  ⟨"再生水", "以污废水为水源，经再生工艺净化处理后水质达到再利用标准", "非饮用水", none⟩
theorem rule_284707f7a9b2_40 (e : Evidence) :
    positive (review check_284707f7a9b2_40 e) ↔ confirmed check_284707f7a9b2_40 e :=
  positive_iff check_284707f7a9b2_40 e
example : tests check_284707f7a9b2_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第三条（节选）　本办法所称行政村档案，是指行政村在其政治、经济、科学技术、文化教育及村民自治等活动中直接形成的对国家、集体和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
术语与末尾属类同一对象核对
-/
def check_3e43724c290b_3 : Rule :=
  ⟨"行政村档案", "行政村在其政治、经济、科学技术、文化教育及村民自治等活动中直接形成的对国家、集体和社会具有保存价值的各种文字、图表、声像等不同形式", "历史记录", none⟩
theorem rule_3e43724c290b_3 (e : Evidence) :
    positive (review check_3e43724c290b_3 e) ↔ confirmed check_3e43724c290b_3 e :=
  positive_iff check_3e43724c290b_3 e
example : tests check_3e43724c290b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
