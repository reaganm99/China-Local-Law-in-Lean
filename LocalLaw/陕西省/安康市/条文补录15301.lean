import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十四条（节选）　老年人患病住院治疗期间或者其配偶去世的，子女所在单位应当支持其护理照料老年人，给予适当陪护时间。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b9186209e1a_34 : Rule :=
  ⟨"老年人患病住院治疗期间或者其配偶去世的", "子女所在单位", "", "支持其护理照料老年人，给予适当陪护时间", .duty⟩
theorem rule_7b9186209e1a_34 (e : Evidence) :
    review check_7b9186209e1a_34 e = outcome check_7b9186209e1a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b9186209e1a_34.context = .yes ∧ e.party check_7b9186209e1a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b9186209e1a_34.action = .yes ∧ qualification check_7b9186209e1a_34 e = .yes :=
  review_iff check_7b9186209e1a_34 e
example : tests check_7b9186209e1a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第十一条（节选）　出现暴雨灾害前兆、可能造成人员伤亡或者重大财产损失时，市、县（市、区）、镇人民政府、街道办事处以及承担行政管理职能的开发区管理机构应当根据暴雨预警信号及灾情发展，及时启动相应级别的响应措施，向社会公布，并依法报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4936727d4114_11 : Rule :=
  ⟨"出现暴雨灾害前兆、可能造成人员伤亡或者重大财产损失时", "市、县（市、区）、镇人民政府、街道办事处以及承担行政管理职能的开发区管理机构", "", "根据暴雨预警信号及灾情发展，及时启动相应级别的响应措施，向社会公布，并依法报告", .duty⟩
theorem rule_4936727d4114_11 (e : Evidence) :
    review check_4936727d4114_11 e = outcome check_4936727d4114_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4936727d4114_11.context = .yes ∧ e.party check_4936727d4114_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4936727d4114_11.action = .yes ∧ qualification check_4936727d4114_11 e = .yes :=
  review_iff check_4936727d4114_11 e
example : tests check_4936727d4114_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十五条（节选）　市、县（市、区）人民政府应当采取增殖放流、监测监管外来水生生物等措施，加强对汉江流域水生生物多样性的保护，维持水生态平衡。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd8b0bce80e4_15 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "采取增殖放流、监测监管外来水生生物等措施，加强对汉江流域水生生物多样性的保护，维持水生态平衡", .duty⟩
theorem rule_cd8b0bce80e4_15 (e : Evidence) :
    review check_cd8b0bce80e4_15 e = outcome check_cd8b0bce80e4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8b0bce80e4_15.context = .yes ∧ e.party check_cd8b0bce80e4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8b0bce80e4_15.action = .yes ∧ qualification check_cd8b0bce80e4_15 e = .yes :=
  review_iff check_cd8b0bce80e4_15 e
example : tests check_cd8b0bce80e4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十四条（节选）　汉江流域内的船舶应当按照国家规定配置相应的防污设备和器材，并持有合法有效的防治水域环境污染的证书与文书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd8b0bce80e4_34 : Rule :=
  ⟨"汉江流域内的船舶", "本分句依上下文确定的适用主体", "", "按照国家规定配置相应的防污设备和器材，并持有合法有效的防治水域环境污染的证书与文书", .duty⟩
theorem rule_cd8b0bce80e4_34 (e : Evidence) :
    review check_cd8b0bce80e4_34 e = outcome check_cd8b0bce80e4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8b0bce80e4_34.context = .yes ∧ e.party check_cd8b0bce80e4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8b0bce80e4_34.action = .yes ∧ qualification check_cd8b0bce80e4_34 e = .yes :=
  review_iff check_cd8b0bce80e4_34 e
example : tests check_cd8b0bce80e4_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第六十二条（节选）　物业服务人应当制定物业服务区域内突发公共事件应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_653562bb8a03_62 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "", "制定物业服务区域内突发公共事件应急预案", .duty⟩
theorem rule_653562bb8a03_62 (e : Evidence) :
    review check_653562bb8a03_62 e = outcome check_653562bb8a03_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_653562bb8a03_62.context = .yes ∧ e.party check_653562bb8a03_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_653562bb8a03_62.action = .yes ∧ qualification check_653562bb8a03_62 e = .yes :=
  review_iff check_653562bb8a03_62 e
example : tests check_653562bb8a03_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八十七条（节选）　健全物业服务与管理投诉、举报机制，住房和城乡建设主管部门、街道办事处或者镇人民政府以及其他相关部门应当及时受理投诉举报、调查核实、依法处理，并将处理结果告知投诉、举报人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_653562bb8a03_87 : Rule :=
  ⟨"健全物业服务与管理投诉、举报机制", "住房和城乡建设主管部门、街道办事处或者镇人民政府以及其他相关部门", "及时", "受理投诉举报、调查核实、依法处理，并将处理结果告知投诉、举报人", .duty⟩
