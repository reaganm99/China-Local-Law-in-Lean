import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二十九条（节选）　市、旗（市、区）、苏木乡镇人民政府应当加强乡村清洁能源建设，
加强工作
-/
def check_23f7c63f326b_29 : Rule := ⟨"市、旗（市、区）、苏木乡镇人民政府", .strengthen, "乡村清洁能源建设"⟩
theorem rule_23f7c63f326b_29 (e : Evidence) :
    review check_23f7c63f326b_29 e = .missing ↔ gap check_23f7c63f326b_29 e :=
  gap_iff check_23f7c63f326b_29 e
example : tests check_23f7c63f326b_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十七条（节选）　市、旗（市、区）、苏木乡镇人民政府应当组织开展社会主义核心价值观、铸牢中华民族共同体意识、国情区情市情等宣传教育。
组织开展活动
-/
def check_23f7c63f326b_57 : Rule := ⟨"市、旗（市、区）、苏木乡镇人民政府", .organizeConduct, "社会主义核心价值观、铸牢中华民族共同体意识、国情区情市情等宣传教育"⟩
theorem rule_23f7c63f326b_57 (e : Evidence) :
    review check_23f7c63f326b_57 e = .missing ↔ gap check_23f7c63f326b_57 e :=
  gap_iff check_23f7c63f326b_57 e
example : tests check_23f7c63f326b_57 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第四条（节选）　市、旗（市、区）人民政府应当加强本行政区域内历史建筑的保护、管理和利用工作，
加强工作
-/
def check_52afc730ab25_4 : Rule := ⟨"市、旗（市、区）人民政府", .strengthen, "本行政区域内历史建筑的保护、管理和利用工作"⟩
theorem rule_52afc730ab25_4 (e : Evidence) :
    review check_52afc730ab25_4 e = .missing ↔ gap check_52afc730ab25_4 e :=
  gap_iff check_52afc730ab25_4 e
example : tests check_52afc730ab25_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第八条（节选）　市、旗（市、区）人民政府及其有关部门应当加强历史建筑保护的宣传教育，
加强工作
-/
def check_52afc730ab25_8 : Rule := ⟨"市、旗（市、区）人民政府及其有关部门", .strengthen, "历史建筑保护的宣传教育"⟩
theorem rule_52afc730ab25_8 (e : Evidence) :
    review check_52afc730ab25_8 e = .missing ↔ gap check_52afc730ab25_8 e :=
  gap_iff check_52afc730ab25_8 e
example : tests check_52afc730ab25_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第五条（节选）　市、旗（市区）人民政府应当加强对养犬管理工作的组织领导，
加强工作
-/
def check_3802efd37c2e_5 : Rule := ⟨"市、旗（市区）人民政府", .strengthen, "对养犬管理工作的组织领导"⟩
theorem rule_3802efd37c2e_5 (e : Evidence) :
    review check_3802efd37c2e_5 e = .missing ↔ gap check_3802efd37c2e_5 e :=
  gap_iff check_3802efd37c2e_5 e
example : tests check_3802efd37c2e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三十七条（节选）　市、旗（市、区）人民政府有关部门应当加强车站、服务区、旅游景区、医疗机构、公园、广场、大型商场等人员密集的公共场所文明行为的宣传教育和监督管理。
加强工作
-/
def check_f609c299a580_37 : Rule := ⟨"市、旗（市、区）人民政府有关部门", .strengthen, "车站、服务区、旅游景区、医疗机构、公园、广场、大型商场等人员密集的公共场所文明行为的宣传教育和监督管理"⟩
theorem rule_f609c299a580_37 (e : Evidence) :
    review check_f609c299a580_37 e = .missing ↔ gap check_f609c299a580_37 e :=
  gap_iff check_f609c299a580_37 e
example : tests check_f609c299a580_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第九条（节选）　市、旗（市、区）人民政府及其相关部门应当加强绿色矿山建设的宣传，
加强工作
-/
def check_9440267c77ff_9 : Rule := ⟨"市、旗（市、区）人民政府及其相关部门", .strengthen, "绿色矿山建设的宣传"⟩
theorem rule_9440267c77ff_9 (e : Evidence) :
    review check_9440267c77ff_9 e = .missing ↔ gap check_9440267c77ff_9 e :=
  gap_iff check_9440267c77ff_9 e
example : tests check_9440267c77ff_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第三十六条（节选）　市、旗（市、区）人民政府相关部门应当加强绿色矿山建设信息共享，
加强工作
-/
def check_9440267c77ff_36 : Rule := ⟨"市、旗（市、区）人民政府相关部门", .strengthen, "绿色矿山建设信息共享"⟩
theorem rule_9440267c77ff_36 (e : Evidence) :
    review check_9440267c77ff_36 e = .missing ↔ gap check_9440267c77ff_36 e :=
  gap_iff check_9440267c77ff_36 e
example : tests check_9440267c77ff_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第七条（节选）　市、旗（市、区）人民政府及其生态环境、水行政等主管部门应当组织开展集中式饮用水水源保护宣传教育。
组织开展活动
-/
def check_0e6a442b04a8_7 : Rule := ⟨"市、旗（市、区）人民政府及其生态环境、水行政等主管部门", .organizeConduct, "集中式饮用水水源保护宣传教育"⟩
theorem rule_0e6a442b04a8_7 (e : Evidence) :
    review check_0e6a442b04a8_7 e = .missing ↔ gap check_0e6a442b04a8_7 e :=
  gap_iff check_0e6a442b04a8_7 e
example : tests check_0e6a442b04a8_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第十二条（节选）　市、旗（市、区）人民政府水行政主管部门应当加强水资源管理，
加强工作
-/
def check_0e6a442b04a8_12 : Rule := ⟨"市、旗（市、区）人民政府水行政主管部门", .strengthen, "水资源管理"⟩
theorem rule_0e6a442b04a8_12 (e : Evidence) :
    review check_0e6a442b04a8_12 e = .missing ↔ gap check_0e6a442b04a8_12 e :=
  gap_iff check_0e6a442b04a8_12 e
example : tests check_0e6a442b04a8_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第十三条（节选）　市、旗（市、区）人民政府文化主管部门应当组织专家评审组和评审委员会，
组织活动
-/
def check_091e3df74af0_13 : Rule := ⟨"市、旗（市、区）人民政府文化主管部门", .organize, "专家评审组和评审委员会"⟩
theorem rule_091e3df74af0_13 (e : Evidence) :
    review check_091e3df74af0_13 e = .missing ↔ gap check_091e3df74af0_13 e :=
  gap_iff check_091e3df74af0_13 e
example : tests check_091e3df74af0_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
