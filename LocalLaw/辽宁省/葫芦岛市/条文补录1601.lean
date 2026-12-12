import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第二十七条（节选）　供热单位应当建立用户室温检测档案，
建立或设立事项
-/
def check_f36863c622a0_27 : Rule := ⟨.establish, "供热单位", "用户室温检测档案"⟩
theorem rule_f36863c622a0_27 (e : Evidence) :
    review check_f36863c622a0_27 e = .missing ↔ gap check_f36863c622a0_27 e :=
  gap_iff check_f36863c622a0_27 e
example : tests check_f36863c622a0_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第四条（节选）　市、县（市）区人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_91534527b6ac_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市）区人民政府", "市容和环境卫生事业"⟩
theorem rule_91534527b6ac_4 (e : Evidence) :
    review check_91534527b6ac_4 e = .missing ↔ gap check_91534527b6ac_4 e :=
  gap_iff check_91534527b6ac_4 e
example : tests check_91534527b6ac_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第三十九条（节选）　环境卫生主管部门应当建立市容和环境卫生诚信评价制度，
建立或设立事项
-/
def check_91534527b6ac_39 : Rule := ⟨.establish, "环境卫生主管部门", "市容和环境卫生诚信评价制度"⟩
theorem rule_91534527b6ac_39 (e : Evidence) :
    review check_91534527b6ac_39 e = .missing ↔ gap check_91534527b6ac_39 e :=
  gap_iff check_91534527b6ac_39 e
example : tests check_91534527b6ac_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第二十四条（节选）　市、县（市）区人民政府应当建立惠民殡葬保障机制，
建立或设立事项
-/
def check_2973d5493536_24 : Rule := ⟨.establish, "市、县（市）区人民政府", "惠民殡葬保障机制"⟩
theorem rule_2973d5493536_24 (e : Evidence) :
    review check_2973d5493536_24 e = .missing ↔ gap check_2973d5493536_24 e :=
  gap_iff check_2973d5493536_24 e
example : tests check_2973d5493536_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第十九条（节选）　市、县（市）区人民政府住房和城乡建设、园林管理、水利、交通运输等部门应当将海绵城市建设纳入建设工程质量监督管理范围。
纳入或列入事项
-/
def check_a7647e004743_19 : Rule := ⟨.includeIn "建设工程质量监督管理范围", "市、县（市）区人民政府住房和城乡建设、园林管理、水利、交通运输等部门", "海绵城市建设"⟩
theorem rule_a7647e004743_19 (e : Evidence) :
    review check_a7647e004743_19 e = .missing ↔ gap check_a7647e004743_19 e :=
  gap_iff check_a7647e004743_19 e
example : tests check_a7647e004743_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第九条（节选）　按照产生者付费原则，市、县（市）区人民政府应当建立健全生活垃圾处理收费制度。
建立与健全事项
-/
def check_9309fe406a6e_9 : Rule := ⟨.both, "按照产生者付费原则，市、县（市）区人民政府", "生活垃圾处理收费制度"⟩
theorem rule_9309fe406a6e_9 (e : Evidence) :
    review check_9309fe406a6e_9 e = .missing ↔ gap check_9309fe406a6e_9 e :=
  gap_iff check_9309fe406a6e_9 e
example : tests check_9309fe406a6e_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第三十六条（节选）　机关、企事业单位、社会团体和其他组织，应当把学习掌握生活垃圾分类知识和履行分类投放义务等内容纳入对干部、职工的日常教育、管理和考评内容。
纳入或列入事项
-/
def check_9309fe406a6e_36 : Rule := ⟨.includeIn "对干部、职工的日常教育、管理和考评内容", "机关、企事业单位、社会团体和其他组织，", "学习掌握生活垃圾分类知识和履行分类投放义务等内容"⟩
theorem rule_9309fe406a6e_36 (e : Evidence) :
    review check_9309fe406a6e_36 e = .missing ↔ gap check_9309fe406a6e_36 e :=
  gap_iff check_9309fe406a6e_36 e
example : tests check_9309fe406a6e_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第四十条（节选）　市、县（市）区人民政府应当建立生活垃圾分类管理考核制度，
建立或设立事项
-/
def check_9309fe406a6e_40 : Rule := ⟨.establish, "市、县（市）区人民政府", "生活垃圾分类管理考核制度"⟩
theorem rule_9309fe406a6e_40 (e : Evidence) :
    review check_9309fe406a6e_40 e = .missing ↔ gap check_9309fe406a6e_40 e :=
  gap_iff check_9309fe406a6e_40 e
example : tests check_9309fe406a6e_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第三十六条（节选）　市场监督管理、公安机关交通管理、城市管理、生态环境、消防救援等部门和单位应当建立联合工作机制，
建立或设立事项
-/
def check_0e10219e9434_36 : Rule := ⟨.establish, "市场监督管理、公安机关交通管理、城市管理、生态环境、消防救援等部门和单位", "联合工作机制"⟩
theorem rule_0e10219e9434_36 (e : Evidence) :
    review check_0e10219e9434_36 e = .missing ↔ gap check_0e10219e9434_36 e :=
  gap_iff check_0e10219e9434_36 e
example : tests check_0e10219e9434_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第三十九条（节选）　教育部门、学校应当将电动自行车道路交通安全和消防安全教育纳入法治教育的内容。
纳入或列入事项
-/
def check_0e10219e9434_39 : Rule := ⟨.includeIn "法治教育的内容", "教育部门、学校", "电动自行车道路交通安全和消防安全教育"⟩
theorem rule_0e10219e9434_39 (e : Evidence) :
    review check_0e10219e9434_39 e = .missing ↔ gap check_0e10219e9434_39 e :=
  gap_iff check_0e10219e9434_39 e
example : tests check_0e10219e9434_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
