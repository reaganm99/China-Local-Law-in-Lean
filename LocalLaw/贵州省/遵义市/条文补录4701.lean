import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十九条（节选）　市、县级人民政府应当立足文化资源禀赋，鼓励和支持社会资本投资创作与历史文化名城保护相关的文学、影视、戏剧、音乐等文艺作品。
层级履行核对
-/
def check_44cd8f29d895_39 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "立足文化资源禀赋，鼓励和支持社会资本投资创作与历史文化名城保护相关的文学、影视、戏剧、音乐等文艺作品"⟩
theorem rule_44cd8f29d895_39 (e : Evidence) :
    review check_44cd8f29d895_39 e = .differentLevel ↔
    (e check_44cd8f29d895_39).area = .yes ∧ ∃ k, (e check_44cd8f29d895_39).category = some k ∧
      k ∉ check_44cd8f29d895_39.named := other_level_iff check_44cd8f29d895_39 e
example : tests check_44cd8f29d895_39 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第六条（节选）　市人民政府负责湘江保护工作，落实河（湖）长制、领导干部自然资源资产离任审计制，分级制定湘江保护属地责任制和保护目标，每年组织检查考核，考核结果纳入年度目标责任考核内容和领导干部政绩评价体系，并向社会公开。
层级职责核对
-/
def check_1c72648fcff6_6 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "湘江保护工作，落实河（湖）长制、领导干部自然资源资产离任审计制，分级制定湘江保护属地责任制和保护目标，每年组织检查考核，考核结果纳入年度目标责任考核内容和领导干部政绩评价体系，并向社会公开"⟩
theorem rule_1c72648fcff6_6 (e : Evidence) :
    review check_1c72648fcff6_6 e = .differentLevel ↔
    (e check_1c72648fcff6_6).area = .yes ∧ ∃ k, (e check_1c72648fcff6_6).category = some k ∧
      k ∉ check_1c72648fcff6_6.named := other_level_iff check_1c72648fcff6_6 e
example : tests check_1c72648fcff6_6 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十一条（节选）　市、县级人民政府应当深化农业供给侧结构性改革，加快发展农业新质生产力，健全全产业链发展机制，构建现代山地特色高效农业产业体系、生产体系、经营体系，拓展农业多种功能，挖掘乡村多元价值，推动农村一二三产业深度融合发展，建设现代山地特色高效农业强市。
层级履行核对
-/
def check_6e353f3c5383_11 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "深化农业供给侧结构性改革，加快发展农业新质生产力，健全全产业链发展机制，构建现代山地特色高效农业产业体系、生产体系、经营体系，拓展农业多种功能，挖掘乡村多元价值，推动农村一二三产业深度融合发展，建设现代山地特色高效农业强市"⟩
theorem rule_6e353f3c5383_11 (e : Evidence) :
    review check_6e353f3c5383_11 e = .differentLevel ↔
    (e check_6e353f3c5383_11).area = .yes ∧ ∃ k, (e check_6e353f3c5383_11).category = some k ∧
      k ∉ check_6e353f3c5383_11.named := other_level_iff check_6e353f3c5383_11 e
example : tests check_6e353f3c5383_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十二条（节选）　市、县级人民政府应当坚持种养结合、农牧循环、绿色发展，优化种养结构和空间布局，推动种植业、畜牧业、渔业融合发展。
层级履行核对
-/
def check_6e353f3c5383_12 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持种养结合、农牧循环、绿色发展，优化种养结构和空间布局，推动种植业、畜牧业、渔业融合发展"⟩
theorem rule_6e353f3c5383_12 (e : Evidence) :
    review check_6e353f3c5383_12 e = .differentLevel ↔
    (e check_6e353f3c5383_12).area = .yes ∧ ∃ k, (e check_6e353f3c5383_12).category = some k ∧
      k ∉ check_6e353f3c5383_12.named := other_level_iff check_6e353f3c5383_12 e
example : tests check_6e353f3c5383_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第七条（节选）　市、县级人民政府负责本行政区域内红色文化遗存保护利用工作，将红色文化遗存保护利用纳入本级国民经济和社会发展规划、国土空间规划、旅游发展规划，建立与红色文化遗存保护利用相适应的经费保障机制，并加强人员配备。
层级职责核对
-/
def check_450d4ff73c7e_7 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内红色文化遗存保护利用工作，将红色文化遗存保护利用纳入本级国民经济和社会发展规划、国土空间规划、旅游发展规划，建立与红色文化遗存保护利用相适应的经费保障机制，并加强人员配备"⟩
theorem rule_450d4ff73c7e_7 (e : Evidence) :
    review check_450d4ff73c7e_7 e = .differentLevel ↔
    (e check_450d4ff73c7e_7).area = .yes ∧ ∃ k, (e check_450d4ff73c7e_7).category = some k ∧
      k ∉ check_450d4ff73c7e_7.named := other_level_iff check_450d4ff73c7e_7 e
example : tests check_450d4ff73c7e_7 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
