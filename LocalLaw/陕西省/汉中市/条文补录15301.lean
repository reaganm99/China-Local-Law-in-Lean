import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第四条（节选）　公安机关、农业农村部门、城市管理部门以及其他负有养犬管理职责的部门应当建立日常巡查制度，及时发现和查处违法养犬行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_433b3eab09f7_4 : Rule :=
  ⟨"公安机关、农业农村部门、城市管理部门以及其他负有养犬管理职责的部门", "公安机关、农业农村部门、城市管理部门以及其他负有养犬管理职责的部门", "", "建立日常巡查制度，及时发现和查处违法养犬行为", .duty⟩
theorem rule_433b3eab09f7_4 (e : Evidence) :
    review check_433b3eab09f7_4 e = outcome check_433b3eab09f7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_433b3eab09f7_4.context = .yes ∧ e.party check_433b3eab09f7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_433b3eab09f7_4.action = .yes ∧ qualification check_433b3eab09f7_4 e = .yes :=
  review_iff check_433b3eab09f7_4 e
example : tests check_433b3eab09f7_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十九条（节选）　向大气排放恶臭气体的企业事业单位和其他生产经营者，应当科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，达标排放，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dec71b6852e1_39 : Rule :=
  ⟨"向大气排放恶臭气体的企业事业单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，达标排放，防止污染环境", .duty⟩
theorem rule_dec71b6852e1_39 (e : Evidence) :
    review check_dec71b6852e1_39 e = outcome check_dec71b6852e1_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_dec71b6852e1_39.context = .yes ∧ e.party check_dec71b6852e1_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dec71b6852e1_39.action = .yes ∧ qualification check_dec71b6852e1_39 e = .yes :=
  review_iff check_dec71b6852e1_39 e
example : tests check_dec71b6852e1_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第四十条（节选）　市、县（区）人民政府应当合理规划废弃物焚烧设施运营单位的布局。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dec71b6852e1_40 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "合理规划废弃物焚烧设施运营单位的布局", .duty⟩
theorem rule_dec71b6852e1_40 (e : Evidence) :
    review check_dec71b6852e1_40 e = outcome check_dec71b6852e1_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_dec71b6852e1_40.context = .yes ∧ e.party check_dec71b6852e1_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dec71b6852e1_40.action = .yes ∧ qualification check_dec71b6852e1_40 e = .yes :=
  review_iff check_dec71b6852e1_40 e
example : tests check_dec71b6852e1_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第十五条（节选）　市、县（区）人民政府应当采取增殖放流、监测监管外来水生生物等措施，加强对汉江流域水生生物多样性的保护，维持水生态平衡。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_119ab8d99c60_15 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "采取增殖放流、监测监管外来水生生物等措施，加强对汉江流域水生生物多样性的保护，维持水生态平衡", .duty⟩
theorem rule_119ab8d99c60_15 (e : Evidence) :
    review check_119ab8d99c60_15 e = outcome check_119ab8d99c60_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_119ab8d99c60_15.context = .yes ∧ e.party check_119ab8d99c60_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_119ab8d99c60_15.action = .yes ∧ qualification check_119ab8d99c60_15 e = .yes :=
  review_iff check_119ab8d99c60_15 e
example : tests check_119ab8d99c60_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十四条（节选）　汉江流域内的船舶应当按照国家规定配置相应的防污设备和器材，并持有合法有效的防治水域环境污染的证书与文书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_119ab8d99c60_34 : Rule :=
  ⟨"汉江流域内的船舶", "本分句依上下文确定的适用主体", "", "按照国家规定配置相应的防污设备和器材，并持有合法有效的防治水域环境污染的证书与文书", .duty⟩
theorem rule_119ab8d99c60_34 (e : Evidence) :
    review check_119ab8d99c60_34 e = outcome check_119ab8d99c60_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_119ab8d99c60_34.context = .yes ∧ e.party check_119ab8d99c60_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_119ab8d99c60_34.action = .yes ∧ qualification check_119ab8d99c60_34 e = .yes :=
  review_iff check_119ab8d99c60_34 e
example : tests check_119ab8d99c60_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第十一条（节选）　市文化主管部门应当建立陕南民歌资源数据库和信息共享交流平台，采用文字、图片、音频、视频、数字化多媒体等形式，对陕南民歌进行真实、系统、全面的保存、展示和传播。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d6f774e93e3_11 : Rule :=
  ⟨"市文化主管部门", "市文化主管部门", "", "建立陕南民歌资源数据库和信息共享交流平台，采用文字、图片、音频、视频、数字化多媒体等形式，对陕南民歌进行真实、系统、全面的保存、展示和传播", .duty⟩
theorem rule_9d6f774e93e3_11 (e : Evidence) :
    review check_9d6f774e93e3_11 e = outcome check_9d6f774e93e3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d6f774e93e3_11.context = .yes ∧ e.party check_9d6f774e93e3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d6f774e93e3_11.action = .yes ∧ qualification check_9d6f774e93e3_11 e = .yes :=
  review_iff check_9d6f774e93e3_11 e
example : tests check_9d6f774e93e3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第十三条（节选）　市、县（区）教育主管部门应当会同文化主管部门开展陕南民歌普及活动，推动开展陕南民歌进校园活动，鼓励学校成立陕南民歌社团，开设兴趣班（课），与陕南民歌演出团体、代表性传承人合作开展普及活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d6f774e93e3_13 : Rule :=
  ⟨"市、县（区）教育主管部门", "市、县（区）教育主管部门", "", "会同文化主管部门开展陕南民歌普及活动，推动开展陕南民歌进校园活动，鼓励学校成立陕南民歌社团，开设兴趣班（课），与陕南民歌演出团体、代表性传承人合作开展普及活动", .duty⟩
theorem rule_9d6f774e93e3_13 (e : Evidence) :
    review check_9d6f774e93e3_13 e = outcome check_9d6f774e93e3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d6f774e93e3_13.context = .yes ∧ e.party check_9d6f774e93e3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d6f774e93e3_13.action = .yes ∧ qualification check_9d6f774e93e3_13 e = .yes :=
  review_iff check_9d6f774e93e3_13 e
example : tests check_9d6f774e93e3_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第十三条（节选）　市、县（区）教育主管部门应当按照国家规定，会同文化主管部门开展汉中藤编普及活动，推进非遗进校园，鼓励学校成立藤编社团，开设兴趣班（课），与代表性传承人合作开展活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b990a0f55b61_13 : Rule :=
  ⟨"市、县（区）教育主管部门", "市、县（区）教育主管部门", "", "按照国家规定，会同文化主管部门开展汉中藤编普及活动，推进非遗进校园，鼓励学校成立藤编社团，开设兴趣班（课），与代表性传承人合作开展活动", .duty⟩
theorem rule_b990a0f55b61_13 (e : Evidence) :
    review check_b990a0f55b61_13 e = outcome check_b990a0f55b61_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b990a0f55b61_13.context = .yes ∧ e.party check_b990a0f55b61_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b990a0f55b61_13.action = .yes ∧ qualification check_b990a0f55b61_13 e = .yes :=
  review_iff check_b990a0f55b61_13 e
example : tests check_b990a0f55b61_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
