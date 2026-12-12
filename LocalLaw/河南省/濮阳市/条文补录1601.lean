import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第六条（节选）　市、县、区人民政府应当将中小学校、幼儿园规划建设实施情况纳入政府履行教育职责评价体系，
纳入或列入事项
-/
def check_27540e950a77_6 : Rule := ⟨.includeIn "政府履行教育职责评价体系", "市、县、区人民政府", "中小学校、幼儿园规划建设实施情况"⟩
theorem rule_27540e950a77_6 (e : Evidence) :
    review check_27540e950a77_6 e = .missing ↔ gap check_27540e950a77_6 e :=
  gap_iff check_27540e950a77_6 e
example : tests check_27540e950a77_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第九条（节选）　教育主管部门、农村学校（幼儿园）应当将农村生活垃圾治理等生态环境保护知识纳入学校教育和社会实践内容。
纳入或列入事项
-/
def check_409e03e541f8_9 : Rule := ⟨.includeIn "学校教育和社会实践内容", "教育主管部门、农村学校（幼儿园）", "农村生活垃圾治理等生态环境保护知识"⟩
theorem rule_409e03e541f8_9 (e : Evidence) :
    review check_409e03e541f8_9 e = .missing ↔ gap check_409e03e541f8_9 e :=
  gap_iff check_409e03e541f8_9 e
example : tests check_409e03e541f8_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第三十七条（节选）　市、卫河流域县人民政府应当将反映卫河流域地方特色、体现卫河流域文化精神、适宜普及推广的曲艺、戏剧、游艺等纳入各级公共文化服务目录，
纳入或列入事项
-/
def check_ade3587b5d82_37 : Rule := ⟨.includeIn "各级公共文化服务目录", "市、卫河流域县人民政府", "反映卫河流域地方特色、体现卫河流域文化精神、适宜普及推广的曲艺、戏剧、游艺等"⟩
theorem rule_ade3587b5d82_37 (e : Evidence) :
    review check_ade3587b5d82_37 e = .missing ↔ gap check_ade3587b5d82_37 e :=
  gap_iff check_ade3587b5d82_37 e
example : tests check_ade3587b5d82_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第七条（节选）　市、县、区人民政府应当建立政府主导、市场运作、多方投入、社会参与的机制，
建立或设立事项
-/
def check_076c07539ec0_7 : Rule := ⟨.establish, "市、县、区人民政府", "政府主导、市场运作、多方投入、社会参与的机制"⟩
theorem rule_076c07539ec0_7 (e : Evidence) :
    review check_076c07539ec0_7 e = .missing ↔ gap check_076c07539ec0_7 e :=
  gap_iff check_076c07539ec0_7 e
example : tests check_076c07539ec0_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十条（节选）　网格化服务管理机构、网格联动部门应当建立健全信息安全保障机制，
建立与健全事项
-/
def check_049aef27d1f1_20 : Rule := ⟨.both, "网格化服务管理机构、网格联动部门", "信息安全保障机制"⟩
theorem rule_049aef27d1f1_20 (e : Evidence) :
    review check_049aef27d1f1_20 e = .missing ↔ gap check_049aef27d1f1_20 e :=
  gap_iff check_049aef27d1f1_20 e
example : tests check_049aef27d1f1_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十二条（节选）　市、县、区基层网格化服务管理主管部门、乡镇人民政府、街道办事处应当建立健全网格化服务管理人员职业技能培训机制，
建立与健全事项
-/
def check_049aef27d1f1_22 : Rule := ⟨.both, "市、县、区基层网格化服务管理主管部门、乡镇人民政府、街道办事处", "网格化服务管理人员职业技能培训机制"⟩
theorem rule_049aef27d1f1_22 (e : Evidence) :
    review check_049aef27d1f1_22 e = .missing ↔ gap check_049aef27d1f1_22 e :=
  gap_iff check_049aef27d1f1_22 e
example : tests check_049aef27d1f1_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第十二条（节选）　市、县（区）人民政府应当建立大气污染防治网格化监督管理制度。
建立或设立事项
-/
def check_2a5cc839d0b2_12 : Rule := ⟨.establish, "市、县（区）人民政府", "大气污染防治网格化监督管理制度"⟩
theorem rule_2a5cc839d0b2_12 (e : Evidence) :
    review check_2a5cc839d0b2_12 e = .missing ↔ gap check_2a5cc839d0b2_12 e :=
  gap_iff check_2a5cc839d0b2_12 e
