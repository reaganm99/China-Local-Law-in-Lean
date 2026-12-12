import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城镇环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_58291c31fa99_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城镇环境卫生事业"⟩
theorem rule_58291c31fa99_4 (e : Evidence) :
    review check_58291c31fa99_4 e = .missing ↔ gap check_58291c31fa99_4 e :=
  gap_iff check_58291c31fa99_4 e
example : tests check_58291c31fa99_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立健全文明行为促进工作目标责任制和考核制度。
建立与健全事项
-/
def check_e047652abb26_22 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为促进工作目标责任制和考核制度"⟩
theorem rule_e047652abb26_22 (e : Evidence) :
    review check_e047652abb26_22 e = .missing ↔ gap check_e047652abb26_22 e :=
  gap_iff check_e047652abb26_22 e
example : tests check_e047652abb26_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第二十三条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设工作指导委员会应当建立健全文明行为表彰奖励制度，
建立与健全事项
-/
def check_e047652abb26_23 : Rule := ⟨.both, "市、县（市、区）人民政府及有关部门、精神文明建设工作指导委员会", "文明行为表彰奖励制度"⟩
theorem rule_e047652abb26_23 (e : Evidence) :
    review check_e047652abb26_23 e = .missing ↔ gap check_e047652abb26_23 e :=
  gap_iff check_e047652abb26_23 e
example : tests check_e047652abb26_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第二十五条（节选）　市、县（市、区）精神文明建设指导委员会工作机构应当建立新时代文明实践活动体系，
建立或设立事项
-/
def check_e047652abb26_25 : Rule := ⟨.establish, "市、县（市、区）精神文明建设指导委员会工作机构", "新时代文明实践活动体系"⟩
theorem rule_e047652abb26_25 (e : Evidence) :
    review check_e047652abb26_25 e = .missing ↔ gap check_e047652abb26_25 e :=
  gap_iff check_e047652abb26_25 e
example : tests check_e047652abb26_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十条（节选）　市、县（市、区）气象主管机构应当建立重点单位信息库，
建立或设立事项
-/
def check_bfac67d6177d_10 : Rule := ⟨.establish, "市、县（市、区）气象主管机构", "重点单位信息库"⟩
theorem rule_bfac67d6177d_10 (e : Evidence) :
    review check_bfac67d6177d_10 e = .missing ↔ gap check_bfac67d6177d_10 e :=
  gap_iff check_bfac67d6177d_10 e
example : tests check_bfac67d6177d_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第六条（节选）　市、县（市、区）人民政府应当将生活垃圾分类管理所需经费列入本级财政预算，
纳入或列入事项
-/
def check_470d261d03ac_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "生活垃圾分类管理所需经费"⟩
theorem rule_470d261d03ac_6 (e : Evidence) :
    review check_470d261d03ac_6 e = .missing ↔ gap check_470d261d03ac_6 e :=
  gap_iff check_470d261d03ac_6 e
example : tests check_470d261d03ac_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第八条（节选）　榆林市、神木市人民政府应当将红碱淖保护区工作纳入对所属有关部门和下一级人民政府年度目标责任考核的内容，
纳入或列入事项
-/
def check_78dccac06942_8 : Rule := ⟨.includeIn "对所属有关部门和下一级人民政府年度目标责任考核的内容", "榆林市、神木市人民政府", "红碱淖保护区工作"⟩
theorem rule_78dccac06942_8 (e : Evidence) :
    review check_78dccac06942_8 e = .missing ↔ gap check_78dccac06942_8 e :=
  gap_iff check_78dccac06942_8 e
example : tests check_78dccac06942_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第八条（节选）　市、靖边县人民政府应当将统万城遗址保护所需经费分别列入本级财政预算，
纳入或列入事项
-/
def check_e57a31b82af3_8 : Rule := ⟨.includeIn "本级财政预算", "市、靖边县人民政府", "统万城遗址保护所需经费分别"⟩
theorem rule_e57a31b82af3_8 (e : Evidence) :
    review check_e57a31b82af3_8 e = .missing ↔ gap check_e57a31b82af3_8 e :=
  gap_iff check_e57a31b82af3_8 e
example : tests check_e57a31b82af3_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第八条（节选）　市、县（市、区）人民政府应当将节约用水工作纳入对所属有关部门和下一级人民政府年度目标责任考核评价的内容。
纳入或列入事项
-/
def check_749cf656eb43_8 : Rule := ⟨.includeIn "对所属有关部门和下一级人民政府年度目标责任考核评价的内容", "市、县（市、区）人民政府", "节约用水工作"⟩
theorem rule_749cf656eb43_8 (e : Evidence) :
    review check_749cf656eb43_8 e = .missing ↔ gap check_749cf656eb43_8 e :=
  gap_iff check_749cf656eb43_8 e
example : tests check_749cf656eb43_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第十九条（节选）　新建、扩建、改建的建设项目，应当制定节约用水方案，
制定文件
-/
def check_749cf656eb43_19 : Rule := ⟨.formulate, "新建、扩建、改建的建设项目，", "节约用水方案"⟩
theorem rule_749cf656eb43_19 (e : Evidence) :
    review check_749cf656eb43_19 e = .missing ↔ gap check_749cf656eb43_19 e :=
  gap_iff check_749cf656eb43_19 e
example : tests check_749cf656eb43_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第二十七条（节选）　工业企业应当建立节约用水管理制度，
建立或设立事项
-/
def check_749cf656eb43_27 : Rule := ⟨.establish, "工业企业", "节约用水管理制度"⟩
theorem rule_749cf656eb43_27 (e : Evidence) :
    review check_749cf656eb43_27 e = .missing ↔ gap check_749cf656eb43_27 e :=
  gap_iff check_749cf656eb43_27 e
example : tests check_749cf656eb43_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当编制本行政区域的非常规水利用专项规划，
编制文件
-/
def check_749cf656eb43_34 : Rule := ⟨.compile, "市、县（市、区）人民政府", "本行政区域的非常规水利用专项规划"⟩
theorem rule_749cf656eb43_34 (e : Evidence) :
    review check_749cf656eb43_34 e = .missing ↔ gap check_749cf656eb43_34 e :=
  gap_iff check_749cf656eb43_34 e
example : tests check_749cf656eb43_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全陕北民歌知识产权保护工作机制，
建立与健全事项
-/
def check_ec45eede29ec_15 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "陕北民歌知识产权保护工作机制"⟩
theorem rule_ec45eede29ec_15 (e : Evidence) :
    review check_ec45eede29ec_15 e = .missing ↔ gap check_ec45eede29ec_15 e :=
  gap_iff check_ec45eede29ec_15 e
example : tests check_ec45eede29ec_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当将陕北民歌保护传承发展经费列入本级年度财政预算，
纳入或列入事项
-/
def check_ec45eede29ec_26 : Rule := ⟨.includeIn "本级年度财政预算", "市、县（市、区）人民政府", "陕北民歌保护传承发展经费"⟩
theorem rule_ec45eede29ec_26 (e : Evidence) :
    review check_ec45eede29ec_26 e = .missing ↔ gap check_ec45eede29ec_26 e :=
  gap_iff check_ec45eede29ec_26 e
example : tests check_ec45eede29ec_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当将陕北民歌演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_ec45eede29ec_27 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县（市、区）人民政府", "陕北民歌演出"⟩
theorem rule_ec45eede29ec_27 (e : Evidence) :
    review check_ec45eede29ec_27 e = .missing ↔ gap check_ec45eede29ec_27 e :=
  gap_iff check_ec45eede29ec_27 e
example : tests check_ec45eede29ec_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
