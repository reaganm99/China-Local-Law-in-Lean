import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第六条（节选）　根据省长、市长、县长、区长的提名，决定本级人民政府秘书长和政府组成部门的厅长、局长、主任的任免，并由本级人民政府报上一级人民政府备案。
备案报送路径与载明机关
-/
def check_b945cfbd49e3_6 : Rule :=
  ⟨"根据省长、市长、县长、区长的提名，决定本级人民政府秘书长和政府组成部门的厅长、局长、主任的任免，并由本级人民政府报", "上一级人民政府", .government⟩
theorem rule_b945cfbd49e3_6 (e : Evidence) :
    review check_b945cfbd49e3_6 e = .matched ↔ confirmed check_b945cfbd49e3_6 e :=
  matched_iff check_b945cfbd49e3_6 e
example : tests check_b945cfbd49e3_6 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第二条（节选）　海岸线由沿海设区的市人民政府根据国家标准划定，报省人民政府备案。
备案报送路径与载明机关
-/
def check_4a1e892b9c1c_2 : Rule :=
  ⟨"海岸线由沿海设区的市人民政府根据国家标准划定，报", "省人民政府", .government⟩
theorem rule_4a1e892b9c1c_2 (e : Evidence) :
    review check_4a1e892b9c1c_2 e = .matched ↔ confirmed check_4a1e892b9c1c_2 e :=
  matched_iff check_4a1e892b9c1c_2 e
example : tests check_4a1e892b9c1c_2 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第八条（节选）　批准后的设区的市、县（市、区）海洋功能区划，由省自然资源行政主管部门报国务院自然资源行政主管部门备案。
备案报送路径与载明机关
-/
def check_4a1e892b9c1c_8 : Rule :=
  ⟨"批准后的设区的市、县（市、区）海洋功能区划，由省自然资源行政主管部门报", "国务院自然资源行政主管部门", .department⟩
theorem rule_4a1e892b9c1c_8 (e : Evidence) :
    review check_4a1e892b9c1c_8 e = .matched ↔ confirmed check_4a1e892b9c1c_8 e :=
  matched_iff check_4a1e892b9c1c_8 e
example : tests check_4a1e892b9c1c_8 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第十四条（节选）　省人民政府根据本省经济社会发展水平、科学技术水平和改善生态环境质量的需要，依法制定生态环境质量标准、污染物排放标准和生态环境风险管控标准，并根据科技进步和经济社会发展适时修订，报国务院生态环境主管部门备案。
备案报送路径与载明机关
-/
def check_494db03361b4_14 : Rule :=
  ⟨"省人民政府根据本省经济社会发展水平、科学技术水平和改善生态环境质量的需要，依法制定生态环境质量标准、污染物排放标准和生态环境风险管控标准，并根据科技进步和经济社会发展适时修订，报", "国务院生态环境主管部门", .department⟩
theorem rule_494db03361b4_14 (e : Evidence) :
    review check_494db03361b4_14 e = .matched ↔ confirmed check_494db03361b4_14 e :=
  matched_iff check_494db03361b4_14 e
example : tests check_494db03361b4_14 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第七十条（节选）　行政规范性文件应当依法报有关机关备案。
备案报送路径与载明机关
-/
def check_9058c6e11002_70 : Rule :=
  ⟨"行政规范性文件应当依法报", "有关机关", .organ⟩
theorem rule_9058c6e11002_70 (e : Evidence) :
    review check_9058c6e11002_70 e = .matched ↔ confirmed check_9058c6e11002_70 e :=
  matched_iff check_9058c6e11002_70 e
example : tests check_9058c6e11002_70 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
