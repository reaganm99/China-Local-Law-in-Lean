import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第八条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当建立农村人居环境基础设施长效管护机制，
建立或设立事项
-/
def check_6b618fdf92f3_8 : Rule := ⟨.establish, "市、县（市、区）、乡（镇）人民政府、街道办事处", "农村人居环境基础设施长效管护机制"⟩
theorem rule_6b618fdf92f3_8 (e : Evidence) :
    review check_6b618fdf92f3_8 e = .missing ↔ gap check_6b618fdf92f3_8 e :=
  gap_iff check_6b618fdf92f3_8 e
example : tests check_6b618fdf92f3_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第四条（节选）　市、县（市、区）人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_76429ab315e3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "市容和环境卫生事业"⟩
theorem rule_76429ab315e3_4 (e : Evidence) :
    review check_76429ab315e3_4 e = .missing ↔ gap check_76429ab315e3_4 e :=
  gap_iff check_76429ab315e3_4 e
example : tests check_76429ab315e3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b44bda08991f_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_b44bda08991f_5 (e : Evidence) :
    review check_b44bda08991f_5 e = .missing ↔ gap check_b44bda08991f_5 e :=
  gap_iff check_b44bda08991f_5 e
example : tests check_b44bda08991f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入年度目标绩效综合考核。
纳入或列入事项
-/
def check_b44bda08991f_42 : Rule := ⟨.includeIn "年度目标绩效综合考核", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_b44bda08991f_42 (e : Evidence) :
    review check_b44bda08991f_42 e = .missing ↔ gap check_b44bda08991f_42 e :=
  gap_iff check_b44bda08991f_42 e
example : tests check_b44bda08991f_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第七条（节选）　县（市、区）人民政府应当建立健全村级巡河员制度，
建立与健全事项
-/
def check_958467b713fd_7 : Rule := ⟨.both, "县（市、区）人民政府", "村级巡河员制度"⟩
theorem rule_958467b713fd_7 (e : Evidence) :
    review check_958467b713fd_7 e = .missing ↔ gap check_958467b713fd_7 e :=
  gap_iff check_958467b713fd_7 e
example : tests check_958467b713fd_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立健全水污染防治工作协调联动机制，
建立与健全事项
-/
def check_958467b713fd_8 : Rule := ⟨.both, "市、县（市、区）人民政府", "水污染防治工作协调联动机制"⟩
theorem rule_958467b713fd_8 (e : Evidence) :
    review check_958467b713fd_8 e = .missing ↔ gap check_958467b713fd_8 e :=
  gap_iff check_958467b713fd_8 e
example : tests check_958467b713fd_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十三条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当建立健全排水管网档案管理制度。
建立与健全事项
-/
def check_958467b713fd_23 : Rule := ⟨.both, "市、县（市、区）人民政府住房和城乡建设主管部门", "排水管网档案管理制度"⟩
theorem rule_958467b713fd_23 (e : Evidence) :
    review check_958467b713fd_23 e = .missing ↔ gap check_958467b713fd_23 e :=
  gap_iff check_958467b713fd_23 e
example : tests check_958467b713fd_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三十八条（节选）　市、县（市、区）、乡（镇）人民政府和供水单位应当建立健全饮用水水源保护责任制，
建立与健全事项
-/
def check_958467b713fd_38 : Rule := ⟨.both, "市、县（市、区）、乡（镇）人民政府和供水单位", "饮用水水源保护责任制"⟩
theorem rule_958467b713fd_38 (e : Evidence) :
    review check_958467b713fd_38 e = .missing ↔ gap check_958467b713fd_38 e :=
  gap_iff check_958467b713fd_38 e
example : tests check_958467b713fd_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第四条（节选）　市、县（市、区）人民政府是海绵城市建设的责任主体，应当将海绵城市建设管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_660871b695af_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府是海绵城市建设的责任主体，", "海绵城市建设管理"⟩
theorem rule_660871b695af_4 (e : Evidence) :
    review check_660871b695af_4 e = .missing ↔ gap check_660871b695af_4 e :=
  gap_iff check_660871b695af_4 e
example : tests check_660871b695af_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二十七条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当建立海绵城市监测管控评估平台，
建立或设立事项
-/
def check_660871b695af_27 : Rule := ⟨.establish, "市、县（市、区）人民政府住房和城乡建设主管部门", "海绵城市监测管控评估平台"⟩
theorem rule_660871b695af_27 (e : Evidence) :
    review check_660871b695af_27 e = .missing ↔ gap check_660871b695af_27 e :=
  gap_iff check_660871b695af_27 e
example : tests check_660871b695af_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二十三条（节选）　市、县（市、区）、乡镇人民政府和街道办事处应当建立社区志愿服务保障和激励机制，
建立或设立事项
-/
def check_e431ec3760cc_23 : Rule := ⟨.establish, "市、县（市、区）、乡镇人民政府和街道办事处", "社区志愿服务保障和激励机制"⟩
theorem rule_e431ec3760cc_23 (e : Evidence) :
    review check_e431ec3760cc_23 e = .missing ↔ gap check_e431ec3760cc_23 e :=
  gap_iff check_e431ec3760cc_23 e
example : tests check_e431ec3760cc_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当将社区工作者队伍建设纳入本级人才发展规划，
纳入或列入事项
-/
def check_e431ec3760cc_25 : Rule := ⟨.includeIn "本级人才发展规划", "市、县（市、区）人民政府", "社区工作者队伍建设"⟩
theorem rule_e431ec3760cc_25 (e : Evidence) :
    review check_e431ec3760cc_25 e = .missing ↔ gap check_e431ec3760cc_25 e :=
  gap_iff check_e431ec3760cc_25 e
example : tests check_e431ec3760cc_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