theorem rule_653562bb8a03_87 (e : Evidence) :
    review check_653562bb8a03_87 e = outcome check_653562bb8a03_87.mode true ↔ e.sameEvent = true ∧
    e.applies check_653562bb8a03_87.context = .yes ∧ e.party check_653562bb8a03_87.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_653562bb8a03_87.action = .yes ∧ qualification check_653562bb8a03_87 e = .yes :=
  review_iff check_653562bb8a03_87 e
example : tests check_653562bb8a03_87 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十六条（节选）　生态保护应当坚持山水林田湖草沙一体化保护和系统治理，建立资源环境承载能力监测预警长效机制，加强环境治理和生态修复，提高生态环境质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d7e0c0b3893_16 : Rule :=
  ⟨"生态保护", "生态保护", "", "坚持山水林田湖草沙一体化保护和系统治理，建立资源环境承载能力监测预警长效机制，加强环境治理和生态修复，提高生态环境质量", .duty⟩
theorem rule_5d7e0c0b3893_16 (e : Evidence) :
    review check_5d7e0c0b3893_16 e = outcome check_5d7e0c0b3893_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d7e0c0b3893_16.context = .yes ∧ e.party check_5d7e0c0b3893_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d7e0c0b3893_16.action = .yes ∧ qualification check_5d7e0c0b3893_16 e = .yes :=
  review_iff check_5d7e0c0b3893_16 e
example : tests check_5d7e0c0b3893_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第六条（节选）　市、县（市、区）人民政府在发展生态旅游时，应当严格落实生态保护主体责任，严守生态保护红线，统筹山水林田湖草沙一体化保护和系统治理，维护秦岭巴山地区、汉江流域生物多样性和生态安全，推进生态旅游高质量发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4bfbf97d6eb8_6 : Rule :=
  ⟨"市、县（市、区）人民政府在发展生态旅游时，", "本分句依上下文确定的适用主体", "", "严格落实生态保护主体责任，严守生态保护红线，统筹山水林田湖草沙一体化保护和系统治理，维护秦岭巴山地区、汉江流域生物多样性和生态安全，推进生态旅游高质量发展", .duty⟩
theorem rule_4bfbf97d6eb8_6 (e : Evidence) :
    review check_4bfbf97d6eb8_6 e = outcome check_4bfbf97d6eb8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bfbf97d6eb8_6.context = .yes ∧ e.party check_4bfbf97d6eb8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bfbf97d6eb8_6.action = .yes ∧ qualification check_4bfbf97d6eb8_6 e = .yes :=
  review_iff check_4bfbf97d6eb8_6 e
example : tests check_4bfbf97d6eb8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第十一条（节选）　市文化主管部门应当建立陕南民歌资源数据库和信息共享交流平台，采用文字、图片、音频、视频、数字化多媒体等形式，对陕南民歌进行真实、系统、全面的保存、展示和传播。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_335dc8225a58_11 : Rule :=
  ⟨"市文化主管部门", "市文化主管部门", "", "建立陕南民歌资源数据库和信息共享交流平台，采用文字、图片、音频、视频、数字化多媒体等形式，对陕南民歌进行真实、系统、全面的保存、展示和传播", .duty⟩
theorem rule_335dc8225a58_11 (e : Evidence) :
    review check_335dc8225a58_11 e = outcome check_335dc8225a58_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_335dc8225a58_11.context = .yes ∧ e.party check_335dc8225a58_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_335dc8225a58_11.action = .yes ∧ qualification check_335dc8225a58_11 e = .yes :=
  review_iff check_335dc8225a58_11 e
example : tests check_335dc8225a58_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第十三条（节选）　市、县（市、区）教育主管部门应当会同文化主管部门开展陕南民歌普及活动，推动开展陕南民歌进校园活动，鼓励学校成立陕南民歌社团，开设兴趣班（课），与陕南民歌演出团体、代表性传承人合作开展普及活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_335dc8225a58_13 : Rule :=
  ⟨"市、县（市、区）教育主管部门", "市、县（市、区）教育主管部门", "", "会同文化主管部门开展陕南民歌普及活动，推动开展陕南民歌进校园活动，鼓励学校成立陕南民歌社团，开设兴趣班（课），与陕南民歌演出团体、代表性传承人合作开展普及活动", .duty⟩
theorem rule_335dc8225a58_13 (e : Evidence) :
    review check_335dc8225a58_13 e = outcome check_335dc8225a58_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_335dc8225a58_13.context = .yes ∧ e.party check_335dc8225a58_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_335dc8225a58_13.action = .yes ∧ qualification check_335dc8225a58_13 e = .yes :=
  review_iff check_335dc8225a58_13 e
example : tests check_335dc8225a58_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
