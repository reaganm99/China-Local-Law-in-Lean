import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第四条（节选）　市、化州市人民政府应当将化橘红保护及其产业发展相关工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_b07f33457eb2_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、化州市人民政府", "化橘红保护及其产业发展相关工作"⟩
theorem rule_b07f33457eb2_4 (e : Evidence) :
    review check_b07f33457eb2_4 e = .missing ↔ gap check_b07f33457eb2_4 e :=
  gap_iff check_b07f33457eb2_4 e
example : tests check_b07f33457eb2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十二条（节选）　地理标志证明商标注册人应当制定地理标志证明商标使用管理规则，
制定文件
-/
def check_b07f33457eb2_22 : Rule := ⟨.formulate, "地理标志证明商标注册人", "地理标志证明商标使用管理规则"⟩
theorem rule_b07f33457eb2_22 (e : Evidence) :
    review check_b07f33457eb2_22 e = .missing ↔ gap check_b07f33457eb2_22 e :=
  gap_iff check_b07f33457eb2_22 e
example : tests check_b07f33457eb2_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第四十条（节选）　市、化州市市场监督管理主管部门应当建立地理标志专用标志使用情况年报制度。
建立或设立事项
-/
def check_b07f33457eb2_40 : Rule := ⟨.establish, "市、化州市市场监督管理主管部门", "地理标志专用标志使用情况年报制度"⟩
theorem rule_b07f33457eb2_40 (e : Evidence) :
    review check_b07f33457eb2_40 e = .missing ↔ gap check_b07f33457eb2_40 e :=
  gap_iff check_b07f33457eb2_40 e
example : tests check_b07f33457eb2_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第八条（节选）　市、区（县级市）林长应当将责任区域内古荔枝树保护情况列入重点巡查事项，
纳入或列入事项
-/
def check_d84363101a41_8 : Rule := ⟨.includeIn "重点巡查事项", "市、区（县级市）林长", "责任区域内古荔枝树保护情况"⟩
theorem rule_d84363101a41_8 (e : Evidence) :
    review check_d84363101a41_8 e = .missing ↔ gap check_d84363101a41_8 e :=
  gap_iff check_d84363101a41_8 e
example : tests check_d84363101a41_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第五十三条（节选）　市、区（县级市）人民政府应当编制公共厕所建设规划，
编制文件
-/
def check_7b314c82ae9d_53 : Rule := ⟨.compile, "市、区（县级市）人民政府", "公共厕所建设规划"⟩
theorem rule_7b314c82ae9d_53 (e : Evidence) :
    review check_7b314c82ae9d_53 e = .missing ↔ gap check_7b314c82ae9d_53 e :=
  gap_iff check_7b314c82ae9d_53 e
example : tests check_7b314c82ae9d_53 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第三条（节选）　市、区（县级市）人民政府应当将文明行为促进工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_210403cce665_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区（县级市）人民政府", "文明行为促进工作"⟩
theorem rule_210403cce665_3 (e : Evidence) :
    review check_210403cce665_3 e = .missing ↔ gap check_210403cce665_3 e :=
  gap_iff check_210403cce665_3 e
example : tests check_210403cce665_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第十九条（节选）　消防救援机构、行业主管部门以及住房和城乡建设、应急管理、市场监督管理、城市管理和综合执法等有关部门和镇人民政府、街道办事处应当建立新业态经营场所消防安全信息通报和执法协作机制，
建立或设立事项
-/
def check_070dc95d1ae0_19 : Rule := ⟨.establish, "消防救援机构、行业主管部门以及住房和城乡建设、应急管理、市场监督管理、城市管理和综合执法等有关部门和镇人民政府、街道办事处", "新业态经营场所消防安全信息通报和执法协作机制"⟩
theorem rule_070dc95d1ae0_19 (e : Evidence) :
    review check_070dc95d1ae0_19 e = .missing ↔ gap check_070dc95d1ae0_19 e :=
  gap_iff check_070dc95d1ae0_19 e
example : tests check_070dc95d1ae0_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第四条（节选）　市、区（县级市）人民政府应当将森林防火联防经费纳入本级财政预算。
纳入或列入事项
-/
def check_5b644322a57e_4 : Rule := ⟨.includeIn "本级财政预算", "市、区（县级市）人民政府", "森林防火联防经费"⟩
theorem rule_5b644322a57e_4 (e : Evidence) :
    review check_5b644322a57e_4 e = .missing ↔ gap check_5b644322a57e_4 e :=
  gap_iff check_5b644322a57e_4 e
example : tests check_5b644322a57e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十七条（节选）　市、区（县级市）人民政府应当建立和完善气象灾害预警信息发布系统。
建立与健全事项
-/
def check_ed55f0012df8_17 : Rule := ⟨.both, "市、区（县级市）人民政府", "气象灾害预警信息发布系统"⟩
theorem rule_ed55f0012df8_17 (e : Evidence) :
    review check_ed55f0012df8_17 e = .missing ↔ gap check_ed55f0012df8_17 e :=
  gap_iff check_ed55f0012df8_17 e
example : tests check_ed55f0012df8_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十八条（节选）　气象灾害防御重点单位应当制定完善本单位气象灾害应急预案。
制定文件
-/
def check_ed55f0012df8_18 : Rule := ⟨.formulate, "气象灾害防御重点单位", "完善本单位气象灾害应急预案"⟩
theorem rule_ed55f0012df8_18 (e : Evidence) :
    review check_ed55f0012df8_18 e = .missing ↔ gap check_ed55f0012df8_18 e :=
  gap_iff check_ed55f0012df8_18 e