example : tests check_2a5cc839d0b2_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三十五条（节选）　市、县（区）住房和城乡建设部门应当建立扬尘控制责任制度，
建立或设立事项
-/
def check_2a5cc839d0b2_35 : Rule := ⟨.establish, "市、县（区）住房和城乡建设部门", "扬尘控制责任制度"⟩
theorem rule_2a5cc839d0b2_35 (e : Evidence) :
    review check_2a5cc839d0b2_35 e = .missing ↔ gap check_2a5cc839d0b2_35 e :=
  gap_iff check_2a5cc839d0b2_35 e
example : tests check_2a5cc839d0b2_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十六条（节选）　市、县、区人民政府应当将已建成住宅区居家社区养老服务设施建设纳入城市更新内容，
纳入或列入事项
-/
def check_5d1db6630303_16 : Rule := ⟨.includeIn "城市更新内容", "市、县、区人民政府", "已建成住宅区居家社区养老服务设施建设"⟩
theorem rule_5d1db6630303_16 (e : Evidence) :
    review check_5d1db6630303_16 e = .missing ↔ gap check_5d1db6630303_16 e :=
  gap_iff check_5d1db6630303_16 e
example : tests check_5d1db6630303_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第二十条（节选）　市、县、区人民政府民政部门应当将居家社区养老服务设施运营管理纳入智慧养老服务平台，
纳入或列入事项
-/
def check_5d1db6630303_20 : Rule := ⟨.includeIn "智慧养老服务平台", "市、县、区人民政府民政部门", "居家社区养老服务设施运营管理"⟩
theorem rule_5d1db6630303_20 (e : Evidence) :
    review check_5d1db6630303_20 e = .missing ↔ gap check_5d1db6630303_20 e :=
  gap_iff check_5d1db6630303_20 e
example : tests check_5d1db6630303_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第十七条（节选）　生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门应当建立日常巡查机制，
建立或设立事项
-/
def check_3577e14b683f_17 : Rule := ⟨.establish, "生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门", "日常巡查机制"⟩
theorem rule_3577e14b683f_17 (e : Evidence) :
    review check_3577e14b683f_17 e = .missing ↔ gap check_3577e14b683f_17 e :=
  gap_iff check_3577e14b683f_17 e
example : tests check_3577e14b683f_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第八条（节选）　市、县（区）人民政府应当建立城乡居民生活能源日常供应和应急保障机制。
建立或设立事项
-/
def check_e4025a4eb01d_8 : Rule := ⟨.establish, "市、县（区）人民政府", "城乡居民生活能源日常供应和应急保障机制"⟩
theorem rule_e4025a4eb01d_8 (e : Evidence) :
    review check_e4025a4eb01d_8 e = .missing ↔ gap check_e4025a4eb01d_8 e :=
  gap_iff check_e4025a4eb01d_8 e
example : tests check_e4025a4eb01d_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第六条（节选）　市、有关县（区）人民政府和管理机构应当建立马颊河保护工作协调机制，
建立或设立事项
-/
def check_64efa20cae60_6 : Rule := ⟨.establish, "市、有关县（区）人民政府和管理机构", "马颊河保护工作协调机制"⟩
theorem rule_64efa20cae60_6 (e : Evidence) :
    review check_64efa20cae60_6 e = .missing ↔ gap check_64efa20cae60_6 e :=
  gap_iff check_64efa20cae60_6 e
example : tests check_64efa20cae60_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第八条（节选）　市人民政府应当建立健全马颊河生态保护补偿制度，
建立与健全事项
-/
def check_64efa20cae60_8 : Rule := ⟨.both, "市人民政府", "马颊河生态保护补偿制度"⟩
theorem rule_64efa20cae60_8 (e : Evidence) :
    review check_64efa20cae60_8 e = .missing ↔ gap check_64efa20cae60_8 e :=
  gap_iff check_64efa20cae60_8 e
example : tests check_64efa20cae60_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