example : tests check_ed55f0012df8_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十条（节选）　市、区（县级市）人民政府应当建立气象灾害隐患排查治理制度，
建立或设立事项
-/
def check_ed55f0012df8_20 : Rule := ⟨.establish, "市、区（县级市）人民政府", "气象灾害隐患排查治理制度"⟩
theorem rule_ed55f0012df8_20 (e : Evidence) :
    review check_ed55f0012df8_20 e = .missing ↔ gap check_ed55f0012df8_20 e :=
  gap_iff check_ed55f0012df8_20 e
example : tests check_ed55f0012df8_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第三条（节选）　市、区（县级市）人民政府应当建立健全生活垃圾分类工作协调机制，
建立与健全事项
-/
def check_c7d9b1925f80_3 : Rule := ⟨.both, "市、区（县级市）人民政府", "生活垃圾分类工作协调机制"⟩
theorem rule_c7d9b1925f80_3 (e : Evidence) :
    review check_c7d9b1925f80_3 e = .missing ↔ gap check_c7d9b1925f80_3 e :=
  gap_iff check_c7d9b1925f80_3 e
example : tests check_c7d9b1925f80_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十四条（节选）　市城市管理和综合执法部门应当制定分类收集容器设置规范。
制定文件
-/
def check_c7d9b1925f80_14 : Rule := ⟨.formulate, "市城市管理和综合执法部门", "分类收集容器设置规范"⟩
theorem rule_c7d9b1925f80_14 (e : Evidence) :
    review check_c7d9b1925f80_14 e = .missing ↔ gap check_c7d9b1925f80_14 e :=
  gap_iff check_c7d9b1925f80_14 e
example : tests check_c7d9b1925f80_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第三十二条（节选）　市、区（县级市）城市管理和综合执法、住房城乡建设主管部门应当建立本级生活垃圾分类管理信息系统，
建立或设立事项
-/
def check_c7d9b1925f80_32 : Rule := ⟨.establish, "市、区（县级市）城市管理和综合执法、住房城乡建设主管部门", "本级生活垃圾分类管理信息系统"⟩
theorem rule_c7d9b1925f80_32 (e : Evidence) :
    review check_c7d9b1925f80_32 e = .missing ↔ gap check_c7d9b1925f80_32 e :=
  gap_iff check_c7d9b1925f80_32 e
example : tests check_c7d9b1925f80_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第三十三条（节选）　市、区（县级市）人民政府应当将生活垃圾分类管理工作纳入绩效考核体系进行考核。
纳入或列入事项
-/
def check_c7d9b1925f80_33 : Rule := ⟨.includeIn "绩效考核体系进行考核", "市、区（县级市）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_c7d9b1925f80_33 (e : Evidence) :
    review check_c7d9b1925f80_33 e = .missing ↔ gap check_c7d9b1925f80_33 e :=
  gap_iff check_c7d9b1925f80_33 e
example : tests check_c7d9b1925f80_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十条（节选）　市、区（县级市）人民政府应当建立畜禽养殖污染防治数据库，
建立或设立事项
-/
def check_4f70fd66c3ac_10 : Rule := ⟨.establish, "市、区（县级市）人民政府", "畜禽养殖污染防治数据库"⟩
theorem rule_4f70fd66c3ac_10 (e : Evidence) :
    review check_4f70fd66c3ac_10 e = .missing ↔ gap check_4f70fd66c3ac_10 e :=
  gap_iff check_4f70fd66c3ac_10 e
example : tests check_4f70fd66c3ac_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第四条（节选）　市人民政府、高州市人民政府应当将高州水库水质保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a7ad57ee3bcb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、高州市人民政府", "高州水库水质保护工作"⟩
theorem rule_a7ad57ee3bcb_4 (e : Evidence) :
    review check_a7ad57ee3bcb_4 e = .missing ↔ gap check_a7ad57ee3bcb_4 e :=
  gap_iff check_a7ad57ee3bcb_4 e
example : tests check_a7ad57ee3bcb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第七条（节选）　市人民政府、高州市人民政府应当将生活污水处理设施建设与运营、污染防治、垃圾处置和生态补偿等高州水库水质保护经费纳入本级财政预算。
纳入或列入事项
-/
def check_a7ad57ee3bcb_7 : Rule := ⟨.includeIn "本级财政预算", "市人民政府、高州市人民政府", "生活污水处理设施建设与运营、污染防治、垃圾处置和生态补偿等高州水库水质保护经费"⟩
theorem rule_a7ad57ee3bcb_7 (e : Evidence) :
    review check_a7ad57ee3bcb_7 e = .missing ↔ gap check_a7ad57ee3bcb_7 e :=
  gap_iff check_a7ad57ee3bcb_7 e
example : tests check_a7ad57ee3bcb_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第十七条（节选）　市人民政府应当建立水库保护区生态补偿机制，
建立或设立事项
-/
def check_a7ad57ee3bcb_17 : Rule := ⟨.establish, "市人民政府", "水库保护区生态补偿机制"⟩
theorem rule_a7ad57ee3bcb_17 (e : Evidence) :
    review check_a7ad57ee3bcb_17 e = .missing ↔ gap check_a7ad57ee3bcb_17 e :=
  gap_iff check_a7ad57ee3bcb_17 e
example : tests check_a7ad57ee3bcb_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
